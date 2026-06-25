#pragma once

#include "hal_core/defines.h"
#include "dataflow_analysis/LayoutData.h"

#include <filesystem>
#include <string>
#include <unordered_map>

namespace hal::dataflow
{
    class SpatialHashGrid {
        public:
            SpatialHashGrid(float distanceThreshold, int thresholdDivisor, const std::unordered_map<u32, LayoutCoord>& gateIdToCoord, const std::vector<Gate*>& target_gates);
            
            int coordToCellID(LayoutCoord coord);

            // Need a method that will return the set of FFs within vicinity of a given FF to build the FF to neighbors map,
            // Probably don't need params to handle the different median and mean options
            // std::vector<u32> 

        private:
            float distanceThreshold;
            int gridSize;
            std::vector<std::vector<u32>> uniformGrid;
    }
}