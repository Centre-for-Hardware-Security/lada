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

private:
    std::unordered_map<std::string, CellCoord> cellCoords_;
};

}