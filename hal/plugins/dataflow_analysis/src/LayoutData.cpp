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
    std::unordered_map<std::string, LayoutCoord> LayoutMap::loadLayoutCsv(const std::filesystem::path& csv_path) {
        std::unordered_map<std::string, LayoutCoord> layoutMap;

        // Read csv file of layout coordinates 
        std::ifstream ifs(csv_path);
        std::string line;

        // Skip past the header
        // Header: instance_name, cell_type, x, y
        std::getline(ifs, line);

        // Iterate over entire csv 
        while (std::getline(ifs, line))
        {
            std::stringstream ss(line);
            std::string instance_name;
            std::string cell_type;
            std::string x_str;
            std::string y_str;

            // Store the column data in variables
            std::getline(ss, instance_name, ',');
            std::getline(ss, cell_type, ',');
            std::getline(ss, x_str, ',');
            std::getline(ss, y_str, ',');

            trim(instance_name);
            trim(cell_type);
            trim(x_str);
            trim(y_str);

            // Store mapping of gate name to the layout coordinate
            gateNameToCoord[instance_name] = LayoutCoord{std::stoi(x_str), std::stoi(y_str)};
        }

        log_info("dataflow", "loaded {} layout coordinate entries from '{}'.", layoutMap.size(), csv_path.string());

        return layoutMap;
    }
}