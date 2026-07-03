#pragma once

#include "hal_core/defines.h"

#include "dataflow_analysis/layout/LayoutData.h"

#include <filesystem>
#include <string>
#include <unordered_map>

namespace hal::dataflow
{
    // Static method
    bool isNewAreaReasonable(BoundingBox box1, BoundingBox box2, bool debugMode);

    class BoundingBox {
        public:
            BoundingBox(std::unordered_set<u32>& group1, std::unordered_set<u32>& group2, const std::unordered_map<u32, LayoutCoord>& gateIdToCoord);
            BoundingBox(LayoutCoord& lowerLeftCoord, LayoutCoord& upperRightCoord);
            BoundingBox(LayoutCoord& firstCoord);
            BoundingBox() = default;

            // Methods
            std::string toString();
            void calculateArea();
            void addBox(const BoundingBox& otherBox);

            // Fields
            LayoutCoord lowerLeft;
            LayoutCoord upperRight;
            int area;
        private:           
            float threshold = 5.0;
            
    }; 
}