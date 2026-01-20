#include <iostream>
#include <string>

#include "VerilogConstructor.h"
#include "VerilogTypes.h"
#include "NetlistGraphTypes.h"
#include "ParseNetlist.h"

namespace nv = naja::verilog;

using namespace std;

namespace re_registers {
  
  // Modification of NajaVerilogSnippet
  void ParseNetlist::startInstantiation(const nv::Identifier& model) {
    // std::cout << "startInstantiation: " << model.getString() << std::endl;
    currentNode = GateNode(model.getString());
  }

  void ParseNetlist::addInstance(const nv::Identifier& instance) {
    // std::cout << "addInstance: " << instance.getString() << std::endl;
    currentNode.name = instance.getString();
  }

  void ParseNetlist::addInstanceConnection(const nv::Identifier& port, const nv::Expression& expression) {
    // std::cout << "addInstanceConnection: " << port.getString() << ": " << expression.getString() << std::endl;
    NetEdge currentEdge = NetEdge(expression.getString());
    if (outputPorts.count(port.getString())) {
      currentEdge.outGates.push_back(std::make_tuple(port.getString(), currentNode));
    }
    else {
      currentEdge.inGates.push_back(std::make_tuple(port.getString(), currentNode));
    }
    circuitGraph.nets[expression.getString()] = currentEdge;  
  }

  void ParseNetlist::printGraph() {
    for (const GateNode& gate : circuitGraph.gates) {
      std::cout << "Gate: " << gate.name << " Type: " << gate.type << std::endl;
    }
    for (const auto& netPair : circuitGraph.nets) {
      const NetEdge& net = netPair.second;
      std::cout << "Net: " << net.name << std::endl;

      for (const auto& inGateTuple : net.inGates) {
          const std::string& portName = std::get<0>(inGateTuple);
          const GateNode& gate = std::get<1>(inGateTuple);
          std::cout << "  Input Port: " << portName << " from Gate: " << gate.name << std::endl;
      }

      for (const auto& outGateTuple : net.outGates) {
          const std::string& portName = std::get<0>(outGateTuple);
          const GateNode& gate = std::get<1>(outGateTuple);
          std::cout << "  Output Port: " << portName << " to Gate: " << gate.name << std::endl;
      }
    }
  }

  NetlistGraph ParseNetlist::getNetlistGraph() const {
    return circuitGraph;
  }

  // void ParseNetlist::startModule(const nv::Identifier& id) {
  //   std::cout << "Construct Module: " << id.getDescription() << std::endl;
  // }
  // void ParseNetlist::moduleInterfaceSimplePort(const nv::Identifier& port) {
  //   std::cout << "Simple Port: " << port.getString() << std::endl;
  // }
  // void ParseNetlist::moduleInterfaceCompletePort(const nv::Port& port) {
  //   std::cout << "Complete Port: " << port.getString() << std::endl;
  // }
  // void ParseNetlist::moduleImplementationPort(const nv::Port& port) {
  //   std::cout << "Construct Port: " << port.getString() << std::endl;
  // }
  // void ParseNetlist::endInstantiation() {
  //   std::cout << "endInstantiation" << std::endl; 
  // }
  // void ParseNetlist::addParameterAssignment(const nv::Identifier& parameter, const nv::Expression& expression) {
  //   std::cout << "addParameterAssignment: " << parameter.getString() << ": " <<  expression.getString() << std::endl;
  // }
  // // virtual void ParseNetlist::addDefParameterAssignment(
  // //   const nv::Identifiers& hierarchicalParameter,
  // //   const nv::ConstantExpression& expression) {
  // //   std::ostringstream oss;
  // //   for (size_t i = 0; i < hierarchicalParameter.size(); i++) {
  // //     oss << hierarchicalParameter[i].getString();
  // //     if (i < hierarchicalParameter.size() - 1) {
  // //       oss << ".";
  // //     }
  // //   }
  // //   std::cout << "addDefParameterAssignment: "
  // //     << oss.str()
  // //     << ": " << expression.getString() << std::endl;
  // // }
  // void ParseNetlist::endModule() {
  //   std::cout << "endModule" << std::endl; 
  // }
 
};




