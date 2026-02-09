#include <iostream>
#include <string>
#include <map>
#include <unordered_map>

#include "NetlistGraphTypes.h"

namespace re_registers {
    class RELICImplementation {
        public:
            RELICImplementation() = default;      

            void preprocessNetlist(NetlistGraph& netlistGraph);
            
            void identifyRegisters(NetlistGraph& netlistGraph, const int depth, const float similarityScoreThresholdIn, const float similarityScoreThreshold2In, const int similarPairThresholdIn);
            
        private:
            int computeIndex(const int id1, const int id2, const int dimension);

            bool doesScoreExist(const int candidateID, const int comparisonID, const std::vector<float> preComputedScores, const int dim);

            float getSimilarityScore(const CircuitNode* candidateGate, const CircuitNode* comparisonGate, const int searchDepth);

            // 
            std::vector<NetEdge*> dataRegisters;
            std::vector<NetEdge*> stateRegisters;

            // Thresholds and parameters
            float similarityScoreThreshold;
            float similarityScoreThreshold2;
            int similarPairThreshold; 
            int setDepth;

            // Fields stored for access across all methods during algorithm looping
            std::vector<float> wireScores;
            std::vector<float> gateScores;
            int netDim;
            int gateDim;
    };

    // Hopcroft-Karp implementation for maximum bipartite matching
    // Credit: Gav Verma 
    // https://github.com/vermagav/hopcroft-karp

    // Constants used by our algorithm
    namespace HKConstants {
        const int NIL       = 0;
        const int MAX_SIZE  = 1000;
        const int INF       = 1000000;
    }

    class HopcroftKarp {
        private:            
            // Cached number of nodes on each side
            int num_nodes_left, num_nodes_right;

            // A mapping of matched nodes used during the algorithm
            int matching[HKConstants::MAX_SIZE];

            // Distance stored during search
            int distance[HKConstants::MAX_SIZE];

            // Private functions
            void input_data_test();
            void input_data();
            bool bfs();
            bool dfs(int);
            void output_matching(int);

        public:
            HopcroftKarp() = default;
            HopcroftKarp(int in_num_nodes_left, int in_num_nodes_right): num_nodes_left(in_num_nodes_left), num_nodes_right(in_num_nodes_right) {}

            // Nodes for both sides in the bipartite graph stored in arrays of vectors
            // We don't care about the values/weights of the nodes, just that they exist
            // Thus, the data structure is as follows:
            //      Array[] Index -> Vector of connecting edge indices { a, b, c }
            //      Example: graph[1] = { 5, 6, 7 } <-- with num_nodes_left = 4
            //      means that node 1 on the left has edges to nodes (5-4), (6-4), (7-4)
            //      on the right, or node 1 on the left has edges to nodes 1, 2, 3 
            //      on the right side of the graph.
            // This logic with index node numbering also extends to matching and distance
            std::vector<int> graph[HKConstants::MAX_SIZE];

            void addEdge(int id1, int id2);

            // Public interface for running the algorithm
            float runMaximumMatching();
    };
}