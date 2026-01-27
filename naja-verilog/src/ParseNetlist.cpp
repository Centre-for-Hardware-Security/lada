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
    instanceGenericType = classifyASAP7Cell(instanceType);
    if (instanceGenericType == GenericGateType::UNKNOWN) {
      std::cout << instanceType << std::endl;
    }
    connectedNets.clear();
    connectedPorts.clear(); 
  }

  // Store gate name (to add it later to the circuit graph)
  void ParseNetlist::addInstance(const nv::Identifier& instance) {
    instanceName = instance.getString();
    // std::cout << instanceName << std::endl;
  }  

  // Store net and port names (to add them later to the circuit graph)
  void ParseNetlist::addInstanceConnection(const nv::Identifier& port, const nv::Expression& expression) {
    connectedNets.push_back(expression.getString());
    connectedPorts.push_back(port.getString());
    // std::cout << "  " << port.getString() << " -> " << expression.getString() << std::endl;
  }

  // Now that we have all the net and gate information, add the gate to its corresponding hash map, and add the net connected gate info 
  void ParseNetlist::endInstantiation() {
    currentNode = GateNode(instanceType, instanceName, instanceGenericType);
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

  // Static methods for string comparison
  static char up(char c) {
    return static_cast<char>(std::toupper(static_cast<unsigned char>(c)));
  }

  static bool starts3(std::string_view s, char a, char b, char c) {
    return up(s[0])==a && up(s[1])==b && up(s[2])==c;
  }

  static bool starts4(std::string_view s, char a, char b, char c, char d) {
    return up(s[0])==a && up(s[1])==b && up(s[2])==c && up(s[3])==d;
  }

  static bool starts5(std::string_view s, char a, char b, char c, char d, char e) {
    return up(s[0])==a && up(s[1])==b && up(s[2])==c && up(s[3])==d && up(s[4])==e;
  }

  GenericGateType ParseNetlist::classifyASAP7Cell(std::string_view s) {
    if (s.empty()) return GenericGateType::UNKNOWN;
    switch (up(s[0])) {
        // INV
      case 'I':
        if (starts3(s, 'I','N','V')) return GenericGateType::INV;
        return GenericGateType::UNKNOWN;
      // BUF
      case 'B':
        if (starts3(s, 'B','U','F')) return GenericGateType::BUF;
        return GenericGateType::UNKNOWN;
      // HA, HB
      case 'H':  
        if (s.size() >= 2 && up(s[0])=='H' && up(s[1])=='A') return GenericGateType::HA;
        // HB* in ASAP7 behaves like a buffer family; classify as BUF
        if (s.size() >= 2 && up(s[0])=='H' && up(s[1])=='B') return GenericGateType::BUF;
        return GenericGateType::UNKNOWN;
      // FAx
      case 'F':  
        if (s.size() >= 2 && up(s[0])=='F' && up(s[1])=='A') return GenericGateType::FA;
        return GenericGateType::UNKNOWN;
      // MAJ, MAJI
      case 'M':  
        if (starts3(s, 'M','A','J')) return GenericGateType::MAJ;
        return GenericGateType::UNKNOWN;
      // XOR, XNOR
      case 'X':  
        if (starts4(s, 'X','N','O','R')) return GenericGateType::XNOR;
        if (starts3(s, 'X','O','R'))     return GenericGateType::XOR;
        return GenericGateType::UNKNOWN;
      // NAND, NOR
      case 'N':  
        if (starts4(s, 'N','A','N','D')) return GenericGateType::NAND;
        if (starts3(s, 'N','O','R'))     return GenericGateType::NOR;
        return GenericGateType::UNKNOWN;
      // AND, AOI, AO, A2O
      case 'A': {
        if (starts3(s, 'A','N','D')) return GenericGateType::AND;
        if (starts3(s, 'A','O','I')) return GenericGateType::AOI;
        if (s.size() >= 2 && up(s[0])=='A' && up(s[1])=='O') return GenericGateType::AO;
        // ASAP7 also has A2O1A1I* / A2O1A1O1I* (complex AND/OR with inversion)
        // Treat these as AOI-family (complex gate with inverted output).
        if (starts3(s, 'A','2','O')) return GenericGateType::AOI;
        return GenericGateType::UNKNOWN;
      }
      // OR, OAI, OA, O2A
      case 'O': {
        if (s.size() >= 2 && up(s[0])=='O' && up(s[1])=='R') return GenericGateType::OR;
        if (starts3(s, 'O','A','I')) return GenericGateType::OAI;
        if (s.size() >= 2 && up(s[0])=='O' && up(s[1])=='A') return GenericGateType::OA;
        // O2A1O1I* (complex OR/AND with inversion) -> OAI-family
        if (starts3(s, 'O','2','A')) return GenericGateType::OAI;
        return GenericGateType::UNKNOWN;
      }
      // DFF (DFFASRHQN, DFFHQN), DHL, DLL
      case 'D': {
        if (starts3(s, 'D','F','F')) return GenericGateType::DFF;
        if (starts3(s, 'D','H','L')) return GenericGateType::LATCH;
        if (starts3(s, 'D','L','L')) return GenericGateType::LATCH;
        return GenericGateType::UNKNOWN;
      }
      // SDFH are scan DFFs 
      case 'S': {        
        if (starts4(s, 'S','D','F','H')) return GenericGateType::SDFF;
        return GenericGateType::UNKNOWN;
      }
      // CKINVDC (clock inverter variants)
      case 'C': {
        if (starts5(s, 'C','K','I','N','V')) return GenericGateType::CLKINV;
        return GenericGateType::UNKNOWN;
      }
      // TBUF, TIEHI, TIELO
      case 'T': {
        if (starts4(s, 'T','B','U','F')) return GenericGateType::TBUF;
        if (starts5(s, 'T','I','E','H','I')) return GenericGateType::TIEHI;
        if (starts5(s, 'T','I','E','L','O')) return GenericGateType::TIELO;
        return GenericGateType::UNKNOWN;
      }
      default:
        return GenericGateType::UNKNOWN;
    }
  }
}


// firstTwoChars = instanceName.substr(0,2);
    // firstChar = std::toupper(instanceName[0]);
    // firstTwoChars = instanceName.substr(0,2);
    // firstThreeChars = instanceName.substr(0,3);

    //   // Convert the cell library type to the generic gate type
    //   switch (firstChar) {
    //   // Mostly inverters
    //   case 'I': {
    //     if (firstThreeChars == "INV") { instanceGenericType = GenericGateType::INV; break; }
    //     if (firstThreeChars == "ICG") { instanceGenericType = GenericGateType::ICG; break; }
    //     // if (firstThreeChars == "ISO") { instanceGenericType = GenericGateType::ISO; break; }
    //     else { instanceGenericType = GenericGateType::UNKNOWN; break; }
    //   }
    //   // Buffers
    //   case 'B': {
    //     if (firstThreeChars == "BUF") { instanceGenericType = GenericGateType::BUF; break; }
    //     // TBUF ?
    //     else { instanceGenericType = GenericGateType::UNKNOWN; break; }
    //   }
    //   // AND vs AOI vs AO...
    //   case 'A': {      
    //     if (firstThreeChars == "AND") { instanceGenericType = GenericGateType::AND; break; }
    //     if (firstThreeChars == "AOI") { instanceGenericType = GenericGateType::AOI; break; }
    //     if (firstTwoChars == "AO") { instanceGenericType = GenericGateType::AO; break; }
    //     else { instanceGenericType = GenericGateType::UNKNOWN; break; }
    //   }
    //   // OR vs OAI vs OA...
    //   case 'O': {      
    //     if (firstTwoChars == "OR") { instanceGenericType = GenericGateType::OR; break; }
    //     if (firstThreeChars == "OAI") { instanceGenericType = GenericGateType::OAI; break; }
    //     if (firstTwoChars == "OA") { instanceGenericType = GenericGateType::OA; break; }
    //     else { instanceGenericType = GenericGateType::UNKNOWN; break; }
    //   }
    //   // NAND, NOR
    //   case 'N': {      
    //     if (firstThreeChars == "NAN") { instanceGenericType = GenericGateType::NAND; break; }
    //     if (firstThreeChars == "NOR") { instanceGenericType = GenericGateType::NOR; break; }
    //     else { instanceGenericType = GenericGateType::UNKNOWN; break; }
    //   }
    //   // XOR, XNOR
    //   case 'X': {      
    //     if (firstThreeChars == "XOR") { instanceGenericType = GenericGateType::XNOR; break; }
    //     if (firstThreeChars == "XNO") { instanceGenericType = GenericGateType::XOR; break; }
    //     else { instanceGenericType = GenericGateType::UNKNOWN; break; }
    //   }
    //   // DFF, DLATCH
    //   case 'D': {      
    //     if (firstThreeChars == "DFF") { instanceGenericType = GenericGateType::DFF; break; }
    //     // DFFR and DFFS? 
    //     // Not sure if this is the right latch term
    //     if (firstThreeChars == "DLL") { instanceGenericType = GenericGateType::LATCH; break; }
    //     else { instanceGenericType = GenericGateType::UNKNOWN; break; }
    //   }
    //   // MUX, MAX
    //   case 'M': {
    //     if (firstThreeChars == "MUX") { instanceGenericType = GenericGateType::MUX; break; }
    //     if (firstThreeChars == "MAJ") { instanceGenericType = GenericGateType::MAJ; break; }
    //     else { instanceGenericType = GenericGateType::UNKNOWN; break; }
    //   }
    //   // TIEHI/TIELO
    //   // case 'T': {      
    //   //   if (s.size() >= 5 && std::toupper([1])=='I' && std::toupper([2])=='E' && std::toupper([3])=='H') instanceGenericType = GenericGateType::TIEHI;
    //   //   if (s.size() >= 5 && std::toupper([1])=='I' && std::toupper([2])=='E' && std::toupper([3])=='L') instanceGenericType = GenericGateType::TIELO;
    //   //   instanceGenericType = GenericGateType::UNKNOWN;
    //   // }

    //   default:
    //     instanceGenericType = GenericGateType::UNKNOWN;
    // }