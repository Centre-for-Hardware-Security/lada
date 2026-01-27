#include <iostream>
#include <string>

#include "NetlistGraphTypes.h"
#include "RELICImplementation.h"

namespace re_registers {

    // Convert netlist to AIG representation and merge wires 
    void RELICImplementation::preprocessNetlist(const NetlistGraph& netlistGraph) {
        int counter = 0;

        for (auto& gateTuple : netlistGraph.gates) {
            GateNode gate = gateTuple.second;

            switch (gate.genericType) {
                case GenericGateType::NAND:
                    netlistGraph.gates[""] = GateNode("", GenericGateType::AND);
                    netlistGraph.gates[""] = GateNode("", GenericGateType::INV);


                    break;
                default:
                    break;
            }

            counter++;
        }
    }

    // Main register identification algorithm, following fastRELIC and RELIC's description
    void RELICImplementation::identifyRegisters(const NetlistGraph& netlistGraph) {
        
        
    }



}