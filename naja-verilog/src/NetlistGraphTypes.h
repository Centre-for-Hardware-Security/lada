#include <string>
#include <vector>
#include <tuple>
#include <map>
#include <set>
#include <unordered_map>

#ifndef __NETLISTGRAPH_TYPES_H
#define __NETLISTGRAPH_TYPES_H

namespace re_registers { 
  enum GenericGateType {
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

    UNKNOWN
  };

  struct GateNode {
    GateNode() = default;
    GateNode(const std::string& gateType): type(gateType) {}
    GateNode(const std::string& gateType, const std::string& gateName, const GenericGateType& genericName): type(gateType), name(gateName), genericType(genericName) {}
    GateNode(const std::string& gateName, const GenericGateType& genericName): name(gateName), genericType(genericName) {}

    std::string type;
    GenericGateType genericType;
    std::string name;

    // Port name, connected gate
    std::vector<std::tuple<std::string, GateNode*>> inGates;
    std::vector<std::tuple<std::string, GateNode*>> outGates;
  };

  struct NetEdge {
    NetEdge() = default;
    NetEdge(const std::string& netName): name(netName) {}

    std::string name;
    // Port name, connected gate name
    // Gates in which the net is connected to an input port
    std::vector<std::tuple<std::string, std::string>> inGates;
    // Gates in which the net is connected to an output port 
    std::vector<std::tuple<std::string, std::string>> outGates;
  };

  class NetlistGraph {
    public:
      NetlistGraph() = default;

      std::unordered_map<std::string, GateNode> gates;

      // Net name, port name, gate 
      std::unordered_map<std::string, NetEdge> nets;

      void constructGraphConnections();

      void printGraph();

      void printNumberOfGates();
    private:      
      std::string_view genericToString(GenericGateType g);
  };
} 

#endif