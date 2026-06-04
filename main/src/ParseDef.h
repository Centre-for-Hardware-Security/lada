#pragma once

#include <string>
#include <unordered_map>

namespace re_registers {

struct CellCoord {
    std::string cellType;
    int x;
    int y;
    std::string orient;
};

class ParseDef {
public:
    ParseDef() = default;
    void readCellCoords(const std::string& defPath);
    void printCellCoords() const;
    std::unordered_map<std::string, CellCoord>* getCellCoords();
    void saveFFCellCoords(const std::string& filename);

private:
    std::unordered_map<std::string, CellCoord> cellCoords_;
    bool startsWith(std::string_view s, const char* prefix);
};

}