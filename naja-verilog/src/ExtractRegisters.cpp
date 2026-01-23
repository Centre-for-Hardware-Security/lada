#include <iostream>
#include <string>

#include "VerilogConstructor.h"
#include "VerilogTypes.h"
#include "ParseNetlist.h"
#include "RegisterAlgorithm.h"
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

  re_registers::ParseNetlist constructor;
  constructor.parse(filePath);

  re_registers::NetlistGraph* circuitGraph = constructor.getNetlistGraph();
  circuitGraph->constructGraphConnections();
  circuitGraph->printGraph();
  // re_registers::NetlistGraph netlistGraph = constructor.getNetlistGraph();

  // re_registers::RegisterAlgorithm revEngProgram;
  // revEngProgram.createNetlistGraph();
  return 0;
}