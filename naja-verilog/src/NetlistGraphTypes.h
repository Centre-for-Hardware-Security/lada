#include <string>
#include <vector>
#include <tuple>
#include <map>
#include <set>

#ifndef __NETLISTGRAPH_TYPES_H
#define __NETLISTGRAPH_TYPES_H

namespace re_registers {
  class GateNode {
    public:
      GateNode() = default;
      GateNode(const std::string& gateType): type(gateType) {}

      std::string type;
      std::string name;
      // Port name, connected gate
      std::vector<std::tuple<std::string, GateNode>> inGates;
      std::vector<std::tuple<std::string, GateNode>> outGates;
  
    private:
  };

  struct NetEdge {
    NetEdge() = default;
    NetEdge(const std::string& netName): name(netName) {}

    std::string name;
    std::vector<std::tuple<std::string, GateNode>> inGates;
    std::vector<std::tuple<std::string, GateNode>> outGates;
  };

  class NetlistGraph {
    public:
      NetlistGraph() = default;

      std::vector<GateNode> gates;

      // Net name, port name, gate 
      std::map<std::string, NetEdge> nets;
    private:
      
  };
} 

#endif


// GateNode scrapped
// void setType(const std::string& gateType) {
//   type = gateType;
// }
// std::string getType() const {
//   return type;
// }
// void addConnectedGate(const std::string& portName, const GateNode& gate) {
//   connectedGates.push_back(std::make_tuple(portName, gate));
// }
// std::vector<std::tuple<std::string, GateNode>>& getConnectedGates() {
//   return connectedGates;
// }