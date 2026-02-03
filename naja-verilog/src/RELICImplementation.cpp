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

        // If the wires have already been compared, we can skip through them but otherwise proceed with the similarity score calculation
        if (!doesScoreExist(candidateWire.numID, comparisonWire.numID, wireScores, netDim)) {
          float similarityScore = getSimilarityScore(candidateWire, comparisonWire, depth);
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

  bool RELICImplementation::doesScoreExist(const int candidateID, const int comparisonID, const std::vector<float> preComputedScores, const int dim) {
    return (preComputedScores[computeIndex(candidateID, comparisonID, dim)] == -1.0 || 
      preComputedScores[computeIndex(comparisonID, candidateID, dim)] == -1.0) ? false : true;
  }

  
  float RELICImplementation::getSimilarityScore(const NetEdge& candidateWire, const NetEdge& comparisonWire, 
                                                  const int searchDepth) {

    const std::vector<std::tuple<std::string, int>>& candidateFanin = candidateWire.inGates;
    const std::vector<std::tuple<std::string, int>>& comparisonFanin = comparisonWire.inGates;

    GateNode* candidateGates[candidateFanin.size()];
    GateNode* comparisonGates[comparisonFanin.size()];

    for (int i = 0; i < candidateFanin.size(); i++) {
      candidateGates[i] = candidateFanin[i]
    }
    for (int i = 0; i < candidateFanin.size(); i++) {
      
    }

    for () {
      for () {

      }
    }
  }

  
}

// Scrapped

// float wireScores[netlistGraph.nets.size()][netlistGraph.nets.size()] = {-1.0};
// float gateScores[netlistGraph.gates.size()][netlistGraph.gates.size()] = {-1.0};