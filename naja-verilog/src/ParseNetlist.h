#include <iostream>
#include <string>

#include "VerilogConstructor.h"
#include "NetlistGraphTypes.h"

namespace nv = naja::verilog;

using namespace std;

namespace re_registers {
    class ParseNetlist: public nv::VerilogConstructor {
        public:
            ParseNetlist() = default;            

            // VerilogConstructor methods
            void startInstantiation(const nv::Identifier& model) override;
            void addInstance(const nv::Identifier& instance) override;
            void addInstanceConnection(const nv::Identifier& port, const nv::Expression& expression) override;
            void endInstantiation() override;
            
            // Netlist circuit graph methods  
            void constructGraphConnections();
            void printGraph();
            NetlistGraph* getNetlistGraph();
            std::vector<std::string> unknownGates();

        private:
            // Graph data structure and a set of known output port names used in determining I/O relationships 
            NetlistGraph circuitGraph; 
            std::set<std::string> outputPorts = {"Y", "Q", "QN", "GCLK", "CON", "SN", "L"};

            // Iterator variables for constructing graph
            GateNode currentNode;
            std::vector<std::string> connectedNets;
            std::vector<std::string> connectedPorts;
            std::string instanceType;
            GenericGateType instanceGenericType;
            std::string instanceName;
            // std::string firstTwoChars;
            // std::string firstThreeChars;
            // char firstChar;

            GenericGateType classifyASAP7Cell(std::string_view s);
    };
}