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
    }; // Could add in the cell type to the first element if you wish 

    // Only created this class so the code would be partitioned separately from plugin_dataflow.cpp
    class LayoutMap {
        public:
            LayoutMap() = default;
            std::unordered_map<u32, LayoutCoord> loadLayoutCsv(const std::filesystem::path& csvPath, std::unordered_map<std::string, u32>& gateNameToId);
        private:
            std::unordered_map<u32, LayoutCoord> gateNameToCoord;
    }; 
}