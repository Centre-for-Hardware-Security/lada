#include "hal_core/utilities/log.h"
#include "dataflow_analysis/common/netlist_abstraction.h"
#include "hal_core/netlist/gate.h"
#include "dataflow_analysis/layout/LayoutData.h"
#include "dataflow_analysis/layout/SpatialHashGrid.h"

#include <fstream>
#include <sstream>

namespace hal::dataflow {
    // Build the spatial hash grid 
    SpatialHashGrid::SpatialHashGrid(int maxCoord, float distanceThreshold, float thresholdDivisor, NetlistAbstraction& netlist_abstr) {
        // Store params in internal fields
        this->distanceThreshold = distanceThreshold;
        this->thresholdDivisor = thresholdDivisor;

        // Width of each cell is determined based on the threshold distance (mean or median distance between FFs connected by wires)
        // There's also an option to divide the threshold distance (e.g. by 2 or 3) because the threshold distance could be quite large
        // And if it's too large, then that reduces the number of cells, which would make the spatial hashing grid inefficient
        cellWidth = distanceThreshold / thresholdDivisor;
        gridSize = std::ceil(static_cast<float>(maxCoord) / cellWidth); 
        uniformGrid.resize(gridSize * gridSize);
        
        // Sort the FFs into the cell to which their coordinate belongs
        for (Gate* gate : netlist_abstr.target_gates) {
            const LayoutCoord& gateCoord = netlist_abstr.gateIdToCoord[gate->get_id()];
  
            uniformGrid[coordToCellId(gateCoord)].push_back(gate->get_id());
        }

        // Unrelated to previous operations, define the set of movements that allow the method to "explore" adjacent cells
        // to the currently selected cell (where the analyzed FF is located)
        findAdjacentCells = {-gridSize*2-1, -gridSize*2, -gridSize*2+1, 
            -gridSize, 0, gridSize, 
            gridSize*2-1, gridSize*2, gridSize*2+1};
    }

    // Given coordinates, find the grid cell to which the FF belongs (the box that its coordinate is in)
    int SpatialHashGrid::coordToCellId(const LayoutCoord& coord) {
        return std::floor(coord.x / cellWidth) + std::floor(coord.y / cellWidth) * gridSize;
    }

    // Search adjacent cells to the cell of given FF and locate all FFs within a computed distance threshold based on netlist layout coordinates
    std::unordered_set<u32> SpatialHashGrid::findNearestFFs(u32 gate, NetlistAbstraction& netlist_abstr) {
        // Initially, get the cell that the current FF is located in
        const LayoutCoord& gateCoord = netlist_abstr.gateIdToCoord[gate];
        int cellId = coordToCellId(gateCoord);
        // Value to return
        std::unordered_set<u32> nearestFFs;
        
        // Search the current cell and its adjacent cells (for 9 cells maximum in the search)
        for (int displacement : findAdjacentCells) {
            // Get current translation that modifies the position of the currently examined cell
            int currCellPos = displacement + cellId;

            // If FF's current cell is on the edge of the grid system, then it's possible that the translation to an "adjacent cell" 
            // will actually return an invalid value by going "outside" the grid system
            if (currCellPos < 0 || currCellPos >= uniformGrid.size()) {
                continue;
            }

            // Extract the FFs that are inside the current cell
            std::vector<u32>& gatesInCell = uniformGrid[currCellPos];
            // Compute distance to the other FF
            // And add any within the threshold distance to the set 
            for (u32 cellGate : gatesInCell) {
                // Why use cell width instead of the given distance threshold?
                // Cell width already takes into account the threshold divisor and it's more convenient than making another variable
                if (coordDistance(netlist_abstr.gateIdToCoord[gate], netlist_abstr.gateIdToCoord[cellGate]) < cellWidth) {
                    nearestFFs.insert(cellGate);
                }
            }
        }
        
        return nearestFFs;
    }
}


