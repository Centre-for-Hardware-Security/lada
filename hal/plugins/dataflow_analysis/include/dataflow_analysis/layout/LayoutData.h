#pragma once

#include "hal_core/defines.h"

#include <filesystem>
#include <string>
#include <unordered_map>

namespace hal::dataflow
{
    struct LayoutCoord {
        int x;
        int y;
        std::string toString() const;
        LayoutCoord(int xIn, int yIn) : x(xIn), y(yIn) {};
        LayoutCoord(const LayoutCoord& coordIn);
        LayoutCoord() = default;
    }; // Could add in the cell type to the first element if you wish 

    // Related static methods that don't belong to any particular object but are related to the project 
    float coordDistance(const LayoutCoord& coord1, const LayoutCoord& coord2);

    u64 getPairKeyIndex(u32 id1, u32 id2);

    // Only created this class so the code would be partitioned separately from plugin_dataflow.cpp
    class LayoutMap {
        public:
            LayoutMap() = default;
            std::unordered_map<u32, LayoutCoord> loadLayoutCsv(const std::filesystem::path& csvPath, std::unordered_map<std::string, u32>& gateNameToId);
        private:
            std::unordered_map<u32, LayoutCoord> gateNameToCoord;
    }; 
}