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

    // Have to add this because of the new LogicVertex super class
    NET,

    UNKNOWN
  };

  // Superclass used in RELIC implementation 
  struct LogicVertex {
    LogicVertex() = default;
    LogicVertex(const std::string inputName, const GenericType& genericName): name(inputName), genericType(genericName) {}

    // Port name, connected gate name 
    std::vector<std::tuple<std::string, LogicVertex*>> inGates;
    std::vector<std::tuple<std::string, LogicVertex*>> outGates;

    std::string name;
    GenericType genericType;
    int numID;
    // 1 - State, 0 - Data
    bool stateOrData; 
  };

  struct GateNode : LogicVertex {
    GateNode() = default;
    GateNode(const std::string& gateType): type(gateType) {}
    GateNode(const std::string& gateType, const std::string& gateName, const GenericType& genericName): type(gateType), LogicVertex(gateName, genericName) {}
    GateNode(const std::string& gateName, const GenericType& genericName): LogicVertex(gateName, genericName) {}

    // "Complex" cell library type, the full name
    std::string type;

    // GenericType genericType;
    // std::string name;
    // int numID;

    // Port name, connected gate
    // std::vector<std::tuple<std::string, GateNode*>> inGates;
    // std::vector<std::tuple<std::string, GateNode*>> outGates;
  };

  struct NetEdge : LogicVertex {
    NetEdge() = default;
    // NetEdge(const std::string& netName): name(netName) {}

    int similarPairs = 0;
    // std::vector<float> highlySimilarScores;

    // int numID;
    // std::string name;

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
      std::string_view genericToString(GenericType g);
  };
} 

#endif