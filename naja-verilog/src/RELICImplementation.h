#include <iostream>
#include <string>
#include <map>

#include "NetlistGraphTypes.h"

namespace re_registers {
    class RELICImplementation {
        public:
            RELICImplementation() = default;      

            // void buildAOIGVersion(const GateNode& gate, NetlistGraph& netlistGraph);

            void preprocessNetlist(const NetlistGraph& netlistGraph);
            
            void identifyRegisters(const NetlistGraph& netlistGraph);
        private:

            float getSimilarityScore();

            std::map<GenericGateType, GateNode> AOIGMap; 

            GateNode andOrInvertGates[3];
    };
}