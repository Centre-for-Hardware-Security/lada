#include "dataflow_analysis/layout/PostProcessMerge.h"

#include "hal_core/netlist/endpoint.h"
#include "hal_core/netlist/gate.h"
#include "hal_core/netlist/net.h"
#include "hal_core/netlist/gate_library/enums/gate_type_property.h"
#include "hal_core/utilities/log.h"

#include <boost/geometry.hpp>
#include <boost/geometry/index/rtree.hpp>

#include <algorithm>
#include <cmath>
#include <cstdint>
#include <numeric>
#include <unordered_map>
#include <unordered_set>
#include <utility>
#include <vector>

namespace hal
{
    namespace dataflow
    {
        namespace PostProcessMerge
        {
            namespace bg = boost::geometry;
            namespace bgi = boost::geometry::index;

            using Point = bg::model::point<double, 2, bg::cs::cartesian>;
            using SpatialValue = std::pair<Point, u32>;

            struct UnionFind {
                explicit UnionFind(u32 n) : parent(n), rank(n, 0) {
                    std::iota(parent.begin(), parent.end(), 0);
                }

                u32 find(u32 x) {
                    if (parent[x] != x) {
                        parent[x] = find(parent[x]);
                    }
                    return parent[x];
                }

                void unite(u32 a, u32 b) {
                    a = find(a);
                    b = find(b);

                    if (a == b) {
                        return;
                    }

                    if (rank[a] < rank[b]) {
                        std::swap(a, b);
                    }

                    parent[b] = a;

                    if (rank[a] == rank[b]) {
                        rank[a]++;
                    }
                }

                std::vector<u32> parent;
                std::vector<u32> rank;
            };

            struct ContactInfo {
                std::unordered_set<u32> touched_low_group;
                std::unordered_set<u32> touched_high_group;
            };

            struct CountProfile {
                double mean_log_pred = 0.0;
                double mean_log_succ = 0.0;
            };

            static u64 make_pair_key(u32 a, u32 b) {
                const u32 low = std::min(a, b);
                const u32 high = std::max(a, b);
                return (static_cast<u64>(low) << 32) | static_cast<u64>(high);
            }

            static std::pair<u32, u32> decode_pair_key(u64 key) {
                return {static_cast<u32>(key >> 32), static_cast<u32>(key & 0xffffffffULL)};
            }

            static double jaccard(const std::unordered_set<u32>& first, const std::unordered_set<u32>& second) {
                if (first.empty() && second.empty()) {
                    return 1.0;
                }

                const auto& smaller = first.size() < second.size() ? first : second;
                const auto& larger = first.size() < second.size() ? second : first;

                u32 intersection_size = 0;

                for (u32 value : smaller) {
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

            static double external_predecessor_similarity(const Grouping& grouping, u32 group_a, u32 group_b) {
                auto pred_a = grouping.get_predecessor_groups_of_group(group_a);
                auto pred_b = grouping.get_predecessor_groups_of_group(group_b);

                pred_a.erase(group_a);
                pred_a.erase(group_b);
                pred_b.erase(group_a);
                pred_b.erase(group_b);

                return jaccard(pred_a, pred_b);
            }

            static double external_successor_similarity(const Grouping& grouping, u32 group_a, u32 group_b) {
                auto succ_a = grouping.get_successor_groups_of_group(group_a);
                auto succ_b = grouping.get_successor_groups_of_group(group_b);

                succ_a.erase(group_a);
                succ_a.erase(group_b);
                succ_b.erase(group_a);
                succ_b.erase(group_b);

                return jaccard(succ_a, succ_b);
            }


            static u32 filtered_set_size(const std::unordered_set<u32>& values, u32 excluded_a, u32 excluded_b) {
                u32 size = static_cast<u32>(values.size());

                if (values.find(excluded_a) != values.end()) {
                    size--;
                }

                if (excluded_b != excluded_a && values.find(excluded_b) != values.end()) {
                    size--;
                }

                return size;
            }

            static double jaccard_excluding(const std::unordered_set<u32>& first, const std::unordered_set<u32>& second, u32 excluded_a, u32 excluded_b) {
                const u32 first_size = filtered_set_size(first, excluded_a, excluded_b);
                const u32 second_size = filtered_set_size(second, excluded_a, excluded_b);

                if (first_size == 0 && second_size == 0) {
                    return 1.0;
                }

                const auto& smaller = first.size() < second.size() ? first : second;
                const auto& larger = first.size() < second.size() ? second : first;
                u32 intersection_size = 0;

                for (u32 value : smaller) {
                    if (value == excluded_a || value == excluded_b) {
                        continue;
                    }

                    if (larger.find(value) != larger.end()) {
                        intersection_size++;
                    }
                }

                const u32 union_size = first_size + second_size - intersection_size;
                return union_size == 0 ? 1.0 : static_cast<double>(intersection_size) / static_cast<double>(union_size);
            }

            static double structural_candidate_similarity(const std::unordered_map<u32, std::unordered_set<u32>>& predecessor_sets, const std::unordered_map<u32, std::unordered_set<u32>>& successor_sets, u32 group_a, u32 group_b) {
                const auto& pred_a = predecessor_sets.at(group_a);
                const auto& pred_b = predecessor_sets.at(group_b);
                const auto& succ_a = successor_sets.at(group_a);
                const auto& succ_b = successor_sets.at(group_b);

                const bool predecessor_available = filtered_set_size(pred_a, group_a, group_b) > 0 || filtered_set_size(pred_b, group_a, group_b) > 0;
                const bool successor_available = filtered_set_size(succ_a, group_a, group_b) > 0 || filtered_set_size(succ_b, group_a, group_b) > 0;

                if (!predecessor_available && !successor_available) {
                    return 0.0;
                }

                const double predecessor_similarity = predecessor_available ? jaccard_excluding(pred_a, pred_b, group_a, group_b) : 0.0;
                const double successor_similarity = successor_available ? jaccard_excluding(succ_a, succ_b, group_a, group_b) : 0.0;

                if (predecessor_available && successor_available) {
                    return std::min(predecessor_similarity, successor_similarity);
                }

                return predecessor_available ? predecessor_similarity : successor_similarity;
            }

            static std::unordered_set<u32> get_clock_set(const Grouping& grouping, u32 group_id) {
                const auto controls = grouping.get_control_signals_of_group(group_id);
                const auto it = controls.find(PinType::clock);

                if (it == controls.end()) {
                    return {};
                }

                return it->second;
            }

            static double immediate_clock_similarity(const Grouping& grouping, u32 group_a, u32 group_b) {
                const auto clock_a = get_clock_set(grouping, group_a);
                const auto clock_b = get_clock_set(grouping, group_b);

                if (clock_a.empty() || clock_b.empty()) {
                    return 0.0;
                }

                return clock_a == clock_b ? 1.0 : 0.0;
            }

            static Net* get_buffer_collapsed_clock_root(Net* clock_net) {
                if (clock_net == nullptr) {
                    return nullptr;
                }

                Net* current = clock_net;
                std::unordered_set<u32> visited;

                while (current != nullptr) {
                    if (!visited.insert(current->get_id()).second) {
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

                    const auto fan_in_nets = driver->get_fan_in_nets();

                    if (fan_in_nets.size() != 1 || fan_in_nets.front() == nullptr) {
                        break;
                    }

                    current = fan_in_nets.front();
                }

                return current;
            }

            static std::unordered_set<u32> get_collapsed_clock_roots(const Grouping& grouping, Netlist* netlist, u32 group_id) {
                std::unordered_set<u32> roots;
                const auto clock_nets = get_clock_set(grouping, group_id);

                for (u32 net_id : clock_nets) {
                    Net* clock_net = netlist->get_net_by_id(net_id);

                    if (clock_net == nullptr) {
                        continue;
                    }

                    Net* root = get_buffer_collapsed_clock_root(clock_net);

                    if (root != nullptr) {
                        roots.insert(root->get_id());
                    }
                }

                return roots;
            }

            static double clock_root_similarity(const std::unordered_map<u32, std::unordered_set<u32>>& root_sets, u32 group_a, u32 group_b) {
                const auto a_it = root_sets.find(group_a);
                const auto b_it = root_sets.find(group_b);

                if (a_it == root_sets.end() || b_it == root_sets.end() || a_it->second.empty() || b_it->second.empty()) {
                    return 0.0;
                }

                return jaccard(a_it->second, b_it->second);
            }

            static u32 get_predecessor_count(const Grouping& grouping, u32 gate_id) {
                const auto it = grouping.netlist_abstr.gate_to_predecessors.find(gate_id);
                return it == grouping.netlist_abstr.gate_to_predecessors.end() ? 0 : static_cast<u32>(it->second.size());
            }

            static u32 get_successor_count(const Grouping& grouping, u32 gate_id) {
                const auto it = grouping.netlist_abstr.gate_to_successors.find(gate_id);
                return it == grouping.netlist_abstr.gate_to_successors.end() ? 0 : static_cast<u32>(it->second.size());
            }

            static CountProfile build_count_profile(const Grouping& grouping, u32 group_id) {
                CountProfile profile;
                const auto group_it = grouping.gates_of_group.find(group_id);

                if (group_it == grouping.gates_of_group.end() || group_it->second.empty()) {
                    return profile;
                }

                for (u32 gate_id : group_it->second) {
                    profile.mean_log_pred += std::log1p(static_cast<double>(get_predecessor_count(grouping, gate_id)));
                    profile.mean_log_succ += std::log1p(static_cast<double>(get_successor_count(grouping, gate_id)));
                }

                const double count = static_cast<double>(group_it->second.size());
                profile.mean_log_pred /= count;
                profile.mean_log_succ /= count;

                return profile;
            }

            static double count_profile_similarity(const std::unordered_map<u32, CountProfile>& profiles, u32 group_a, u32 group_b) {
                const auto a_it = profiles.find(group_a);
                const auto b_it = profiles.find(group_b);

                if (a_it == profiles.end() || b_it == profiles.end()) {
                    return 0.0;
                }

                const double pred_diff = a_it->second.mean_log_pred - b_it->second.mean_log_pred;
                const double succ_diff = a_it->second.mean_log_succ - b_it->second.mean_log_succ;
                const double distance = std::sqrt(pred_diff * pred_diff + succ_diff * succ_diff);

                return std::exp(-distance);
            }

            static std::unordered_map<u64, ContactInfo> build_layout_contacts(const Configuration& config, const Grouping& grouping, std::unordered_map<u32, u32>& coordinate_count) {
                std::vector<SpatialValue> values;

                // Build R tree points from FF coordinates map  
                for (const auto& [group_id, gate_ids] : grouping.gates_of_group) {
                    for (u32 gate_id : gate_ids) {
                        const auto coord_it = grouping.netlist_abstr.gateIdToCoord.find(gate_id);
                        // values.emplace_back(Point(static_cast<double>(coord.x), static_cast<double>(coord.y)), gate_id);
                        if (coord_it == grouping.netlist_abstr.gateIdToCoord.end()) {
                            continue;
                        }
                        values.emplace_back(Point(static_cast<double>(coord_it->second.x), static_cast<double>(coord_it->second.y)), gate_id);
                        coordinate_count[group_id]++;
                    }
                }

                // Build R tree 
                bgi::rtree<SpatialValue, bgi::quadratic<16>> tree(values.begin(), values.end());
                std::unordered_map<u64, ContactInfo> contacts;

                // Assemble a list of candidate pairs 
                for (const auto& [point, gate_id] : values) {
                    // Get parent group if it exists
                    const auto parent_it = grouping.parent_group_of_gate.find(gate_id);
                    if (parent_it == grouping.parent_group_of_gate.end()) {
                        continue;
                    }
                    const u32 source_group = parent_it->second;

                    // Get the k nearest neighbors of current FF/point
                    std::vector<SpatialValue> nearest;
                    tree.query(bgi::nearest(point, config.k_nearest + 1), std::back_inserter(nearest));

                    u32 accepted = 0;

                    // Buid candidate pairs between the groups that these neighboring FFs belong to
                    for (const auto& [neighbor_point, neighbor_gate_id] : nearest) {
                        // Redundant skip  
                        if (neighbor_gate_id == gate_id) {
                            continue;
                        }

                        // Skip neighbors that have the same parent group 
                        const auto neighbor_parent_it = grouping.parent_group_of_gate.find(neighbor_gate_id);
                        if (neighbor_parent_it == grouping.parent_group_of_gate.end()) {
                            continue;
                        }
                        const u32 neighbor_group = neighbor_parent_it->second;
                        if (neighbor_group == source_group) {
                            continue;
                        }

                        // Build candidate pair and add to contacts 
                        const u32 low_group = std::min(source_group, neighbor_group);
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

                        accepted++;
                        if (accepted >= config.k_nearest) {
                            break;
                        }
                    }
                }

                return contacts;
            }

            static std::unordered_map<u32, Point> build_group_centroids(const Grouping& grouping) {
                std::unordered_map<u32, Point> centroids;

                for (const auto& [group_id, gate_ids] : grouping.gates_of_group) {
                    double sum_x = 0.0;
                    double sum_y = 0.0;
                    u32 count = 0;

                    for (u32 gate_id : gate_ids) {
                        const auto coord_it = grouping.netlist_abstr.gateIdToCoord.find(gate_id);

                        if (coord_it == grouping.netlist_abstr.gateIdToCoord.end()) {
                            continue;
                        }

                        sum_x += static_cast<double>(coord_it->second.x);
                        sum_y += static_cast<double>(coord_it->second.y);
                        count++;
                    }

                    if (count > 0) {
                        centroids.emplace(group_id, Point(sum_x / static_cast<double>(count), sum_y / static_cast<double>(count)));
                    }
                }

                return centroids;
            }

            static void add_clock_root_centroid_candidates(const Configuration& config, const Grouping& grouping, const std::unordered_map<u32, std::unordered_set<u32>>& root_sets, std::unordered_set<u64>& candidate_pairs) {
                const auto centroids = build_group_centroids(grouping);
                std::unordered_map<u32, std::vector<u32>> groups_by_root;

                for (const auto& [group_id, roots] : root_sets) {
                    for (u32 root_id : roots) {
                        if (centroids.find(group_id) != centroids.end()) {
                            groups_by_root[root_id].push_back(group_id);
                        }
                    }
                }

                for (const auto& [root_id, groups] : groups_by_root) {
                    // Skip checks for a clock root that has only 1 or 0 groups associated with it (there's nothing to compare)
                    if (groups.size() < 2) {
                        continue;
                    }

                    std::vector<std::pair<double, u32>> distances;

                    for (u32 group_a : groups) {
                        distances.clear();
                        const Point& a = centroids.at(group_a);

                        // Loop over the other groups 
                        for (u32 group_b : groups) {
                            if (group_a == group_b) {
                                continue;
                            }

                            const Point& b = centroids.at(group_b);
                            const double dx = bg::get<0>(a) - bg::get<0>(b);
                            const double dy = bg::get<1>(a) - bg::get<1>(b);
                            distances.emplace_back(dx * dx + dy * dy, group_b);
                        }

                        const std::size_t keep = std::min<std::size_t>(config.clock_root_k_nearest, distances.size());
                        std::partial_sort(distances.begin(), distances.begin() + keep, distances.end());

                        for (std::size_t i = 0; i < keep; i++) {
                            candidate_pairs.insert(make_pair_key(group_a, distances[i].second));
                        }
                    }
                }
            }

            static void add_structural_candidates(const Configuration& config, const Grouping& grouping, const std::vector<u32>& group_ids, std::unordered_set<u64>& candidate_pairs) {
                if (config.structural_k_nearest == 0 || group_ids.size() < 2) {
                    return;
                }

                std::unordered_map<u32, std::unordered_set<u32>> predecessor_sets;
                std::unordered_map<u32, std::unordered_set<u32>> successor_sets;
                std::unordered_map<u32, std::unordered_set<u32>> clock_sets;
                std::unordered_map<u32, std::vector<u32>> groups_by_predecessor;
                std::unordered_map<u32, std::vector<u32>> groups_by_successor;

                predecessor_sets.reserve(group_ids.size());
                successor_sets.reserve(group_ids.size());
                clock_sets.reserve(group_ids.size());

                for (u32 group_id : group_ids) {
                    predecessor_sets[group_id] = grouping.get_predecessor_groups_of_group(group_id);
                    successor_sets[group_id] = grouping.get_successor_groups_of_group(group_id);
                    clock_sets[group_id] = get_clock_set(grouping, group_id);

                    for (u32 predecessor_group : predecessor_sets.at(group_id)) {
                        groups_by_predecessor[predecessor_group].push_back(group_id);
                    }

                    for (u32 successor_group : successor_sets.at(group_id)) {
                        groups_by_successor[successor_group].push_back(group_id);
                    }
                }

                std::unordered_map<u32, std::unordered_set<u32>> top_neighbors;
                top_neighbors.reserve(group_ids.size());

                for (u32 group_a : group_ids) {
                    const auto& clock_a = clock_sets.at(group_a);

                    if (clock_a.empty()) {
                        continue;
                    }

                    std::unordered_set<u32> candidate_pool;

                    for (u32 predecessor_group : predecessor_sets.at(group_a)) {
                        const auto pool_it = groups_by_predecessor.find(predecessor_group);

                        if (pool_it != groups_by_predecessor.end()) {
                            candidate_pool.insert(pool_it->second.begin(), pool_it->second.end());
                        }
                    }

                    for (u32 successor_group : successor_sets.at(group_a)) {
                        const auto pool_it = groups_by_successor.find(successor_group);

                        if (pool_it != groups_by_successor.end()) {
                            candidate_pool.insert(pool_it->second.begin(), pool_it->second.end());
                        }
                    }

                    candidate_pool.erase(group_a);
                    std::vector<std::pair<double, u32>> similarities;
                    similarities.reserve(candidate_pool.size());

                    for (u32 group_b : candidate_pool) {
                        const auto clock_b_it = clock_sets.find(group_b);

                        if (clock_b_it == clock_sets.end() || clock_b_it->second != clock_a) {
                            continue;
                        }

                        const double similarity = structural_candidate_similarity(predecessor_sets, successor_sets, group_a, group_b);

                        if (similarity > 0.0) {
                            similarities.emplace_back(similarity, group_b);
                        }
                    }

                    const std::size_t keep = std::min<std::size_t>(config.structural_k_nearest, similarities.size());

                    if (keep == 0) {
                        continue;
                    }

                    std::partial_sort(similarities.begin(), similarities.begin() + keep, similarities.end(), [](const auto& first, const auto& second) {
                        if (first.first != second.first) {
                            return first.first > second.first;
                        }

                        return first.second < second.second;
                    });

                    auto& neighbors = top_neighbors[group_a];

                    for (std::size_t i = 0; i < keep; i++) {
                        neighbors.insert(similarities[i].second);
                    }
                }

                // Only add reciprocal structural neighbors. This keeps candidate recall high while
                // reducing one-sided matches in highly repetitive dataflow graphs.
                for (const auto& [group_a, neighbors] : top_neighbors) {
                    for (u32 group_b : neighbors) {
                        const auto reverse_it = top_neighbors.find(group_b);

                        if (reverse_it == top_neighbors.end() || reverse_it->second.find(group_a) == reverse_it->second.end()) {
                            continue;
                        }

                        candidate_pairs.insert(make_pair_key(group_a, group_b));
                    }
                }
            }

            static double compute_layout_coverage(u32 group_a, u32 group_b, const std::unordered_map<u64, ContactInfo>& contacts, const std::unordered_map<u32, u32>& coordinate_count) {
                const auto contact_it = contacts.find(make_pair_key(group_a, group_b));

                if (contact_it == contacts.end()) {
                    return 0.0;
                }

                const auto count_a_it = coordinate_count.find(group_a);
                const auto count_b_it = coordinate_count.find(group_b);

                if (count_a_it == coordinate_count.end() || count_b_it == coordinate_count.end() || count_a_it->second == 0 || count_b_it->second == 0) {
                    return 0.0;
                }

                const u32 low_group = std::min(group_a, group_b);
                const bool a_is_low = group_a == low_group;

                const double coverage_a = static_cast<double>(a_is_low ? contact_it->second.touched_low_group.size() : contact_it->second.touched_high_group.size()) / static_cast<double>(count_a_it->second);
                const double coverage_b = static_cast<double>(a_is_low ? contact_it->second.touched_high_group.size() : contact_it->second.touched_low_group.size()) / static_cast<double>(count_b_it->second);

                return std::min(coverage_a, coverage_b);
            }

            static double merge_score(const Configuration& config, const Grouping& grouping, u32 group_a, u32 group_b, double layout_coverage, const std::unordered_map<u32, std::unordered_set<u32>>& root_sets, const std::unordered_map<u32, CountProfile>& profiles) {
                const double pred = external_predecessor_similarity(grouping, group_a, group_b);
                const double succ = external_successor_similarity(grouping, group_a, group_b);
                const double immediate_clock = immediate_clock_similarity(grouping, group_a, group_b);
                const double root_clock = clock_root_similarity(root_sets, group_a, group_b);
                const double count_profile = count_profile_similarity(profiles, group_a, group_b);

                return config.weight_predecessor * pred + config.weight_successor * succ + config.weight_layout * layout_coverage + config.weight_immediate_clock * immediate_clock + config.weight_clock_root * root_clock + config.weight_count_profile * count_profile;
            }

            static std::shared_ptr<Grouping> rebuild_grouping(const Grouping& input, Netlist* netlist, const std::vector<u32>& group_ids, UnionFind& components) {
                std::unordered_map<u32, std::vector<u32>> component_groups;

                for (u32 index = 0; index < group_ids.size(); index++) {
                    component_groups[components.find(index)].push_back(group_ids[index]);
                }

                std::vector<std::vector<Gate*>> output_groups;
                output_groups.reserve(component_groups.size());

                for (const auto& [root, groups] : component_groups) {
                    std::vector<Gate*> gates;

                    for (u32 group_id : groups) {
                        const auto group_it = input.gates_of_group.find(group_id);

                        if (group_it == input.gates_of_group.end()) {
                            continue;
                        }

                        for (u32 gate_id : group_it->second) {
                            Gate* gate = netlist->get_gate_by_id(gate_id);

                            if (gate != nullptr) {
                                gates.push_back(gate);
                            }
                        }
                    }

                    if (!gates.empty()) {
                        output_groups.push_back(std::move(gates));
                    }
                }

                return std::make_shared<Grouping>(input.netlist_abstr, output_groups);
            }

            std::shared_ptr<Grouping> run(const Configuration& config, const std::shared_ptr<Grouping>& input, Netlist* netlist) {
                if (input == nullptr || netlist == nullptr) {
                    return input;
                }

                std::vector<u32> group_ids;
                std::unordered_map<u32, u32> group_to_index;
                std::unordered_map<u32, CountProfile> profiles;
                std::unordered_map<u32, std::unordered_set<u32>> root_sets;

                group_ids.reserve(input->gates_of_group.size());

                for (const auto& [group_id, gates] : input->gates_of_group) {
                    group_to_index[group_id] = static_cast<u32>(group_ids.size());
                    group_ids.push_back(group_id);
                    profiles[group_id] = build_count_profile(*input, group_id);
                    root_sets[group_id] = get_collapsed_clock_roots(*input, netlist, group_id);
                }

                std::unordered_map<u32, u32> coordinate_count;
                const auto contacts = build_layout_contacts(config, *input, coordinate_count);

                std::unordered_set<u64> candidate_pairs;

                for (const auto& [pair_key, contact] : contacts) {
                    candidate_pairs.insert(pair_key);
                }

                add_clock_root_centroid_candidates(config, *input, root_sets, candidate_pairs);

                const std::size_t candidates_before_structural = candidate_pairs.size();
                add_structural_candidates(config, *input, group_ids, candidate_pairs);
                const std::size_t structural_candidates_added = candidate_pairs.size() - candidates_before_structural;

                UnionFind components(static_cast<u32>(group_ids.size()));
                u32 accepted_edges = 0;

                for (u64 pair_key : candidate_pairs) {
                    const auto [group_a, group_b] = decode_pair_key(pair_key);

                    if (group_to_index.find(group_a) == group_to_index.end() || group_to_index.find(group_b) == group_to_index.end()) {
                        continue;
                    }

                    const double layout_coverage = compute_layout_coverage(group_a, group_b, contacts, coordinate_count);
                    const double score = merge_score(config, *input, group_a, group_b, layout_coverage, root_sets, profiles);

                    if (score < config.min_merge_score) {
                        continue;
                    }

                    components.unite(group_to_index.at(group_a), group_to_index.at(group_b));
                    accepted_edges++;

                    // log_info("dataflow", "general postprocess merge candidate {} + {}: score={:.3f}, pred={:.3f}, succ={:.3f}, layout={:.3f}, immediate_clk={:.3f}, root_clk={:.3f}, count={:.3f}", group_a, group_b, score, external_predecessor_similarity(*input, group_a, group_b), external_successor_similarity(*input, group_a, group_b), layout_coverage, immediate_clock_similarity(*input, group_a, group_b), clock_root_similarity(root_sets, group_a, group_b), count_profile_similarity(profiles, group_a, group_b));
                }

                log_info("dataflow", "general postprocessing evaluated {} candidate pairs ({} added by structural candidate search) and accepted {} merge edges", candidate_pairs.size(), structural_candidates_added, accepted_edges);

                return rebuild_grouping(*input, netlist, group_ids, components);
            }
        }
    }
}