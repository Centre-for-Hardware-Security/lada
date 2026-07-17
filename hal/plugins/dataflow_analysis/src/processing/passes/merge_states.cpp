#include "dataflow_analysis/processing/passes/merge_states.h"

#include "dataflow_analysis/common/grouping.h"
#include "dataflow_analysis/common/netlist_abstraction.h"
#include "dataflow_analysis/processing/configuration.h"
#include "dataflow_analysis/processing/passes/remove_duplicates.h"

#include "hal_core/utilities/log.h"

namespace hal
{
    namespace dataflow
    {
        namespace merge_states
        {
            std::shared_ptr<Grouping>
                process(const processing::Configuration& config, const std::shared_ptr<const Grouping>& state1, const std::shared_ptr<const Grouping>& state2, bool delete_from_smaller, bool enableLayoutFilter)
            {
                auto new_state = std::make_shared<Grouping>(state1->netlist_abstr);
                new_state->pass_depth = state1->pass_depth + 1;


                u32 id_counter = -1;

                if (config.enableLayoutAnalysis) {
                    for (const auto& state : {state1, state2})
                    {
                        for (const auto& [group_id, gates] : state->gates_of_group)
                        {
                            u32 new_group_id = ++id_counter;

                            // Copy over bounding box
                            new_state->groupToBox[new_group_id] = state->groupToBox.at(group_id);

                            new_state->group_control_fingerprint_map[new_group_id] = new_state->netlist_abstr.gate_to_fingerprint.at(*gates.begin());
                            new_state->operations_on_group_allowed[new_group_id]   = state->operations_on_group_allowed.at(group_id);

                            new_state->gates_of_group[new_group_id].insert(gates.begin(), gates.end());
                            for (const auto& sg : gates)
                            {
                                new_state->parent_group_of_gate[sg] = new_group_id;
                            }
                        }
                    }
                }
                else {
                    for (const auto& state : {state1, state2})
                    {
                        for (const auto& [group_id, gates] : state->gates_of_group)
                        {
                            u32 new_group_id = ++id_counter;

                            new_state->group_control_fingerprint_map[new_group_id] = new_state->netlist_abstr.gate_to_fingerprint.at(*gates.begin());
                            new_state->operations_on_group_allowed[new_group_id]   = state->operations_on_group_allowed.at(group_id);

                            new_state->gates_of_group[new_group_id].insert(gates.begin(), gates.end());
                            for (const auto& sg : gates)
                            {
                                new_state->parent_group_of_gate[sg] = new_group_id;
                            }
                        }
                    }
                }

                new_state = remove_duplicates::process(config, new_state, delete_from_smaller, enableLayoutFilter);

                return new_state;
            }    // namespace merge_states

        }    // namespace merge_states
    }    // namespace dataflow
}    // namespace hal