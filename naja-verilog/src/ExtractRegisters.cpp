#include <iostream>
#include <string>

#include "VerilogConstructor.h" 

namespace nv = naja::verilog;

namespace {

    void commandLine() {
    std::cerr << "naja_verilog_test design.v" << std::endl;
}

class ExtractRegisters : public nv::VerilogConstructor {
public:
  ExtractRegisters() = default;

  void startInstantiation(const nv::Identifier& model) override {
    current_model_ = model.name_;   // "AND2X1", "INV_X1", etc.
  }

  void addInstance(const nv::Identifier& instance) override {
    
  }



  void endInstantiation() override {
  }
};

}

int main(int argc, char* argv[]) {
  if (argc < 2) {
    commandLine();
    exit(1);
  }

  VerilogConstructorExample constructor;
  std::filesystem::path filePath(argv[1]);
  constructor.parse(filePath);
  return 0;
}