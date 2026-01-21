#include <iostream>
#include <string>

#include "VerilogConstructor.h"
#include "VerilogTypes.h"
#include "NetlistGraphTypes.h"

namespace nv = naja::verilog;

using namespace std;

namespace re_registers {
    class ParseNetlist: public nv::VerilogConstructor {
        public:
            ParseNetlist() = default;
            

            void startInstantiation(const nv::Identifier& model) override;
            void addInstance(const nv::Identifier& instance) override;
            void addInstanceConnection(const nv::Identifier& port, const nv::Expression& expression) override;
            void endInstantiation() override;
            
            void constructGraphConnections();
            void printGraph();
            NetlistGraph getNetlistGraph() const;

        private:
            NetlistGraph circuitGraph; 
            // GateNode currentNode;
            // GateNode* nodePointer;
            NetEdge currentNet;
            std::set<std::string> outputPorts = {"Y", "Q", "QN", "GCLK", "CON", "SN", "L"};
            std::string instanceType;
            std::string instanceName;
            std::vector<std::string> connectedNets;
            std::vector<std::string> connectedPorts;
    };
}

// Scrapped
// struct Instance {
    //   string name;
    //   string gateType;
    //   // Store tuple in order of (port name, connected instance)  
    //   vector<tuple<string, Instance*>> connections; 
    // };

    // struct Net {
    //     // Store tuple in order of (port name, connected instance)  
    //     vector<tuple<string, Instance*>> drivenBy; 
    //     vector<tuple<string, Instance*>> drives;   
    // };

    // struct NetlistGraph {
    //     vector<Instance*> instances;
    //     vector<Net*> nets;
    // };