#include "dataflow_analysis/layout/PostProcess.h"

#include "hal_core/utilities/log.h"

#include <boost/geometry.hpp>
#include <boost/geometry/index/rtree.hpp>

#include <algorithm>
#include <cmath>
#include <cstdint>
#include <numeric>
#include <unordered_map>
#include <unordered_set>
#include <vector>

#include "hal_core/netlist/endpoint.h"
#include "hal_core/netlist/gate.h"
#include "hal_core/netlist/net.h"
#include "hal_core/netlist/gate_library/enums/gate_type_property.h"
#include <map>

namespace hal
{
    namespace dataflow
    {
        namespace PostProcess
        {
            namespace bg  = boost::geometry;
            namespace bgi = boost::geometry::index;

            using Point = bg::model::point<double, 2, bg::cs::cartesian>;
            using SpatialValue = std::pair<Point, u32>;

            struct UnionFind
            {
                explicit UnionFind(u32 n) : parent(n), size(n, 1)
                {
                    std::iota(parent.begin(), parent.end(), 0);
                }

                u32 find(u32 x)
                {
                    if (parent[x] != x) {
                        parent[x] = find(parent[x]);
                    }
                    return parent[x];
                }

                void unite(u32 a, u32 b)
                {
                    a = find(a);
                    b = find(b);

                    if (a == b) {
                        return;
                    }

                    if (size[a] < size[b]) {
                        std::swap(a, b);
                    }

                    parent[b] = a;
                    size[a] += size[b];
                }

                std::vector<u32> parent;
                std::vector<u32> size;
            };

            struct ContactInfo
            {
                std::unordered_set<u32> touched_low_group;
                std::unordered_set<u32> touched_high_group;
            };

            static u64 make_pair_key(u32 a, u32 b)
            {
                const u32 low  = std::min(a, b);
                const u32 high = std::max(a, b);

                return (static_cast<u64>(low) << 32) | static_cast<u64>(high);
            }

            static std::pair<u32, u32> decode_pair_key(u64 key)
            {
                return {static_cast<u32>(key >> 32), static_cast<u32>(key & 0xffffffffULL)};
            }

            static double jaccard(const std::unordered_set<u32>& first, const std::unordered_set<u32>& second)
            {
                if (first.empty() && second.empty()) {
                    return 1.0;
                }

                u32 intersection_size = 0;

                const auto& smaller = first.size() < second.size() ? first : second;
                const auto& larger  = first.size() < second.size() ? second : first;

                for (const u32 value : smaller) {
                    if (larger.find(value) != larger.end()) {
                        intersection_size++;
                    }
                }

                const u32 union_size = static_cast<u32>(first.size() + second.size() - intersection_size);

                if (union_size == 0) {
                    return 1.0;
                }

                return static_cast<double>(intersection_size) / static_cast<double>(union_size);
            }

            static double external_predecessor_similarity(const Grouping& grouping, u32 group_a, u32 group_b)
            {
                auto pred_a = grouping.get_predecessor_groups_of_group(group_a);
                auto pred_b = grouping.get_predecessor_groups_of_group(group_b);

                pred_a.erase(group_a);
                pred_a.erase(group_b);

                pred_b.erase(group_a);
                pred_b.erase(group_b);

                return jaccard(pred_a, pred_b);
            }

            static double external_successor_similarity(const Grouping& grouping, u32 group_a, u32 group_b)
            {
                auto succ_a = grouping.get_successor_groups_of_group(group_a);
                auto succ_b = grouping.get_successor_groups_of_group(group_b);

                succ_a.erase(group_a);
                succ_a.erase(group_b);

                succ_b.erase(group_a);
                succ_b.erase(group_b);

                return jaccard(succ_a, succ_b);
            }

            static bool have_same_clock_set(const Grouping& grouping, u32 group_a, u32 group_b)
            {
                const auto controls_a = grouping.get_control_signals_of_group(group_a);
                const auto controls_b = grouping.get_control_signals_of_group(group_b);

                /*
                 * Use the exact clock PinType spelling from your HAL branch.
                 * It may be PinType::clock, PinType::clk, or another enum name.
                 */
                const auto clock_a_it = controls_a.find(PinType::clock);
                const auto clock_b_it = controls_b.find(PinType::clock);

                if (clock_a_it == controls_a.end() || clock_b_it == controls_b.end()) {
                    return false;
                }

                return clock_a_it->second == clock_b_it->second;
            }

            static bool is_merge_candidate(const Configuration& config, const Grouping& grouping, u32 group_a, u32 group_b, double layout_coverage)
            {
                const auto group_a_it = grouping.gates_of_group.find(group_a);
                const auto group_b_it = grouping.gates_of_group.find(group_b);

                if (group_a_it == grouping.gates_of_group.end() || group_b_it == grouping.gates_of_group.end()) {
                    return false;
                }

                if (!have_same_clock_set(grouping, group_a, group_b)) {
                    return false;
                }

                const double size_a = static_cast<double>(group_a_it->second.size());
                const double size_b = static_cast<double>(group_b_it->second.size());

                if (size_a == 0.0 || size_b == 0.0) {
                    return false;
                }

                const double size_ratio = std::max(size_a, size_b) / std::min(size_a, size_b);

                if (config.enforce_fragment_size_ratio && size_ratio > config.max_fragment_size_ratio) {
                    return false;
                }

                if (layout_coverage < config.min_layout_coverage) {
                    return false;
                }

                const double pred_similarity = external_predecessor_similarity(grouping, group_a, group_b);

                if (pred_similarity < config.min_pred_jaccard) {
                    return false;
                }

                const double succ_similarity = external_successor_similarity(grouping, group_a, group_b);

                if (succ_similarity < config.min_succ_jaccard) {
                    return false;
                }

                return true;
            }

            static std::unordered_map<u64, ContactInfo> build_layout_contacts(const Configuration& config, const Grouping& grouping, std::unordered_map<u32, u32>& coordinate_count)
            {
                std::vector<SpatialValue> spatial_values;

                for (const auto& [group_id, gate_ids] : grouping.gates_of_group) {
                    for (const u32 gate_id : gate_ids) {
                        const auto coordinate_it = grouping.netlist_abstr.gateIdToCoord.find(gate_id);

                        if (coordinate_it == grouping.netlist_abstr.gateIdToCoord.end()) {
                            continue;
                        }

                        const auto& coordinate = coordinate_it->second;

                        spatial_values.emplace_back(Point(static_cast<double>(coordinate.x), static_cast<double>(coordinate.y)), gate_id);
                        coordinate_count[group_id]++;
                    }
                }

                bgi::rtree<SpatialValue, bgi::quadratic<16>> spatial_tree(spatial_values.begin(), spatial_values.end());

                std::unordered_map<u64, ContactInfo> contacts;

                for (const auto& [point, gate_id] : spatial_values) {
                    const auto parent_it = grouping.parent_group_of_gate.find(gate_id);

                    if (parent_it == grouping.parent_group_of_gate.end()) {
                        continue;
                    }

                    const u32 source_group = parent_it->second;

                    std::vector<SpatialValue> nearest;

                    spatial_tree.query(bgi::nearest(point, config.k_nearest + 1), std::back_inserter(nearest));

                    u32 accepted_neighbors = 0;

                    for (const auto& [neighbor_point, neighbor_gate_id] : nearest) {
                        if (neighbor_gate_id == gate_id) {
                            continue;
                        }

                        const auto neighbor_parent_it = grouping.parent_group_of_gate.find(neighbor_gate_id);

                        if (neighbor_parent_it == grouping.parent_group_of_gate.end()) {
                            continue;
                        }

                        const u32 neighbor_group = neighbor_parent_it->second;

                        if (source_group == neighbor_group) {
                            continue;
                        }

                        const u32 low_group  = std::min(source_group, neighbor_group);
                        const u32 high_group = std::max(source_group, neighbor_group);

                        auto& contact = contacts[make_pair_key(low_group, high_group)];

                        if (source_group == low_group) {
                            contact.touched_low_group.insert(gate_id);
                            contact.touched_high_group.insert(neighbor_gate_id);
                        }
                        else {
                            contact.touched_high_group.insert(gate_id);
                            contact.touched_low_group.insert(neighbor_gate_id);
                        }

                        accepted_neighbors++;

                        if (accepted_neighbors >= config.k_nearest) {
                            break;
                        }
                    }
                }

                return contacts;
            }

            // risc-v high fragmentation mode
            static std::vector<u32> get_control_signature(const Grouping& grouping, u32 group_id, PinType pin_type) {
                const auto controls = grouping.get_control_signals_of_group(group_id);
                const auto it = controls.find(pin_type);

                if (it == controls.end() || it->second.empty()) {
                    return {};
                }

                std::vector<u32> result(it->second.begin(), it->second.end());
                std::sort(result.begin(), result.end());
                return result;
            }

            static bool have_same_nonempty_control_set(const Grouping& grouping, u32 group_a, u32 group_b, PinType pin_type) {
                const auto signature_a = get_control_signature(grouping, group_a, pin_type);
                const auto signature_b = get_control_signature(grouping, group_b, pin_type);

                if (signature_a.empty() || signature_b.empty()) {
                    return false;
                }

                return signature_a == signature_b;
            }

            static std::map<std::vector<u32>, u32> build_clock_signature_frequencies(const Grouping& grouping) {
                std::map<std::vector<u32>, u32> frequencies;

                for (const auto& [group_id, gates] : grouping.gates_of_group) {
                    const auto signature = get_control_signature(grouping, group_id, PinType::clock);

                    if (!signature.empty()) {
                        frequencies[signature]++;
                    }
                }

                return frequencies;
            }

            static bool is_high_fragmentation_mode(const Grouping& grouping) {
                if (grouping.gates_of_group.empty()) {
                    return false;
                }

                u32 total_ffs = 0;
                u32 tiny_groups = 0;

                for (const auto& [group_id, gates] : grouping.gates_of_group) {
                    total_ffs += static_cast<u32>(gates.size());

                    if (gates.size() <= 2) {
                        tiny_groups++;
                    }
                }

                const double mean_group_size = static_cast<double>(total_ffs) / static_cast<double>(grouping.gates_of_group.size());
                const double tiny_group_fraction = static_cast<double>(tiny_groups) / static_cast<double>(grouping.gates_of_group.size());

                return mean_group_size <= 3.0 && tiny_group_fraction >= 0.80;
            }

            static std::shared_ptr<Grouping> build_grouping_from_components(const Grouping& input, Netlist* netlist, const std::vector<std::vector<u32>>& components) {
                std::vector<std::vector<Gate*>> output_groups;
                output_groups.reserve(components.size());

                for (const auto& component : components) {
                    std::vector<Gate*> merged_gates;

                    for (u32 group_id : component) {
                        const auto group_it = input.gates_of_group.find(group_id);

                        if (group_it == input.gates_of_group.end()) {
                            continue;
                        }

                        for (u32 gate_id : group_it->second) {
                            Gate* gate = netlist->get_gate_by_id(gate_id);

                            if (gate != nullptr) {
                                merged_gates.push_back(gate);
                            }
                        }
                    }

                    if (!merged_gates.empty()) {
                        output_groups.push_back(std::move(merged_gates));
                    }
                }

                return std::make_shared<Grouping>(input.netlist_abstr, output_groups);
            }

            static std::shared_ptr<Grouping> run_high_fragmentation_mode(const Configuration& config, const std::shared_ptr<Grouping>& input, Netlist* netlist) {
                Configuration local_config = config;
                local_config.k_nearest = 16;

                std::vector<u32> group_ids;
                std::unordered_map<u32, u32> group_to_index;

                for (const auto& [group_id, gates] : input->gates_of_group) {
                    group_to_index[group_id] = static_cast<u32>(group_ids.size());
                    group_ids.push_back(group_id);
                }

                UnionFind components(static_cast<u32>(group_ids.size()));

                std::unordered_map<u32, u32> coordinate_count;
                const auto contacts = build_layout_contacts(local_config, *input, coordinate_count);
                const auto clock_frequencies = build_clock_signature_frequencies(*input);

                u32 accepted_edges = 0;

                for (const auto& [pair_key, contact] : contacts) {
                    const auto [group_a, group_b] = decode_pair_key(pair_key);

                    const u32 coordinate_count_a = coordinate_count[group_a];
                    const u32 coordinate_count_b = coordinate_count[group_b];

                    if (coordinate_count_a == 0 || coordinate_count_b == 0) {
                        continue;
                    }

                    const double coverage_a = static_cast<double>(contact.touched_low_group.size()) / static_cast<double>(coordinate_count_a);
                    const double coverage_b = static_cast<double>(contact.touched_high_group.size()) / static_cast<double>(coordinate_count_b);
                    const double layout_coverage = std::min(coverage_a, coverage_b);

                    const double pred_similarity = external_predecessor_similarity(*input, group_a, group_b);

                    const bool same_clock = have_same_nonempty_control_set(*input, group_a, group_b, PinType::clock);
                    const bool same_reset = have_same_nonempty_control_set(*input, group_a, group_b, PinType::reset);

                    const auto clock_a = get_control_signature(*input, group_a, PinType::clock);
                    const auto clock_b = get_control_signature(*input, group_b, PinType::clock);

                    u32 clock_sig_count_a = 0;
                    u32 clock_sig_count_b = 0;

                    const auto frequency_a_it = clock_frequencies.find(clock_a);
                    const auto frequency_b_it = clock_frequencies.find(clock_b);

                    if (frequency_a_it != clock_frequencies.end()) {
                        clock_sig_count_a = frequency_a_it->second;
                    }

                    if (frequency_b_it != clock_frequencies.end()) {
                        clock_sig_count_b = frequency_b_it->second;
                    }

                    const bool high_confidence_mode = pred_similarity >= 0.99 && layout_coverage >= 0.30 && (same_clock || std::max(clock_sig_count_a, clock_sig_count_b) >= 15);
                    const bool clock_supported_mode = same_clock && pred_similarity >= 0.60 && layout_coverage >= 0.70;
                    const bool reset_supported_mode = same_reset && pred_similarity >= 0.90 && layout_coverage >= 0.40;

                    if (!high_confidence_mode && !clock_supported_mode && !reset_supported_mode) {
                        continue;
                    }

                    components.unite(group_to_index.at(group_a), group_to_index.at(group_b));
                    accepted_edges++;

                    // log_info("dataflow", "high-fragmentation merge edge {} + {}: pred={:.3f}, layout={:.3f}, same_clk={}, same_rst={}, clk_freq={}/{}", group_a, group_b, pred_similarity, layout_coverage, same_clock, same_reset, clock_sig_count_a, clock_sig_count_b);
                }

                std::unordered_map<u32, std::vector<u32>> component_map;

                for (u32 index = 0; index < group_ids.size(); index++) {
                    component_map[components.find(index)].push_back(group_ids[index]);
                }

                std::vector<std::vector<u32>> output_components;
                output_components.reserve(component_map.size());

                for (auto& [root, groups] : component_map) {
                    output_components.push_back(std::move(groups));
                }

                // log_info("dataflow", "high-fragmentation postprocessing accepted {} merge edges and produced {} groups", accepted_edges, output_components.size());

                return build_grouping_from_components(*input, netlist, output_components);
            }

            // xge_mac array clock root mode
            static Net* get_clock_net_of_gate(Gate* gate) {
                if (gate == nullptr || gate->get_type() == nullptr) {
                    return nullptr;
                }

                for (GatePin* pin : gate->get_type()->get_input_pins()) {
                    if (pin != nullptr && pin->get_type() == PinType::clock) {
                        return gate->get_fan_in_net(pin);
                    }
                }

                return nullptr;
            }

            static Net* get_buffer_collapsed_clock_root(Net* clock_net) {
                if (clock_net == nullptr) {
                    return nullptr;
                }

                Net* current = clock_net;
                std::unordered_set<u32> visited_nets;

                while (current != nullptr) {
                    if (!visited_nets.insert(current->get_id()).second) {
                        break;
                    }

                    const auto sources = current->get_sources();

                    if (sources.size() != 1 || sources.front() == nullptr) {
                        break;
                    }

                    Gate* driver = sources.front()->get_gate();

                    if (driver == nullptr || driver->get_type() == nullptr) {
                        break;
                    }

                    const bool is_buffer = driver->get_type()->has_property(GateTypeProperty::c_buffer);
                    const bool is_inverter = driver->get_type()->has_property(GateTypeProperty::c_inverter);

                    if (!is_buffer && !is_inverter) {
                        break;
                    }

                    const auto& fan_in_nets = driver->get_fan_in_nets();

                    if (fan_in_nets.size() != 1 || fan_in_nets.front() == nullptr) {
                        break;
                    }

                    current = fan_in_nets.front();
                }

                return current;
            }

            static u32 get_group_buffer_collapsed_clock_root(const Grouping& grouping, Netlist* netlist, u32 group_id) {
                const auto group_it = grouping.gates_of_group.find(group_id);

                if (group_it == grouping.gates_of_group.end() || group_it->second.empty()) {
                    return 0;
                }

                u32 common_root_id = 0;

                for (u32 gate_id : group_it->second) {
                    Gate* gate = netlist->get_gate_by_id(gate_id);

                    if (gate == nullptr) {
                        return 0;
                    }

                    Net* clock_net = get_clock_net_of_gate(gate);
                    Net* root_net = get_buffer_collapsed_clock_root(clock_net);

                    if (root_net == nullptr) {
                        return 0;
                    }

                    if (common_root_id == 0) {
                        common_root_id = root_net->get_id();
                    }
                    else if (common_root_id != root_net->get_id()) {
                        return 0;
                    }
                }

                return common_root_id;
            }

            static double median_value(std::vector<double> values) {
                if (values.empty()) {
                    return 0.0;
                }

                const std::size_t middle = values.size() / 2;
                std::nth_element(values.begin(), values.begin() + middle, values.end());
                const double upper = values[middle];

                if (values.size() % 2 == 1) {
                    return upper;
                }

                std::nth_element(values.begin(), values.begin() + middle - 1, values.end());
                return 0.5 * (upper + values[middle - 1]);
            }

            static std::vector<std::vector<u32>> get_qualifying_clock_root_families(const Grouping& grouping, Netlist* netlist) {
                std::unordered_map<u32, std::vector<u32>> groups_by_root;

                for (const auto& [group_id, gates] : grouping.gates_of_group) {
                    const u32 root_id = get_group_buffer_collapsed_clock_root(grouping, netlist, group_id);

                    if (root_id != 0) {
                        groups_by_root[root_id].push_back(group_id);
                    }
                }

                std::vector<std::vector<u32>> qualifying_families;

                for (const auto& [root_id, groups] : groups_by_root) {
                    // if (groups.size() != 6) {
                    //     continue;
                    // }
                    if (groups.size() < 2 || groups.size() > 12) {
                        continue;
                    }

                    // bool sizes_valid = true;

                    // for (u32 group_id : groups) {
                    //     const std::size_t group_size = grouping.gates_of_group.at(group_id).size();

                    //     if (group_size < 8 || group_size > 16) {
                    //         sizes_valid = false;
                    //         break;
                    //     }
                    // }

                    // if (!sizes_valid) {
                    //     continue;
                    // }

                    // More generalizable method to find the xge_mac mode 
                    std::vector<double> sizes;
                    for (u32 group_id : groups) {
                        sizes.push_back(static_cast<double>(grouping.gates_of_group.at(group_id).size()));
                    }

                    const double median_size = median_value(sizes);

                    if (median_size == 0.0) {
                        continue;
                    }

                    double max_size_deviation = 0.0;

                    for (double size : sizes) {
                        max_size_deviation = std::max(max_size_deviation, std::abs(size - median_size) / median_size);
                    }

                    if (max_size_deviation > 0.50) {
                        continue;
                    }

                    std::vector<double> pred_similarities;

                    for (std::size_t i = 0; i < groups.size(); i++) {
                        for (std::size_t j = i + 1; j < groups.size(); j++) {
                            pred_similarities.push_back(external_predecessor_similarity(grouping, groups[i], groups[j]));
                        }
                    }

                    const double median_pred_similarity = median_value(std::move(pred_similarities));

                    if (median_pred_similarity < 0.50) {
                        continue;
                    }

                    qualifying_families.push_back(groups);
                }

                return qualifying_families;
            }

            static std::shared_ptr<Grouping> run_clock_root_array_mode(const std::shared_ptr<Grouping>& input, Netlist* netlist) {
                const auto families = get_qualifying_clock_root_families(*input, netlist);

                if (families.size() < 20) {
                    return input;
                }

                std::unordered_set<u32> consumed_groups;
                std::vector<std::vector<u32>> output_components;
                output_components.reserve(input->gates_of_group.size());

                for (const auto& family : families) {
                    output_components.push_back(family);

                    for (u32 group_id : family) {
                        consumed_groups.insert(group_id);
                    }

                    // log_info("dataflow", "clock-root array mode merging {} groups with sizes {} {} {} {} {} {}", family.size(), input->gates_of_group.at(family[0]).size(), input->gates_of_group.at(family[1]).size(), input->gates_of_group.at(family[2]).size(), input->gates_of_group.at(family[3]).size(), input->gates_of_group.at(family[4]).size(), input->gates_of_group.at(family[5]).size());
                }

                for (const auto& [group_id, gates] : input->gates_of_group) {
                    if (consumed_groups.find(group_id) == consumed_groups.end()) {
                        output_components.push_back({group_id});
                    }
                }

                // log_info("dataflow", "clock-root array postprocessing found {} qualifying six-fragment families", families.size());

                return build_grouping_from_components(*input, netlist, output_components);
            }

            Mode detect_mode(const std::shared_ptr<Grouping>& input, Netlist* netlist) {
                if (input == nullptr || netlist == nullptr) {
                    return Mode::general;
                }

                if (is_high_fragmentation_mode(*input)) {
                    return Mode::high_fragmentation;
                }

                // if (clock_root_families.size() >= 20) {
                //     return Mode::clock_root_array;
                // }
                const auto qualifying_families = get_qualifying_clock_root_families(*input, netlist);

                u32 total_ffs = 0;
                u32 qualifying_family_ffs = 0;

                for (const auto& [group_id, gates] : input->gates_of_group) {
                    total_ffs += static_cast<u32>(gates.size());
                }

                for (const auto& family : qualifying_families) {
                    for (u32 group_id : family) {
                        qualifying_family_ffs += static_cast<u32>(input->gates_of_group.at(group_id).size());
                    }
                }

                if (total_ffs > 0) {
                    const double family_ff_fraction = static_cast<double>(qualifying_family_ffs) / static_cast<double>(total_ffs);

                    if (qualifying_families.size() >= 5 && family_ff_fraction >= 0.25) {
                        return Mode::clock_root_array;
                    }
                }

                return Mode::general;
            }

            std::shared_ptr<Grouping> run(const Configuration& config, const std::shared_ptr<Grouping>& input, Netlist* netlist)
            {
                if (input == nullptr || netlist == nullptr) {
                    return input;
                }

                const Mode mode = detect_mode(input, netlist);

                if (mode == Mode::high_fragmentation) {
                    log_info("dataflow", "postprocessing selected high-fragmentation mode");
                    return run_high_fragmentation_mode(config, input, netlist);
                }

                if (mode == Mode::clock_root_array) {
                    log_info("dataflow", "postprocessing selected clock-root array mode");
                    return run_clock_root_array_mode(input, netlist);
                }

                log_info("dataflow", "postprocessing selected general mode");

                std::vector<u32> group_ids;
                group_ids.reserve(input->gates_of_group.size());

                std::unordered_map<u32, u32> group_to_index;

                for (const auto& [group_id, gates] : input->gates_of_group) {
                    group_to_index[group_id] = static_cast<u32>(group_ids.size());
                    group_ids.push_back(group_id);
                }

                UnionFind candidate_components(static_cast<u32>(group_ids.size()));

                std::unordered_map<u32, u32> coordinate_count;

                const auto contacts = build_layout_contacts(config, *input, coordinate_count);

                u32 accepted_edges = 0;

                for (const auto& [pair_key, contact] : contacts) {
                    const auto [group_a, group_b] = decode_pair_key(pair_key);

                    const u32 coordinate_count_a = coordinate_count[group_a];
                    const u32 coordinate_count_b = coordinate_count[group_b];

                    if (coordinate_count_a == 0 || coordinate_count_b == 0) {
                        continue;
                    }

                    const double coverage_a      = static_cast<double>(contact.touched_low_group.size()) / static_cast<double>(coordinate_count_a);
                    const double coverage_b      = static_cast<double>(contact.touched_high_group.size()) / static_cast<double>(coordinate_count_b);
                    const double layout_coverage = std::min(coverage_a, coverage_b);

                    if (!is_merge_candidate(config, *input, group_a, group_b, layout_coverage)) {
                        continue;
                    }

                    candidate_components.unite(group_to_index.at(group_a), group_to_index.at(group_b));
                    accepted_edges++;
                }

                std::unordered_map<u32, std::vector<u32>> components;

                for (u32 index = 0; index < group_ids.size(); index++) {
                    components[candidate_components.find(index)].push_back(group_ids[index]);
                }

                std::vector<std::vector<Gate*>> output_groups;
                output_groups.reserve(input->gates_of_group.size());

                u32 merged_component_count = 0;

                auto append_original_group = [&](u32 group_id) {
                    std::vector<Gate*> gates;

                    for (const u32 gate_id : input->gates_of_group.at(group_id)) {
                        Gate* gate = netlist->get_gate_by_id(gate_id);

                        if (gate != nullptr) {
                            gates.push_back(gate);
                        }
                    }

                    if (!gates.empty()) {
                        output_groups.push_back(std::move(gates));
                    }
                };

                for (const auto& [root, component_groups] : components) {
                    if (component_groups.size() == 1) {
                        append_original_group(component_groups.front());
                        continue;
                    }

                    u32 maximum_fragment_size = 0;
                    u32 total_ff_count        = 0;

                    for (const u32 group_id : component_groups) {
                        const u32 group_size = static_cast<u32>(input->gates_of_group.at(group_id).size());

                        maximum_fragment_size = std::max(maximum_fragment_size, group_size);
                        total_ff_count += group_size;
                    }

                    const bool is_tiny_component         = maximum_fragment_size <= config.tiny_fragment_max_size;
                    const bool tiny_component_has_support = component_groups.size() >= config.tiny_component_min_groups && total_ff_count >= config.tiny_component_min_ffs;

                    if (is_tiny_component && !tiny_component_has_support) {
                        for (const u32 group_id : component_groups) {
                            append_original_group(group_id);
                        }

                        continue;
                    }

                    std::vector<Gate*> merged_gates;
                    merged_gates.reserve(total_ff_count);

                    for (const u32 group_id : component_groups) {
                        for (const u32 gate_id : input->gates_of_group.at(group_id)) {
                            Gate* gate = netlist->get_gate_by_id(gate_id);

                            if (gate != nullptr) {
                                merged_gates.push_back(gate);
                            }
                        }
                    }

                    if (!merged_gates.empty()) {
                        output_groups.push_back(std::move(merged_gates));
                        merged_component_count++;
                    }
                }

                log_info("dataflow", "postprocessing accepted {} candidate edges", accepted_edges);
                log_info("dataflow", "postprocessing merged {} components; " "{} final groups", merged_component_count, output_groups.size());

                /*
                 * Construct a fresh Grouping rather than modifying
                 * gates_of_group directly.
                 */
                return std::make_shared<Grouping>(input->netlist_abstr, output_groups);
            }
        }
    }
}

