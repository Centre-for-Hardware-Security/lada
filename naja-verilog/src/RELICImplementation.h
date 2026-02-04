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
            // void mergeGateInputWires(GateNode* inputGate, GateNode& currGate, int inputGateIndex);

            int index1D(const int id1, const int id2);

            bool doesScoreExist(const int candidateID, const int comparisonID, const std::vector<float> preComputedScores, const int dim);

            float getSimilarityScore(const NetEdge& candidateWire, const NetEdge& comparisonWire, const int searchDepth);

            float getSimilarityScore(const GateNode* candidateGate, const GateNode* comparisonGate, const int searchDepth);

            float maximumMatching();

            // Thresholds
            float similarityScoreThreshold;
            float similarPairThreshold; 

            // Fields used during algorithm
            std::vector<float> wireScores;
            std::vector<float> gateScores;
            int netDim;
            int gateDim;
            
            // GateNode& currGate;
            // std::vector<std::tuple<std::string, GateNode*>>& currInGates;
            // std::vector<std::tuple<std::string, GateNode*>>& currOutGates;
    };
}

// std::map<GenericGateType, GateNode> AOIGMap; 

// GateNode andOrInvertGates[3];