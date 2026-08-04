module prim_clock_gating (
    input  logic clk_i,
    input  logic en_i,
    input  logic test_en_i,
    output logic clk_o
);

  logic en_latch;

  always_latch begin
    if (!clk_i) begin
      en_latch <= en_i | test_en_i;
    end
  end

  assign clk_o = clk_i & en_latch;

endmodule

// // Copyright lowRISC contributors.
// // Licensed under the Apache License, Version 2.0, see LICENSE for details.
// // SPDX-License-Identifier: Apache-2.0

// module prim_clock_gating (
//   input         clk_i,
//   input         en_i,
//   input         test_en_i,
//   output logic  clk_o
// );

//   BUFGCE u_clock_gating (
//     .I  (clk_i),
//     .CE (en_i | test_en_i),
//     .O  (clk_o)
//   );

// endmodule
