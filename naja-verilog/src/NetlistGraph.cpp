#include <iostream>
#include <string>
#include <vector>
#include <tuple>
#include <map>
#include <set>

#include "NetlistGraphTypes.h"
#include "ParseNetlist.h"

namespace re_registers {
    void NetlistGraph::constructGraphConnections() {
        for (const auto& netPair : nets) {
            const NetEdge& net = netPair.second;
            
            std::string outPortName;
            std::string outGate;
            std::string inPortName;
            std::string inGate;

            // Use the wires' stored I/O information to construct connections between gates in the graph 
            for (const auto& outGateTuple : net.outGates) {
                for (const auto& inGateTuple : net.inGates) {
                    outPortName = std::get<0>(outGateTuple);
                    outGate = std::get<1>(outGateTuple);
                    inPortName = std::get<0>(inGateTuple);
                    inGate = std::get<1>(inGateTuple);

                    gates[inGate].inGates.push_back(std::make_tuple(inPortName, &gates[outGate]));

                    gates[outGate].outGates.push_back(std::make_tuple(outPortName, &gates[inGate]));          
                }
            }
        }
    }

    // Print the graph to the console    
    void NetlistGraph::printGraph() {
        for (const auto& gatePair : gates) {
            const GateNode& gate = gatePair.second;
            std::cout << "Gate: " << gate.name << " Type: " << gate.type << std::endl; // << " ID: " << addressof(gate)
            std::cout << "  Input Connections:" << std::endl;
            for (const auto& inGateTuple : gate.inGates) {
                const std::string& portName = std::get<0>(inGateTuple); 
                GateNode* connectedGate = std::get<1>(inGateTuple);
                std::cout << "    Port: " << portName << " from Gate: " << connectedGate->name << " " << std::endl;
            }
            std::cout << "  Output Connections:" << std::endl;
            for (const auto& outGateTuple : gate.outGates) {
                const std::string& portName = std::get<0>(outGateTuple);
                GateNode* connectedGate = std::get<1>(outGateTuple);
                std::cout << "    Port: " << portName << " to Gate: " << connectedGate->name << " " << std::endl;
            }
        }
    }
}