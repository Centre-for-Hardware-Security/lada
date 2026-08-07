#pragma once

#include "dataflow_analysis/common/grouping.h"
#include "hal_core/netlist/netlist.h"

#include <memory>

namespace hal
{
    namespace dataflow
    {
        namespace PostProcessSplitCount
        {
            struct Configuration {
                u32 min_group_size = 16;
                double max_count_distance = 0.40;
                u32 min_child_size = 4;
                u32 max_children = 6;
                double max_largest_child_fraction = 0.65;
                double max_residual_fraction = 0.15;
                double max_centroid_spacing = 15.0;
                bool ignore_layout_when_no_successors = true;
            };

            std::shared_ptr<Grouping> run(const Configuration& config, const std::shared_ptr<Grouping>& input, Netlist* netlist);
        }
    }
}