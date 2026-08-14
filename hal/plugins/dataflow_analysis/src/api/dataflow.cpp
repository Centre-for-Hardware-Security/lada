#include "dataflow_analysis/api/dataflow.h"

#include "dataflow_analysis/evaluation/evaluation.h"
#include "dataflow_analysis/pre_processing/pre_processing.h"
#include "dataflow_analysis/processing/processing.h"
#include "hal_core/utilities/log.h"
#include "dataflow_analysis/layout/PostProcess.h"
#include "dataflow_analysis/layout/PostProcessSplitCount.h"
#include "dataflow_analysis/layout/PostProcessMerge.h"

namespace hal
{
    namespace dataflow
    {
        hal::Result<dataflow::Result> analyze(const Configuration& config)
        {
            if (config.netlist == nullptr)
            {
                return ERR("netlist is a nullptr");
            }

            if (config.gate_types.empty())
            {
                return ERR("no gate types specified");
            }

            if (config.control_pin_types.empty())
            {
                return ERR("no control pin types specified");
            }

            // set up dataflow analysis
            double total_time = 0;
            auto begin_time   = std::chrono::high_resolution_clock::now();

            dataflow::processing::Configuration proc_config;
            proc_config.pass_layers              = 2;
            proc_config.num_threads              = std::thread::hardware_concurrency();
            proc_config.enforce_type_consistency = config.enforce_type_consistency;
            proc_config.has_known_groups         = !config.known_net_groups.empty();
            proc_config.enableLayoutAnalysis     = config.enableLayoutAnalysis;

            dataflow::evaluation::Context eval_ctx;

            dataflow::evaluation::Configuration eval_config;
            eval_config.prioritized_sizes = config.expected_sizes;
            eval_config.min_group_size    = config.min_group_size;
            eval_config.enableLayoutAnalysis = config.enableLayoutAnalysis;

            if (!eval_config.prioritized_sizes.empty())
            {
                log_info("dataflow", "will prioritize sizes {}", utils::join(", ", config.expected_sizes));
            }

            std::shared_ptr<dataflow::Grouping> initial_grouping = nullptr;
            auto netlist_abstr                                   = dataflow::pre_processing::run(config, initial_grouping);
            std::shared_ptr<dataflow::Grouping> final_grouping   = nullptr;

            // Approximate the dimension of the floorplan by finding the largest x or y value 
            int maxCoord = 0;
            for (const auto& [gateId, coord] : initial_grouping->netlist_abstr.gateIdToCoord) {
                maxCoord = std::max(maxCoord, std::max(coord.x, coord.y));
            }
            // Save this value into config so all passes can see it 
            proc_config.maxCoord = maxCoord;

            u32 iteration = 0;
            while (true)
            {
                log_info("dataflow", "iteration {}", iteration);

                // main dataflow analysis
                auto processing_result = dataflow::processing::run(proc_config, initial_grouping);
                auto eval_result       = dataflow::evaluation::run(eval_config, eval_ctx, initial_grouping, processing_result);

                // end of analysis(?)
                if (eval_result.is_final_result)
                {
                    log_info("dataflow", "got final result");
                    final_grouping = eval_result.merged_result;
                    break;
                }

                initial_grouping = eval_result.merged_result;
                
                // log_info("dataflow", "Grouping state {}", initial_grouping->completedFirstPass);
                // for (const auto& [group_id, gates] : initial_grouping->gates_of_group)
                // {                    
                //     initial_grouping->groupToBox[group_id] = BoundingBox(netlist_abstr.gateIdToCoord[*gates.begin()]);
                //     log_info("dataflow", "Grouping state {} len gates {}", initial_grouping->groupToBox[group_id].toString(), gates.size());
                // }

                iteration++;
            }

            /*
             * Layout/dataflow postprocessing.
             *
             * Run this only after DANA has converged. It must not feed back
             * into majority voting during the first implementation.
             */
            if (config.enableLayoutAnalysis && final_grouping != nullptr) {
                // dataflow::PostProcess::Configuration merge_config;
                // merge_config.k_nearest = 8;
                // merge_config.min_pred_jaccard = 0.60;
                // merge_config.min_succ_jaccard = 0.30;
                // merge_config.min_layout_coverage = 0.025;
                // merge_config.enforce_fragment_size_ratio = false;
                // merge_config.tiny_fragment_max_size = 2;
                // merge_config.tiny_component_min_groups = 4;
                // merge_config.tiny_component_min_ffs = 8;
                // const auto postprocess_mode = dataflow::PostProcess::detect_mode(final_grouping, config.netlist);
                // final_grouping = dataflow::PostProcess::run(merge_config, final_grouping, config.netlist);
            
                dataflow::PostProcessMerge::Configuration merge_config;
                // final_grouping = dataflow::PostProcessMerge::run(merge_config, final_grouping, config.netlist);

                dataflow::PostProcessSplitCount::Configuration split_config;
                split_config.min_group_size = 16;
                split_config.max_count_distance = 0.40;
                split_config.min_child_size = 4;
                split_config.max_children = 6;
                split_config.max_largest_child_fraction = 0.65;
                split_config.max_residual_fraction = 0.15;
                split_config.max_centroid_spacing = 15.0;
                split_config.ignore_layout_when_no_successors = true;

                final_grouping = dataflow::PostProcessSplitCount::run(split_config, final_grouping, config.netlist);
            }

            dataflow::processing::clear();

            total_time = (double)std::chrono::duration_cast<std::chrono::milliseconds>(std::chrono::high_resolution_clock::now() - begin_time).count() / 1000;

            log_info("dataflow", "dataflow processing finished in {:3.2f}s", total_time);

            return OK(dataflow::Result(config.netlist, *final_grouping));
        }
    }    // namespace dataflow
}    // namespace hal