#include <iostream>
#include <string>
#include <filesystem>

// From src and naja-verilog
#include "VerilogConstructor.h"
#include "VerilogTypes.h"
#include "ParseNetlist.h"
#include "RegisterAlgorithm.h"
#include "NetlistGraphTypes.h"
#include "ParseDef.h"

namespace {
  void commandLine() {
      std::cerr << "find_def_ff_coords design.def out_directory" << std::endl;
  }
}

int main(int argc, char* argv[]) {
  if (argc < 2) {
    commandLine();
    exit(1);
  }
  std::filesystem::path filePath = argv[1];
  std::filesystem::path outDir = argv[2];
  // std::filesystem::path filePath(argv[1]);

  re_registers::ParseDef defParser;
  defParser.readCellCoords(filePath);
  // defParser.readCellCoords("innovus/db/sha256_v21.def");
  

  std::filesystem::path outName = filePath.filename();
  outName += "_dff_coords.csv";

  std::filesystem::path outPath = std::filesystem::path(outDir) / outName;

  defParser.saveFFCellCoords(outPath.string());
  // defParser.saveFFCellCoords("ff_coords/" + std::string(filePath) + "_dff_coords.csv");
  // defParser.saveFFCellCoords("dff_coords.csv");

  return 0;
}