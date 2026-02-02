#include <iostream>
#include <string>

#include "NetlistGraphTypes.h"
#include "RELICImplementation.h"

namespace re_registers {

  // Convert netlist to AIG representation and merge wires 
  void RELICImplementation::preprocessNetlist(NetlistGraph& netlistGraph) {
      
  }

  // Main register identification algorithm, following fastRELIC and RELIC's description
  void RELICImplementation::identifyRegisters(const NetlistGraph& netlistGraph, const int depth) {
    
    for (auto& candidateWirePair : netlistGraph.nets) {
      for (auto& comparisonWirePair : netlistGraph.nets) {
        const NetEdge& candidateWire = candidateWirePair.second;
        const NetEdge& comparisonWire = comparisonWirePair.second;

        computedSimilarityScores[candidateWire.numId] = getSimilarityScore(candidateWire, comparisonWire);
      }
    }

  }

  
  float RELICImplementation::getSimilarityScore(const NetEdge& candidateWire, const NetEdge& comparisonWire, const int searchDepth) {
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