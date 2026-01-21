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
  // Add nets and gates to the graph as the parser calls these methods   
  void ParseNetlist::startInstantiation(const nv::Identifier& model) {
    // currentNode = GateNode(model.getString());
    // nodePointer = &currentNode;
    instanceType = model.getString();
    connectedNets.clear();
    connectedPorts.clear(); 
  }

  void ParseNetlist::addInstance(const nv::Identifier& instance) {
    // nodePointer->name = instance.getString();
    // circuitGraph.gates.push_back(nodePointer);
    instanceName = instance.getString();
  }  

  void ParseNetlist::addInstanceConnection(const nv::Identifier& port, const nv::Expression& expression) {
    connectedNets.push_back(expression.getString());
    connectedPorts.push_back(port.getString());
    
    // std::cout << "  Port: " << port.getString() << std::endl;
    // for (const auto& tuple : circuitGraph.nets[expression.getString()].outGates) {
    //     std::cout << std::get<0>(tuple) << " and Gate: " << std::get<1>(tuple)->name << std::endl;
    //   }
    //   for (const auto& tuple : circuitGraph.nets[expression.getString()].inGates) {
    //     std::cout << std::get<0>(tuple) << " and Gate: " << std::get<1>(tuple)->name << std::endl;
    //   }
    // std::cout << std::endl;
  }

  void ParseNetlist::endInstantiation() {
    GateNode currentNode = GateNode(instanceType);
    currentNode.name = instanceName;
    circuitGraph.gates.push_back(&currentNode);
    GateNode* nodePointer = &currentNode;

    for (int i = 0; i < connectedPorts.size(); i++) {
      if (outputPorts.count(connectedPorts[i])) {
        circuitGraph.nets[connectedNets[i]].outGates.push_back(std::make_tuple(connectedPorts[i], nodePointer));
      }
      else {
        circuitGraph.nets[connectedNets[i]].inGates.push_back(std::make_tuple(connectedPorts[i], nodePointer));
      }
      if (circuitGraph.nets[connectedNets[i]].name.empty()) {
        circuitGraph.nets[connectedNets[i]].name = connectedNets[i];
      }
    }    

    // std::cout << "Net: " << expression.getString() << std::endl;
  }

  // Use the wires' stored I/O information to construct connections between gates in the graph 
  void ParseNetlist::constructGraphConnections() {
    for (const auto& netPair : circuitGraph.nets) {
      const NetEdge& net = netPair.second;
      
      
      for (const auto& outGateTuple : net.outGates) {
        for (const auto& inGateTuple : net.inGates) {
          std::string outPortName = std::get<0>(outGateTuple);
          GateNode* outGate = std::get<1>(outGateTuple);
          std::string inPortName = std::get<0>(inGateTuple);
          GateNode* inGate = std::get<1>(inGateTuple);

          inGate->inGates.push_back(std::make_tuple(inPortName, outGate));
          std::cout << "Connecting " << outGate->name << " to " << inGate->name << std::endl;

          outGate->outGates.push_back(std::make_tuple(outPortName, inGate));
          
        }
      }

    }
  }

  // Print the graph to the console
  void ParseNetlist::printGraph() {
    for (const GateNode* gate : circuitGraph.gates) {
      std::cout << "Gate: " << gate->name << " Type: " << gate->type << std::endl; // << " ID: " << addressof(gate)
      std::cout << "  Input Connections:" << std::endl;
      for (const auto& inGateTuple : gate->inGates) {
          const std::string& portName = std::get<0>(inGateTuple); 
          GateNode* connectedGate = std::get<1>(inGateTuple);
          std::cout << "    Port: " << portName << " from Gate: " << connectedGate->name << " " << std::endl;
      }
      // std::cout << std::endl;
      std::cout << "  Output Connections:" << std::endl;
      for (const auto& outGateTuple : gate->outGates) {
          const std::string& portName = std::get<0>(outGateTuple);
          GateNode* connectedGate = std::get<1>(outGateTuple);
          std::cout << "    Port: " << portName << " to Gate: " << connectedGate->name << " " << std::endl;
      }
      // std::cout << std::endl;
    }
    /*
    for (const auto& netPair : circuitGraph.nets) {
      const NetEdge& net = netPair.second;
      std::cout << "Net: " << net.name << std::endl;

      for (const auto& inGateTuple : net.inGates) {
          const std::string& portName = std::get<0>(inGateTuple);
          const GateNode& gate = std::get<1>(inGateTuple);
          std::cout << "  Input Port: " << portName << " to Gate: " << gate.name << std::endl;
      }

      for (const auto& outGateTuple : net.outGates) {
          const std::string& portName = std::get<0>(outGateTuple);
          const GateNode& gate = std::get<1>(outGateTuple);
          std::cout << "  Output Port: " << portName << " from Gate: " << gate.name << std::endl;
      }
    }
    */
  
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




