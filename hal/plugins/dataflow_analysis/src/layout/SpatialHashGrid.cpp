#include "hal_core/utilities/log.h"
#include "dataflow_analysis/common/netlist_abstraction.h"
#include "hal_core/netlist/gate.h"

#include "dataflow_analysis/layout/LayoutData.h"
#include "dataflow_analysis/layout/SpatialHashGrid.h"
#include "dataflow_analysis/layout/BoundingBox.h"

#include <fstream>
#include <sstream>
#include <map>
#include <cmath>

namespace hal::dataflow {
    // Build the spatial hash grid 
    SpatialHashGrid::SpatialHashGrid(int maxCoord, const std::unordered_map<u32, BoundingBox>& groupToBox) {
        // Make the grid size a constant 16, and the cell width is derived from that and the given floorplan dimension
        cellWidth = static_cast<float>(maxCoord) / static_cast<float>(gridSize);
        uniformGrid.resize(gridSize * gridSize);
        
        // Sort the FFs into the cell to which their coordinate belongs
        for (const auto& [groupId, boundingBox] : groupToBox) {  
            uniformGrid[coordToCellId(boundingBox.centroid)].push_back(groupId);
        }
    }

    // Given coordinates, find the grid cell to which the FF belongs (the box that its coordinate is in)
    int SpatialHashGrid::coordToCellId(const LayoutCoord& coord) const {
        return static_cast<int>(std::clamp(static_cast<int>(coord.x / cellWidth), 0, gridSize - 1))
        + static_cast<int>(std::clamp(static_cast<int>(coord.y / cellWidth), 0, gridSize - 1)) * gridSize;
    }

    // Search adjacent cells to the cell of given group and locate all groups within a computed distance threshold based on netlist layout coordinates
    std::unordered_set<u32> SpatialHashGrid::findNearestGroups(u32 inputId, bool groupOrGateInput, const std::unordered_map<u32, BoundingBox>& groupToBox, 
        const NetlistAbstraction& netlist_abstr, int thresholdAxis) { 
        // const std::unordered_map<u32, LayoutCoord>& gateIdToCoord, int thresholdAxis) {
        // Initially, get the cell that the current group or gate is located in
        // True - group input
        // False - gate input
        const LayoutCoord& sourceCentroid = (groupOrGateInput) ? groupToBox.at(inputId).centroid : netlist_abstr.gateIdToCoord.at(inputId);
        const int cellId = coordToCellId(sourceCentroid);
        // Value to return
        std::unordered_set<u32> nearestGroups;

        // Halve the threshold when considering only one axis (x or y) in distance
        const float distanceThreshold = (thresholdAxis > 0) ? netlist_abstr.boundingBoxDistanceThreshold / 2: netlist_abstr.boundingBoxDistanceThreshold ;
        // const float distanceThreshold = (thresholdAxis > 0) ? cellWidth / 2: cellWidth;
        // const float distanceThreshold = cellWidth;

        // Get approximate coordinates of the current cell within gridSize x gridSize coordinate system
        const int centerRow = cellId / gridSize;
        const int centerCol = cellId % gridSize;
        
        // Search the current cell and its adjacent cells (for 9 cells maximum in the search)
        for (int rowOffset = -1; rowOffset <= 1; ++rowOffset) {
            const int row = centerRow + rowOffset;

            // Filter invalid displacement
            if (row < 0 || row >= gridSize) {
                continue;
            }

            for (int colOffset = -1; colOffset <= 1; ++colOffset) {
                const int column = centerCol + colOffset;

                // Filter out invalid displacement
                if (column < 0 || column >= gridSize)
                {
                    continue;
                }

                // Get current translation that modifies the position of the currently examined cell
                const int currCellPos = row * gridSize + column;

                // Extract the groups that are inside the current cell
                const std::vector<u32>& groupsInCell = uniformGrid.at(currCellPos);

                if (groupsInCell.empty())
                {
                    continue;
                }

                // Compute distance to the other group
                // And add any within the threshold distance to the set 
                bool isGroupNearby = false;
                for (const u32 candidateId : groupsInCell) {
                    switch (thresholdAxis) {
                        // Both x and y axes considered (euclidean distance)
                        case 0:
                            isGroupNearby = (coordDistance(groupToBox.at(candidateId).centroid, sourceCentroid) < distanceThreshold);
                        break;
                        // x axis distance
                        case 1:
                            isGroupNearby = (std::abs(groupToBox.at(candidateId).centroid.x - sourceCentroid.x) < distanceThreshold);
                        break;
                        // y axis distance
                        case 2:
                            isGroupNearby = (std::abs(groupToBox.at(candidateId).centroid.y - sourceCentroid.y) < distanceThreshold);
                        break;
                        default:
                        break;
                    }
                    if (isGroupNearby) {
                        nearestGroups.insert(candidateId);
                    }
                    // log_info("dataflow", "cellId {} currCellPos {} other centroid ({}, {}) current centroid ({}, {}) isGroupNearby {} thresholdAxis {} cellWidth {}",
                    // cellId, currCellPos, groupToBox.at(candidateId).centroid.x, groupToBox.at(candidateId).centroid.y, sourceCentroid.x, sourceCentroid.y, isGroupNearby, thresholdAxis, cellWidth);
                }
            }
        }
        
        return nearestGroups;
    }
}

// SpatialHashGrid::SpatialHashGrid(int maxCoord, float distanceThreshold, float thresholdDivisor, NetlistAbstraction& netlist_abstr) {
//         // Store params in internal fields
//         this->distanceThreshold = distanceThreshold;
//         this->thresholdDivisor = thresholdDivisor;

//         // Width of each cell is determined based on the threshold distance (mean or median distance between FFs connected by wires)
//         // There's also an option to divide the threshold distance (e.g. by 2 or 3) because the threshold distance could be quite large
//         // And if it's too large, then that reduces the number of cells, which would make the spatial hashing grid inefficient
//         // NEVERMIND 
//         // Make the grid size a constant 16, and the cell width is derived from that and the given floorplan dimension
//         cellWidth = static_cast<float>(maxCoord / gridSize); // distanceThreshold / thresholdDivisor;
//         uniformGrid.resize(gridSize * gridSize);
//         // gridSize = std::ceil(static_cast<float>(maxCoord) / cellWidth); 
        
//         // Sort the FFs into the cell to which their coordinate belongs
//         for (Gate* gate : netlist_abstr.target_gates) {
//             const LayoutCoord& gateCoord = netlist_abstr.gateIdToCoord[gate->get_id()];
  
//             uniformGrid[coordToCellId(gateCoord)].push_back(gate->get_id());
//         }

//         // Unrelated to previous operations, define the set of movements that allow the method to "explore" adjacent cells
//         // to the currently selected cell (where the analyzed FF is located)
//         findAdjacentCells = {-gridSize-1, -gridSize, -gridSize+1, 
//             -1, 0, 1,
//             gridSize-1, gridSize, gridSize+1};
//     }

// // Search adjacent cells to the cell of given FF and locate all FFs within a computed distance threshold based on netlist layout coordinates
//     std::unordered_set<u32> SpatialHashGrid::findNearestFFs(u32 gate, NetlistAbstraction& netlist_abstr) {
//         // Initially, get the cell that the current FF is located in
//         const LayoutCoord& gateCoord = netlist_abstr.gateIdToCoord[gate];
//         int cellId = coordToCellId(gateCoord);
//         // Value to return
//         std::unordered_set<u32> nearestFFs;
        
//         // Search the current cell and its adjacent cells (for 9 cells maximum in the search)
//         for (int displacement : findAdjacentCells) {
//             // Get current translation that modifies the position of the currently examined cell
//             int currCellPos = displacement + cellId;

//             // If FF's current cell is on the edge of the grid system, then it's possible that the translation to an "adjacent cell" 
//             // will actually return an invalid value by going "outside" the grid system
//             if (currCellPos < 0 || currCellPos >= uniformGrid.size()) {
//                 continue;
//             }

//             // Extract the FFs that are inside the current cell
//             std::vector<u32>& gatesInCell = uniformGrid[currCellPos];
//             // Compute distance to the other FF
//             // And add any within the threshold distance to the set 
//             for (u32 cellGate : gatesInCell) {
//                 // Why use cell width instead of the given distance threshold?
//                 // Cell width already takes into account the threshold divisor and it's more convenient than making another variable
//                 if (coordDistance(netlist_abstr.gateIdToCoord[gate], netlist_abstr.gateIdToCoord[cellGate]) < cellWidth) {
//                     nearestFFs.insert(cellGate);
//                 }
//             }
//         }
         
//         return nearestFFs;
//     }