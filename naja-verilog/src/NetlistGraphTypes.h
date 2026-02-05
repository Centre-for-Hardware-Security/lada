#include <string>
#include <vector>
#include <tuple>
#include <map>
#include <set>
#include <unordered_map>

#ifndef __NETLISTGRAPH_TYPES_H
#define __NETLISTGRAPH_TYPES_H

namespace re_registers { 
  enum GenericType {
    // Basic combinational
    INV,
    BUF,

    AND,
    OR,
    NAND,
    NOR,
    XOR,
    XNOR,

    // Complex combinational
    AOI,   // includes AOI, A2O...I
    OAI,   // includes OAI, O2A...I
    AO,    
    OA,    
    MUX, 
    MAJ,   // MAJ, MAJI

    // Arithmetic
    HA,
    FA,

    // Sequential
    DFF,     // DFF
    LATCH,   // DHL, DLL

    // Scan sequential
    SDFF,    // SDFH

    // Clock / special
    CLKINV,  // CKINV
    TBUF,    // TBUF
    TIEHI,   // TIEHI
    TIELO,   // TIELO

    // Have to add this because of the new CircuitNode super class
    NET,

    UNKNOWN
  };

  // Superclass used in RELIC implementation 
  // 
  struct CircuitNode {
    CircuitNode() = default;
    CircuitNode(const std::string inputName, const GenericType& genericName): name(inputName), genericType(genericName) {}

    // Port name, connected gate name 
    std::vector<std::string> inPorts;
    std::vector<std::string> outPorts;
    std::vector<CircuitNode*> inGates;
    std::vector<CircuitNode*> outGates;

    std::string name;
    GenericType genericType;
    int numID;
  };

  struct GateNode : CircuitNode {
    GateNode() = default;
    GateNode(const std::string& gateType): type(gateType) {}
    GateNode(const std::string& gateType, const std::string& gateName, const GenericType& genericName): type(gateType), CircuitNode(gateName, genericName) {}
    GateNode(const std::string& gateName, const GenericType& genericName): CircuitNode(gateName, genericName) {}

    // "Complex" cell library type, the full name
    std::string type;
  };

  struct NetEdge : CircuitNode {
    NetEdge() = default;

    int similarPairs = 0;
  };

  class NetlistGraph {
    public:
      NetlistGraph() = default;

      std::unordered_map<int, GateNode> gates;

      // Net name, port name, gate 
      std::unordered_map<std::string, NetEdge> nets;

      void constructGraphConnections();

      void printGraph();

      void printNumberOfGates();
    private:      
      std::string_view genericToString(GenericType g);
  };
} 

#endif