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

  // Return the circuit graph, specifically, the pointer for memory efficiency (?)
  NetlistGraph* ParseNetlist::getNetlistGraph() {
    return &circuitGraph;
  } 
}




