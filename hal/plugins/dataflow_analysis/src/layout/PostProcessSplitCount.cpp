#include "dataflow_analysis/layout/PostProcessSplitCount.h"

#include "hal_core/utilities/log.h"

#include <boost/geometry.hpp>
#include <boost/geometry/index/rtree.hpp>

#include <algorithm>
#include <cmath>
#include <limits>
#include <map>
#include <numeric>
#include <unordered_map>
#include <utility>
#include <vector>

namespace hal
{
    namespace dataflow
    {
        namespace PostProcessSplitCount
        {
            namespace bg = boost::geometry;
            namespace bgi = boost::geometry::index;

            using Point = bg::model::point<double, 2, bg::cs::cartesian>;
            using SpatialValue = std::pair<Point, u32>;
            using CountSignature = std::pair<u32, u32>;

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

            struct ChildCluster {
                std::vector<u32> gate_ids;
                double mean_log_pred = 0.0;
                double mean_log_succ = 0.0;
            };

            static u32 get_predecessor_count(const Grouping& grouping, u32 gate_id) {
                const auto it = grouping.netlist_abstr.gate_to_predecessors.find(gate_id);
                if (it == grouping.netlist_abstr.gate_to_predecessors.end()) {
                    return 0;
                }
                return static_cast<u32>(it->second.size());
            }

            static u32 get_successor_count(const Grouping& grouping, u32 gate_id) {
                const auto it = grouping.netlist_abstr.gate_to_successors.find(gate_id);
                if (it == grouping.netlist_abstr.gate_to_successors.end()) {
                    return 0;
                }
                return static_cast<u32>(it->second.size());
            }

            static double count_distance(u32 pred_a, u32 succ_a, u32 pred_b, u32 succ_b) {
                const double pred_diff = std::log1p(static_cast<double>(pred_a)) - std::log1p(static_cast<double>(pred_b));
                const double succ_diff = std::log1p(static_cast<double>(succ_a)) - std::log1p(static_cast<double>(succ_b));
                return std::sqrt(pred_diff * pred_diff + succ_diff * succ_diff);
            }

            static double point_distance(double x1, double y1, double x2, double y2) {
                const double dx = x1 - x2;
                const double dy = y1 - y2;
                return std::sqrt(dx * dx + dy * dy);
            }

            static double median(std::vector<double> values) {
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

            static double compute_median_nearest_ff_spacing(const Grouping& grouping) {
                std::vector<SpatialValue> values;
                values.reserve(grouping.parent_group_of_gate.size());

                for (const auto& [gate_id, group_id] : grouping.parent_group_of_gate) {
                    const auto coord_it = grouping.netlist_abstr.gateIdToCoord.find(gate_id);
                    if (coord_it == grouping.netlist_abstr.gateIdToCoord.end()) {
                        continue;
                    }
                    const auto& coord = coord_it->second;
                    values.emplace_back(Point(static_cast<double>(coord.x), static_cast<double>(coord.y)), gate_id);
                }

                if (values.size() < 2) {
                    return 1.0;
                }

                bgi::rtree<SpatialValue, bgi::quadratic<16>> tree(values.begin(), values.end());
                std::vector<double> nearest_distances;
                nearest_distances.reserve(values.size());

                for (const auto& [point, gate_id] : values) {
                    std::vector<SpatialValue> nearest;
                    tree.query(bgi::nearest(point, 3), std::back_inserter(nearest));

                    double best = std::numeric_limits<double>::infinity();
                    for (const auto& [neighbor_point, neighbor_gate_id] : nearest) {
                        if (neighbor_gate_id == gate_id) {
                            continue;
                        }
                        const double dx = bg::get<0>(point) - bg::get<0>(neighbor_point);
                        const double dy = bg::get<1>(point) - bg::get<1>(neighbor_point);
                        const double distance = std::sqrt(dx * dx + dy * dy);
                        if (distance > 0.0 && distance < best) {
                            best = distance;
                        }
                    }

                    if (std::isfinite(best)) {
                        nearest_distances.push_back(best);
                    }
                }

                const double result = median(std::move(nearest_distances));
                return result > 0.0 ? result : 1.0;
            }

            static bool group_has_any_ff_successor(const Grouping& grouping, const std::unordered_set<u32>& gate_ids) {
                for (u32 gate_id : gate_ids) {
                    const auto it = grouping.netlist_abstr.gate_to_successors.find(gate_id);
                    if (it != grouping.netlist_abstr.gate_to_successors.end() && !it->second.empty()) {
                        return true;
                    }
                }
                return false;
            }

            static std::pair<double, double> get_child_centroid(const Grouping& grouping, const std::vector<u32>& gate_ids) {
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

                if (count == 0) {
                    return {0.0, 0.0};
                }
                return {sum_x / static_cast<double>(count), sum_y / static_cast<double>(count)};
            }

            static double get_normalized_child_centroid_spacing(const Grouping& grouping, const std::vector<ChildCluster>& children, double median_ff_spacing) {
                if (children.size() < 2 || median_ff_spacing <= 0.0) {
                    return 0.0;
                }

                std::vector<std::pair<double, double>> centroids;
                centroids.reserve(children.size());
                for (const auto& child : children) {
                    centroids.push_back(get_child_centroid(grouping, child.gate_ids));
                }

                std::vector<double> distances;
                for (std::size_t i = 0; i < centroids.size(); i++) {
                    for (std::size_t j = i + 1; j < centroids.size(); j++) {
                        distances.push_back(point_distance(centroids[i].first, centroids[i].second, centroids[j].first, centroids[j].second));
                    }
                }

                return median(std::move(distances)) / median_ff_spacing;
            }

            static void update_child_means(const Grouping& grouping, ChildCluster& child) {
                if (child.gate_ids.empty()) {
                    child.mean_log_pred = 0.0;
                    child.mean_log_succ = 0.0;
                    return;
                }

                double sum_pred = 0.0;
                double sum_succ = 0.0;
                for (u32 gate_id : child.gate_ids) {
                    sum_pred += std::log1p(static_cast<double>(get_predecessor_count(grouping, gate_id)));
                    sum_succ += std::log1p(static_cast<double>(get_successor_count(grouping, gate_id)));
                }
                child.mean_log_pred = sum_pred / static_cast<double>(child.gate_ids.size());
                child.mean_log_succ = sum_succ / static_cast<double>(child.gate_ids.size());
            }

            static double distance_to_child(const Grouping& grouping, u32 gate_id, const ChildCluster& child) {
                const double pred = std::log1p(static_cast<double>(get_predecessor_count(grouping, gate_id)));
                const double succ = std::log1p(static_cast<double>(get_successor_count(grouping, gate_id)));
                const double pred_diff = pred - child.mean_log_pred;
                const double succ_diff = succ - child.mean_log_succ;
                return std::sqrt(pred_diff * pred_diff + succ_diff * succ_diff);
            }

            static bool build_candidate_children(const Configuration& config, const Grouping& grouping, const std::unordered_set<u32>& gate_ids, std::vector<ChildCluster>& children, u32& residual_count) {
                std::map<CountSignature, std::vector<u32>> signature_to_gates;
                for (u32 gate_id : gate_ids) {
                    signature_to_gates[{get_predecessor_count(grouping, gate_id), get_successor_count(grouping, gate_id)}].push_back(gate_id);
                }

                if (signature_to_gates.size() < 2) {
                    return false;
                }

                std::vector<CountSignature> signatures;
                signatures.reserve(signature_to_gates.size());
                for (const auto& [signature, gates] : signature_to_gates) {
                    signatures.push_back(signature);
                }

                UnionFind signature_components(static_cast<u32>(signatures.size()));

                // count_distance() is called here. Similar raw predecessor/successor-count signatures are joined before child groups are formed.
                for (u32 i = 0; i < signatures.size(); i++) {
                    for (u32 j = i + 1; j < signatures.size(); j++) {
                        if (count_distance(signatures[i].first, signatures[i].second, signatures[j].first, signatures[j].second) <= config.max_count_distance) {
                            signature_components.unite(i, j);
                        }
                    }
                }

                std::unordered_map<u32, std::vector<u32>> component_gates;
                for (u32 i = 0; i < signatures.size(); i++) {
                    const u32 root = signature_components.find(i);
                    auto& destination = component_gates[root];
                    const auto& source = signature_to_gates.at(signatures[i]);
                    destination.insert(destination.end(), source.begin(), source.end());
                }

                std::vector<u32> residual_gates;
                children.clear();
                residual_count = 0;

                for (auto& [root, component] : component_gates) {
                    if (component.size() >= config.min_child_size) {
                        ChildCluster child;
                        child.gate_ids = std::move(component);
                        update_child_means(grouping, child);
                        children.push_back(std::move(child));
                    }
                    else {
                        residual_gates.insert(residual_gates.end(), component.begin(), component.end());
                    }
                }

                residual_count = static_cast<u32>(residual_gates.size());

                if (children.size() < 2 || children.size() > config.max_children) {
                    return false;
                }

                if (!residual_gates.empty()) {
                    for (u32 gate_id : residual_gates) {
                        std::size_t best_child = 0;
                        double best_distance = std::numeric_limits<double>::infinity();
                        for (std::size_t child_index = 0; child_index < children.size(); child_index++) {
                            const double distance = distance_to_child(grouping, gate_id, children[child_index]);
                            if (distance < best_distance) {
                                best_distance = distance;
                                best_child = child_index;
                            }
                        }
                        children[best_child].gate_ids.push_back(gate_id);
                    }

                    for (auto& child : children) {
                        update_child_means(grouping, child);
                    }
                }

                return true;
            }

            static bool should_accept_split(const Configuration& config, const Grouping& grouping, const std::unordered_set<u32>& original_gate_ids, const std::vector<ChildCluster>& children, u32 residual_count, double median_ff_spacing) {
                const double original_size = static_cast<double>(original_gate_ids.size());
                if (original_size <= 0.0 || children.size() < 2) {
                    return false;
                }

                u32 largest_child_size = 0;
                for (const auto& child : children) {
                    largest_child_size = std::max(largest_child_size, static_cast<u32>(child.gate_ids.size()));
                }

                const double largest_fraction = static_cast<double>(largest_child_size) / original_size;
                const double residual_fraction = static_cast<double>(residual_count) / original_size;

                if (largest_fraction > config.max_largest_child_fraction || residual_fraction > config.max_residual_fraction) {
                    return false;
                }

                const bool has_successors = group_has_any_ff_successor(grouping, original_gate_ids);
                if (!has_successors && config.ignore_layout_when_no_successors) {
                    return true;
                }

                const double normalized_centroid_spacing = get_normalized_child_centroid_spacing(grouping, children, median_ff_spacing);
                return normalized_centroid_spacing <= config.max_centroid_spacing;
            }

            static void append_original_group(const Grouping& input, Netlist* netlist, u32 group_id, std::vector<std::vector<Gate*>>& output_groups) {
                const auto group_it = input.gates_of_group.find(group_id);
                if (group_it == input.gates_of_group.end()) {
                    return;
                }

                std::vector<Gate*> gates;
                gates.reserve(group_it->second.size());
                for (u32 gate_id : group_it->second) {
                    Gate* gate = netlist->get_gate_by_id(gate_id);
                    if (gate != nullptr) {
                        gates.push_back(gate);
                    }
                }

                if (!gates.empty()) {
                    output_groups.push_back(std::move(gates));
                }
            }

            static void append_split_children(Netlist* netlist, const std::vector<ChildCluster>& children, std::vector<std::vector<Gate*>>& output_groups) {
                for (const auto& child : children) {
                    std::vector<Gate*> gates;
                    gates.reserve(child.gate_ids.size());
                    for (u32 gate_id : child.gate_ids) {
                        Gate* gate = netlist->get_gate_by_id(gate_id);
                        if (gate != nullptr) {
                            gates.push_back(gate);
                        }
                    }
                    if (!gates.empty()) {
                        output_groups.push_back(std::move(gates));
                    }
                }
            }

            std::shared_ptr<Grouping> run(const Configuration& config, const std::shared_ptr<Grouping>& input, Netlist* netlist) {
                if (input == nullptr || netlist == nullptr) {
                    return input;
                }

                const double median_ff_spacing = compute_median_nearest_ff_spacing(*input);
                std::vector<std::vector<Gate*>> output_groups;
                output_groups.reserve(input->gates_of_group.size());

                u32 attempted_splits = 0;
                u32 accepted_splits = 0;

                for (const auto& [group_id, gate_ids] : input->gates_of_group) {
                    if (gate_ids.size() < config.min_group_size) {
                        append_original_group(*input, netlist, group_id, output_groups);
                        continue;
                    }

                    attempted_splits++;
                    std::vector<ChildCluster> children;
                    u32 residual_count = 0;

                    if (!build_candidate_children(config, *input, gate_ids, children, residual_count)) {
                        append_original_group(*input, netlist, group_id, output_groups);
                        continue;
                    }

                    if (!should_accept_split(config, *input, gate_ids, children, residual_count, median_ff_spacing)) {
                        append_original_group(*input, netlist, group_id, output_groups);
                        continue;
                    }

                    append_split_children(netlist, children, output_groups);
                    accepted_splits++;
                    log_info("dataflow", "postprocessing split group {} of size {} into {} children", group_id, gate_ids.size(), children.size());
                }

                log_info("dataflow", "count/layout split postprocessing attempted {} large groups and accepted {} splits", attempted_splits, accepted_splits);
                return std::make_shared<Grouping>(input->netlist_abstr, output_groups);
            }
        }
    }
}