#pragma once

#include "hal_core/defines.h"

#include "dataflow_analysis/layout/LayoutData.h"

#include <filesystem>
#include <string>
#include <unordered_map>
#include <unordered_set>

namespace hal::dataflow
{
    class BoundingBox {
        public:
            // BoundingBox(std::unordered_set<u32>& group1, std::unordered_set<u32>& group2, const std::unordered_map<u32, LayoutCoord>& gateIdToCoord);
            BoundingBox(const LayoutCoord& lowerLeftCoord, const LayoutCoord& upperRightCoord);
            BoundingBox(const LayoutCoord& firstCoord);
            BoundingBox(const std::unordered_set<u32>& gateList, const std::unordered_map<u32, LayoutCoord>& gateIdToCoord);
            BoundingBox(const BoundingBox& box1, const BoundingBox& box2);
            BoundingBox() = default;

            // Methods
            std::string toString() const;
            void calculateArea();
            void calculateCentroid();
            void addBox(const BoundingBox& otherBox);
            void addCoord(const LayoutCoord& newCoord);
            bool isCloseTo(const BoundingBox& otherBox, float distanceThreshold) const;
            float edgeDistanceTo(const BoundingBox& otherBox) const;
            
            // Fields
            LayoutCoord lowerLeft;
            LayoutCoord upperRight;
            LayoutCoord centroid;
            float area;            
        private:           
            
            
    }; 

    // Static method
    bool isNewAreaReasonable(const BoundingBox& box1, const BoundingBox& box2, bool debugMode, float threshold);
    bool isNewAreaReasonableSplit(const BoundingBox& split1, const BoundingBox& split2, const BoundingBox& originalBox, bool debugMode, float threshold);
}