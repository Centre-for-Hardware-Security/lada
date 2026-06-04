#include <iostream>
#include <string>

// From src and naja-verilog
#include "VerilogConstructor.h"
#include "VerilogTypes.h"
#include "ParseNetlist.h"
#include "RegisterAlgorithm.h"
#include "NetlistGraphTypes.h"
#include "ParseDef.h"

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
  
  // constructor.doAOIG = true; 

  re_registers::NetlistGraph* circuitGraph = constructor.getNetlistGraph();
  circuitGraph->constructGraphConnections();
  circuitGraph->printGraph();
  circuitGraph->printNumberOfGates();

  // re_registers::RegisterAlgorithm revEngProgram;
  // revEngProgram.createNetlistGraph();

  re_registers::ParseDef defParser;
  defParser.readCellCoords("innovus/db/sha256_v21.def");
  // defParser.printCellCoords();
  defParser.saveFFCellCoords("dff_coords.csv");

  return 0;
}


