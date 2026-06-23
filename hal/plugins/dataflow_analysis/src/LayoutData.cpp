#include "dataflow_analysis/LayoutData.h"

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
            gateNameToCoord[gateNameToId[instanceName]] = LayoutCoord{std::stoi(strX), std::stoi(strY)};
        }

        log_info("dataflow", "loaded {} layout coordinate entries from '{}'.", gateNameToCoord.size(), csvPath.string());

        return gateNameToCoord;
    }
}