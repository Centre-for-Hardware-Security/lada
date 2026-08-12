#include "dataflow_analysis/layout/PostProcessSplit.h"

#include "hal_core/netlist/gate.h"
#include "hal_core/utilities/log.h"

#include <boost/geometry.hpp>
#include <boost/geometry/index/rtree.hpp>

#include <algorithm>
#include <cmath>
#include <limits>
#include <numeric>
#include <optional>
#include <set>
#include <unordered_map>
#include <unordered_set>
#include <utility>
#include <vector>

namespace hal
{
    namespace dataflow
    {
        namespace PostProcessSplit
        {
            namespace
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

                struct PairEvidence {
                    u32 gate_a = 0;
                    u32 gate_b = 0;
                    double total = 0.0;
                    double predecessor = 0.0;
                    double successor = 0.0;
                    bool predecessor_available = false;
                    bool successor_available = false;
                };

                struct SplitProposal {
                    u32 group_id = 0;
                    std::vector<std::vector<u32>> children;
                    std::vector<double> child_fractions;
                    double within_score = 0.0;
                    double cross_score = 0.0;
                    double quality_gain = 0.0;
                    bool repeated_pattern = false;
                    bool valid = false;
                };

                static double point_distance(const Point& a, const Point& b) {
                    const double dx = bg::get<0>(a) - bg::get<0>(b);
                    const double dy = bg::get<1>(a) - bg::get<1>(b);
                    return std::sqrt(dx * dx + dy * dy);
                }

                static Point point_of_gate(const Grouping& grouping, u32 gate_id) {
                    const auto& coord = grouping.netlist_abstr.gateIdToCoord.at(gate_id);
                    return Point(static_cast<double>(coord.x), static_cast<double>(coord.y));
                }

                static double median(std::vector<double> values) {
                    if (values.empty()) {
                        return 1.0;
                    }
                    const size_t middle = values.size() / 2;
                    std::nth_element(values.begin(), values.begin() + middle, values.end());
                    double result = values[middle];
                    if (values.size() % 2 == 0) {
                        std::nth_element(values.begin(), values.begin() + middle - 1, values.end());
                        result = 0.5 * (result + values[middle - 1]);
                    }
                    return std::max(result, 1.0);
                }

                static double jaccard(const std::unordered_set<u32>& a, const std::unordered_set<u32>& b) {
                    if (a.empty() && b.empty()) {
                        return 1.0;
                    }
                    const auto& small = a.size() <= b.size() ? a : b;
                    const auto& large = a.size() <= b.size() ? b : a;
                    u32 intersection = 0;
                    for (u32 value : small) {
                        if (large.find(value) != large.end()) {
                            intersection++;
                        }
                    }
                    const u32 union_size = static_cast<u32>(a.size() + b.size() - intersection);
                    return union_size == 0 ? 1.0 : static_cast<double>(intersection) / static_cast<double>(union_size);
                }

                static std::vector<u32> deterministic_sample(const std::unordered_set<u32>& ids, u32 max_samples) {
                    std::vector<u32> values(ids.begin(), ids.end());
                    std::sort(values.begin(), values.end());
                    if (values.size() <= max_samples) {
                        return values;
                    }
                    std::vector<u32> sampled;
                    sampled.reserve(max_samples);
                    for (u32 i = 0; i < max_samples; i++) {
                        const size_t index = static_cast<size_t>((static_cast<double>(i) / static_cast<double>(max_samples - 1)) * static_cast<double>(values.size() - 1));
                        sampled.push_back(values[index]);
                    }
                    return sampled;
                }

                static std::unordered_set<u32> parent_groups_of_neighbors(const Grouping& grouping, const std::unordered_set<u32>& neighbors) {
                    std::unordered_set<u32> result;
                    for (u32 gate_id : neighbors) {
                        auto it = grouping.parent_group_of_gate.find(gate_id);
                        if (it != grouping.parent_group_of_gate.end()) {
                            result.insert(it->second);
                        }
                    }
                    return result;
                }

                static double endpoint_layout_similarity(const Configuration& config, const Grouping& grouping, const std::unordered_set<u32>& a, const std::unordered_set<u32>& b, double local_scale) {
                    if (a.empty() && b.empty()) {
                        return 1.0;
                    }
                    if (a.empty() || b.empty()) {
                        return 0.0;
                    }

                    const auto sample_a = deterministic_sample(a, config.max_endpoint_samples);
                    const auto sample_b = deterministic_sample(b, config.max_endpoint_samples);
                    std::vector<double> nearest_distances;
                    nearest_distances.reserve(sample_a.size() + sample_b.size());

                    for (u32 gate_a : sample_a) {
                        auto coord_a_it = grouping.netlist_abstr.gateIdToCoord.find(gate_a);
                        if (coord_a_it == grouping.netlist_abstr.gateIdToCoord.end()) {
                            continue;
                        }
                        const Point point_a(static_cast<double>(coord_a_it->second.x), static_cast<double>(coord_a_it->second.y));
                        double best = std::numeric_limits<double>::max();
                        for (u32 gate_b : sample_b) {
                            auto coord_b_it = grouping.netlist_abstr.gateIdToCoord.find(gate_b);
                            if (coord_b_it == grouping.netlist_abstr.gateIdToCoord.end()) {
                                continue;
                            }
                            const Point point_b(static_cast<double>(coord_b_it->second.x), static_cast<double>(coord_b_it->second.y));
                            best = std::min(best, point_distance(point_a, point_b));
                        }
                        if (best != std::numeric_limits<double>::max()) {
                            nearest_distances.push_back(best);
                        }
                    }

                    for (u32 gate_b : sample_b) {
                        auto coord_b_it = grouping.netlist_abstr.gateIdToCoord.find(gate_b);
                        if (coord_b_it == grouping.netlist_abstr.gateIdToCoord.end()) {
                            continue;
                        }
                        const Point point_b(static_cast<double>(coord_b_it->second.x), static_cast<double>(coord_b_it->second.y));
                        double best = std::numeric_limits<double>::max();
                        for (u32 gate_a : sample_a) {
                            auto coord_a_it = grouping.netlist_abstr.gateIdToCoord.find(gate_a);
                            if (coord_a_it == grouping.netlist_abstr.gateIdToCoord.end()) {
                                continue;
                            }
                            const Point point_a(static_cast<double>(coord_a_it->second.x), static_cast<double>(coord_a_it->second.y));
                            best = std::min(best, point_distance(point_b, point_a));
                        }
                        if (best != std::numeric_limits<double>::max()) {
                            nearest_distances.push_back(best);
                        }
                    }

                    if (nearest_distances.empty()) {
                        return 0.0;
                    }

                    const double normalized_distance = median(nearest_distances) / std::max(local_scale, 1.0);
                    return 1.0 / (1.0 + normalized_distance);
                }

                static double direction_similarity(const Configuration& config, const Grouping& grouping, const std::unordered_set<u32>& a, const std::unordered_set<u32>& b, double local_scale) {
                    const auto parent_a = parent_groups_of_neighbors(grouping, a);
                    const auto parent_b = parent_groups_of_neighbors(grouping, b);
                    const double coarse_similarity = jaccard(parent_a, parent_b);
                    const double endpoint_similarity = endpoint_layout_similarity(config, grouping, a, b, local_scale);
                    return config.coarse_direction_weight * coarse_similarity + config.endpoint_layout_weight * endpoint_similarity;
                }

                static PairEvidence pair_evidence(const Configuration& config, const Grouping& grouping, u32 gate_a, u32 gate_b, double local_scale) {
                    PairEvidence result;
                    result.gate_a = gate_a;
                    result.gate_b = gate_b;

                    const Point point_a = point_of_gate(grouping, gate_a);
                    const Point point_b = point_of_gate(grouping, gate_b);
                    const double layout_similarity = 1.0 / (1.0 + point_distance(point_a, point_b) / std::max(local_scale, 1.0));

                    const auto& pred_a = grouping.netlist_abstr.gate_to_predecessors.at(gate_a);
                    const auto& pred_b = grouping.netlist_abstr.gate_to_predecessors.at(gate_b);
                    const auto& succ_a = grouping.netlist_abstr.gate_to_successors.at(gate_a);
                    const auto& succ_b = grouping.netlist_abstr.gate_to_successors.at(gate_b);

                    result.predecessor_available = !pred_a.empty() || !pred_b.empty();
                    result.successor_available = !succ_a.empty() || !succ_b.empty();
                    if (result.predecessor_available) {
                        result.predecessor = direction_similarity(config, grouping, pred_a, pred_b, local_scale);
                    }
                    if (result.successor_available) {
                        result.successor = direction_similarity(config, grouping, succ_a, succ_b, local_scale);
                    }

                    double weighted_sum = config.layout_weight * layout_similarity;
                    double total_weight = config.layout_weight;
                    if (result.predecessor_available) {
                        weighted_sum += config.predecessor_weight * result.predecessor;
                        total_weight += config.predecessor_weight;
                    }
                    if (result.successor_available) {
                        weighted_sum += config.successor_weight * result.successor;
                        total_weight += config.successor_weight;
                    }
                    result.total = weighted_sum / total_weight;
                    return result;
                }

                static bool strong_pair(const Configuration& config, const PairEvidence& evidence) {
                    if (evidence.total < config.min_pair_score) {
                        return false;
                    }
                    if (!evidence.predecessor_available && !evidence.successor_available) {
                        return false;
                    }
                    const double strong_direction = std::max(evidence.predecessor_available ? evidence.predecessor : 0.0, evidence.successor_available ? evidence.successor : 0.0);
                    if (strong_direction < config.min_strong_direction_score) {
                        return false;
                    }
                    if (evidence.predecessor_available && evidence.successor_available && std::min(evidence.predecessor, evidence.successor) < config.min_weak_direction_score) {
                        return false;
                    }
                    return true;
                }

                static std::vector<std::vector<u32>> build_mutual_knn(const Configuration& config, const Grouping& grouping, const std::vector<u32>& gates, double& local_scale) {
                    std::vector<SpatialValue> values;
                    values.reserve(gates.size());
                    for (u32 gate_id : gates) {
                        auto coord_it = grouping.netlist_abstr.gateIdToCoord.find(gate_id);
                        if (coord_it == grouping.netlist_abstr.gateIdToCoord.end()) {
                            continue;
                        }
                        values.emplace_back(Point(static_cast<double>(coord_it->second.x), static_cast<double>(coord_it->second.y)), gate_id);
                    }

                    bgi::rtree<SpatialValue, bgi::quadratic<16>> tree(values.begin(), values.end());
                    std::unordered_map<u32, std::unordered_set<u32>> neighbor_sets;
                    std::vector<double> nearest_distances;

                    for (const auto& value : values) {
                        std::vector<SpatialValue> nearest;
                        tree.query(bgi::nearest(value.first, std::min<size_t>(values.size(), static_cast<size_t>(config.k_nearest + 1))), std::back_inserter(nearest));
                        u32 accepted = 0;
                        for (const auto& neighbor : nearest) {
                            if (neighbor.second == value.second) {
                                continue;
                            }
                            neighbor_sets[value.second].insert(neighbor.second);
                            if (accepted == 0) {
                                nearest_distances.push_back(point_distance(value.first, neighbor.first));
                            }
                            accepted++;
                            if (accepted >= config.k_nearest) {
                                break;
                            }
                        }
                    }

                    local_scale = median(nearest_distances);
                    std::vector<std::vector<u32>> result;
                    result.reserve(values.size());
                    for (const auto& [gate_id, neighbors] : neighbor_sets) {
                        std::vector<u32> mutual;
                        for (u32 neighbor_id : neighbors) {
                            auto reverse_it = neighbor_sets.find(neighbor_id);
                            if (reverse_it != neighbor_sets.end() && reverse_it->second.find(gate_id) != reverse_it->second.end()) {
                                mutual.push_back(neighbor_id);
                            }
                        }
                        result.push_back(std::move(mutual));
                    }
                    return result;
                }

                static SplitProposal build_proposal(const Configuration& config, const Grouping& grouping, u32 group_id) {
                    SplitProposal proposal;
                    proposal.group_id = group_id;

                    const auto& gate_set = grouping.gates_of_group.at(group_id);
                    if (gate_set.size() < config.min_group_size) {
                        return proposal;
                    }

                    std::vector<u32> gates(gate_set.begin(), gate_set.end());
                    std::sort(gates.begin(), gates.end());
                    std::vector<SpatialValue> values;
                    values.reserve(gates.size());
                    for (u32 gate_id : gates) {
                        auto coord_it = grouping.netlist_abstr.gateIdToCoord.find(gate_id);
                        if (coord_it == grouping.netlist_abstr.gateIdToCoord.end()) {
                            return proposal;
                        }
                        values.emplace_back(Point(static_cast<double>(coord_it->second.x), static_cast<double>(coord_it->second.y)), gate_id);
                    }

                    bgi::rtree<SpatialValue, bgi::quadratic<16>> tree(values.begin(), values.end());
                    std::unordered_map<u32, std::unordered_set<u32>> neighbor_sets;
                    std::vector<double> nearest_distances;

                    for (const auto& value : values) {
                        std::vector<SpatialValue> nearest;
                        tree.query(bgi::nearest(value.first, std::min<size_t>(values.size(), static_cast<size_t>(config.k_nearest + 1))), std::back_inserter(nearest));
                        u32 accepted = 0;
                        for (const auto& neighbor : nearest) {
                            if (neighbor.second == value.second) {
                                continue;
                            }
                            neighbor_sets[value.second].insert(neighbor.second);
                            if (accepted == 0) {
                                nearest_distances.push_back(point_distance(value.first, neighbor.first));
                            }
                            accepted++;
                            if (accepted >= config.k_nearest) {
                                break;
                            }
                        }
                    }

                    const double local_scale = median(nearest_distances);
                    std::unordered_map<u32, u32> gate_to_index;
                    for (u32 i = 0; i < gates.size(); i++) {
                        gate_to_index[gates[i]] = i;
                    }

                    UnionFind uf(static_cast<u32>(gates.size()));
                    std::vector<PairEvidence> pair_evidence_list;
                    std::set<std::pair<u32, u32>> seen_pairs;

                    for (u32 gate_a : gates) {
                        for (u32 gate_b : neighbor_sets[gate_a]) {
                            if (neighbor_sets[gate_b].find(gate_a) == neighbor_sets[gate_b].end()) {
                                continue;
                            }
                            const auto ordered_pair = std::minmax(gate_a, gate_b);
                            if (!seen_pairs.insert(ordered_pair).second) {
                                continue;
                            }
                            const auto evidence = pair_evidence(config, grouping, ordered_pair.first, ordered_pair.second, local_scale);
                            pair_evidence_list.push_back(evidence);
                            if (strong_pair(config, evidence)) {
                                uf.unite(gate_to_index.at(ordered_pair.first), gate_to_index.at(ordered_pair.second));
                            }
                        }
                    }

                    std::unordered_map<u32, std::vector<u32>> raw_components;
                    for (u32 i = 0; i < gates.size(); i++) {
                        raw_components[uf.find(i)].push_back(gates[i]);
                    }

                    std::vector<std::vector<u32>> large_components;
                    std::vector<u32> tiny_gates;
                    for (auto& [root, component] : raw_components) {
                        if (component.size() >= config.min_child_size) {
                            large_components.push_back(std::move(component));
                        } else {
                            tiny_gates.insert(tiny_gates.end(), component.begin(), component.end());
                        }
                    }

                    if (large_components.size() < 2 || large_components.size() > config.max_children) {
                        return proposal;
                    }

                    std::unordered_map<u32, u32> component_of_gate;
                    for (u32 component_id = 0; component_id < large_components.size(); component_id++) {
                        for (u32 gate_id : large_components[component_id]) {
                            component_of_gate[gate_id] = component_id;
                        }
                    }

                    for (u32 tiny_gate : tiny_gates) {
                        double best_score = -1.0;
                        u32 best_component = std::numeric_limits<u32>::max();
                        for (u32 neighbor_gate : neighbor_sets[tiny_gate]) {
                            auto component_it = component_of_gate.find(neighbor_gate);
                            if (component_it == component_of_gate.end()) {
                                continue;
                            }
                            const auto evidence = pair_evidence(config, grouping, tiny_gate, neighbor_gate, local_scale);
                            if (evidence.total > best_score) {
                                best_score = evidence.total;
                                best_component = component_it->second;
                            }
                        }
                        if (best_component == std::numeric_limits<u32>::max() || best_score < config.min_weak_direction_score) {
                            return proposal;
                        }
                        large_components[best_component].push_back(tiny_gate);
                        component_of_gate[tiny_gate] = best_component;
                    }

                    size_t largest_child = 0;
                    for (const auto& child : large_components) {
                        largest_child = std::max(largest_child, child.size());
                    }
                    if (static_cast<double>(largest_child) / static_cast<double>(gates.size()) > config.max_largest_child_fraction) {
                        return proposal;
                    }

                    double within_sum = 0.0;
                    double cross_sum = 0.0;
                    u32 within_count = 0;
                    u32 cross_count = 0;
                    for (const auto& evidence : pair_evidence_list) {
                        const u32 component_a = component_of_gate.at(evidence.gate_a);
                        const u32 component_b = component_of_gate.at(evidence.gate_b);
                        if (component_a == component_b) {
                            within_sum += evidence.total;
                            within_count++;
                        } else {
                            cross_sum += evidence.total;
                            cross_count++;
                        }
                    }

                    proposal.within_score = within_count == 0 ? 0.0 : within_sum / static_cast<double>(within_count);
                    proposal.cross_score = cross_count == 0 ? 0.0 : cross_sum / static_cast<double>(cross_count);
                    proposal.quality_gain = proposal.within_score - proposal.cross_score;
                    proposal.children = std::move(large_components);
                    proposal.child_fractions.reserve(proposal.children.size());
                    for (const auto& child : proposal.children) {
                        proposal.child_fractions.push_back(static_cast<double>(child.size()) / static_cast<double>(gates.size()));
                    }
                    std::sort(proposal.child_fractions.begin(), proposal.child_fractions.end(), std::greater<double>());
                    proposal.valid = true;
                    return proposal;
                }

                static double pattern_distance(const SplitProposal& a, const SplitProposal& b) {
                    if (!a.valid || !b.valid || a.child_fractions.size() != b.child_fractions.size()) {
                        return std::numeric_limits<double>::max();
                    }
                    double distance = 0.0;
                    for (u32 i = 0; i < a.child_fractions.size(); i++) {
                        distance += std::abs(a.child_fractions[i] - b.child_fractions[i]);
                    }
                    return distance;
                }

                static std::shared_ptr<Grouping> split_once(const Configuration& config, const std::shared_ptr<Grouping>& input, Netlist* netlist, u32& accepted_split_count) {
                    std::unordered_map<u32, SplitProposal> proposals;
                    for (const auto& [group_id, gates] : input->gates_of_group) {
                        auto proposal = build_proposal(config, *input, group_id);
                        if (proposal.valid) {
                            proposals.emplace(group_id, std::move(proposal));
                        }
                    }

                    for (auto& [group_id, proposal] : proposals) {
                        const auto predecessors = input->get_predecessor_groups_of_group(group_id);
                        const auto successors = input->get_successor_groups_of_group(group_id);
                        for (u32 neighbor_group : predecessors) {
                            auto it = proposals.find(neighbor_group);
                            if (it != proposals.end() && pattern_distance(proposal, it->second) <= config.max_pattern_distance) {
                                proposal.repeated_pattern = true;
                                break;
                            }
                        }
                        if (!proposal.repeated_pattern) {
                            for (u32 neighbor_group : successors) {
                                auto it = proposals.find(neighbor_group);
                                if (it != proposals.end() && pattern_distance(proposal, it->second) <= config.max_pattern_distance) {
                                    proposal.repeated_pattern = true;
                                    break;
                                }
                            }
                        }
                    }

                    std::vector<std::vector<Gate*>> output_groups;
                    output_groups.reserve(input->gates_of_group.size());
                    accepted_split_count = 0;

                    for (const auto& [group_id, gates] : input->gates_of_group) {
                        auto proposal_it = proposals.find(group_id);
                        const bool has_proposal = proposal_it != proposals.end();
                        const double required_gain = has_proposal && proposal_it->second.repeated_pattern ? config.min_quality_gain_with_repeated_pattern : config.min_quality_gain;
                        const bool accept = has_proposal && proposal_it->second.quality_gain >= required_gain;

                        if (!accept) {
                            std::vector<Gate*> group_gates;
                            group_gates.reserve(gates.size());
                            for (u32 gate_id : gates) {
                                Gate* gate = netlist->get_gate_by_id(gate_id);
                                if (gate != nullptr) {
                                    group_gates.push_back(gate);
                                }
                            }
                            if (!group_gates.empty()) {
                                output_groups.push_back(std::move(group_gates));
                            }
                            continue;
                        }

                        for (const auto& child : proposal_it->second.children) {
                            std::vector<Gate*> child_gates;
                            child_gates.reserve(child.size());
                            for (u32 gate_id : child) {
                                Gate* gate = netlist->get_gate_by_id(gate_id);
                                if (gate != nullptr) {
                                    child_gates.push_back(gate);
                                }
                            }
                            if (!child_gates.empty()) {
                                output_groups.push_back(std::move(child_gates));
                            }
                        }

                        accepted_split_count++;
                        // log_info("dataflow", "postprocessing split group {} of size {} into {} groups; within={:.3f}, cross={:.3f}, gain={:.3f}, repeated={}", group_id, gates.size(), proposal_it->second.children.size(), proposal_it->second.within_score, proposal_it->second.cross_score, proposal_it->second.quality_gain, proposal_it->second.repeated_pattern);
                    }

                    return std::make_shared<Grouping>(input->netlist_abstr, output_groups);
                }
            }

            std::shared_ptr<Grouping> run(const Configuration& config, const std::shared_ptr<Grouping>& input, Netlist* netlist) {
                if (input == nullptr || netlist == nullptr || input->netlist_abstr.gateIdToCoord.empty()) {
                    return input;
                }

                std::shared_ptr<Grouping> current = input;
                for (u32 round = 0; round < config.max_rounds; round++) {
                    u32 accepted_split_count = 0;
                    auto next = split_once(config, current, netlist, accepted_split_count);
                    // log_info("dataflow", "layout/structural split postprocessing round {} accepted {} group splits", round, accepted_split_count);
                    if (accepted_split_count == 0) {
                        break;
                    }
                    current = next;
                }
                return current;
            }
        }
    }
}