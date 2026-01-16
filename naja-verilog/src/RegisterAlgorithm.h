// SPDX-FileCopyrightText: 2023 The Naja verilog authors <https://github.com/najaeda/naja-verilog/blob/main/AUTHORS>
//
// SPDX-License-Identifier: Apache-2.0

#ifndef __REGISTER_ALGORITHM_H_
#define __REGISTER_ALGORITHM_H_

#include <list>
#include <filesystem>
#include <istream>

#include "VerilogConstructor.h"
#include "VerilogTypes.h"
#include "../test/VerilogConstructorTest.h"

namespace nv = naja::verilog;

namespace re_registers {
  
class RegisterAlgorithm {
  public:
    RegisterAlgorithm() = default;

    void createNetlistGraph();

  private:
    
};

}

#endif
