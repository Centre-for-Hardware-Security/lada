#include "dataflow_analysis/layout/LayoutData.h"

#include "hal_core/utilities/log.h"

#include <fstream>
#include <sstream>

namespace hal::dataflow {
    namespace {
        // Trim whitespace from string 
        void trim(std::string& s) {
            const auto start = s.find_first_not_of(" \t\r\n");
            if (start == std::string::npos)
            {
                s.clear();
                return;
            }

            const auto end = s.find_last_not_of(" \t\r\n");
            s.erase(end + 1);
            s.erase(0, start);
        }
    }

    LayoutCoord::LayoutCoord(const LayoutCoord& coordIn) {
        this->x = coordIn.x;
        this->y = coordIn.y;
    }

    std::string LayoutCoord::toString() const {
        std::ostringstream oss;
        oss << "(" << this->x << " " << this->y << ")";
        return oss.str();
    }

    // Compute Euclidean distance between coordinates
    float coordDistance(const LayoutCoord& coord1, const LayoutCoord& coord2) {        
        float dx = static_cast<float>(coord1.x - coord2.x);
        float dy = static_cast<float>(coord1.y - coord2.y);
        return std::sqrt(dx * dx + dy * dy);
    }

    // Compute the index in triangular array (FF pair -> layout coordinate map)
    u64 getPairKeyIndex(u32 id1, u32 id2) {
        // Triangular array does not leave any positions open for FFs connected to themselves
        // Therefore, handle this edge case by returning an invalid index 
        if (id1 == id2) {
            return -1;
        }

        // Cantor pairing function
        u32 a = std::min(id1, id2);
        u32 b = std::max(id1, id2);

        // return ((a+b)*(a+b+1))/2 + b;
        return (static_cast<u64>(a) << 32) | b;

        // // HAL gate IDs start at 1, triangular array expects 0-based dense indices.
        // u32 a = id1 - 1;
        // u32 b = id2 - 1;

        // if (a > b)
        //     std::swap(a, b);

        // return static_cast<u64>(a) * target_gates.size() - static_cast<u64>(a) * (a + 1) / 2 + static_cast<u64>(b - a - 1);
    }

    // Read the csv of layout data and store the data in memory (in a dictionary)
    std::unordered_map<u32, LayoutCoord> LayoutMap::loadLayoutCsv(const std::filesystem::path& csvPath, std::unordered_map<std::string, u32>& gateNameToId) {
        // Read csv file of layout coordinates 
        std::ifstream ifs(csvPath);
        std::string line;

        // Skip past the header
        // Header: instanceName, cellType, x, y
        std::getline(ifs, line);

        // Iterate over entire csv 
        while (std::getline(ifs, line))
        {
            std::stringstream ss(line);
            std::string instanceName;
            std::string cellType;
            std::string strX;
            std::string strY;

            // Store the column data in variables
            std::getline(ss, instanceName, ',');
            std::getline(ss, cellType, ',');
            std::getline(ss, strX, ',');
            std::getline(ss, strY, ',');

            trim(instanceName);
            trim(cellType);
            trim(strX);
            trim(strY);

            // Store mapping of gate name to the layout coordinate
            gateNameToCoord[gateNameToId[instanceName]] = LayoutCoord(std::stoi(strX), std::stoi(strY));
        }

        log_info("dataflow", "loaded {} layout coordinate entries from '{}'.", gateNameToCoord.size(), csvPath.string());

        return gateNameToCoord;
    }
}