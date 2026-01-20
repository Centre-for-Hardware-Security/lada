#include <string>
#include <vector>
#include <tuple>
#include <map>

#ifndef __NETLISTGRAPH_TYPES_H
#define __NETLISTGRAPH_TYPES_H

namespace re_registers {

  class NetlistGraph {
    public:
      NetlistGraph() = default;

      std::vector<GateNode> gates;

      // Net name, port name, gate 
      std::map<std::string, std::tuple<std::string, GateNode>> netInGates;
      std::map<std::string, std::tuple<std::string, GateNode>> netOutGates;
    private:
      
  };

  class GateNode {
    public:
      GateNode(std::string& gateType): type(gateType) {}

      std::string type;
      // Port name, connected gate
      std::vector<std::tuple<std::string, GateNode>> inGates;
      std::vector<std::tuple<std::string, GateNode>> outGates;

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
  
    private:
  };

} 

#endif