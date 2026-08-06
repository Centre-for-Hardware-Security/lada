#pragma once

#include "dataflow_analysis/common/grouping.h"
#include "hal_core/netlist/netlist.h"

#include <memory>

namespace hal
{
    namespace dataflow
    {
        namespace PostProcess
        {
            struct Configuration
            {
                u32 k_nearest = 8;

                double min_pred_jaccard        = 0.50;
                double min_succ_jaccard        = 0.35;
                double min_layout_coverage     = 0.20;
                double max_fragment_size_ratio = 1.10;

                u32 tiny_fragment_max_size     = 2;
                u32 tiny_component_min_groups  = 4;
                u32 tiny_component_min_ffs     = 8;
            };

            std::shared_ptr<Grouping> run(
                const Configuration& config,
                const std::shared_ptr<Grouping>& input,
                Netlist* netlist);
        }
    }
}