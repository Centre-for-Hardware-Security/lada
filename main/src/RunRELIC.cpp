#include <iostream>
#include <string>

#include "VerilogConstructor.h"
#include "VerilogTypes.h"
#include "ParseNetlist.h"
#include "RELICImplementation.h"
#include "NetlistGraphTypes.h"

namespace nv = naja::verilog;

namespace {
  void commandLine() {
      std::cerr << "extract_registers design.v" << std::endl;
  }
}

int main(int argc, char* argv[]) {
  if (argc < 2) {
    commandLine();
    exit(1);
  }
  std::filesystem::path filePath(argv[1]);
  // In the future, maybe use a second argument to determine if we're running the RELIC implementation
  // And then use that to set the doAIG flag 

  re_registers::ParseNetlist constructor;
  constructor.parse(filePath); 
  re_registers::NetlistGraph* circuitGraph = constructor.getNetlistGraph();
  circuitGraph->constructGraphConnections();
  // circuitGraph->printGraph();
  
  re_registers::RELICImplementation relic; 
  relic.preprocessNetlist(*circuitGraph);
  
  // circuitGraph->printGraph();
  circuitGraph->printNumberOfGates();
  
  relic.identifyRegisters(*circuitGraph, 6, 0.5f, 0.5f, 5.0f);

  re_registers::HopcroftKarp hktest = re_registers::HopcroftKarp(1, 1);
  hktest.addEdge(1, 1);
  // hktest.addEdge(1, 0);
  std::cout << " " << std::endl;
  for (std::vector<int> vec : hktest.graph) {
    for (int biNode : vec) {
      std::cout << biNode << " ";
    }
    if (vec.size() > 0) {
      std::cout << " " << std::endl;
    }
  }
  if (hktest.graph[0].size() > 0) {
    std::cout << hktest.num_nodes_left << " " << hktest.num_nodes_right << std::endl;
  }
  float matchScore = hktest.runMaximumMatching();
  std::cout << " " << std::endl;
  std::cout << matchScore << std::endl;

  return 0;
}