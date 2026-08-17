#include "dataflow_analysis/pre_processing/pre_processing.h"

#include "dataflow_analysis/api/configuration.h"
#include "dataflow_analysis/common/grouping.h"
#include "dataflow_analysis/common/netlist_abstraction.h"
#include "dataflow_analysis/pre_processing/register_stage_identification.h"
#include "dataflow_analysis/utils/parallel_for_each.h"
#include "dataflow_analysis/utils/progress_printer.h"
#include "dataflow_analysis/utils/timing_utils.h"
#include "hal_core/netlist/gate.h"
#include "hal_core/netlist/module.h"
#include "hal_core/netlist/net.h"
#include "hal_core/netlist/netlist.h"
#include "hal_core/netlist/netlist_utils.h"
#include "hal_core/utilities/log.h"

#include "dataflow_analysis/layout/LayoutData.h"
#include "dataflow_analysis/layout/SpatialHashGrid.h"
#include "dataflow_analysis/layout/BoundingBox.h"

#include <algorithm>
#include <chrono>
#include <deque>
#include <queue>

#include <cmath>
#include <limits>

namespace hal
{
    namespace dataflow
    {
        namespace pre_processing
        {
            namespace
            {
                void identify_all_target_gates(const dataflow::Configuration& config, NetlistAbstraction& netlist_abstr)
                {
                    log_info("dataflow", "identifying target gates");
                    netlist_abstr.target_gates = netlist_abstr.nl->get_gates([config](auto g) { return config.gate_types.find(g->get_type()) != config.gate_types.end(); });
                    std::sort(netlist_abstr.target_gates.begin(), netlist_abstr.target_gates.end(), [](const Gate* g1, const Gate* g2) { return g1->get_id() < g2->get_id(); });
                    log_info("dataflow", "  #gates: {}", netlist_abstr.nl->get_gates().size());
                    log_info("dataflow", "  #target gates: {}", netlist_abstr.target_gates.size());
                }

                void identify_all_control_signals(const dataflow::Configuration& config, NetlistAbstraction& netlist_abstr)
                {
                    auto begin_time = std::chrono::high_resolution_clock::now();
                    log_info("dataflow", "identifying control signals");
                    for (auto sg : netlist_abstr.target_gates)
                    {
                        std::vector<u32> fingerprint;
                        auto id = sg->get_id();

                        for (auto type : config.control_pin_types)
                        {
                            for (auto net :
                                 netlist_utils::get_nets_at_pins(sg, sg->get_type()->get_pins([type](const GatePin* p) { return p->get_direction() == PinDirection::input && p->get_type() == type; })))
                            {
                                netlist_abstr.gate_to_control_signals[id][type].insert(net->get_id());
                                fingerprint.push_back(net->get_id());
                            }
                        }

                        netlist_abstr.gate_to_fingerprint[id] = fingerprint;
                    }

                    log_info("dataflow", "  done after {:3.2f}s", seconds_since(begin_time));
                }

                void identify_known_groups(const dataflow::Configuration& config, NetlistAbstraction& netlist_abstr, std::vector<std::vector<Gate*>>& known_target_groups)
                {
                    // for known gates, only check if they all match the target gate types; discard groups that do not
                    for (const auto& gates : config.known_gate_groups)
                    {
                        if (std::all_of(
                                gates.begin(), gates.end(), [&netlist_abstr](const Gate* g) { return netlist_abstr.gate_to_fingerprint.find(g->get_id()) != netlist_abstr.gate_to_fingerprint.end(); }))
                        {
                            known_target_groups.push_back(gates);
                        }
                        else
                        {
                            log_warning("dataflow",
                                        "known group containing gate '{}' with ID {} contains gates that are not of the target gate type, known group will be ignored...",
                                        gates.front()->get_name(),
                                        gates.front()->get_id());
                        }
                    }
                }

                /* get all successor/predecessor FFs of all FFs */
                void identify_successors_predecessors(const dataflow::Configuration& config, NetlistAbstraction& netlist_abstr)
                {
                    log_info("dataflow", "identifying successors and predecessors of sequential gates...");
                    measure_block_time("identifying successors and predecessors of sequential gates") ProgressPrinter progress_bar;
                    float cnt = 0;

                    progress_bar.print_message_to_gui("dataflow: preprocessing …");

                    // Initialize triangular array based on number of FFs 
                    int numGates = netlist_abstr.target_gates.size();
                    int numPairs = numGates * (numGates - 1) / 2;
                    // netlist_abstr.ffToDistance.assign(numPairs, std::numeric_limits<float>::quiet_NaN());

                    // cache map of nets to group indices of known net groups
                    std::unordered_map<const Net*, u32> net_to_group_index;
                    for (u32 i = 0; i < config.known_net_groups.size(); i++)
                    {
                        const auto& net_group = config.known_net_groups.at(i);
                        if (net_group.size() < config.min_group_size)
                        {
                            continue;
                        }

                        for (const auto* net : net_group)
                        {
                            net_to_group_index[net] = i;
                        }
                    }

                    // find successors
                    std::unordered_map<const Net*, std::pair<std::unordered_set<Gate*>, std::unordered_set<u32>>> suc_cache;
                    std::unordered_map<const Net*, std::unordered_set<u32>> pred_cache;
                    for (const auto& gate : netlist_abstr.target_gates)
                    {
                        cnt++;
                        progress_bar.print_progress_to_stderr(cnt / netlist_abstr.target_gates.size());
                        progress_bar.print_progress_to_gui();

                        // create sets even if there are no successors
                        if (netlist_abstr.gate_to_successors.find(gate->get_id()) == netlist_abstr.gate_to_successors.end())
                        {
                            netlist_abstr.gate_to_successors[gate->get_id()] = std::unordered_set<u32>();
                        }
                        if (netlist_abstr.gate_to_predecessors.find(gate->get_id()) == netlist_abstr.gate_to_predecessors.end())
                        {
                            netlist_abstr.gate_to_predecessors[gate->get_id()] = std::unordered_set<u32>();
                        }
                        if (netlist_abstr.gate_to_known_successor_groups.find(gate->get_id()) == netlist_abstr.gate_to_known_successor_groups.end())
                        {
                            netlist_abstr.gate_to_known_successor_groups[gate->get_id()] = std::unordered_set<u32>();
                        }
                        if (netlist_abstr.gate_to_known_predecessor_groups.find(gate->get_id()) == netlist_abstr.gate_to_known_predecessor_groups.end())
                        {
                            netlist_abstr.gate_to_known_predecessor_groups[gate->get_id()] = std::unordered_set<u32>();
                        }

                        const auto& start_fan_out_nets = gate->get_fan_out_nets();
                        std::vector<const Net*> stack(start_fan_out_nets.cbegin(), start_fan_out_nets.cend());    // init stack with fan-out of start gate
                        std::unordered_set<const Net*> visited;
                        std::vector<const Net*> previous;    // will keep track of all predecessor nets of the current net
                        while (!stack.empty())
                        {
                            const Net* current = stack.back();    // do not pop last item yet

                            if (!previous.empty() && current == previous.back())
                            {
                                // will execute when coming back to a net along the path of predecessor nets (i.e., after finding a target gate or when unable to propagate further)
                                stack.pop_back();
                                previous.pop_back();
                                continue;
                            }

                            visited.insert(current);

                            if (const auto suc_cache_it = suc_cache.find(current); suc_cache_it != suc_cache.end())
                            {
                                auto& suc_cache_current           = std::get<1>(*suc_cache_it);
                                const auto& suc_cached_gates      = std::get<0>(suc_cache_current);
                                const auto& suc_cached_net_groups = std::get<1>(suc_cache_current);

                                // add cached target gates and known successor net groups to suc_cache of all predecessor nets
                                for (const auto* n : previous)
                                {
                                    auto& suc_cache_n = suc_cache[n];
                                    std::get<0>(suc_cache_n).insert(suc_cached_gates.cbegin(), suc_cached_gates.cend());
                                    std::get<1>(suc_cache_n).insert(suc_cached_net_groups.cbegin(), suc_cached_net_groups.cend());
                                }

                                // add cached net groups to known successor net groups of current gate
                                netlist_abstr.gate_to_known_successor_groups[gate->get_id()].insert(suc_cached_net_groups.cbegin(), suc_cached_net_groups.cend());

                                stack.pop_back();
                            }
                            else
                            {
                                if (const auto group_it = net_to_group_index.find(current); group_it != net_to_group_index.end())
                                {
                                    std::get<1>(suc_cache[current]).insert(group_it->second);
                                    for (const auto* n : previous)
                                    {
                                        std::get<1>(suc_cache[n]).insert(group_it->second);
                                    }
                                    netlist_abstr.gate_to_known_successor_groups[gate->get_id()].insert(group_it->second);
                                }

                                bool added = false;
                                for (const auto* ep : current->get_destinations())
                                {
                                    auto* g = ep->get_gate();
                                    if (config.gate_types.find(g->get_type()) != config.gate_types.end())
                                    {
                                        // if target gate found, add to suc_cache of all nets along the predecessor path
                                        auto& suc_cache_current = suc_cache[current];
                                        std::get<0>(suc_cache_current).insert(g);
                                        for (const auto* n : previous)
                                        {
                                            std::get<0>(suc_cache[n]).insert(g);
                                        }
                                    }
                                    else
                                    {
                                        // propagate further by adding successors to stack
                                        for (const auto* n : g->get_fan_out_nets())
                                        {
                                            if (visited.find(n) == visited.end())
                                            {
                                                stack.push_back(n);
                                                added = true;
                                            }
                                        }
                                    }
                                }

                                if (added)
                                {
                                    // keep track of previous net whenever propagating further
                                    previous.push_back(current);
                                }
                                else
                                {
                                    // if no change to stack, go back
                                    stack.pop_back();
                                }
                            }
                        }

                        const auto& start_fan_in_nets = gate->get_fan_in_nets();
                        stack                         = std::vector<const Net*>(start_fan_in_nets.begin(), start_fan_in_nets.end());
                        visited.clear();
                        previous.clear();
                        while (!stack.empty())
                        {
                            const Net* current = stack.back();    // do not pop last item yet

                            if (!previous.empty() && current == previous.back())
                            {
                                // will execute when coming back to a net along the path of predecessor nets (i.e., after finding a target gate or when unable to propagate further)
                                stack.pop_back();
                                previous.pop_back();
                                continue;
                            }

                            visited.insert(current);

                            if (const auto pred_cache_it = pred_cache.find(current); pred_cache_it != pred_cache.end())
                            {
                                auto& pred_cached_net_groups = std::get<1>(*pred_cache_it);

                                // add cached known predecessor net groups to cache of all predecessor nets
                                for (const auto* n : previous)
                                {
                                    pred_cache[n].insert(pred_cached_net_groups.cbegin(), pred_cached_net_groups.cend());
                                }

                                // add cached net groups to known predecessor net groups of current gate
                                netlist_abstr.gate_to_known_predecessor_groups[gate->get_id()].insert(pred_cached_net_groups.cbegin(), pred_cached_net_groups.cend());

                                stack.pop_back();
                            }
                            else
                            {
                                if (const auto group_it = net_to_group_index.find(current); group_it != net_to_group_index.end())
                                {
                                    pred_cache[current].insert(group_it->second);
                                    for (const auto* n : previous)
                                    {
                                        pred_cache[n].insert(group_it->second);
                                    }
                                    netlist_abstr.gate_to_known_predecessor_groups[gate->get_id()].insert(group_it->second);
                                }

                                bool added = false;
                                for (const auto* ep : current->get_sources())
                                {
                                    auto* g = ep->get_gate();
                                    if (config.gate_types.find(g->get_type()) == config.gate_types.end())
                                    {
                                        // propagate further by adding predecessors to stack
                                        for (const auto* n : g->get_fan_in_nets())
                                        {
                                            if (visited.find(n) == visited.end())
                                            {
                                                stack.push_back(n);
                                                added = true;
                                            }
                                        }
                                    }
                                }

                                if (added)
                                {
                                    // keep track of previous net whenever propagating further
                                    previous.push_back(current);
                                }
                                else
                                {
                                    // if no change to stack, go back
                                    stack.pop_back();
                                }
                            }
                        }

                        // collect successor target gates by getting cache of all fan-out nets of start gate
                        std::unordered_set<Gate*> next_target_gates;
                        for (const auto* n : start_fan_out_nets)
                        {
                            if (const auto it = suc_cache.find(n); it != suc_cache.end())
                            {
                                const auto& cached_gates = std::get<0>(std::get<1>(*it));
                                next_target_gates.insert(cached_gates.cbegin(), cached_gates.cend());
                            }
                        }

                        // Connect FFs that are predecessors and successors of each other in graph 
                        // Also, compute distances between FF pairs in netist
                        for (const auto& suc : next_target_gates)
                        {
                            netlist_abstr.gate_to_successors[gate->get_id()].insert(suc->get_id());
                            netlist_abstr.gate_to_predecessors[suc->get_id()].insert(gate->get_id());

                            // log_info("dataflow", "Gate: {}, Successor {}", gate->get_name(), suc->get_name());

                            // Grab coordinates from pre-loaded layout coordinates data 
                            LayoutCoord gateCoord = netlist_abstr.gateIdToCoord[gate->get_id()];
                            LayoutCoord sucCoord = netlist_abstr.gateIdToCoord[suc->get_id()];

                            float distance = coordDistance(gateCoord, sucCoord);
                            
                            // log_info("dataflow", "{} {} {} {} {} {} {}", gateCoord.x, gateCoord.y, sucCoord.x, sucCoord.y, dx, dy, distance);

                            // Compute index of FF pair and store in mapping of FF pairs to coordinate distance
                            u64 pairKey = getPairKeyIndex(gate->get_id(), suc->get_id());
                            
                            // log_info("dataflow", "{} {} {} {}", gate->get_id(), suc->get_id(), pairKey, netlist_abstr.ffToDistance.size());

                            // Handle edge case for FFs connected to themselves (feedback)
                            // We can assume that distance during feedback is 0, so only add non-feedback distances to the vector
                            if (pairKey != -1) {
                                netlist_abstr.ffToDistance[pairKey] = distance;
                            }
                        }
                    }

                    // Finally, calculate mean and median of all FF pair distances
                    // Create vector to hold distances
                    std::vector<float> validDistances;
                    validDistances.reserve(netlist_abstr.ffToDistance.size());

                    // Sum up distances
                    float sum = 0.0;
                    for (const auto& [pairKey, distance] : netlist_abstr.ffToDistance) {
                        validDistances.push_back(distance);
                        sum += distance;                             
                    }

                    // Calculate mean
                    netlist_abstr.meanDistance = sum / static_cast<float>(validDistances.size());

                    std::sort(validDistances.begin(), validDistances.end());

                    // Determine median
                    const std::size_t n = validDistances.size();

                    if (n % 2 == 1) {
                        netlist_abstr.medianDistance = validDistances[n / 2];
                    }
                    else {
                        netlist_abstr.medianDistance = 0.5f * (validDistances[n / 2 - 1] + validDistances[n / 2]);
                    }

                    // log_info("dataflow", "FF distances: Mean {} and Median {} ", netlist_abstr.meanDistance, netlist_abstr.medianDistance);

                    progress_bar.clear();
                }

                struct MstThresholdResult
                {
                    float threshold = 0.0f;

                    // Length of each edge selected by the MST.
                    std::vector<float> mstEdgeLengths;

                    // Optional statistics useful for debugging.
                    float medianEdgeLength = 0.0f;
                    float madEdgeLength    = 0.0f;
                };

                static float euclideanDistance(
                    const LayoutCoord& first,
                    const LayoutCoord& second)
                {
                    const double dx = static_cast<double>(first.x) - static_cast<double>(second.x);

                    const double dy = static_cast<double>(first.y) - static_cast<double>(second.y);

                    return static_cast<float>(std::sqrt(dx * dx + dy * dy));
                }

                static float calculateMedian(std::vector<float> values)
                {
                    if (values.empty())
                    {
                        return 0.0f;
                    }

                    const std::size_t middle = values.size() / 2;

                    std::nth_element(values.begin(), values.begin() + middle, values.end());

                    const float upperMiddle = values[middle];

                    if ((values.size() % 2) == 1)
                    {
                        return upperMiddle;
                    }

                    // For an even number of elements, find the largest value in
                    // the lower half. This avoids sorting the entire vector.
                    const float lowerMiddle = *std::max_element(values.begin(), values.begin() + middle);
                    return 0.5f * (lowerMiddle + upperMiddle);
                }

                static float calculateMad(const std::vector<float>& values, float median)
                {
                    if (values.empty())
                    {
                        return 0.0f;
                    }

                    std::vector<float> absoluteDeviations;
                    absoluteDeviations.reserve(values.size());

                    for (const float value : values)
                    {
                        absoluteDeviations.push_back(std::fabs(value - median));
                    }

                    return calculateMedian(std::move(absoluteDeviations));
                }

                MstThresholdResult calculateMstDistanceThreshold(const std::unordered_map<u32, LayoutCoord>& gateIdToCoord, float madMultiplier = 3.0f)
                {
                    MstThresholdResult result;

                    if (gateIdToCoord.size() < 2)
                    {
                        return result;
                    }

                    /*
                    * Convert the unordered_map into vectors so that Prim's
                    * algorithm can use integer indices.
                    */
                    std::vector<u32> gateIds;
                    std::vector<LayoutCoord> coordinates;

                    gateIds.reserve(gateIdToCoord.size());
                    coordinates.reserve(gateIdToCoord.size());

                    for (const auto& [gateId, coordinate] : gateIdToCoord)
                    {
                        gateIds.push_back(gateId);
                        coordinates.push_back(coordinate);
                    }

                    const std::size_t numberOfVertices = coordinates.size();

                    /*
                    * minimumDistance[i] is the shortest currently known edge
                    * connecting vertex i to the existing MST.
                    */
                    std::vector<float> minimumDistance(numberOfVertices, std::numeric_limits<float>::infinity());
                    std::vector<bool> isInTree(numberOfVertices, false);

                    // Start Prim's algorithm from vertex zero.
                    minimumDistance[0] = 0.0f;

                    result.mstEdgeLengths.reserve(numberOfVertices - 1);

                    for (std::size_t iteration = 0; iteration < numberOfVertices; ++iteration)
                    {
                        /*
                        * Find the vertex outside the tree having the shortest
                        * connection to the existing tree.
                        */
                        std::size_t selectedVertex = numberOfVertices;
                        float selectedDistance = std::numeric_limits<float>::infinity();

                        for (std::size_t vertex = 0; vertex < numberOfVertices; ++vertex)
                        {
                            if (!isInTree[vertex] && minimumDistance[vertex] < selectedDistance)
                            {
                                selectedDistance = minimumDistance[vertex];
                                selectedVertex   = vertex;
                            }
                        }

                        if (selectedVertex == numberOfVertices)
                        {
                            throw std::runtime_error(
                                "Could not construct MST from layout coordinates.");
                        }

                        isInTree[selectedVertex] = true;

                        /*
                        * The starting vertex has distance zero and does not
                        * correspond to an MST edge.
                        */
                        if (iteration > 0)
                        {
                            result.mstEdgeLengths.push_back(selectedDistance);
                        }

                        /*
                        * Update the shortest connection for each vertex not
                        * yet included in the tree.
                        */
                        for (std::size_t candidate = 0; candidate < numberOfVertices; ++candidate)
                        {
                            if (isInTree[candidate])
                            {
                                continue;
                            }

                            const float distance = euclideanDistance(coordinates[selectedVertex], coordinates[candidate]);

                            if (distance < minimumDistance[candidate])
                            {
                                minimumDistance[candidate] = distance;
                            }
                        }
                    }

                    result.medianEdgeLength = calculateMedian(result.mstEdgeLengths);

                    result.madEdgeLength = calculateMad(result.mstEdgeLengths, result.medianEdgeLength);

                    result.threshold = result.medianEdgeLength + madMultiplier * result.madEdgeLength;

                    /*
                    * MAD can be zero when many FF spacings are identical,
                    * which is common in row-based standard-cell placement.
                    *
                    * In that case, median + k*MAD would equal the median and
                    * could be too strict. Use a percentile fallback.
                    */
                    if (result.madEdgeLength <= std::numeric_limits<float>::epsilon())
                    {
                        std::vector<float> sortedEdges = result.mstEdgeLengths;

                        std::sort(sortedEdges.begin(), sortedEdges.end());

                        // Use the 90th percentile as a fallback.
                        const std::size_t percentileIndex = static_cast<std::size_t>(0.90f * static_cast<float>(sortedEdges.size() - 1));

                        result.threshold = sortedEdges[percentileIndex];
                    }

                    return result;
                }

                // Get the FFs that are closest (in terms of netlist layout coordinates) to any given FF
                void identifyThreshold(const dataflow::Configuration& config, NetlistAbstraction& netlist_abstr) {
                    // // Test code that checks if the gate ID is correlated with increasing layout coordinates 
                    // // It's unlikely but done so that we can be sure that the k-d tree is not excessively imbalanced
                    // for (auto g : netlist_abstr.target_gates) {
                    //     log_info("dataflow", "Gate id: {}   Coordinate: {} {}", g->get_id(), 
                    //         netlist_abstr.gateIdToCoord[g->get_id()].x, netlist_abstr.gateIdToCoord[g->get_id()].y);
                    // }

                    // Approximate the dimension of the floorplan by finding the largest x or y value 
                    int minX = std::numeric_limits<int>::max();
                    int maxX = std::numeric_limits<int>::min();
                    int minY = std::numeric_limits<int>::max();
                    int maxY = std::numeric_limits<int>::min();

                    for (const auto& [gateId, coord] : netlist_abstr.gateIdToCoord) {
                        minX = std::min(minX, coord.x);
                        maxX = std::max(maxX, coord.x);

                        minY = std::min(minY, coord.y);
                        maxY = std::max(maxY, coord.y);
                    }

                    const int spanX = maxX - minX;
                    const int spanY = maxY - minY;
                    const int maxCoord = std::max(spanX, spanY);

                    const auto mstResult = calculateMstDistanceThreshold(netlist_abstr.gateIdToCoord, 3.0f);

                    netlist_abstr.boundingBoxDistanceThreshold = static_cast<float>(maxCoord) / 4; // static_cast<float>(SpatialHashGrid::gridSize);

                    log_info("dataflow", "MST threshold: {}, median edge: {}, MAD: {}, edge count: {} bounding box threshold: {}\nMST / bbt ratio: {}", 
                        mstResult.threshold, mstResult.medianEdgeLength, mstResult.madEdgeLength, mstResult.mstEdgeLengths.size(), 
                        netlist_abstr.boundingBoxDistanceThreshold, netlist_abstr.boundingBoxDistanceThreshold / mstResult.threshold );

                    // netlist_abstr.boundingBoxDistanceThreshold = (netlist_abstr.boundingBoxDistanceThreshold / mstResult.threshold > 32.0) ? 
                    //     mstResult.threshold : netlist_abstr.boundingBoxDistanceThreshold;

                        
                    float ffArea = 100000000.0f;

                    const float totalFfArea = static_cast<float>(netlist_abstr.target_gates.size()) * ffArea;

                    const float designArea = static_cast<float>(spanX) * static_cast<float>(spanY);

                    const float density = totalFfArea / designArea;

                    log_info("dataflow", "Layout span X: {}, span Y: {}, max span: {}, FF count: {},\ndesign area: {}, density: {}",
                        spanX, spanY, maxCoord, netlist_abstr.target_gates.size(), designArea, density);
                        
                    netlist_abstr.boundingBoxDistanceThreshold = (density < 0.15) ? mstResult.threshold : netlist_abstr.boundingBoxDistanceThreshold;
                    // netlist_abstr.boundingBoxDistanceThreshold = netlist_abstr.boundingBoxDistanceThreshold;
                    
                    // log_info("dataflow", "{} {} {}", maxCoord, SpatialHashGrid::gridSize, netlist_abstr.boundingBoxDistanceThreshold);

                    // // Construct a spatial hashing grid that divides the floorplan coordinates into a grid 
                    // // and then organizes FFs into the specific 
                    // SpatialHashGrid meanGrid(maxCoord, netlist_abstr.meanDistance, config.thresholdDivisor, netlist_abstr);
                    // SpatialHashGrid medianGrid(maxCoord, netlist_abstr.medianDistance, config.thresholdDivisor, netlist_abstr);

                    // // Iterate over every FF and find the set of FFs that are nearby (within a certain distance threshold)
                    // for (auto gate : netlist_abstr.target_gates) {
                    //     netlist_abstr.gateToNbsMean[gate->get_id()] = meanGrid.findNearestFFs(gate->get_id(), netlist_abstr);
                    //     netlist_abstr.gateToNbsMedian[gate->get_id()] = medianGrid.findNearestFFs(gate->get_id(), netlist_abstr);
                    // }
                }

                // New 
                // void 
            }    // namespace

            NetlistAbstraction run(const dataflow::Configuration& config, std::shared_ptr<dataflow::Grouping>& initial_grouping)
            {
                log_info("dataflow", "pre-processing netlist...");
                measure_block_time("pre-processing");
                NetlistAbstraction netlist_abstr(config.netlist);

                // Read the netlist layout coordinate data 
                // Original layout coordinate data doesn't know the gate ID system used in HAL, so we have to manually build a map of instance names to their gate IDs
                for (Gate* gate : netlist_abstr.nl->get_gates()) {
                    netlist_abstr.gateNameToId[gate->get_name()] = gate->get_id();
                }

                // Initialize layout coordinate data parser object
                dataflow::LayoutMap layoutMap;

                // Load the coordinates from stored data and store in netlist abstraction, which will carry the data for rest of program
                netlist_abstr.gateIdToCoord = layoutMap.loadLayoutCsv(config.csvPath, netlist_abstr.gateNameToId);

                log_info("dataflow", "size {}", netlist_abstr.gateIdToCoord.size());

                // Original DANA preprocessing
                std::vector<std::vector<Gate*>> known_target_groups;
                std::vector<std::vector<Net*>> known_net_groups;
                identify_all_target_gates(config, netlist_abstr);
                identify_all_control_signals(config, netlist_abstr);
                identify_known_groups(config, netlist_abstr, known_target_groups);
                identify_successors_predecessors(config, netlist_abstr);                

                if (config.enable_stages)
                {
                    identify_register_stages(netlist_abstr);
                }               

                initial_grouping = std::make_shared<dataflow::Grouping>(netlist_abstr, known_target_groups);

                if (config.enableLayoutAnalysis) {
                    // Modified DANA preprocessing that finds the closest FFs for every FF

                    identifyThreshold(config, netlist_abstr);

                    log_info("dataflow", "{}", netlist_abstr.boundingBoxDistanceThreshold);

                    // Another new preprocessing method? 
                    // Initialize a bounding box for every FF, though in this case both the corners of box are just the coordinate
                    for (const auto& [group_id, gates] : initial_grouping->gates_of_group)
                    {                    
                        initial_grouping->groupToBox[group_id] = BoundingBox(netlist_abstr.gateIdToCoord[*gates.begin()]);
                    }

                    // Find out the 
                }                

                return netlist_abstr;
            }
        }    // namespace pre_processing
    }    // namespace dataflow
}    // namespace hal
