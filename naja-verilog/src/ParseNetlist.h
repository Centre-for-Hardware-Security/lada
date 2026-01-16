#include <iostream>
#include <string>

#include "VerilogConstructor.h"
#include "VerilogTypes.h"

namespace nv = naja::verilog;

using namespace std;

namespace re_registers {
    struct Instance {
      string name;
      string gateType;
      // Store tuple in order of (port name, connected instance)  
      vector<tuple<string, Instance*>> connections; 
    };

    struct Net {
        // Store tuple in order of (port name, connected instance)  
        vector<tuple<string, Instance*>> drivenBy; 
        vector<tuple<string, Instance*>> drives;   
    };

    struct NetlistGraph {
        vector<Instance*> instances;
        vector<Net*> nets;
    };

    class ParseNetlist: public nv::VerilogConstructor {
        public:
            void startModule(const nv::Identifier& id) override {
                std::cout << "Construct Module: " << id.getDescription() << std::endl;
            }
            void moduleInterfaceSimplePort(const nv::Identifier& port) override;
            void moduleInterfaceCompletePort(const nv::Port& port) override;
            void moduleImplementationPort(const nv::Port& port) override;
            void startInstantiation(const nv::Identifier& model) override;
            void addInstance(const nv::Identifier& instance) override;
            void addInstanceConnection(const nv::Identifier& port, const nv::Expression& expression) override;
            void endInstantiation() override;
            void addParameterAssignment(const nv::Identifier& parameter, const nv::Expression& expression) override;
            virtual void addDefParameterAssignment(
                const nv::Identifiers& hierarchicalParameter,
                const nv::ConstantExpression& expression) override;
            void endModule() override;

            // Methods for building the netlist graph 
            void addGateInstance(const nv::Identifier& id) override;
            void addGateOutputInstanceConnection(size_t portIndex, const nv::RangeIdentifiers identifiers) override;
            void addGateInputInstanceConnection(size_t portIndex, const nv::Expression& expression) override;
            void addNet(const nv::Net& net) override;
        private:

    };
}