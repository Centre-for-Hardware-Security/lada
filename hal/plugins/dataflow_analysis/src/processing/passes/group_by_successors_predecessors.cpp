#include "dataflow_analysis/processing/passes/group_by_successors_predecessors.h"

#include "dataflow_analysis/common/grouping.h"
#include "dataflow_analysis/common/netlist_abstraction.h"
#include "dataflow_analysis/processing/configuration.h"

#include <list>
#include <map>
#include <set>

namespace hal
{
    namespace dataflow
    {
        namespace group_by_successors_predecessors
        {
            std::shared_ptr<Grouping> process(const processing::Configuration& config, const std::shared_ptr<Grouping>& state, bool successors)
            {
                auto new_state = std::make_shared<Grouping>(state->netlist_abstr);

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

                            if (!state->are_groups_allowed_to_merge(group_id, test_group_id, config.enforce_type_consistency))
                            {
                                ++it;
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
                // Each set consists of multiple groups that will be merged
                for (const auto& groups_to_merge : merge_sets)
                {
                    u32 new_group_id = ++id_counter;

                    // Combine gates from the groups within a given set
                    for (const auto& old_group : groups_to_merge)
                    {
                        // Make a bounding box for the first group of the merge groups
                        // If its len is empty, make a new one or if it's pre-existing, just use that one
                        // For subsequent groups, compare their added gates to the bounding box from initial one (which will serve as new group's bounding box)
                        auto gates                                             = state->gates_of_group.at(old_group);
                        new_state->group_control_fingerprint_map[new_group_id] = new_state->netlist_abstr.gate_to_fingerprint.at(*gates.begin());
                        new_state->operations_on_group_allowed[new_group_id]   = state->operations_on_group_allowed.at(old_group);

                        // Find a way to call new area check on every gate that gets added, reject those that don't pass 
                        // Maybe skip the filtering step for when all groups are size 1 (aka the FFs are their own group), feels like that would filter too harshly
                        new_state->gates_of_group[new_group_id].insert(gates.begin(), gates.end());
                        for (const auto& sg : gates)
                        {
                            new_state->parent_group_of_gate[sg] = new_group_id;
                        }
                    }
                }

                return new_state;
            }

        }    // namespace group_by_successors_predecessors
    }    // namespace dataflow
}    // namespace hal