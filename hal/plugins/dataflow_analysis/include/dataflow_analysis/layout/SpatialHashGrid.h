#pragma once

#include "hal_core/defines.h"
#include "dataflow_analysis/common/netlist_abstraction.h"
\
#include "dataflow_analysis/layout/LayoutData.h"
#include "dataflow_analysis/layout/BoundingBox.h"

#include <filesystem>
#include <string>
#include <unordered_map>

namespace hal::dataflow
{
    class SpatialHashGrid {
        public:
            // Get the mean and median distances, gateIdToCoord, and target_gates from the netlist abstraction object
            SpatialHashGrid(int maxCoord, const std::unordered_map<u32, BoundingBox>& groupToBox);
            // SpatialHashGrid(int maxCoord, float distanceThreshold, float thresholdDivisor, NetlistAbstraction& netlist_abstr);
            SpatialHashGrid() = default;
            
            int coordToCellId(const LayoutCoord& coord) const;

            std::unordered_set<u32> findNearestGroups(u32 groupId, bool groupOrGateInput, const std::unordered_map<u32, BoundingBox>& groupToBox, 
                const NetlistAbstraction& netlist_abstr, int thresholdAxis);
                // const std::unordered_map<u32, LayoutCoord>& gateIdToCoord, int thresholdAxis);

            // Need a method that will return the set of FFs within vicinity of a given FF to build the FF to neighbors map,
            // Probably don't need params to handle the different median and mean options
            // std::vector<u32> 

            int size = 0;

            // Static members
            // Number of cells on each side 
            static constexpr int gridSize = 16;

        private:
            // Displacements to adjacent cells of current FF's cell
            std::vector<int> findAdjacentCells;

            // Store input parameters
            // float distanceThreshold;
            float thresholdDivisor;

            // Variables describing the grid characteristics:
            // Side length of each cell (in units of the coordinate system)
            float cellWidth;

            // Data structure for the grid 
            std::vector<std::vector<u32>> uniformGrid;
    };
}