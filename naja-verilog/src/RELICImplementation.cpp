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
      if (gate.genericType == GenericGateType::AND || gate.genericType == GenericGateType::OR) {
        int inputGateIndex = 0;
        for (const auto& inputTuple : gate.inGates) {
          GateNode* inputGate = std::get<1>(inputTuple);

          // First case:
          // Merge an input gate when its AND-OR type is the same as the current gate
          if ((inputGate->genericType == GenericGateType::AND || inputGate->genericType == GenericGateType::OR) 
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
          if (inputGate->genericType == GenericGateType::INV) {            
            // Then check if any of the input gate's inputs are "opposite" of the current AND-OR 
            for (const auto& secondLayerTuple : inputGate->inGates) {
              GateNode* secondLayerGate = std::get<1>(secondLayerTuple);
              
              if ((secondLayerGate->genericType == GenericGateType::AND || secondLayerGate->genericType == GenericGateType::OR)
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
  void RELICImplementation::identifyRegisters(const NetlistGraph& netlistGraph, const int depth) {
    // Initialize the memoization variables with a value that signifies undefined similarity score 
    // -1 works because it's impossible for similarity to be negative (lowest is 0)
    netDim = netlistGraph.nets.size();
    gateDim = netlistGraph.gates.size();
    wireScores.assign(netDim * netDim, -1.0);
    gateScores.assign(gateDim * gateDim, -1.0);

    // Instead of dictionary, use an adjacency matrix for conducting similarity score memoization
    for (auto& candidateWirePair : netlistGraph.nets) {
      for (auto& comparisonWirePair : netlistGraph.nets) {
        const NetEdge& candidateWire = candidateWirePair.second;
        const NetEdge& comparisonWire = comparisonWirePair.second;

        // If the wires have already been compared, we can skip through them but if otherwise, calculate their similarity score
        if (!doesScoreExist(candidateWire.numID, comparisonWire.numID, wireScores, netDim)) {

          float similarityScore = getSimilarityScore(candidateWire, comparisonWire, depth);

          // And store the similarity score for later memoization
          wireScores[computeIndex(candidateWire.numID, comparisonWire.numID, netDim)] = similarityScore;
          wireScores[computeIndex(comparisonWire.numID, candidateWire.numID, netDim)] = similarityScore;
        }
      }
    }
  }

  // DOUBLECHECK this assumption of the calculation for the index
  int computeIndex(const int id1, const int id2, const int dimension) {
    return dimension * id1 + id2;
  }

  // Permutation independent call to see if the score has been set already 
  bool RELICImplementation::doesScoreExist(const int candidateID, const int comparisonID, const std::vector<float> preComputedScores, const int dim) {
    return (preComputedScores[computeIndex(candidateID, comparisonID, dim)] == -1.0 || 
      preComputedScores[computeIndex(comparisonID, candidateID, dim)] == -1.0) ? false : true;
  }

  float RELICImplementation::getSimilarityScore(const LogicVertex* candidate, const LogicVertex* comparison, const int searchDepth) {
    float max = std::max(candidate->inGates.size(), comparison->inGates.size());
    float min = std::max(candidate->inGates.size(), comparison->inGates.size());

    // Exact structural matching of gate type (return 0 if they don't have the same gate type)
    if (candidate.genericType != comparison.genericType) {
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
        if (similarityScore < 0.0) {
          similarityScore = getSimilarityScore(candidate->inGates[i], comparison->inGates.size(), searchDepth - 1);
        }

        // Add edge from a to b in bipartite graph
        if (similarityScore > similarityScoreThreshold) {
          bipartiteGraph[i][j] = true;
        }
      }
    }

    return maximumMatching() / max;
  }


  
}

// Scrapped

// float wireScores[netlistGraph.nets.size()][netlistGraph.nets.size()] = {-1.0};
// float gateScores[netlistGraph.gates.size()][netlistGraph.gates.size()] = {-1.0};