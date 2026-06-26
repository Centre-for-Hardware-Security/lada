#pragma once

#include "hal_core/defines.h"
#include "dataflow_analysis/common/netlist_abstraction.h"
#include "dataflow_analysis/LayoutData.h"

#include <filesystem>
#include <string>
#include <unordered_map>

namespace hal::dataflow
{
    class SpatialHashGrid {
        public:
            // Get the mean and median distances, gateIdToCoord, and target_gates from the netlist abstraction object
            SpatialHashGrid(float thresholdDivisor, const NetlistAbstraction& netlist_abstr);
            
            int coordToCellId(LayoutCoord* coord);

            std::unordered_set<u32> findNearestFFs(u32 gate, const NetlistAbstraction& netlist_abstr);

            // Need a method that will return the set of FFs within vicinity of a given FF to build the FF to neighbors map,
            // Probably don't need params to handle the different median and mean options
            // std::vector<u32> 

        private:
            std::vector<int> findAdjacentCells;

            // Store input parameters
            float distanceThreshold;
            float thresholdDivisor;

            // Data structure for the grid and various variables describing the grid characteristics
            // Side length of each cell (in units of the coordinate system)
            float cellWidth;
            // Number of cells on each side 
            int gridSize;
            std::vector<std::vector<u32>> uniformGrid;
    }
}