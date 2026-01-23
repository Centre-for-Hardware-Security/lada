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
    private:      
  };
} 

#endif