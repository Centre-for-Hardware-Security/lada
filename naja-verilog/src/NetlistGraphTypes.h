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

    // Have to add this because of the new LogicVertex super class
    NET,

    UNKNOWN
  };

  // Superclass used in RELIC implementation 
  struct LogicVertex {
    LogicVertex() = default;
    LogicVertex(const GenericGateType& genericName): genericType(genericName) {}

    // Port name, connected gate name 
    std::vector<std::tuple<std::string, LogicVertex*>> inGates;
    std::vector<std::tuple<std::string, LogicVertex*>> outGates;
    GenericGateType genericType;
  };

  struct GateNode : LogicVertex {
    GateNode() = default;
    GateNode(const std::string& gateType): type(gateType) {}
    GateNode(const std::string& gateType, const std::string& gateName, const GenericGateType& genericName): type(gateType), name(gateName), LogicVertex(genericName) {}
    GateNode(const std::string& gateName, const GenericGateType& genericName): name(gateName), LogicVertex(genericName) {}

    std::string type;
    // GenericGateType genericType;
    std::string name;
    int numID;

    // Port name, connected gate
    // std::vector<std::tuple<std::string, GateNode*>> inGates;
    // std::vector<std::tuple<std::string, GateNode*>> outGates;
  };

  struct NetEdge : LogicVertex {
    NetEdge() = default;
    NetEdge(const std::string& netName): name(netName) {}

    int numID;
    std::string name;

    // // Port name, connected gate name
    // // Gates in which the net is connected to an input port
    // std::vector<std::tuple<std::string, int>> inGates;
    // // Gates in which the net is connected to an output port 
    // std::vector<std::tuple<std::string, int>> outGates;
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
      std::string_view genericToString(GenericGateType g);
  };
} 

#endif