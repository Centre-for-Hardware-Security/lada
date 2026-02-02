#include <iostream>
#include <string>
#include <map>
#include <unordered_map>

#include "NetlistGraphTypes.h"

namespace re_registers {
    class RELICImplementation {
        public:
            RELICImplementation() = default;      

            // void buildAOIGVersion(const GateNode& gate, NetlistGraph& netlistGraph);

            void preprocessNetlist(NetlistGraph& netlistGraph);
            
            void identifyRegisters(const NetlistGraph& netlistGraph, const int depth);
            
        private:

            float getSimilarityScore(const NetEdge& candidateWire, const NetEdge& comparisonWire, const int searchDepth);

                        
            std::unordered_map<int, float> computedSimilarityScores;

            GateNode& currGate;
            std::vector<std::tuple<std::string, GateNode*>>& currInGates;
            std::vector<std::tuple<std::string, GateNode*>>& currOutGates;
    };
}

// std::map<GenericGateType, GateNode> AOIGMap; 

// GateNode andOrInvertGates[3];