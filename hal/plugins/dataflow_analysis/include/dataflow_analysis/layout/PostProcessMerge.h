#pragma once

#include "dataflow_analysis/common/grouping.h"
#include "hal_core/netlist/netlist.h"

#include <memory>

namespace hal
{
    namespace dataflow
    {
        namespace PostProcessMerge
        {
            struct Configuration {
                u32 k_nearest = 16;
                u32 clock_root_k_nearest = 8;

                bool use_local_distance_filter = true;
                u32 local_scale_k = 8;
                double max_normalized_neighbor_distance = 1.25;

                double weight_predecessor = 0.36688;
                double weight_successor = 0.16727;
                double weight_layout = 0.13253;
                double weight_immediate_clock = 0.20156;
                double weight_clock_root = 0.07766;
                double weight_count_profile = 0.05410;

                double min_merge_score = 0.75;
            };

            std::shared_ptr<Grouping> run(const Configuration& config, const std::shared_ptr<Grouping>& input, Netlist* netlist);
        }
    }
}
