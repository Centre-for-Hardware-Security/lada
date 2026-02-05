#include <iostream>
#include <string>
#include <vector>
#include <tuple>
#include <map>
#include <set>
#include <ostream>

#include "NetlistGraphTypes.h"
#include "ParseNetlist.h"

namespace re_registers {
  void NetlistGraph::constructGraphConnections() {
    for (const auto& netPair : nets) {
      const NetEdge& net = netPair.second;
      
      std::string outPortName;
      CircuitNode* outGate;
      std::string inPortName;
      CircuitNode* inGate;

      // Use the wires' stored I/O information to construct connections between gates in the graph 
      for (const auto& outGateTuple : net.outGates) {
        for (const auto& inGateTuple : net.inGates) {
          outPortName = std::get<0>(outGateTuple);
          outGate = std::get<1>(outGateTuple);
          inPortName = std::get<0>(inGateTuple);
          inGate = std::get<1>(inGateTuple);

          inGate->inGates.push_back(std::make_tuple(inPortName, outGate));

          outGate->outGates.push_back(std::make_tuple(outPortName, inGate));          
        }
      }
    }
  }

  // Print the graph to the console    
  void NetlistGraph::printGraph() {
    for (const auto& gatePair : gates) {
      const GateNode& gate = gatePair.second;
      std::cout << "Gate: " << gate.name << " Type: " << gate.type << " Generic: " << genericToString(gate.genericType) << std::endl; // << " ID: " << addressof(gate)
      std::cout << "  Input Connections:" << std::endl;
      for (const auto& inGateTuple : gate.inGates) {
          const std::string& portName = std::get<0>(inGateTuple); 
          CircuitNode* connectedGate = std::get<1>(inGateTuple);
          std::cout << "    Port: " << portName << " from Gate: " << connectedGate->name << " " << std::endl;
      }
      std::cout << "  Output Connections:" << std::endl;
      for (const auto& outGateTuple : gate.outGates) {
          const std::string& portName = std::get<0>(outGateTuple);
          CircuitNode* connectedGate = std::get<1>(outGateTuple);
          std::cout << "    Port: " << portName << " to Gate: " << connectedGate->name << " " << std::endl;
      }
    }
  }

  void NetlistGraph::printNumberOfGates() {
    std::cout << "Total number of gates in the graph: " << gates.size() << std::endl;
  }

  std::string_view NetlistGraph::genericToString(GenericType g) {
    switch (g) {
      case GenericType::INV:     return "INV";
      case GenericType::BUF:     return "BUF";

      case GenericType::AND:     return "AND";
      case GenericType::OR:      return "OR";
      case GenericType::NAND:    return "NAND";
      case GenericType::NOR:     return "NOR";
      case GenericType::XOR:     return "XOR";
      case GenericType::XNOR:    return "XNOR";

      case GenericType::AOI:     return "AOI";
      case GenericType::OAI:     return "OAI";
      case GenericType::AO:      return "AO";
      case GenericType::OA:      return "OA";
      case GenericType::MAJ:     return "MAJ";

      case GenericType::HA:      return "HA";
      case GenericType::FA:      return "FA";

      case GenericType::DFF:     return "DFF";
      case GenericType::LATCH:   return "LATCH";
      case GenericType::SDFF:    return "SDFF";

      case GenericType::CLKINV:  return "CLKINV";
      case GenericType::TBUF:    return "TBUF";
      case GenericType::TIEHI:   return "TIEHI";
      case GenericType::TIELO:   return "TIELO";

      case GenericType::UNKNOWN: return "UNKNOWN";
    }
    return "UNKNOWN";
  }
}

// Print enums (particularly, the generic gate type)
    // std::ostream& operator<<(std::ostream& out, const GenericType value){
    //     return out << [value]{
    //     #define PROCESS_VAL(p) case(p): return #p;
    //         switch(value){
    //             PROCESS_VAL(INV);     
    //             PROCESS_VAL(BUF);     
    //             PROCESS_VAL(AND);
    //             PROCESS_VAL(OR);
    //             PROCESS_VAL(NAND);
    //             PROCESS_VAL(NOR);
    //             PROCESS_VAL(XOR);
    //             PROCESS_VAL(XNOR);
    //             PROCESS_VAL(AOI);
    //             PROCESS_VAL(OAI);
    //             PROCESS_VAL(MUX);
    //             PROCESS_VAL(MAJ);
    //             PROCESS_VAL(AO);
    //             PROCESS_VAL(OA);
    //             PROCESS_VAL(HA);
    //             PROCESS_VAL(FA);
    //             PROCESS_VAL(DFF);
    //             PROCESS_VAL(DFFR);
    //             PROCESS_VAL(DFFS);
    //             PROCESS_VAL(DFFSR);
    //             PROCESS_VAL(LATCH);
    //             PROCESS_VAL(SDFF);
    //             PROCESS_VAL(SDLATCH);
    //             PROCESS_VAL(CLKBUF);
    //             PROCESS_VAL(ICG);
    //             PROCESS_VAL(ISO);
    //             PROCESS_VAL(LEVELSHIFTER);
    //             PROCESS_VAL(UNKNOWN);     
    //         }
    //     #undef PROCESS_VAL
    //     };
    // }