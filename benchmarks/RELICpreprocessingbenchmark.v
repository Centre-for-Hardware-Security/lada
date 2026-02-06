// -----------------------------------------------------------------------------
// Gate-level toy netlist using ASAP7_75t_L cells only:
//   AND2x2_ASAP7_75t_L
//   OR2x2_ASAP7_75t_L
//   INVx1_ASAP7_75t_L
//
// Tweaks per request:
//  - Removed "wire" keywords from module ports.
//  - Added local nets so that ALL gate inputs are driven by local nets
//    (no cell input pins connect directly to primary inputs).
// -----------------------------------------------------------------------------

module asap7_toy_merge_cases (
  input  [11:0] in,
  output [3:0]  y,
  output        y_mix
);

  // ===========================================================================
  // Input staging: create ONLY local nets used as sources to all other gates.
  // (No gate will take in[*] directly as an input.)
  // ===========================================================================
  wire pi0, pi1, pi2, pi3, pi4, pi5, pi6, pi7, pi8, pi9, pi10, pi11;

  // Use only INV to buffer/rename primary inputs into local nets
  INVx1_ASAP7_75t_L U_PI0  (.A(in[0]),  .Y(pi0));
  INVx1_ASAP7_75t_L U_PI1  (.A(in[1]),  .Y(pi1));
  INVx1_ASAP7_75t_L U_PI2  (.A(in[2]),  .Y(pi2));
  INVx1_ASAP7_75t_L U_PI3  (.A(in[3]),  .Y(pi3));
  INVx1_ASAP7_75t_L U_PI4  (.A(in[4]),  .Y(pi4));
  INVx1_ASAP7_75t_L U_PI5  (.A(in[5]),  .Y(pi5));
  INVx1_ASAP7_75t_L U_PI6  (.A(in[6]),  .Y(pi6));
  INVx1_ASAP7_75t_L U_PI7  (.A(in[7]),  .Y(pi7));
  INVx1_ASAP7_75t_L U_PI8  (.A(in[8]),  .Y(pi8));
  INVx1_ASAP7_75t_L U_PI9  (.A(in[9]),  .Y(pi9));
  INVx1_ASAP7_75t_L U_PI10 (.A(in[10]), .Y(pi10));
  INVx1_ASAP7_75t_L U_PI11 (.A(in[11]), .Y(pi11));

  // Extra local inversions for variety (still only local nets)
  wire n0, n1, n2, n3;
  INVx1_ASAP7_75t_L U_INV0 (.A(pi0), .Y(n0));
  INVx1_ASAP7_75t_L U_INV1 (.A(pi1), .Y(n1));
  INVx1_ASAP7_75t_L U_INV2 (.A(pi2), .Y(n2));
  INVx1_ASAP7_75t_L U_INV3 (.A(pi3), .Y(n3));

  // ===========================================================================
  // (1) OR -> OR (non-inverted child output)
  // ===========================================================================
  wire or1_child, or1_out;
  OR2x2_ASAP7_75t_L U_OR1_CHILD  (.A(pi4),      .B(n0),   .Y(or1_child));
  OR2x2_ASAP7_75t_L U_OR1_PARENT (.A(or1_child), .B(pi5), .Y(or1_out));
  assign y[0] = or1_out;

  // Another OR->OR instance
  wire or2_child, or2_out;
  OR2x2_ASAP7_75t_L U_OR2_CHILD  (.A(pi6),      .B(n1),   .Y(or2_child));
  OR2x2_ASAP7_75t_L U_OR2_PARENT (.A(or2_child), .B(pi7), .Y(or2_out));

  // ===========================================================================
  // (2) AND -> AND (non-inverted child output)
  // ===========================================================================
  wire and1_child, and1_out;
  AND2x2_ASAP7_75t_L U_AND1_CHILD  (.A(pi8),        .B(n2),   .Y(and1_child));
  AND2x2_ASAP7_75t_L U_AND1_PARENT (.A(and1_child), .B(pi9),  .Y(and1_out));
  assign y[1] = and1_out;

  // Another AND->AND instance
  wire and2_child, and2_out;
  AND2x2_ASAP7_75t_L U_AND2_CHILD  (.A(pi10),       .B(n3),    .Y(and2_child));
  AND2x2_ASAP7_75t_L U_AND2_PARENT (.A(and2_child), .B(pi11),  .Y(and2_out));

  // ===========================================================================
  // (3) AND -> INV -> OR
  // ===========================================================================
  wire and3_child, and3_inv, or3_out;
  AND2x2_ASAP7_75t_L U_AND3_CHILD (.A(or2_out),  .B(and2_out), .Y(and3_child));
  INVx1_ASAP7_75t_L  U_AND3_INV   (.A(and3_child),             .Y(and3_inv));
  OR2x2_ASAP7_75t_L  U_OR3_PARENT (.A(and3_inv), .B(and1_out),  .Y(or3_out));
  assign y[2] = or3_out;

  // Another AND->INV->OR instance
  wire and4_child, and4_inv, or4_out;
  AND2x2_ASAP7_75t_L U_AND4_CHILD (.A(or1_out),  .B(or2_out),  .Y(and4_child));
  INVx1_ASAP7_75t_L  U_AND4_INV   (.A(and4_child),            .Y(and4_inv));
  OR2x2_ASAP7_75t_L  U_OR4_PARENT (.A(and4_inv), .B(and2_out), .Y(or4_out));

  // ===========================================================================
  // (4) OR -> INV -> AND
  // ===========================================================================
  wire or5_child, or5_inv, and5_out;
  OR2x2_ASAP7_75t_L  U_OR5_CHILD   (.A(or3_out),  .B(n0),     .Y(or5_child));
  INVx1_ASAP7_75t_L  U_OR5_INV     (.A(or5_child),            .Y(or5_inv));
  AND2x2_ASAP7_75t_L U_AND5_PARENT (.A(or5_inv),  .B(or1_out), .Y(and5_out));
  assign y[3] = and5_out;

  // ===========================================================================
  // Extra mixing logic (all inputs are local nets)
  // ===========================================================================
  wire mix0, mix1, mix2, mix3, mix4;

  OR2x2_ASAP7_75t_L  U_MIX0 (.A(or4_out), .B(and5_out), .Y(mix0));
  AND2x2_ASAP7_75t_L U_MIX1 (.A(or1_out), .B(and1_out), .Y(mix1));
  OR2x2_ASAP7_75t_L  U_MIX2 (.A(or3_out), .B(and5_out), .Y(mix2));
  AND2x2_ASAP7_75t_L U_MIX3 (.A(mix0),    .B(mix1),     .Y(mix3));
  OR2x2_ASAP7_75t_L  U_MIX4 (.A(mix2),    .B(mix3),     .Y(mix4));

  assign y_mix = mix4;

endmodule
