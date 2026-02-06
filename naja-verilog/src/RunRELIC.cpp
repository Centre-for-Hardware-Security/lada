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
  circuitGraph->printGraph();
  
  re_registers::RELICImplementation relic; 
  std::cout << "before preprocess" << std::endl;
  relic.preprocessNetlist(*circuitGraph);
  std::cout << "after preprocess" << std::endl;
  
  circuitGraph->printGraph();
  circuitGraph->printNumberOfGates();
  return 0;
}