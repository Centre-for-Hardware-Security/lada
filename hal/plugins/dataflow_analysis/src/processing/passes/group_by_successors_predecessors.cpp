#include "dataflow_analysis/processing/passes/group_by_successors_predecessors.h"

#include "dataflow_analysis/common/grouping.h"
#include "dataflow_analysis/common/netlist_abstraction.h"
#include "dataflow_analysis/processing/configuration.h"

#include "hal_core/utilities/log.h"

#include <list>
#include <map>
#include <set>

namespace hal
{
    namespace dataflow
    {
        namespace group_by_successors_predecessors
        {
            std::shared_ptr<Grouping> process(const processing::Configuration& config, const std::shared_ptr<Grouping>& state, bool successors, bool enableLayoutFilter)
            {
                auto new_state = std::make_shared<Grouping>(state->netlist_abstr);
                new_state->passDepth = state->passDepth + 1;

                // log_info("dataflow", "completed first pass? {} # of FFs {} groups in the pass {}", state->completedFirstPass, state->netlist_abstr.target_gates.size(), state->gates_of_group.size());
                // log_info("dataflow", "gates of group {} group to box {}", state->gates_of_group.size(), state->groupToBox.size());
                // log_info("dataflow", "group pass depth {}", state->passDepth);
                // if (state->passDepth == 1) {
                //     log_info("dataflow", "{}", state->gates_of_group.size());
                // }

                /* check characteristics */
                std::map<std::set<u32>, std::list<u32>> characteristics_map;
                for (const auto& [group_id, group] : state->gates_of_group)
                {
                    std::set<u32> characteristics_of_group;

                    if (successors)
                    {
                        auto successing_group = state->get_successor_groups_of_group(group_id);
                        characteristics_of_group.insert(successing_group.begin(), successing_group.end());
                    }
                    else
                    {
                        auto predecessing_group = state->get_predecessor_groups_of_group(group_id);
                        characteristics_of_group.insert(predecessing_group.begin(), predecessing_group.end());
                    }

                    characteristics_map[characteristics_of_group].push_back(group_id);
                }

                int skipped = 0;

                /* check if merge is allowed */
                std::vector<std::vector<u32>> merge_sets;
                for (auto& merge_candidates : characteristics_map)
                {
                    auto& work_list = merge_candidates.second;
                    while (!work_list.empty())
                    {
                        auto it       = work_list.begin();
                        auto group_id = *it;
                        it            = work_list.erase(it);

                        std::vector<u32> merge_set = {group_id};

                        while (it != work_list.end())
                        {
                            auto test_group_id = *it;

                            if (!state->are_groups_allowed_to_merge(group_id, test_group_id, config.enforce_type_consistency, enableLayoutFilter))
                            {
                                ++it;
                                skipped++;
                                continue;
                            }

                            merge_set.push_back(test_group_id);
                            it = work_list.erase(it);
                        }
                        merge_sets.push_back(merge_set);
                    }
                }

                /* merge groups */
                u32 id_counter = -1;
                if (config.enableLayoutAnalysis) {
                    // Each set consists of multiple groups that will be merged
                    for (const auto& groups_to_merge : merge_sets)
                    {
                        u32 new_group_id = ++id_counter;

                        // Create a new bounding box with the first FF in the new group
                        new_state->groupToBox[new_group_id] = state->groupToBox.at(groups_to_merge[0]);
                        // This will be used to gradually expand the size of the bounding box as new groups are merged with it
                        
                        // Combine gates from the groups within a given set
                        for (const auto& old_group : groups_to_merge)
                        {
                            auto gates                                             = state->gates_of_group.at(old_group);
                            new_state->group_control_fingerprint_map[new_group_id] = new_state->netlist_abstr.gate_to_fingerprint.at(*gates.begin());
                            new_state->operations_on_group_allowed[new_group_id]   = state->operations_on_group_allowed.at(old_group);

                            new_state->gates_of_group[new_group_id].insert(gates.begin(), gates.end());
                            for (const auto& sg : gates)
                            {
                                new_state->parent_group_of_gate[sg] = new_group_id;
                            }

                            // Adjust size of new group's bounding box after adding the current iteration's box coordinates to it
                            new_state->groupToBox[new_group_id].addBox(state->groupToBox.at(old_group));
                        }

                        new_state->groupToBox[new_group_id].calculateArea();
                    }
                }
                else {
                    for (const auto& groups_to_merge : merge_sets)
                    {
                        u32 new_group_id = ++id_counter;

                        for (const auto& old_group : groups_to_merge)
                        {
                            auto gates                                             = state->gates_of_group.at(old_group);
                            new_state->group_control_fingerprint_map[new_group_id] = new_state->netlist_abstr.gate_to_fingerprint.at(*gates.begin());
                            new_state->operations_on_group_allowed[new_group_id]   = state->operations_on_group_allowed.at(old_group);
                            new_state->gates_of_group[new_group_id].insert(gates.begin(), gates.end());
                            for (const auto& sg : gates)
                            {
                                new_state->parent_group_of_gate[sg] = new_group_id;
                            }
                        }
                    }
                }

                // log_info("dataflow", "skipped {} state {} newstate {}", skipped, state->gates_of_group.size(), new_state->gates_of_group.size());

                return new_state;
            }

        }    // namespace group_by_successors_predecessors
    }    // namespace dataflow
}    // namespace hal