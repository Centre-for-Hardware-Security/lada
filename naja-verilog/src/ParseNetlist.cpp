#include <iostream>
#include <string>

#include "VerilogConstructor.h"
#include "VerilogTypes.h"
#include "NetlistGraphTypes.h"

namespace nv = naja::verilog;

using namespace std;

namespace re_registers {
  
  // Modification of NajaVerilogSnippet
  class ParseNetlist: public nv::VerilogConstructor {
    ParseNetlist() {
      NetlistGraph circuitGraph = NetlistGraph();
    }

    public:
      void startInstantiation(const nv::Identifier& model) override {
        std::cout << "startInstantiation: " << model.getString() << std::endl;
        
      }
      void addInstance(const nv::Identifier& instance) override {
        std::cout << "addInstance: " << instance.getString() << std::endl;
      }
      void addInstanceConnection(const nv::Identifier& port, const nv::Expression& expression) override {
        std::cout << "addInstanceConnection: " << port.getString() << ": " << expression.getString() << std::endl;
      }
    
      
  };
}

/*
void startModule(const nv::Identifier& id) override {
  std::cout << "Construct Module: " << id.getDescription() << std::endl;
}
void moduleInterfaceSimplePort(const nv::Identifier& port) override {
  std::cout << "Simple Port: " << port.getString() << std::endl;
}
void moduleInterfaceCompletePort(const nv::Port& port) override {
  std::cout << "Complete Port: " << port.getString() << std::endl;
}
void moduleImplementationPort(const nv::Port& port) override {
  std::cout << "Construct Port: " << port.getString() << std::endl;
}
void endInstantiation() override {
  std::cout << "endInstantiation" << std::endl; 
}
void addParameterAssignment(const nv::Identifier& parameter, const nv::Expression& expression) override {
  std::cout << "addParameterAssignment: " << parameter.getString() << ": " <<  expression.getString() << std::endl;
}
virtual void addDefParameterAssignment(
  const nv::Identifiers& hierarchicalParameter,
  const nv::ConstantExpression& expression) override {
  std::ostringstream oss;
  for (size_t i = 0; i < hierarchicalParameter.size(); i++) {
    oss << hierarchicalParameter[i].getString();
    if (i < hierarchicalParameter.size() - 1) {
      oss << ".";
    }
  }
  std::cout << "addDefParameterAssignment: "
    << oss.str()
    << ": " << expression.getString() << std::endl;
}
void endModule() override {
  std::cout << "endModule" << std::endl; 
}
*/