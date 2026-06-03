// Parser from https://github.com/asyncvlsi/lefdef

#include "ParseDef.h"

#include <cstdio>
#include <cstring>
#include <iostream>
#include <stdexcept>

#include "defrReader.hpp"
#include "defiComponent.hpp"

namespace re_registers {

static std::unordered_map<std::string, CellCoord>* activeCellCoords = nullptr;

static int componentCallback(defrCallbackType_e type, defiComponent* component, void*) {
    if (type != defrComponentCbkType) {
        return 2;
    }

    if (activeCellCoords == nullptr) {
        return 1;
    }

    CellCoord coord;
    coord.cellType = component->name();
    coord.x = component->placementX();
    coord.y = component->placementY();

    const char* orient = component->placementOrientStr();
    if (orient != nullptr) {
        coord.orient = orient;
    }

    (*activeCellCoords)[component->id()] = coord;

    return 0;
}

void ParseDef::readCellCoords(const std::string& defPath) {
    FILE* file = fopen(defPath.c_str(), "r");

    defrInit();
    defrSetComponentCbk(componentCallback);

    activeCellCoords = &cellCoords_;

    int status = defrRead(file, defPath.c_str(), nullptr, 0);

    activeCellCoords = nullptr;

    fclose(file);
    defrClear();

    if (status != 0) {
        throw std::runtime_error("DEF parser failed on file: " + defPath);
    }
}

void ParseDef::printCellCoords() const {
    for (const auto& [instName, coord] : cellCoords_) {
        std::cout << instName << " "
                  << coord.cellType << " "
                  << coord.x << " "
                  << coord.y << " "
                  << coord.orient << "\n";
    }
}

}