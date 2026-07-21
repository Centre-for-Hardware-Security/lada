#include "dataflow_analysis/processing/passes/SplitByLayoutDistance.h"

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
        namespace SplitByLayoutDistance
        {
            std::shared_ptr<Grouping> process(const processing::Configuration& config, const std::shared_ptr<Grouping>& state, int thresholdAxis, bool enableLayoutFilter)
            {
                auto new_state = std::make_shared<Grouping>(state->netlist_abstr);
                new_state->passDepth = state->passDepth + 1;

                u32 id_counter = -1;
                if (config.enableLayoutAnalysis && state->passDepth > 0) { // state->completedFirstPass) {
                    for (const auto& [group_id, gates] : state->gates_of_group)
                    {
                        // If a split's not allowed, transfer the group over to the new state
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
                        // Otherwise carry out the actual split
                        else
                        {
                            std::map<std::set<u32>, std::unordered_set<u32>> characteristics_map;
                            for (auto gate : gates)
                            {
                                std::set<u32> characteristics_of_gate;

                                auto nearestGroups = state->getNearestGroups(gate, config.maxCoord, thresholdAxis, false);
                                characteristics_of_gate.insert(nearestGroups.begin(), nearestGroups.end());

                                characteristics_map[characteristics_of_gate].insert(gate);
                            }      

                            /* merge gates */
                            for (const auto& gates_to_merge : characteristics_map)
                            {
                                u32 new_group_id = ++id_counter;

                                // Create a new bounding box with the first FF in the new group
                                new_state->groupToBox[new_group_id] = BoundingBox(state->netlist_abstr.gateIdToCoord.at(*gates_to_merge.second.begin()));
                                // This will be used to gradually expand the size of the bounding box as new groups are merged with it

                                new_state->group_control_fingerprint_map[new_group_id] = new_state->netlist_abstr.gate_to_fingerprint.at(*gates_to_merge.second.begin());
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

                return new_state;
            }

        }    // namespace split_by_successors_predecessors
    }    // namespace dataflow
}    // namespace hal