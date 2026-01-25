#include <string>
#include <vector>
#include <tuple>
#include <map>
#include <set>

#ifndef __NETLISTGRAPH_TYPES_H
#define __NETLISTGRAPH_TYPES_H

namespace re_registers { 
  struct GateNode {
    GateNode() = default;
    GateNode(const std::string& gateType): type(gateType) {}
    GateNode(const std::string& gateType, const std::string& gateName): type(gateType), name(gateName) {}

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
    std::vector<std::tuple<std::string, std::string>> inGates;
    std::vector<std::tuple<std::string, std::string>> outGates;
  };

  class NetlistGraph {
    public:
      NetlistGraph() = default;

      std::map<std::string, GateNode> gates;

      // Net name, port name, gate 
      std::map<std::string, NetEdge> nets;

      void constructGraphConnections();

      void printGraph();

      void convertToAIG();
    private:      
  };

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

    // Complex combinational (common in stdcells)
    AOI,    // AND-OR-Invert family: AOI21/AOI22/AOI211/...
    OAI,    // OR-AND-Invert family: OAI21/OAI22/OAI211/...
    MUX,    // 2:1 mux and friends (MUX2/MUXI/...)
    MAJ,    // majority (if present)
    AO,     // AND-OR (non-inverting) if present
    OA,     // OR-AND (non-inverting) if present

    // Arithmetic (sometimes provided as cells)
    HA,     // half adder
    FA,     // full adder

    // Constants / special
    // TIEHI,
    // TIELO,

    // Sequential
    DFF,        // vanilla D flip-flop
    DFFR,       // async reset
    DFFS,       // async set
    DFFSR,      // async set+reset (if present)
    LATCH,      // level-sensitive latch (DLATCH)
    SDFF,       // scan DFF (if present)
    SDLATCH,    // scan latch (if present)

    // Clock / power management (common in libraries)
    CLKBUF,     // clock buffer / inverter specialized
    ICG,        // integrated clock gating (latch + and/or)
    ISO,  // isolation cell (if present)
    LEVELSHIFTER, // if present (more common in multi-VDD libs)

    // Catch-all
    UNKNOWN
  };
} 

#endif