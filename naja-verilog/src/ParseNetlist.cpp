#include <iostream>
#include <string>

#include "VerilogConstructor.h"
#include "VerilogTypes.h"
#include "NetlistGraphTypes.h"
#include "ParseNetlist.h"

namespace nv = naja::verilog;

using namespace std;

namespace re_registers {
  
  // Modification of NajaVerilogSnippet
  // Add nets and gates to the graph as the parser calls these methods   
  void ParseNetlist::startInstantiation(const nv::Identifier& model) {
    instanceType = model.getString();
    connectedNets.clear();
    connectedPorts.clear(); 
  }

  // Store gate name (to add it later to the circuit graph)
  void ParseNetlist::addInstance(const nv::Identifier& instance) {
    instanceName = instance.getString();
  }  

  // Store net and port names (to add them later to the circuit graph)
  void ParseNetlist::addInstanceConnection(const nv::Identifier& port, const nv::Expression& expression) {
    connectedNets.push_back(expression.getString());
    connectedPorts.push_back(port.getString());
  }

  // Now that we have all the net and gate information, add the gate to its corresponding hash map, and add the net connected gate info 
  void ParseNetlist::endInstantiation() {
    currentNode = GateNode(instanceType, instanceName);
    circuitGraph.gates[instanceName] = currentNode;

    for (int i = 0; i < connectedPorts.size(); i++) {
      if (outputPorts.count(connectedPorts[i])) {
        circuitGraph.nets[connectedNets[i]].outGates.push_back(std::make_tuple(connectedPorts[i], instanceName));
      }
      else {
        circuitGraph.nets[connectedNets[i]].inGates.push_back(std::make_tuple(connectedPorts[i], instanceName));
      }
      if (circuitGraph.nets[connectedNets[i]].name.empty()) {
        circuitGraph.nets[connectedNets[i]].name = connectedNets[i];
      }
    }
  }

  // Use the wires' stored I/O information to construct connections between gates in the graph 
  void ParseNetlist::constructGraphConnections() {
    for (const auto& netPair : circuitGraph.nets) {
      const NetEdge& net = netPair.second;
      
      std::string outPortName;
      std::string outGate;
      std::string inPortName;
      std::string inGate;
      for (const auto& outGateTuple : net.outGates) {
        for (const auto& inGateTuple : net.inGates) {
          outPortName = std::get<0>(outGateTuple);
          outGate = std::get<1>(outGateTuple);
          inPortName = std::get<0>(inGateTuple);
          inGate = std::get<1>(inGateTuple);

          circuitGraph.gates[inGate].inGates.push_back(std::make_tuple(inPortName, &circuitGraph.gates[outGate]));

          circuitGraph.gates[outGate].outGates.push_back(std::make_tuple(outPortName, &circuitGraph.gates[inGate]));          
        }
      }
    }
  }

  // Print the graph to the console
  void ParseNetlist::printGraph() {
    for (const auto& gatePair : circuitGraph.gates) {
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

  // Return the circuit graph, specifically, the pointer for memory efficiency (?)
  NetlistGraph* ParseNetlist::getNetlistGraph() {
    return &circuitGraph;
  } 
};




