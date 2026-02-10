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
        const int MAX_SIZE  = 100; // 100000
        const int INF       = 1000; // 1000000
    }

    class HopcroftKarp {
        private:            
            // Private functions
            void input_data_test();
            void input_data();
            bool bfs();
            bool dfs(int);
            void output_matching(int);

        public:
            HopcroftKarp() = default;
            // Make sure to clear out "stale" memory in the constructor. Previously, there was a bug where Hopcroft Karp objects would somehow
            // keep the old matching values from a previously initialized object (even though they should have been different). Or maybe 
            // it was just some initialization problem. But either way, you have to clear the arrays 
            HopcroftKarp(int in_num_nodes_left, int in_num_nodes_right): num_nodes_left(in_num_nodes_left), num_nodes_right(in_num_nodes_right) {
                int N = num_nodes_left + num_nodes_right + 1; // include NIL=0, nodes up to L+R

                if (N >= HKConstants::MAX_SIZE) {
                    throw std::runtime_error("HopcroftKarp: MAX_SIZE too small");
                }

                // Clear adjacency lists for nodes we may touch
                for (int i = 0; i <= N; ++i) graph[i].clear();

                // Initialize algorithm arrays
                for (int i = 0; i <= N; ++i) matching[i] = HKConstants::NIL;
            }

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
            int currSize = 0;

            // Cached number of nodes on each side
            int num_nodes_left, num_nodes_right;

            // A mapping of matched nodes used during the algorithm
            int matching[HKConstants::MAX_SIZE];

            // Distance stored during search
            int distance[HKConstants::MAX_SIZE];

            void addEdge(int id1, int id2);

            // Public interface for running the algorithm
            float runMaximumMatching();
    };
}