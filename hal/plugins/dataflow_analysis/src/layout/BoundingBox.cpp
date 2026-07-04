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
        if (debugMode) {
            log_info("dataflow", "Box 1: {}. Box 2: {}. New Box: {}", box1.toString(), box2.toString(), testBox.toString());
            log_info("dataflow", "Area 1: {}. Area 2: {}. New Area: {}", box1.area, box2.area, testBox.area);
            log_info("dataflow", "Area Ratio 1: {}. Area Ratio 2: {}.", areaRatio1, areaRatio2);
        }

        // Threshold is hard-coded unfortunately 
        return !(areaRatio1 > threshold || areaRatio2 > threshold);
    }

    // Constructors
    // Constructor that creates bounding box from two coords, assumed to be the lower left and upper right (in that sequences)
    BoundingBox::BoundingBox(const LayoutCoord& lowerLeftCoord, const LayoutCoord& upperRightCoord) {
        lowerLeft = LayoutCoord(lowerLeftCoord);
        upperRight = LayoutCoord(upperRightCoord);
        calculateArea();
    }
    // Constructor that creates bounding box from just one coord
    BoundingBox::BoundingBox(const LayoutCoord& firstCoord) {
        lowerLeft = LayoutCoord(firstCoord);
        upperRight = LayoutCoord(firstCoord);
        area = -1; // Single point will have invalid area 
    }

    // Object Methods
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

    void BoundingBox::addBox(const BoundingBox& otherBox) {
        lowerLeft = LayoutCoord(std::min(lowerLeft.x, otherBox.lowerLeft.x), std::min(lowerLeft.y, otherBox.lowerLeft.y));
        upperRight = LayoutCoord(std::max(upperRight.x, otherBox.upperRight.x), std::max(upperRight.y, otherBox.upperRight.y));
    }

    void BoundingBox::addCoord(const LayoutCoord& newCoord) {
        lowerLeft = LayoutCoord(std::min(lowerLeft.x, newCoord.x), std::min(lowerLeft.y, newCoord.y));
        upperRight = LayoutCoord(std::max(upperRight.x, newCoord.x), std::max(upperRight.y, newCoord.y));            
    }
}

