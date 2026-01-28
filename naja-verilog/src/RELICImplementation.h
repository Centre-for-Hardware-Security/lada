#include <iostream>
#include <string>
#include <map>

#include "NetlistGraphTypes.h"

namespace re_registers {
    class RELICImplementation {
        public:
            RELICImplementation() = default;      

            // void buildAOIGVersion(const GateNode& gate, NetlistGraph& netlistGraph);

            void preprocessNetlist(NetlistGraph& netlistGraph);
            
            void identifyRegisters(const NetlistGraph& netlistGraph);
        private:

            float getSimilarityScore();

            std::map<GenericGateType, GateNode> AOIGMap; 

            GateNode andOrInvertGates[3];

            GateNode& currGate;
            std::vector<std::tuple<std::string, GateNode*>>& currInGates;
            std::vector<std::tuple<std::string, GateNode*>>& currOutGates;
    };
}