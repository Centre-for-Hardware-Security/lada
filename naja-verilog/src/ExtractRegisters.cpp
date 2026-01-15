#include <iostream>
#include <string>

#include "VerilogConstructor.h"
#include "VerilogTypes.h"
#include "../test/VerilogConstructorTest.h"
#include "ExtractRegisters.h"

namespace nv = naja::verilog;

namespace {
  void commandLine() {
      std::cerr << "naja_verilog_test design.v" << std::endl;
  }
}

namespace re_registers {
   void ExtractRegisters::createNetlistGraph(const VerilogConstructorTest::Module* inputModule) {
      std::vector<VerilogConstructorTest::Instance*> instances = inputModule->instances_;
      std::vector<nv::Net> nets = inputModule->nets_;
      std::vector<nv::Port> ports = inputModule->ports_;

      for (int i = 0; i < inputModule->instances_.size(); i++) {        
        VerilogConstructorTest::GateInstance* instance = dynamic_cast<VerilogConstructorTest::GateInstance*>(instances[i]);
        
        if (instance != nullptr) {
          std::cout << "Instance: " << instance->type_.getString() << " " << instance->identifier_.getString() << std::endl;
          std::cout << "  Ordered Connections: " << std::endl;
          for (int j = 0; j < instance->orderedConnections_.size(); j++) {
            std::cout << "    " << instance->orderedConnections_[j].getString() << std::endl;
          }
        }
        std::cout.put('\n');
      }
   }
}

int main(int argc, char* argv[]) {
  if (argc < 2) {
    commandLine();
    exit(1);
  }

  // ExtractRegisters constructor;
  std::filesystem::path filePath(argv[1]);

  VerilogConstructorTest constructor; 
  {
    constructor.parse(filePath); 
  }

  re_registers::ExtractRegisters revEngProgram;
  revEngProgram.createNetlistGraph(constructor.modules_[0]);
  return 0;
}