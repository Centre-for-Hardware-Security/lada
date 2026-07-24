#include "dataflow_analysis/layout/LayoutData.h"
#include "dataflow_analysis/layout/BoundingBox.h"

#include "hal_core/utilities/log.h"

#include <fstream>
#include <sstream>
#include <unordered_set>

namespace hal::dataflow {
    namespace {
        
    }

    // Static Method 
    // Merge input register groups into a single bounding box encompassing all of the FFs in both groups.
    // Determine if area of the new box is abnormally large in comparison to the old areas, which is an indirect way of determining if the new FFs to be merged together are very far away from each other.
    bool isNewAreaReasonable(const BoundingBox& box1, const BoundingBox& box2, bool debugMode, float threshold) {
        
        // LayoutCoord testLowerLeft = LayoutCoord(std::min(box1.lowerLeft.x, box2.lowerLeft.x), 
        //                                     std::min(box1.lowerLeft.y, box2.lowerLeft.y));
        // LayoutCoord testUpperRight = LayoutCoord(std::max(box1.upperRight.x, box2.upperRight.x), 
        //                                     std::max(box1.upperRight.y, box2.upperRight.y));
        // BoundingBox testBox = BoundingBox(testLowerLeft, testUpperRight);

        // Merge given bounding boxes into a "test" bounding box 
        BoundingBox testBox = BoundingBox(box1.lowerLeft, box1.upperRight);
        testBox.addBox(box2);
        testBox.calculateArea();

        // Calculate the change in size after potentially merging the two register groups 
        float areaRatio1 = testBox.area / box1.area;
        float areaRatio2 = testBox.area / box2.area;

        // Log coordinates and areas 
        // if (debugMode) {
        //     log_info("dataflow", "Box 1: {}. Box 2: {}. New Box: {}\nArea 1: {}. Area 2: {}. New Area: {}\nArea Ratio 1: {}. Area Ratio 2: {}.", 
        //         box1.toString(), box2.toString(), testBox.toString(),
        //         box1.area, box2.area, testBox.area, 
        //         areaRatio1, areaRatio2);
        // }

        return !(areaRatio1 > threshold || areaRatio2 > threshold);
    }

    // Static Method
    // Filter the split pass
    // Determine if area of the two split groups are BOTH much smaller than the original area, which in that case would mean they're really far apart from each other
    bool isNewAreaReasonableSplit(const BoundingBox& split1, const BoundingBox& split2, const BoundingBox& originalBox, bool debugMode, float threshold) {
        float areaRatio1 = split1.area / originalBox.area;
        float areaRatio2 = split2.area / originalBox.area;

        // // Log coordinates and areas 
        // if (debugMode)
        // {
        //     log_info(
        //         "dataflow",
        //         "Split 1: {}. Other splits: {}. Original: {}\n"
        //         "Split 1 area: {}. Other splits area: {}. Original area: {}\n"
        //         "Area ratio 1: {}. Area ratio 2: {}.",
        //         split1.toString(), split2.toString(), originalBox.toString(), 
        //         split1.area, split2.area, originalBox.area,
        //         areaRatio1, areaRatio2
        //     );
        // }

        return (areaRatio1 < threshold && areaRatio2 < threshold);
    }

    // Constructors
    //====================================================================================
    // Create bounding box from two coords, assumed to be the lower left and upper right (in that sequences)
    BoundingBox::BoundingBox(const LayoutCoord& lowerLeftCoord, const LayoutCoord& upperRightCoord) {
        lowerLeft = LayoutCoord(lowerLeftCoord);
        upperRight = LayoutCoord(upperRightCoord);
        calculateArea();
        calculateCentroid();
    }
    // Create bounding box from just one coord
    BoundingBox::BoundingBox(const LayoutCoord& firstCoord) {
        lowerLeft = LayoutCoord(firstCoord);
        upperRight = LayoutCoord(firstCoord);
        area = -1; // Single point will have invalid area 
        centroid = firstCoord;
    }
    // Iterate over a vector of gate coordinates
    BoundingBox::BoundingBox(const std::unordered_set<u32>& gateList, const std::unordered_map<u32, LayoutCoord>& gateIdToCoord) {
        const LayoutCoord& firstCoord = gateIdToCoord.at(*gateList.begin());
        lowerLeft = LayoutCoord(firstCoord);
        upperRight = LayoutCoord(firstCoord);
        calculateCentroid();
        for (u32 gate : gateList) {
            addCoord(gateIdToCoord.at(gate));
        }
    }
    // Combine two bounding boxes 
    BoundingBox::BoundingBox(const BoundingBox& box1, const BoundingBox& box2) {
        lowerLeft = box1.lowerLeft;
        upperRight = box1.upperRight;
        addBox(box2);
    }

    // Object Methods
    //====================================================================================
    std::string BoundingBox::toString() const {
        std::ostringstream oss;
        oss << "(" << lowerLeft.x << " " << lowerLeft.y << ") " << "(" << upperRight.x << " " << upperRight.y << ")";
        return oss.str();
    }

    void BoundingBox::calculateArea() {
        // Edge case to handle when bounding box is just for 1 FF
        if (upperRight.x == lowerLeft.x && upperRight.y == lowerLeft.y) {
            area = -1.0;
        }
        else {
            area = static_cast<float>(upperRight.x - lowerLeft.x) * static_cast<float>(upperRight.y - lowerLeft.y);
        }
    }

    void BoundingBox::calculateCentroid() {
        if (upperRight.x == lowerLeft.x && upperRight.y == lowerLeft.y) {
            centroid = upperRight;
        }
        else {
            centroid = LayoutCoord((upperRight.x + lowerLeft.x) / 2, (upperRight.y + lowerLeft.y) / 2);
        }
    }

    void BoundingBox::addBox(const BoundingBox& otherBox) {
        lowerLeft = LayoutCoord(std::min(lowerLeft.x, otherBox.lowerLeft.x), std::min(lowerLeft.y, otherBox.lowerLeft.y));
        upperRight = LayoutCoord(std::max(upperRight.x, otherBox.upperRight.x), std::max(upperRight.y, otherBox.upperRight.y));
        calculateCentroid();
    }

    void BoundingBox::addCoord(const LayoutCoord& newCoord) {
        lowerLeft = LayoutCoord(std::min(lowerLeft.x, newCoord.x), std::min(lowerLeft.y, newCoord.y));
        upperRight = LayoutCoord(std::max(upperRight.x, newCoord.x), std::max(upperRight.y, newCoord.y));    
        calculateCentroid();        
    }

    bool BoundingBox::isCloseTo(const BoundingBox& otherBox, float distanceThreshold) const {
        // log_info("dataflow", "our center {} other center {} distance {} threshold {}", centroid.toString(), otherBox.centroid.toString(), coordDistance(centroid, otherBox.centroid), distanceThreshold);
        return (coordDistance(centroid, otherBox.centroid) < distanceThreshold);
    }

    float BoundingBox::edgeDistanceTo(const BoundingBox& otherBox) const {
        const float dx = std::max({static_cast<float>(lowerLeft.x - otherBox.upperRight.x), static_cast<float>(otherBox.lowerLeft.x - upperRight.x), 0.0f});
        const float dy = std::max({static_cast<float>(lowerLeft.y - otherBox.upperRight.y), static_cast<float>(otherBox.lowerLeft.y - upperRight.y), 0.0f});
        return std::sqrt(dx * dx + dy * dy);
    }
}

