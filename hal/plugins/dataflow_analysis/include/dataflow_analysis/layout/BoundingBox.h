#pragma once

#include "hal_core/defines.h"

#include <filesystem>
#include <string>
#include <unordered_map>

namespace hal::dataflow
{
    class BoundingBox {
        public:
            BoundingBox(LayoutCoord firstCoord);

            int lowerLeft;
            int upperRight;
            std::string toString();
            void addNewGate(LayoutCoord newCoord);
            bool checkIfNewAreaReasonable(LayoutCoord newCoord);
        private:           
            int threshold;
    }; 
}