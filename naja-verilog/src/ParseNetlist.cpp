#include <iostream>
#include <string>

#include "VerilogConstructor.h"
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

    // firstTwoChars = instanceName.substr(0,2);
    firstChar = std::toupper(instanceName[0]);
    firstTwoChars = instanceName.substr(0,2);
    firstThreeChars = instanceName.substr(0,3);

    // Convert the cell library type to the generic gate type
    switch (firstChar) {
    // Mostly inverters
    case 'I': {
      if (firstThreeChars == "INV") { instanceGenericType = GenericGateType::INV; break; }
      if (firstThreeChars == "ICG") { instanceGenericType = GenericGateType::ICG; break; }
      // if (firstThreeChars == "ISO") { instanceGenericType = GenericGateType::ISO; break; }
      else { instanceGenericType = GenericGateType::UNKNOWN; break; }
    }
    // Buffers
    case 'B': {
      if (firstThreeChars == "BUF") { instanceGenericType = GenericGateType::BUF; break; }
      // TBUF ?
      else { instanceGenericType = GenericGateType::UNKNOWN; break; }
    }
    // AND vs AOI vs AO...
    case 'A': {      
      if (firstThreeChars == "AND") { instanceGenericType = GenericGateType::AND; break; }
      if (firstThreeChars == "AOI") { instanceGenericType = GenericGateType::AOI; break; }
      if (firstTwoChars == "AO") { instanceGenericType = GenericGateType::AO; break; }
      else { instanceGenericType = GenericGateType::UNKNOWN; break; }
    }
    // OR vs OAI vs OA...
    case 'O': {      
      if (firstTwoChars == "OR") { instanceGenericType = GenericGateType::OR; break; }
      if (firstThreeChars == "OAI") { instanceGenericType = GenericGateType::OAI; break; }
      if (firstTwoChars == "OA") { instanceGenericType = GenericGateType::OA; break; }
      else { instanceGenericType = GenericGateType::UNKNOWN; break; }
    }
    // NAND, NOR
    case 'N': {      
      if (firstThreeChars == "NAN") { instanceGenericType = GenericGateType::NAND; break; }
      if (firstThreeChars == "NOR") { instanceGenericType = GenericGateType::NOR; break; }
      else { instanceGenericType = GenericGateType::UNKNOWN; break; }
    }
    // XOR, XNOR
    case 'X': {      
      if (firstThreeChars == "XOR") { instanceGenericType = GenericGateType::XNOR; break; }
      if (firstThreeChars == "XNO") { instanceGenericType = GenericGateType::XOR; break; }
      else { instanceGenericType = GenericGateType::UNKNOWN; break; }
    }
    // DFF, DLATCH
    case 'D': {      
      if (firstThreeChars == "DFF") { instanceGenericType = GenericGateType::DFF; break; }
      // DFFR and DFFS? 
      // Not sure if this is the right latch term
      if (firstThreeChars == "DLL") { instanceGenericType = GenericGateType::LATCH; break; }
      else { instanceGenericType = GenericGateType::UNKNOWN; break; }
    }
    // MUX, MAX
    case 'M': {
      if (firstThreeChars == "MUX") { instanceGenericType = GenericGateType::MUX; break; }
      if (firstThreeChars == "MAJ") { instanceGenericType = GenericGateType::MAJ; break; }
      else { instanceGenericType = GenericGateType::UNKNOWN; break; }
    }
    // TIEHI/TIELO
    // case 'T': {      
    //   if (s.size() >= 5 && std::toupper([1])=='I' && std::toupper([2])=='E' && std::toupper([3])=='H') instanceGenericType = GenericGateType::TIEHI;
    //   if (s.size() >= 5 && std::toupper([1])=='I' && std::toupper([2])=='E' && std::toupper([3])=='L') instanceGenericType = GenericGateType::TIELO;
    //   instanceGenericType = GenericGateType::UNKNOWN;
    // }

    default:
      instanceGenericType = GenericGateType::UNKNOWN;
  }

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




