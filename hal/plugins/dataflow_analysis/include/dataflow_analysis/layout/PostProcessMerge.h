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
                u32 structural_k_nearest = 2;

                // double weight_predecessor = 0.36688;
                // double weight_successor = 0.16727;
                // double weight_layout = 0.13253;
                // double weight_immediate_clock = 0.20156;
                // double weight_clock_root = 0.07766;
                // double weight_count_profile = 0.05410;

                // double weight_predecessor = 0.25;
                // double weight_successor = 0.15;
                // double weight_layout = 0.20;
                // double weight_immediate_clock = 0.075;
                // double weight_clock_root = 0.20;
                // double weight_count_profile = 0.125;

                // Best option
                double weight_predecessor = 0.25;
                double weight_successor = 0.15;
                double weight_layout = 0.20;
                double weight_immediate_clock = 0.10;
                double weight_clock_root = 0.20;  
                double weight_count_profile = 0.10;

                double min_merge_score = 0.75;

                // Clock 0 parameter
                // double weight_predecessor = 0.125;
                // double weight_successor = 0.125;
                // double weight_layout = 0.0;
                // double weight_immediate_clock = 0.0;   
                // double weight_clock_root = 0.0;
                // double weight_count_profile = 0.75;

                // double min_merge_score = 0.80;

                
            };

            std::shared_ptr<Grouping> run(const Configuration& config, const std::shared_ptr<Grouping>& input, Netlist* netlist);
        }
    }
}