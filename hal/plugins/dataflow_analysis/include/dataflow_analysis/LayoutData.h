#pragma once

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
            std::unordered_map<std::string, LayoutCoord> loadLayoutCsv(const std::filesystem::path& csv_path);
        private:
            std::unordered_map<std::string, LayoutCoord> gateNameToCoord;
    }; 
}