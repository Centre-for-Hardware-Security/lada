#include <iostream>
#include <string>

#include "VerilogConstructor.h"
#include "VerilogTypes.h"

namespace nv = naja::verilog;

using namespace std;

namespace re_registers {
  
  // Modification of NajaVerilogSnippet
  class ParseNetlist: public nv::VerilogConstructor {
    ParseNetlist() = default;

    public:
    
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
      void startInstantiation(const nv::Identifier& model) override {
        std::cout << "startInstantiation: " << model.getString() << std::endl;
      }
      void addInstance(const nv::Identifier& instance) override {
        std::cout << "addInstance: " << instance.getString() << std::endl;
      }
      void addInstanceConnection(const nv::Identifier& port, const nv::Expression& expression) override {
        std::cout << "addInstanceConnection: " << port.getString() << ": " << expression.getString() << std::endl;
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

      // Methods for building the netlist graph, based off modified 
      void VerilogConstructorTest::addGateInstance(const naja::verilog::Identifier& name) {
        if (not inFirstPass()) {
          assert(currentGateType_ != naja::verilog::GateType::Unknown);
          std::cerr << "Add gate instance: " << name.getString() << std::endl;
          auto gateInstance = new GateInstance(currentGateType_, name);
          gateInstance->addAttributes(nextObjectAttributes_);
          currentModule_->instances_.push_back(gateInstance);
        }
        nextObjectAttributes_.clear();
      }


      void VerilogConstructorTest::addOrderedInstanceConnection(
        size_t portIndex,
        const naja::verilog::Expression& expression) {
        if (not inFirstPass()) {
          std::cerr << "Add ordered instance connection: "
            << portIndex << " " << expression.getString() <<  std::endl;
          Instance* instance = currentModule_->instances_.back();
          instance->orderedConnections_.push_back(OrderedInstanceConnection(portIndex, expression));
        }
      }

      void VerilogConstructorTest::startGateInstantiation(
        const naja::verilog::GateType& type) {
        if (not inFirstPass()) {
          std::cerr << "Start Gate Instantiation: " << type.getString() << std::endl;
          currentGateType_ = type;
        }
      }

      void VerilogConstructorTest::addGateOutputInstanceConnection(
        size_t portIndex,
        const naja::verilog::RangeIdentifiers identifiers) {
        if (not inFirstPass()) {
          std::cerr << "Add gate output instance connection: "
            << portIndex << " " << std::endl;
          GateInstance* gateInstance = dynamic_cast<GateInstance*>(currentModule_->instances_.back());
          assert(gateInstance);
          gateInstance->orderedConnections_.push_back(OrderedInstanceConnection(portIndex, identifiers));
        }
      }

      void VerilogConstructorTest::addGateInputInstanceConnection(
        size_t portIndex,
        const naja::verilog::Expression& expression) {
        if (not inFirstPass()) {
          std::cerr << "Add gate input instance connection: "
            << portIndex << " " << expression.getString() <<  std::endl;
          GateInstance* gateInstance = dynamic_cast<GateInstance*>(currentModule_->instances_.back());
          assert(gateInstance);
          gateInstance->orderedConnections_.push_back(OrderedInstanceConnection(portIndex, expression));
        }
      }

      void VerilogConstructorTest::endGateInstantiation() {
        if (not inFirstPass()) {
          std::cerr << "Finish Instantiation of: " << currentGateType_.getString() << std::endl;
          currentGateType_ = naja::verilog::GateType::Unknown;
        }
      }
      void addNet(const nv::Net& net) override {
        std::cout << "Construct Net: " << net.getString() << std::endl;
      }
      
  };
}