#include <iostream>
#include <string>

#include "VerilogConstructor.h"
#include "VerilogTypes.h"
#include "RegisterAlgorithm.h"

namespace nv = naja::verilog;

namespace re_registers {
  
}


// Scrapped
//  void RegisterAlgorithm::createNetlistGraph(const VerilogConstructorTest::Module* inputModule) {
  //     std::vector<VerilogConstructorTest::Instance*> instances = inputModule->instances_;
  //     std::vector<nv::Net> nets = inputModule->nets_;
  //     std::vector<nv::Port> ports = inputModule->ports_;

  //     for (int i = 0; i < inputModule->instances_.size(); i++) {        
  //       VerilogConstructorTest::GateInstance* instance = dynamic_cast<VerilogConstructorTest::GateInstance*>(instances[i]);
        
  //       if (instance != nullptr) {
  //         std::cout << "Instance: " << instance->type_.getString() << " " << instance->identifier_.getString() << std::endl;
  //         std::cout << "  Ordered Connections: " << std::endl;
  //         for (int j = 0; j < instance->orderedConnections_.size(); j++) {
  //           std::cout << "    " << instance->orderedConnections_[j].getString() << std::endl;
  //         }
  //       }
  //       std::cout.put('\n');
  //     }
  //  }