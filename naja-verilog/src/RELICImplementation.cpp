#include <iostream>
#include <string>

#include "NetlistGraphTypes.h"
#include "RELICImplementation.h"

namespace re_registers {

  // Convert netlist to AIG representation and merge wires 
  // Nevermind, we're not doing the AND-OR-INVERT conversion. Instead, just do the wire and gate merging 
  void RELICImplementation::preprocessNetlist(NetlistGraph& netlistGraph) {      
    for (const auto& gateTuple : netlistGraph.gates) {
      GateNode gate = gateTuple.second;

      // The preprocessing steps only apply to AND-OR-INV logic 
      if (gate.genericType == GenericType::AND || gate.genericType == GenericType::OR) {
        int inputGateIndex = 0;
        for (const auto& inputTuple : gate.inGates) {
          CircuitNode* inputGate = std::get<1>(inputTuple);

          // First case:
          // Merge an input gate when its AND-OR type is the same as the current gate
          if ((inputGate->genericType == GenericType::AND || inputGate->genericType == GenericType::OR) 
          && inputGate->genericType == gate.genericType) {
            // General procedure for merging described here
            // First, remove the input gate from the current gate's fan-in 
            gate.inGates.erase(gate.inGates.begin() + inputGateIndex);

            // Second, connect the input wires of input gate to the current gate's fan-in. 
            // This completes the merging.
            gate.inGates.insert(gate.inGates.end(), std::make_move_iterator(inputGate->inGates.begin()), 
              std::make_move_iterator(inputGate->inGates.end()));
          }

          // Second case:
          // Merge an input gate when there's an inverter in front of it and its AND-OR type is opposite from the current gate
          // So first check if the input gate is an inverter
          if (inputGate->genericType == GenericType::INV) {            
            // Then check if any of the input gate's inputs are "opposite" of the current AND-OR 
            for (const auto& secondLayerTuple : inputGate->inGates) {
              CircuitNode* secondLayerGate = std::get<1>(secondLayerTuple);
              
              if ((secondLayerGate->genericType == GenericType::AND || secondLayerGate->genericType == GenericType::OR)
              && secondLayerGate->genericType != gate.genericType) {
                // Remove inverter from current gate's fan-in
                gate.inGates.erase(gate.inGates.begin() + inputGateIndex);

                // Add the input wires from the inverter's input gate
                gate.inGates.insert(gate.inGates.end(), std::make_move_iterator(secondLayerGate->inGates.begin()), 
                  std::make_move_iterator(secondLayerGate->inGates.end()));
              }
            }
          }

          inputGateIndex++;
        }
      }
    }
  }

  // Main register identification algorithm, following fastRELIC and RELIC's description
  void RELICImplementation::identifyRegisters(NetlistGraph& netlistGraph, const int depth) {
    // Initialize the memoization variables with a value that signifies undefined similarity score 
    // -1 works because it's impossible for similarity to be negative (lowest is 0)
    netDim = netlistGraph.nets.size();
    gateDim = netlistGraph.gates.size();
    wireScores.assign(netDim * netDim, -1.0);
    gateScores.assign(gateDim * gateDim, -1.0);
    // Instead of dictionary, use a 2D array for conducting similarity score memoization
    
    for (auto& candidateWirePair : netlistGraph.nets) {
      for (auto& comparisonWirePair : netlistGraph.nets) {
        NetEdge* candidateWire = &candidateWirePair.second;
        NetEdge* comparisonWire = &comparisonWirePair.second;

        // If the wires have already been compared, we can skip through them but if otherwise, calculate their similarity score
        if (!doesScoreExist(candidateWire->numID, comparisonWire->numID, wireScores, netDim)) {

          float similarityScore = getSimilarityScore(candidateWire, comparisonWire, depth);

          // And store the similarity score for later memoization
          wireScores[computeIndex(candidateWire->numID, comparisonWire->numID, netDim)] = similarityScore;
          wireScores[computeIndex(comparisonWire->numID, candidateWire->numID, netDim)] = similarityScore;

          // For every wire, keep track of the number of pairs it's highly similar to
          if (similarityScore > similarityScoreThreshold) {
            candidateWire->similarPairs++;
          }
        }
      }
    }

    for (auto& wirePair : netlistGraph.nets) {
      NetEdge& currWire = wirePair.second;
      if (currWire.similarPairs > similarPairThreshold) {
        dataRegisters.push_back(currWire); 
      }
      else {
        stateRegisters.push_back(currWire);
      }
    }
  }

  // DOUBLECHECK this assumption of the calculation for the index
  int RELICImplementation::computeIndex(const int id1, const int id2, const int dimension) {
    return dimension * id1 + id2;
  }

  // Permutation independent call to see if the score has been set already 
  bool RELICImplementation::doesScoreExist(const int candidateID, const int comparisonID, const std::vector<float> preComputedScores, const int dim) {
    return (preComputedScores[computeIndex(candidateID, comparisonID, dim)] == -1.0 || 
      preComputedScores[computeIndex(comparisonID, candidateID, dim)] == -1.0) ? false : true;
  }

  float RELICImplementation::getSimilarityScore(const CircuitNode* candidate, const CircuitNode* comparison, const int searchDepth) {
    float max = std::max(candidate->inGates.size(), comparison->inGates.size());
    float min = std::max(candidate->inGates.size(), comparison->inGates.size());

    // Exact structural matching of gate type (return 0 if they don't have the same gate type)
    if (candidate->genericType != comparison->genericType) {
      return 0;
    }

    if (searchDepth == 0) {
      return min / max;
    }

    bool bipartiteGraph[candidate->inGates.size()][comparison->inGates.size()];

    for (int i = 0; i < candidate->inGates.size(); i++) {
      for (int j = 0; j < comparison->inGates.size(); j++) {
        // Try and retrieve similarity score if it's been computed already (memoization)
        float similarityScore = gateScores[candidate->inGates[i].numID][comparison->inGates[j].numID];
        if (similarityScore == -1.0) {
          similarityScore = getSimilarityScore(candidate->inGates[i], comparison->inGates[j], searchDepth - 1);
          gateScores[candidate->numID][comparison->numID] = similarityScore;
          gateScores[comparison->numID][candidate->numID] = similarityScore;
        }

        // Add edge from a to b in bipartite graph
        if (similarityScore > similarityScoreThreshold) {
          bipartiteGraph[i][j] = true;
        }
      }
    }

    return maximumMatching() / max;
  }

  // Hopcroft-Karp implementation for maximum bipartite matching
  // Credit: Gav Verma 
  // https://github.com/vermagav/hopcroft-karp
  void HopcroftKarp::input_data_test() {
    num_nodes_left = 5;
    num_nodes_right = 4;
 
    graph[5].push_back(2);
    graph[7].push_back(5);
    
    graph[1].push_back(2);
    graph[7].push_back(1);

    graph[4].push_back(3);
    graph[8].push_back(4);

    graph[3].push_back(1);
    graph[6].push_back(3);

    graph[2].push_back(2);
    graph[7].push_back(2);

    graph[4].push_back(4);
    graph[9].push_back(4);
  }

  void HopcroftKarp::input_data() {
    std::cout<<"Enter the number of nodes on LEFT side of bipartite graph: ";
    scanf("%d", &num_nodes_left);
    
    std::cout<<"Enter the number of nodes on RIGHT side of bipartite graph: ";
    scanf("%d", &num_nodes_right);
    
    int total_edges, left_edge, right_edge;
    std::cout<<"Enter the total number of edges: ";
    scanf("%d", &total_edges);
    
    for(int i=0; i<total_edges; i++) {
      std::cout<<"Enter edge indices "<<i+1<<" of "<<total_edges<<" separated by a space: ";
      scanf("%d%d", &left_edge, &right_edge);
      right_edge += num_nodes_left;
      graph[left_edge].push_back(right_edge);
      graph[right_edge].push_back(left_edge);
    }
  }

  bool HopcroftKarp::bfs() {
    // Standard use of queues to perform BFS
    std::queue<int> queue;
    // Nodes are numbered 1 through n, and don't start from 0
    for(int i = 1; i <= num_nodes_left; i++) {
        // Check to see if there is a matching for this node already
        if(matching[i] == constants::NIL) {
            // Not found, set distance to 0 and add to queue
            distance[i] = 0;
            queue.push(i);
        } else {
            distance[i] = constants::INF;
        }
    }
    
    distance[constants::NIL] = constants::INF;

    // As long as the queue isn't empty...
    while(!queue.empty()) {
      int left = queue.front();
      queue.pop();
      // Sanity check
      if(left != constants::NIL) {
        // For each node on the right connected to left by an edge...
        for(int right : graph[left]) {
          // If the distance is set to INF/-1, set distance to be
          // that of left node + 1 (for this edge)
          if(distance[ matching[right] ] == constants::INF) {
            distance[ matching[right] ] = distance[left] + 1;
            queue.push(matching[right]);
          }
        }
      }
    }
    return (distance[constants::NIL] != constants::INF);
  }

  bool HopcroftKarp::dfs(int left) {
    // Only proceed with DFS if the node isn't NIL
    if(left != constants::NIL) {
      // For each node on the right connected to left by an edge...
      for(int right : graph[left]) {
        if(distance[ matching[right] ] == distance[ left ] + 1) {
          // Standard DFS recursion
          if(dfs(matching[right])) {
            matching[left] = right;
            matching[right] = left;
            std::cout<<"\n\tFound Matching; left: "<<left<<", right: "<<right;
            return true;
          }
        }
      }
      distance[left] = constants::INF;
      return false;
    }
    // Node was nil, no further depth search possible; return true
    return true;
  }

  void HopcroftKarp::output_matching(int num_matching) {
      std::cout<<"\n\tMaximum Cardinality Matching: "<<num_matching<<"\n";
  }

  void HopcroftKarp::run() {
    // Input data to form bipartite graph
    //input_data();
    input_data_test();

    // Run the algorithm to count max matching
    int num_matching;
    while(bfs()) {
      for(int i = 0; i <= num_nodes_left; i++) {
        if(matching[i] == constants::NIL && dfs(i)) {
          num_matching++;
        }
      }
    }

    // Output function
    output_matching(num_matching);
  }
}

// Scrapped

// float wireScores[netlistGraph.nets.size()][netlistGraph.nets.size()] = {-1.0};
// float gateScores[netlistGraph.gates.size()][netlistGraph.gates.size()] = {-1.0};