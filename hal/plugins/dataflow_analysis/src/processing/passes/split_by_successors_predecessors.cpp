#include "dataflow_analysis/processing/passes/split_by_successors_predecessors.h"

#include "dataflow_analysis/common/grouping.h"
#include "dataflow_analysis/common/netlist_abstraction.h"
#include "dataflow_analysis/processing/configuration.h"

#include "dataflow_analysis/layout/BoundingBox.h"
#include "hal_core/utilities/log.h"

#include <map>
#include <set>

namespace hal
{
    namespace dataflow
    {
        namespace split_by_successors_predecessors
        {
            std::shared_ptr<Grouping> process(const processing::Configuration& config, const std::shared_ptr<Grouping>& state, bool successors, bool enableLayoutFilter)
            {
                auto new_state = std::make_shared<Grouping>(state->netlist_abstr);
                new_state->passDepth = state->passDepth + 1;

                // log_info("dataflow", "split pass depth {}", state->passDepth);
                // log_info("dataflow", "threshold {}", state->netlist_abstr.boundingBoxDistanceThreshold);

                u32 id_counter = -1;
                if (config.enableLayoutAnalysis && state->passDepth > 0) { // && state->completedFirstPass) {
                    for (const auto& [group_id, gates] : state->gates_of_group)
                    {
                        if (!state->is_group_allowed_to_split(group_id))
                        {
                            u32 new_group_id = ++id_counter;

                            // Create a new bounding box with the first FF in the new group
                            new_state->groupToBox[new_group_id] = state->groupToBox.at(group_id);
                            // This will be used to gradually expand the size of the bounding box as new groups are merged with it

                            new_state->group_control_fingerprint_map[new_group_id] = state->netlist_abstr.gate_to_fingerprint.at(*gates.begin());
                            new_state->operations_on_group_allowed[new_group_id]   = state->operations_on_group_allowed.at(group_id);

                            new_state->gates_of_group[new_group_id].insert(gates.begin(), gates.end());
                            for (const auto& sg : gates)
                            {
                                new_state->parent_group_of_gate[sg] = new_group_id;
                            }
                        }
                        else
                        {
                            std::map<std::set<u32>, std::unordered_set<u32>> characteristics_map;
                            for (auto gate : gates)
                            {
                                std::set<u32> characteristics_of_gate;
                                if (successors)
                                {
                                    for (auto gate_successors : state->netlist_abstr.gate_to_successors.at(gate))
                                    {
                                        characteristics_of_gate.insert(state->parent_group_of_gate.at(gate_successors));
                                    }
                                }
                                else
                                {
                                    for (auto gate_predecessors : state->netlist_abstr.gate_to_predecessors.at(gate))
                                    {
                                        characteristics_of_gate.insert(state->parent_group_of_gate.at(gate_predecessors));
                                    }
                                }

                                characteristics_map[characteristics_of_gate].insert(gate);
                            }

                            // Precompute the bounding boxes for the split groups
                            std::vector<BoundingBox> groupBoxes; 
                            std::vector<BoundingBox> prefixes;
                            std::vector<BoundingBox> suffixes;
                            std::vector<BoundingBox> allButOneBoxes;
                            
                            for (auto gates_to_merge : characteristics_map) {
                                groupBoxes.push_back(BoundingBox(gates_to_merge.second, state->netlist_abstr.gateIdToCoord));
                                groupBoxes[groupBoxes.size() - 1].calculateArea();
                            }

                            if (groupBoxes.size() > 1) {
                                // Precompute the bounding box for every group that is NOT the current group 
                                // First, compute the prefixes: bounding box formed by gradually increasing index from the beginning of vector
                                BoundingBox prefixBox = groupBoxes[0]; 
                                prefixes.push_back(prefixBox);
                                for (int i = 1; i < groupBoxes.size(); i++) {
                                    prefixBox.addBox(groupBoxes[i]);
                                    prefixBox.calculateArea();
                                    prefixes.push_back(prefixBox);
                                }
                                // Second, compute the suffixes: bounding box formed by gradually decreasing index from the end of vector
                                BoundingBox suffixBox = groupBoxes[groupBoxes.size()-1]; 
                                suffixes.push_back(suffixBox);
                                for (int i = groupBoxes.size() - 2; i >= 0; i--) {
                                    suffixBox.addBox(groupBoxes[i]);
                                    suffixBox.calculateArea();
                                    suffixes.push_back(suffixBox);
                                }

                                // Third, combine the precomputed prefix and suffix information to form the bounding box that, for every group, encapsulates
                                // the coordinates from all groups that are NOT the current group  
                                // This allows O(N) computation rather than a naive O(N^2) scheme; idea from ChatGPT, implementation is mine 
                                for (int i = 0; i < groupBoxes.size(); i++) {
                                    if (i == 0) {
                                        allButOneBoxes.push_back(suffixes[groupBoxes.size()-2]);
                                    }
                                    else if (i == groupBoxes.size() - 1) {
                                        allButOneBoxes.push_back(prefixes[groupBoxes.size()-2]);
                                    }
                                    else {
                                        allButOneBoxes.push_back(BoundingBox(prefixes[i-1], suffixes[groupBoxes.size()-2-i]));
                                        allButOneBoxes[allButOneBoxes.size()-1].calculateArea();
                                        // log_info("dataflow", "{} {} {}", prefixes[i-1].toString(), suffixes[groupBoxes.size()-2-i].toString(), allButOneBoxes[allButOneBoxes.size()-1].toString());
                                    }
                                }

                                // for (const auto& box : prefixes) {
                                //     log_info("dataflow", "prefix {} {}", box.toString(), box.area);
                                // }
                                // for (const auto& box : suffixes) {
                                //     log_info("dataflow", "suffix {} {}", box.toString(), box.area);
                                // }
                                // for (const auto& box : allButOneBoxes) {
                                //     log_info("dataflow", "{} {}", box.toString(), box.area);
                                // }
                                // for (int i = 0; i < groupBoxes.size(); i++) {
                                //     log_info("dataflow", "{} size {} prefix {} suffix {} allButOneBoxes {}", i, groupBoxes.size(), prefixes[i].toString(), suffixes[i].toString(), allButOneBoxes[i].toString());
                                // }
                            }
                            else {
                                groupBoxes[0].calculateArea();
                                allButOneBoxes.push_back(groupBoxes[0]);
                            }                            

                            // Reserve a group id for the "old group," the group where all the unsplit groups are placed
                            u32 oldGroupId = ++id_counter;
                            int counter = 0;
                            bool hasOldGroupBeenSet = false;

                            /* merge gates */
                            for (const auto& gates_to_merge : characteristics_map)
                            {
                                u32 new_group_id = 0;
                                if (groupBoxes.size() > 1) {
                                    new_group_id = ++id_counter;

                                    // If this pass is specifically configured to include the layout coordinates in its analysis 
                                    if (enableLayoutFilter) {
                                        // And if the group is really far away from other potential groups, allow the split to proceed
                                        new_group_id = (!groupBoxes[counter].isCloseTo(allButOneBoxes[counter], state->netlist_abstr.boundingBoxDistanceThreshold));
                                        // new_group_id = (isNewAreaReasonableSplit(groupBoxes[counter], allButOneBoxes[counter], state->groupToBox.at(group_id), state->printBoxLogs, state->splitBoxThreshold)) 
                                        //                     ? new_group_id : oldGroupId; 
                                        counter++;
                                    }
                                }
                                else {
                                    new_group_id = oldGroupId;
                                }

                                // Create a new bounding box with the first FF in the new group
                                if ((new_group_id == oldGroupId && !hasOldGroupBeenSet) || new_group_id == id_counter) {
                                    new_state->groupToBox[new_group_id] = BoundingBox(state->netlist_abstr.gateIdToCoord.at(*gates_to_merge.second.begin()));
                                    if (new_group_id == oldGroupId) hasOldGroupBeenSet = true;
                                }
                                // This will be used to gradually expand the size of the bounding box as new groups are merged with it

                                // Don't override fingerprint (control signal) on every iteration with the current gate's control signal, reuse the one from the old group
                                if (new_group_id == oldGroupId) {
                                    new_state->group_control_fingerprint_map[new_group_id] = state->group_control_fingerprint_map.at(group_id);
                                }
                                else {
                                    new_state->group_control_fingerprint_map[new_group_id] = new_state->netlist_abstr.gate_to_fingerprint.at(*gates_to_merge.second.begin());
                                }
                                new_state->operations_on_group_allowed[new_group_id]   = state->operations_on_group_allowed.at(group_id);

                                new_state->gates_of_group[new_group_id].insert(gates_to_merge.second.begin(), gates_to_merge.second.end());
                                for (const auto& sg : gates_to_merge.second)
                                {
                                    new_state->parent_group_of_gate[sg] = new_group_id;

                                    // Adjust size of new group's bounding box after adding the current iteration's box coordinates to it
                                    new_state->groupToBox[new_group_id].addCoord(state->netlist_abstr.gateIdToCoord.at(sg));
                                }

                                new_state->groupToBox[new_group_id].calculateArea();
                            }
                        }
                    }
                }
                else {
                    for (const auto& [group_id, gates] : state->gates_of_group)
                    {
                        if (!state->is_group_allowed_to_split(group_id))
                        {
                            u32 new_group_id = ++id_counter;

                            new_state->group_control_fingerprint_map[new_group_id] = state->netlist_abstr.gate_to_fingerprint.at(*gates.begin());
                            new_state->operations_on_group_allowed[new_group_id]   = state->operations_on_group_allowed.at(group_id);

                            new_state->gates_of_group[new_group_id].insert(gates.begin(), gates.end());
                            for (const auto& sg : gates)
                            {
                                new_state->parent_group_of_gate[sg] = new_group_id;
                            }
                        }
                        else
                        {
                            std::map<std::set<u32>, std::unordered_set<u32>> characteristics_map;
                            for (auto gate : gates)
                            {
                                std::set<u32> characteristics_of_gate;
                                if (successors)
                                {
                                    for (auto gate_successors : state->netlist_abstr.gate_to_successors.at(gate))
                                    {
                                        characteristics_of_gate.insert(state->parent_group_of_gate.at(gate_successors));
                                    }
                                }
                                else
                                {
                                    for (auto gate_predecessors : state->netlist_abstr.gate_to_predecessors.at(gate))
                                    {
                                        characteristics_of_gate.insert(state->parent_group_of_gate.at(gate_predecessors));
                                    }
                                }

                                characteristics_map[characteristics_of_gate].insert(gate);
                            }
                            /* merge gates */
                            for (auto gates_to_merge : characteristics_map)
                            {
                                u32 new_group_id = ++id_counter;

                                new_state->group_control_fingerprint_map[new_group_id] = new_state->netlist_abstr.gate_to_fingerprint.at(*gates_to_merge.second.begin());
                                new_state->operations_on_group_allowed[new_group_id]   = state->operations_on_group_allowed.at(group_id);

                                new_state->gates_of_group[new_group_id].insert(gates_to_merge.second.begin(), gates_to_merge.second.end());
                                for (const auto& sg : gates_to_merge.second)
                                {
                                    new_state->parent_group_of_gate[sg] = new_group_id;
                                }
                            }
                        }
                    }
                }

                return new_state;
            }

        }    // namespace split_by_successors_predecessors
    }    // namespace dataflow
}    // namespace hal