#include <iostream>
#include <string>
#include <queue>

#include "NetlistGraphTypes.h"
#include "RELICImplementation.h"

namespace re_registers {

  // Convert netlist to AIG representation and merge wires 
  // Nevermind, we're not doing the AND-OR-INVERT conversion. Instead, just do the wire and gate merging 
  void RELICImplementation::preprocessNetlist(NetlistGraph& netlistGraph) {  
    // Store the original size to generate number IDs for (possible) new gates    
    int originalSize = netlistGraph.gates.size();

    for (auto& gatePair : netlistGraph.gates) {
      GateNode& gate = gatePair.second;

      // The preprocessing steps only apply to AND-OR-INV logic 
      if (gate.genericType == GenericType::AND || gate.genericType == GenericType::OR) {

        // Store the original set of inputs in a different array because inGates is going to be modified in this method
        // That means we can't iterate over it here because that would cause a segmentation fault 
        CircuitNode* originalFanin[gate.inGates.size()];
        for (int j = 0; j < gate.inGates.size(); j++) {
          originalFanin[j] = gate.inGates[j];
        }

        int inputGateIndex = 0;
        for (CircuitNode* inputGate : originalFanin) {
          // First case:
          // Merge an input gate when its AND-OR type is the same as the current gate
          // Also, it seems the optimizations in RELIC assume that the input gate is only connected to the current gate, 
          // and no others, so filter gates with a fan-out greater than 1 
          if ((inputGate->genericType == GenericType::AND || inputGate->genericType == GenericType::OR) 
          && inputGate->genericType == gate.genericType && inputGate->outGates.size() == 1) { 
            // General procedure for merging described here
            // First, remove the input gate from the current gate's fan-in 
            gate.inGates.erase(gate.inGates.begin() + inputGateIndex);
            gate.inPorts.erase(gate.inPorts.begin() + inputGateIndex);

            // Second, connect the input wires of input gate to the current gate's fan-in. 
            // This completes the merging.
            gate.inGates.insert(gate.inGates.end(), std::make_move_iterator(inputGate->inGates.begin()), 
              std::make_move_iterator(inputGate->inGates.end()));
            gate.inPorts.insert(gate.inPorts.end(), std::make_move_iterator(inputGate->inPorts.begin()), 
              std::make_move_iterator(inputGate->inPorts.end()));

            netlistGraph.gates.erase(inputGate->numID);
          }

          // Second case:
          // Merge an input gate when there's an inverter in front of it and its AND-OR type is opposite from the current gate
          // So first check if the input gate is an inverter
          if (inputGate->genericType == GenericType::INV && inputGate->inGates.size() > 0) {
            // Then check if any of the input gate's inputs are "opposite" of the current AND-OR 
            // Or actually, there's only one gate input to the inverter because...it's an inverter
            CircuitNode* secondLayerGate = inputGate->inGates[0];

            if ((secondLayerGate->genericType == GenericType::AND || secondLayerGate->genericType == GenericType::OR)
            && secondLayerGate->genericType != gate.genericType && secondLayerGate->outGates.size() == 1) {
              // Remove inverter from current gate's fan-in
              gate.inGates.erase(gate.inGates.begin() + inputGateIndex);
              gate.inPorts.erase(gate.inPorts.begin() + inputGateIndex);

              // Add the input wires from the inverter's input gate and place an inverter for each 
              for (int k = 0; k < secondLayerGate->inGates.size(); k++) {
                // Make an inverter
                int newID = originalSize + 1;
                netlistGraph.gates[newID] = GateNode(secondLayerGate->inGates[k]->name, GenericType::INV);
                netlistGraph.gates[newID].numID = newID;

                // Connect the second layer of gates to the new inverter
                netlistGraph.gates[newID].inGates.push_back(secondLayerGate->inGates[k]);
                netlistGraph.gates[newID].inPorts.push_back(secondLayerGate->inPorts[k]);

                // Connect the new inverter to the original gate's fan-in
                gate.inGates.push_back(&netlistGraph.gates[newID]);
                gate.inPorts.push_back("Z");

                // Update the record of the original graph size so we can add more gates
                originalSize++;
              }

              netlistGraph.gates.erase(inputGate->numID);
              netlistGraph.gates.erase(secondLayerGate->numID);
            }            
          }

          inputGateIndex++;
        }
      }
    }
  }

  // Main register identification algorithm, following fastRELIC and RELIC's description
  void RELICImplementation::identifyRegisters(NetlistGraph& netlistGraph, const int depth, const float similarityScoreThresholdIn, const float similarityScoreThreshold2In, const int similarPairThresholdIn) {
    similarityScoreThreshold = similarityScoreThresholdIn;
    similarityScoreThreshold2 = similarityScoreThreshold2In;
    similarPairThreshold = similarPairThresholdIn;
    setDepth = depth;

    // Initialize the memoization variables with a value that signifies undefined similarity score 
    // -1 works because it's impossible for similarity to be negative (lowest is 0)
    netDim = netlistGraph.nets.size();
    gateDim = netlistGraph.gates.size();
    wireScores.assign(netDim * netDim, -1.0);
    gateScores.assign(gateDim * gateDim, -1.0);
    // Instead of dictionary, use a 2D array for conducting similarity score memoization
    
    for (auto& candidateWirePair : netlistGraph.nets) {
      for (auto& comparisonWirePair : netlistGraph.nets) {
        // Skip if they're the same wire 
        if (&candidateWirePair.second.numID == &comparisonWirePair.second.numID) {
          continue;
        }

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
            comparisonWire->similarPairs++;
          }

          // if (candidateWire->name == "haddr[1]") {
          //   std::cout << similarityScore << std::endl;
          // }
        }
      }
    }

    for (auto& wirePair : netlistGraph.nets) {
      NetEdge& currWire = wirePair.second;
      if (currWire.similarPairs > similarPairThreshold) {
        dataRegisters.push_back(&currWire); 
      }
      else {
        stateRegisters.push_back(&currWire);
      }
    }

    // Print results
    std::cout << "\nData Registers" << std::endl;
    for (NetEdge* dataRegister : dataRegisters) {
      std::cout << dataRegister->name << "\t\t" << dataRegister->similarPairs << std::endl;
    }
    std::cout << "\n\nState Registers" << std::endl;
    for (NetEdge* stateRegister : stateRegisters) {
      std::cout << stateRegister->name << "\t\t" << stateRegister->similarPairs << std::endl;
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
    bool isFirstStage = (candidate->genericType == GenericType::NET && comparison->genericType == GenericType::NET);

    float max = std::max(candidate->inGates.size(), comparison->inGates.size());
    float min = std::min(candidate->inGates.size(), comparison->inGates.size());

    // std::cout << candidate->genericType << " " << comparison->genericType << std::endl;

    // Exact structural matching of gate type (return 0 if they don't have the same gate type)
    if (candidate->genericType != comparison->genericType) {
      return 0.0;
    }    

    if (searchDepth == 0 || candidate->inGates.size() == 0) {
      // If the candidate net doesn't have a fan-in (meaning it's just a primary input), then there's no similarity
      if (searchDepth == setDepth) {
        return 0;
      }
      // If the candidate gate has no fan-in but we haven't hit the search depth yet, doing max/min won't work because we know 
      // for sure the gates have the same type (passed the earlier check), and max / min = 0 then (which wouldn't be accurate).
      // So we have to return a 1 to reflect that the pair are of the same gate type, and normalization is unnecessary because 
      // the candidate gate has no fan-in anyways
      else if (max == 0 || min == 0) {
      // else if (searchDepth > 0 && (max == 0 || min == 0)) {
        return 1;
      }
      // Default RELIC case for normalizing the similarity
      else {
        return min / max;
      }
      // return ((max == 0 || min == 0) && candidate->inGates.size() == 0) ? 1 : min / max;
    }

    // std::cout << searchDepth << " " << candidate->name << " " << comparison->name << std::endl;    

    HopcroftKarp bipartiteGraph = HopcroftKarp(candidate->inGates.size(), comparison->inGates.size());    

    for (int i = 0; i < candidate->inGates.size(); i++) {
      for (int j = 0; j < comparison->inGates.size(); j++) {
        // if (candidate->inGates[i]->numID == comparison->inGates[j]->numID) {
        //   continue;
        // }

        // Try and retrieve similarity score if it's been computed already (memoization)
        float similarityScore = gateScores[computeIndex(candidate->inGates[i]->numID, comparison->inGates[j]->numID, gateDim)];
        // std::cout << similarityScore << std::endl;
        if (similarityScore == -1.0) {
          // std::cout << candidate->inGates[i]->name << " " << comparison->inGates[j]->name << std::endl;
          // std::cout << candidate->inGates[i]->numID << " " << comparison->inGates[j]->numID << std::endl;
          // std::cout << candidate->inGates[i] << " " << comparison->inGates[j] << " " << searchDepth << std::endl;
          similarityScore = getSimilarityScore(candidate->inGates[i], comparison->inGates[j], searchDepth - 1);
          // std::cout << "bye" << std::endl;

          if (searchDepth == setDepth - 1) {
            gateScores[computeIndex(candidate->numID, comparison->numID, gateDim)] = similarityScore;
            gateScores[computeIndex(comparison->numID, candidate->numID, gateDim)] = similarityScore;
          }

          // std::cout << "Computed SS of " << candidate->inGates[i]->name << " and " << comparison->inGates[j]->name << " " << similarityScore << std::endl;
        }
        else {
          // std::cout << "SS already found: " << candidate->inGates[i]->name << " " << comparison->inGates[j]->name << " " << similarityScore << std::endl;
        }

        // Add edge from a to b in bipartite graph if score passes the threshold
        if (similarityScore > similarityScoreThreshold) {
          bipartiteGraph.addEdge(i+1, j+1);
          // std::cout << "i " << i << " j " << j << std::endl;
          // std::cout << searchDepth << " " << candidate->name << " " << comparison->name << std::endl;
          // std::cout << searchDepth << "Add edge: " << candidate->inGates[i]->name << " " << comparison->inGates[j]->name << std::endl;
        }
      }
    }

    // for (std::vector<int> vec : bipartiteGraph.graph) {
    //   for (int biNode : vec) {
    //     std::cout << biNode;
    //   }
    //   if (vec.size() > 0) {
    //     std::cout << std::endl;
    //   }
    // }

    // std::cout << "Started matching" << std::endl;


    float matchScore = bipartiteGraph.runMaximumMatching();
    // if (bipartiteGraph.graph[0].size() > 0 || bipartiteGraph.graph[1].size() > 0 || bipartiteGraph.graph[2].size() > 0) {
    //   std::cout << bipartiteGraph.num_nodes_left << " " << bipartiteGraph.num_nodes_right << std::endl;
    //   std::cout << "Graph size " << bipartiteGraph.currSize << std::endl;
    //   // std::cout << "Random matching " << bipartiteGraph.matching[0] << std::endl;
    //   std::cout << "Match score " << matchScore << " " << &bipartiteGraph << std::endl;      
    // }
    
    // std::cout << matchScore << std::endl;

    // if (searchDepth == 6) {
    //   std::cout << matchScore << std::endl;
    // }
    return matchScore / max;
  }

  // Hopcroft-Karp implementation for maximum bipartite matching
  // Credit: Gav Verma 
  // https://github.com/vermagav/hopcroft-karp

  void HopcroftKarp::addEdge(int left_edge, int right_edge) {
    graph[left_edge].push_back(right_edge + num_nodes_left);
    graph[right_edge + num_nodes_left].push_back(left_edge);
    currSize++;
  }

  bool HopcroftKarp::bfs() {
    // Standard use of queues to perform BFS
    std::queue<int> queue;
    // Nodes are numbered 1 through n, and don't start from 0
    for(int i = 1; i <= num_nodes_left; i++) {
        // Check to see if there is a matching for this node already
        if(matching[i] == HKConstants::NIL) {
            // Not found, set distance to 0 and add to queue
            distance[i] = 0;
            queue.push(i);
        } else {
            distance[i] = HKConstants::INF;
        }
    }
    
    distance[HKConstants::NIL] = HKConstants::INF;

    // As long as the queue isn't empty...
    while(!queue.empty()) {
      int left = queue.front();
      queue.pop();
      // Sanity check
      if(left != HKConstants::NIL) {
        // For each node on the right connected to left by an edge...
        for(int right : graph[left]) {
          // If the distance is set to INF/-1, set distance to be
          // that of left node + 1 (for this edge)
          if(distance[ matching[right] ] == HKConstants::INF) {
            distance[ matching[right] ] = distance[left] + 1;
            queue.push(matching[right]);
          }
        }
      }
    }
    return (distance[HKConstants::NIL] != HKConstants::INF);
  }

  bool HopcroftKarp::dfs(int left) {
    // Only proceed with DFS if the node isn't NIL
    if(left != HKConstants::NIL) {
      // For each node on the right connected to left by an edge...
      for(int right : graph[left]) {
        if(distance[ matching[right] ] == distance[ left ] + 1) {
          // Standard DFS recursion
          if(dfs(matching[right])) {
            matching[left] = right;
            matching[right] = left;
            // std::cout<<"\n\tFound Matching; left: "<<left<<", right: "<<right;
            return true;
          }
        }
      }
      distance[left] = HKConstants::INF;
      return false;
    }
    // Node was nil, no further depth search possible; return true
    return true;
  }

  void HopcroftKarp::output_matching(int num_matching) {
      std::cout<<"\n\tMaximum Cardinality Matching: "<<num_matching<<"\n";
  }

  float HopcroftKarp::runMaximumMatching() {
    // Run the algorithm to count max matching
    float num_matching = 0.0;
    while(bfs()) {
      for(int i = 0; i <= num_nodes_left; i++) {
        if(matching[i] == HKConstants::NIL && dfs(i)) {
          num_matching += 1.0;
        }
      }
    }

    return num_matching;

    // Output function
    // output_matching(num_matching);
  }
}

// Scrapped

// float wireScores[netlistGraph.nets.size()][netlistGraph.nets.size()] = {-1.0};
// float gateScores[netlistGraph.gates.size()][netlistGraph.gates.size()] = {-1.0};