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
      std::string inPortName;

      // Use the wires' stored I/O information to construct connections between gates in the graph 
      int i = 0;      
      for (CircuitNode* inGate : net.inGates) {
        inPortName = net.inPorts[i]; 
        int j = 0; 

        for (CircuitNode* outGate : net.outGates) {
          outPortName = net.outPorts[j];

          outGate->inGates.push_back(inGate);
          outGate->inPorts.push_back(outPortName);

          inGate->outGates.push_back(outGate);          
          inGate->outPorts.push_back(inPortName);
          j++;
        }
        i++;
      }
    }
  }

  // Print the graph to the console    
  void NetlistGraph::printGraph() {
    for (const auto& gatePair : gates) {
      const GateNode& gate = gatePair.second;
      std::cout << "Gate: " << gate.name << " Type: " << gate.type << " Generic: " << genericToString(gate.genericType) << " ID: " << gate.numID << std::endl; // << " ID: " << addressof(gate)
      std::cout << "  Input Connections:" << std::endl;
      int i = 0;
      for (CircuitNode* inGate : gate.inGates) {
          std::cout << "    Port: " << gate.inPorts[i] << " from Gate: " << inGate->name << " " << std::endl;
          i++;
      }

      i = 0;
      std::cout << "  Output Connections:" << std::endl;
      for (CircuitNode* outGate : gate.outGates) {
          std::cout << "    Port: " << gate.outPorts[i] << " to Gate: " << outGate->name << " " << std::endl;
          i++;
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