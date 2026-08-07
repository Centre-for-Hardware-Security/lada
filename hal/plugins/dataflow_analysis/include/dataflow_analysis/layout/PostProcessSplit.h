#pragma once

#include "dataflow_analysis/common/grouping.h"
#include "hal_core/netlist/netlist.h"

#include <memory>

namespace hal
{
    namespace dataflow
    {
        namespace PostProcessSplit
        {
            struct Configuration {
                u32 k_nearest = 8;
                u32 min_group_size = 16;
                u32 min_child_size = 4;
                u32 max_children = 16;
                u32 max_endpoint_samples = 12;
                u32 max_rounds = 2;

                double min_pair_score = 0.66;
                double min_strong_direction_score = 0.60;
                double min_weak_direction_score = 0.20;
                double min_quality_gain = 0.12;
                double min_quality_gain_with_repeated_pattern = 0.08;
                double max_largest_child_fraction = 0.90;
                double max_pattern_distance = 0.20;

                double layout_weight = 0.15;
                double predecessor_weight = 0.425;
                double successor_weight = 0.425;
                double coarse_direction_weight = 0.25;
                double endpoint_layout_weight = 0.75;
            };

            std::shared_ptr<Grouping> run(const Configuration& config, const std::shared_ptr<Grouping>& input, Netlist* netlist);
        }
    }
}