
module SNPS_CLOCK_GATE_HIGH_spi_top_0 ( CLK, EN, ENCLK, TE );
  input CLK, EN, TE;
  output ENCLK;


  ICGx1_ASAP7_75t_L latch ( .CLK(CLK), .ENA(EN), .SE(TE), .GCLK(ENCLK) );
endmodule


module SNPS_CLOCK_GATE_HIGH_spi_top_4 ( CLK, EN, ENCLK, TE );
  input CLK, EN, TE;
  output ENCLK;


  ICGx1_ASAP7_75t_L latch ( .CLK(CLK), .ENA(EN), .SE(TE), .GCLK(ENCLK) );
endmodule


module SNPS_CLOCK_GATE_HIGH_spi_top_3 ( CLK, EN, ENCLK, TE );
  input CLK, EN, TE;
  output ENCLK;


  ICGx1_ASAP7_75t_L latch ( .CLK(CLK), .ENA(EN), .SE(TE), .GCLK(ENCLK) );
endmodule


module SNPS_CLOCK_GATE_HIGH_spi_top_2 ( CLK, EN, ENCLK, TE );
  input CLK, EN, TE;
  output ENCLK;


  ICGx1_ASAP7_75t_L latch ( .CLK(CLK), .ENA(EN), .SE(TE), .GCLK(ENCLK) );
endmodule


module SNPS_CLOCK_GATE_HIGH_spi_top_1 ( CLK, EN, ENCLK, TE );
  input CLK, EN, TE;
  output ENCLK;


  ICGx1_ASAP7_75t_L latch ( .CLK(CLK), .ENA(EN), .SE(TE), .GCLK(ENCLK) );
endmodule


module SNPS_CLOCK_GATE_HIGH_spi_shift_1 ( CLK, EN, ENCLK, TE );
  input CLK, EN, TE;
  output ENCLK;


  ICGx1_ASAP7_75t_L latch ( .CLK(CLK), .ENA(EN), .SE(TE), .GCLK(ENCLK) );
endmodule


module SNPS_CLOCK_GATE_HIGH_spi_shift_0 ( CLK, EN, ENCLK, TE );
  input CLK, EN, TE;
  output ENCLK;


  ICGx1_ASAP7_75t_L latch ( .CLK(CLK), .ENA(EN), .SE(TE), .GCLK(ENCLK) );
endmodule


module spi_top ( wb_clk_i, wb_rst_i, wb_adr_i, wb_dat_i, wb_dat_o, wb_sel_i, 
        wb_we_i, wb_stb_i, wb_cyc_i, wb_ack_o, wb_err_o, wb_int_o, ss_pad_o, 
        sclk_pad_o, mosi_pad_o, miso_pad_i );
  input [4:0] wb_adr_i;
  input [31:0] wb_dat_i;
  output [31:0] wb_dat_o;
  input [3:0] wb_sel_i;
  output [7:0] ss_pad_o;
  input wb_clk_i, wb_rst_i, wb_we_i, wb_stb_i, wb_cyc_i, miso_pad_i;
  output wb_ack_o, wb_err_o, wb_int_o, sclk_pad_o, mosi_pad_o;
  wire   tip, pos_edge, N39, N40, N48, N51, N55, neg_edge, \_0_net_[3] ,
         \_0_net_[2] , \_0_net_[1] , \_0_net_[0] , net144, \shift/net186 ,
         net150, net155, net160, net165, n158, n159, n160, n161, n162, n163,
         n164, n165, n166, n167, n168, n169, n170, n171, n172, n173, n174,
         n175, n176, n177, n178, n179, n180, n181, n182, n183, n184, n185,
         n186, n187, n188, n189, n190, n191, n192, n193, n194, n195, n196,
         n197, n198, n199, n200, n201, n202, n203, n204, n205, n206, n207,
         n208, n209, n210, n211, n212, n213, n214, n215, n216, n217, n218,
         n219, n220, n221, n222, n223, n224, n225, n226, n227, n228, n229,
         n230, n231, n232, n233, n234, n235, n236, n237, n238, n239, n240,
         n241, n242, n243, \clgen/n61 , \clgen/n60 , \clgen/n59 , \clgen/n58 ,
         \clgen/n57 , \clgen/n56 , \clgen/n55 , \clgen/n54 , \clgen/n53 ,
         \clgen/n52 , \clgen/n51 , \clgen/n50 , \clgen/n49 , \clgen/n48 ,
         \clgen/n47 , \clgen/n46 , \clgen/n45 , \clgen/N41 , \clgen/N20 ,
         \clgen/N19 , \clgen/N18 , \clgen/N17 , \clgen/N16 , \clgen/N15 ,
         \clgen/N14 , \clgen/N13 , \clgen/N12 , \clgen/N11 , \clgen/N10 ,
         \clgen/N9 , \clgen/N8 , \clgen/N7 , \clgen/N6 , \clgen/N5 ,
         \shift/n681 , \shift/n680 , \shift/n679 , \shift/n678 , \shift/n677 ,
         \shift/n676 , \shift/n675 , \shift/n674 , \shift/n673 , \shift/n672 ,
         \shift/n671 , \shift/n670 , \shift/n669 , \shift/n668 , \shift/n667 ,
         \shift/n666 , \shift/n665 , \shift/n664 , \shift/n663 , \shift/n662 ,
         \shift/n661 , \shift/n660 , \shift/n659 , \shift/n658 , \shift/n657 ,
         \shift/n656 , \shift/n655 , \shift/n654 , \shift/n653 , \shift/n652 ,
         \shift/n651 , \shift/n650 , \shift/n649 , \shift/n648 , \shift/n647 ,
         \shift/n646 , \shift/n645 , \shift/n644 , \shift/n643 , \shift/n642 ,
         \shift/n641 , \shift/n640 , \shift/n639 , \shift/n638 , \shift/n637 ,
         \shift/n636 , \shift/n635 , \shift/n634 , \shift/n633 , \shift/n632 ,
         \shift/n631 , \shift/n630 , \shift/n629 , \shift/n628 , \shift/n627 ,
         \shift/n626 , \shift/n625 , \shift/n624 , \shift/n623 , \shift/n622 ,
         \shift/n621 , \shift/n620 , \shift/n619 , \shift/n618 , \shift/n617 ,
         \shift/n616 , \shift/n615 , \shift/n614 , \shift/n613 , \shift/n612 ,
         \shift/n611 , \shift/n610 , \shift/n609 , \shift/n608 , \shift/n607 ,
         \shift/n606 , \shift/n605 , \shift/n604 , \shift/n603 , \shift/n602 ,
         \shift/n601 , \shift/n600 , \shift/n599 , \shift/n598 , \shift/n597 ,
         \shift/n596 , \shift/n595 , \shift/n594 , \shift/n593 , \shift/n592 ,
         \shift/n591 , \shift/n590 , \shift/n589 , \shift/n588 , \shift/n587 ,
         \shift/n586 , \shift/n585 , \shift/n584 , \shift/n583 , \shift/n581 ,
         \shift/n580 , \shift/n579 , \shift/n578 , \shift/n577 , \shift/n576 ,
         \shift/n575 , \shift/n574 , \shift/n573 , \shift/n572 , \shift/n571 ,
         \shift/n570 , \shift/n569 , \shift/n568 , \shift/n567 , \shift/n566 ,
         \shift/n565 , \shift/n564 , \shift/n563 , \shift/n562 , \shift/n561 ,
         \shift/n560 , \shift/n559 , \shift/n558 , \shift/n557 , \shift/n556 ,
         \shift/n555 , \shift/n554 , \shift/n553 , \shift/n552 , \shift/n551 ,
         \shift/n550 , \shift/n549 , \shift/n548 , \shift/n547 , \shift/n546 ,
         \shift/n545 , \shift/n544 , \shift/n543 , \shift/n542 , \shift/n541 ,
         \shift/n540 , \shift/n539 , \shift/n538 , \shift/n537 , \shift/n536 ,
         \shift/n535 , \shift/n534 , \shift/n533 , \shift/n532 , \shift/n531 ,
         \shift/n530 , \shift/n529 , \shift/n528 , \shift/n527 , \shift/n526 ,
         \shift/n525 , \shift/n524 , \shift/n523 , \shift/n522 , \shift/n521 ,
         \shift/n520 , \shift/n519 , \shift/n518 , \shift/n517 , \shift/n516 ,
         \shift/n515 , \shift/n514 , \shift/n513 , \shift/n512 , \shift/n511 ,
         \shift/n509 , \shift/n508 , \shift/n507 , \shift/n506 , \shift/n505 ,
         \shift/n504 , \shift/n503 , \shift/n502 , \shift/n501 , \shift/n500 ,
         \shift/n499 , \shift/n498 , \shift/n497 , \shift/n496 , \shift/n495 ,
         \shift/n494 , \shift/n493 , \shift/n492 , \shift/n491 , \shift/n490 ,
         \shift/n489 , \shift/n488 , \shift/n487 , \shift/n486 , \shift/n485 ,
         \shift/n484 , \shift/n483 , \shift/n482 , \shift/n481 , \shift/n480 ,
         \shift/n479 , \shift/n478 , \shift/n477 , \shift/n476 , \shift/n475 ,
         \shift/n474 , \shift/n473 , \shift/n472 , \shift/n471 , \shift/n470 ,
         \shift/n469 , \shift/n468 , \shift/n467 , \shift/n466 , \shift/n465 ,
         \shift/n464 , \shift/n463 , \shift/n462 , \shift/n461 , \shift/n460 ,
         \shift/n459 , \shift/n458 , \shift/n457 , \shift/n456 , \shift/n455 ,
         \shift/n454 , \shift/n453 , \shift/n452 , \shift/n451 , \shift/n450 ,
         \shift/n449 , \shift/n448 , \shift/n447 , \shift/n446 , \shift/n445 ,
         \shift/n444 , \shift/n443 , \shift/n442 , \shift/n441 , \shift/n440 ,
         \shift/n439 , \shift/n438 , \shift/n437 , \shift/n436 , \shift/n435 ,
         \shift/n434 , \shift/n433 , \shift/n432 , \shift/n431 , \shift/n430 ,
         \shift/n429 , \shift/n428 , \shift/n427 , \shift/n426 , \shift/n425 ,
         \shift/n424 , \shift/n423 , \shift/n422 , \shift/n421 , \shift/n420 ,
         \shift/n419 , \shift/n418 , \shift/n417 , \shift/n416 , \shift/n415 ,
         \shift/n414 , \shift/n413 , \shift/n412 , \shift/n411 , \shift/n410 ,
         \shift/n409 , \shift/n408 , \shift/n407 , \shift/n406 , \shift/n405 ,
         \shift/n404 , \shift/n403 , \shift/n402 , \shift/n401 , \shift/n400 ,
         \shift/n399 , \shift/n398 , \shift/n397 , \shift/n396 , \shift/n395 ,
         \shift/n394 , \shift/n393 , \shift/n392 , \shift/n391 , \shift/n390 ,
         \shift/n389 , \shift/n388 , \shift/n387 , \shift/n386 , \shift/n385 ,
         \shift/n384 , \shift/n383 , \shift/n382 , \shift/n381 , \shift/n380 ,
         \shift/n379 , \shift/n378 , \shift/n377 , \shift/n376 , \shift/n375 ,
         \shift/n374 , \shift/n373 , \shift/n372 , \shift/n371 , \shift/n370 ,
         \shift/n369 , \shift/n368 , \shift/n367 , \shift/n366 , \shift/n365 ,
         \shift/n364 , \shift/n363 , \shift/n362 , \shift/n361 , \shift/n360 ,
         \shift/n359 , \shift/n358 , \shift/n357 , \shift/n356 , \shift/n355 ,
         \shift/n354 , \shift/n353 , \shift/n352 , \shift/n351 , \shift/n350 ,
         \shift/n349 , \shift/n348 , \shift/n347 , \shift/n346 , \shift/n345 ,
         \shift/n344 , \shift/net191 , \shift/net185 , \shift/net168 ,
         \shift/N518 , \shift/N112 , \shift/N95 , \shift/N94 , \shift/N93 ,
         \shift/N92 , \shift/N91 , \shift/N90 , \shift/N89 , \shift/N67 ,
         \shift/N66 , \shift/N65 , \shift/N64 , \shift/N63 , \shift/N62 ,
         \shift/N61 , \shift/N60 , \shift/N59 , \shift/N58 , \shift/N57 ,
         \shift/N56 , \shift/N55 , \shift/N54 , \shift/N53 , \shift/N52 ,
         \shift/N51 , \shift/N50 , \shift/N49 , \shift/N48 , \shift/N47 ,
         \shift/N44 , \shift/N43 , \shift/N42 , \shift/N41 , \shift/N40 ,
         \shift/N39 , \shift/N37 , \shift/N36 , \shift/N35 , \shift/N34 ,
         \shift/N33 , \shift/N32 , \shift/N31 , \shift/N27 , \shift/N26 ,
         \shift/N25 , \shift/N24 , \shift/N23 , \shift/N22 , n254, n255, n256,
         n257, n258, n259, n260, n261, n262, n263, n264, n265, n266, n267,
         n268, n269, n270, n271, n272, n273, n274, n275, n276, n277, n278,
         n279, n280, n281, n282, n283, n284, n285, n286, n287, n288, n289,
         n290, n291, n292, n293, n294, n295, n296, n297, n298, n299, n300,
         n301, n302, n303, n304, n305, n306, n307, n308, n309, n310, n311,
         n312, n313, n314, n315, n316, n317, n318, n319, n320, n321, n322,
         n323, n324, n325, n326, n327, n328, n329, n330, n331, n332, n333,
         n334, n335, n336, n337, n338, n339, n340, n341, n342, n343, n344,
         n345, n346, n347, n348, n349, n350, n351, n352, n353, n354, n355,
         n356, n357, n358, n359, n360, n361, n362, n363, n364, n365, n366,
         n367, n368, n369, n370, n371, n372, n373, n374, n375, n376, n377,
         n378, n379, n380, n381, n382, n383, n384, n385, n386, n387, n388,
         n389, n390, n391, n392, n393, n394, n395, n396, n397, n398, n399,
         n400, n401, n402, n403, n404, n405, n406, n407, n408, n409, n410,
         n411, n412, n413, n414, n415, n416, n417, n418, n419, n420, n421,
         n422, n423, n424, n425, n426, n427, n428, n429, n430, n431, n432,
         n433, n434, n435, n436, n437, n438, n439, n440, n441, n442, n443,
         n444, n445, n446, n447, n448, n449, n450, n451, n452, n453, n454,
         n455, n456, n457, n458, n459, n460, n461, n462, n463, n464, n465,
         n466, n467, n468, n469, n470, n471, n472, n473, n474, n475, n476,
         n477, n478, n479, n480, n481, n482, n483, n484, n485, n486, n487,
         n488, n489, n490, n491, n492, n493, n494, n495, n496, n497, n498,
         n499, n500, n501, n502, n503, n504, n505, n506, n507, n508, n509,
         n510, n511, n512, n513, n514, n515, n516, n517, n518, n519, n520,
         n521, n522, n523, n524, n525, n526, n527, n528, n529, n530, n531,
         n532, n533, n534, n535, n536, n537, n538, n539, n540, n541, n542,
         n543, n544, n545, n546, n547, n548, n549, n550, n551, n552, n553,
         n554, n555, n556, n557, n558, n559, n560, n561, n562, n563, n564,
         n565, n566, n567, n568, n569, n570, n571, n572, n573, n574, n575,
         n576, n577, n578, n579, n580, n581, n582, n583, n584, n585, n586,
         n587, n588, n589, n590, n591, n592, n593, n594, n595, n596, n597,
         n598, n599, n600, n601, n602, n603, n604, n605, n606, n607, n608,
         n609, n610, n611, n612, n613, n614, n615, n616, n617, n618, n619,
         n620, n621, n622, n623, n624, n625, n626, n627, n628, n629, n630,
         n631, n632, n633, n634, n635, n636, n637, n638, n639, n640, n641,
         n642, n643, n644, n645, n646, n647, n648, n649, n650, n651, n652,
         n653, n654, n655, n656, n657, n658, n659, n660, n661, n662, n663,
         n664, n665, n666, n667, n668, n669, n670, n671, n672, n673, n674,
         n675, n676, n677, n678, n679, n680, n681, n682, n683, n684, n685,
         n686, n687, n688, \shift/sub_82/n31 , \shift/sub_82/n30 ,
         \shift/sub_82/n29 , \shift/sub_82/n28 , \shift/sub_82/n27 ,
         \shift/sub_82/n26 , \shift/sub_82/n25 , \shift/sub_82/n24 ,
         \shift/sub_82/n23 , \shift/sub_82/n22 , \shift/sub_82/n21 ,
         \shift/sub_82/n20 , \shift/sub_82/n19 , \shift/sub_82/n18 ,
         \shift/sub_82/n17 , \shift/sub_82/n16 , \shift/sub_82/n15 ,
         \shift/sub_82/n14 , \shift/sub_82/n12 , \shift/sub_82/n10 ,
         \shift/sub_82/n8 , \shift/sub_82/n6 , \shift/sub_82/n4 ,
         \shift/sub_82/n2 , \shift/add_83/n20 , \shift/add_83/n19 ,
         \shift/add_83/n18 , \shift/add_83/n17 , \shift/add_83/n16 ,
         \shift/add_83/n15 , \shift/add_83/n14 , \shift/add_83/n13 ,
         \shift/add_83/n12 , \shift/add_83/n11 , \shift/add_83/n8 ,
         \shift/add_83/n6 , \shift/add_83/n4 , \shift/add_83/n2 ,
         \shift/sub_83/n31 , \shift/sub_83/n30 , \shift/sub_83/n29 ,
         \shift/sub_83/n28 , \shift/sub_83/n27 , \shift/sub_83/n26 ,
         \shift/sub_83/n25 , \shift/sub_83/n24 , \shift/sub_83/n23 ,
         \shift/sub_83/n22 , \shift/sub_83/n21 , \shift/sub_83/n20 ,
         \shift/sub_83/n19 , \shift/sub_83/n18 , \shift/sub_83/n17 ,
         \shift/sub_83/n16 , \shift/sub_83/n15 , \shift/sub_83/n14 ,
         \shift/sub_83/n12 , \shift/sub_83/n10 , \shift/sub_83/n8 ,
         \shift/sub_83/n6 , \shift/sub_83/n4 , \shift/sub_83/n2 ,
         \clgen/sub_80/n27 , \clgen/sub_80/n26 , \clgen/sub_80/n25 ,
         \clgen/sub_80/n24 , \clgen/sub_80/n23 , \clgen/sub_80/n22 ,
         \clgen/sub_80/n21 , \clgen/sub_80/n20 , \clgen/sub_80/n19 ,
         \clgen/sub_80/n18 , \clgen/sub_80/n17 , \clgen/sub_80/n16 ,
         \clgen/sub_80/n15 , \clgen/sub_80/n14 , \clgen/sub_80/n12 ,
         \clgen/sub_80/n11 , \clgen/sub_80/n10 , \clgen/sub_80/n9 ,
         \clgen/sub_80/n8 , \clgen/sub_80/n7 , \clgen/sub_80/n6 ,
         \clgen/sub_80/n5 , \clgen/sub_80/n4 , \clgen/sub_80/n3 ,
         \clgen/sub_80/n2 , \clgen/sub_80/n1 ;
  wire   [127:0] rx;
  wire   [13:0] ctrl;
  wire   [15:0] divider;
  wire   [7:0] ss;
  wire   [15:0] \clgen/cnt ;
  wire   [7:0] \shift/cnt ;
  assign wb_err_o = \shift/net186 ;

  AOI22xp5_ASAP7_75t_L U150 ( .A1(ss[7]), .A2(n621), .B1(divider[7]), .B2(n620), .Y(n164) );
  AOI22xp5_ASAP7_75t_L U151 ( .A1(ctrl[7]), .A2(n626), .B1(rx[7]), .B2(n559), 
        .Y(n163) );
  AOI22xp5_ASAP7_75t_L U152 ( .A1(ss[6]), .A2(n621), .B1(divider[6]), .B2(n620), .Y(n167) );
  AOI22xp5_ASAP7_75t_L U153 ( .A1(ctrl[6]), .A2(n626), .B1(rx[6]), .B2(n559), 
        .Y(n166) );
  AOI22xp5_ASAP7_75t_L U154 ( .A1(ss[5]), .A2(n621), .B1(divider[5]), .B2(n620), .Y(n170) );
  AOI22xp5_ASAP7_75t_L U155 ( .A1(ctrl[5]), .A2(n626), .B1(rx[5]), .B2(n559), 
        .Y(n169) );
  AOI22xp5_ASAP7_75t_L U156 ( .A1(ss[4]), .A2(n621), .B1(divider[4]), .B2(n620), .Y(n173) );
  AOI22xp5_ASAP7_75t_L U157 ( .A1(ctrl[4]), .A2(n626), .B1(rx[4]), .B2(n559), 
        .Y(n172) );
  AOI22xp5_ASAP7_75t_L U158 ( .A1(ss[3]), .A2(n621), .B1(divider[3]), .B2(n620), .Y(n176) );
  AOI22xp5_ASAP7_75t_L U159 ( .A1(ctrl[3]), .A2(n626), .B1(rx[3]), .B2(n559), 
        .Y(n175) );
  AOI22xp5_ASAP7_75t_L U161 ( .A1(rx[31]), .A2(n560), .B1(rx[63]), .B2(n566), 
        .Y(n179) );
  AOI22xp5_ASAP7_75t_L U162 ( .A1(rx[127]), .A2(n569), .B1(rx[95]), .B2(n595), 
        .Y(n178) );
  AOI22xp5_ASAP7_75t_L U164 ( .A1(rx[30]), .A2(n560), .B1(rx[62]), .B2(n566), 
        .Y(n181) );
  AOI22xp5_ASAP7_75t_L U165 ( .A1(rx[126]), .A2(n569), .B1(rx[94]), .B2(n595), 
        .Y(n180) );
  AOI22xp5_ASAP7_75t_L U166 ( .A1(ss[2]), .A2(n621), .B1(divider[2]), .B2(n620), .Y(n183) );
  AOI22xp5_ASAP7_75t_L U167 ( .A1(ctrl[2]), .A2(n626), .B1(rx[2]), .B2(n559), 
        .Y(n182) );
  AOI22xp5_ASAP7_75t_L U169 ( .A1(rx[29]), .A2(n560), .B1(rx[61]), .B2(n566), 
        .Y(n186) );
  AOI22xp5_ASAP7_75t_L U170 ( .A1(rx[125]), .A2(n569), .B1(rx[93]), .B2(n595), 
        .Y(n185) );
  AOI22xp5_ASAP7_75t_L U172 ( .A1(rx[28]), .A2(n560), .B1(rx[60]), .B2(n565), 
        .Y(n188) );
  AOI22xp5_ASAP7_75t_L U173 ( .A1(rx[124]), .A2(n569), .B1(rx[92]), .B2(n595), 
        .Y(n187) );
  AOI22xp5_ASAP7_75t_L U175 ( .A1(rx[27]), .A2(n560), .B1(rx[59]), .B2(n565), 
        .Y(n190) );
  AOI22xp5_ASAP7_75t_L U176 ( .A1(rx[123]), .A2(n569), .B1(rx[91]), .B2(n594), 
        .Y(n189) );
  AOI22xp5_ASAP7_75t_L U178 ( .A1(rx[26]), .A2(n560), .B1(rx[58]), .B2(n565), 
        .Y(n192) );
  AOI22xp5_ASAP7_75t_L U179 ( .A1(rx[122]), .A2(n569), .B1(rx[90]), .B2(n594), 
        .Y(n191) );
  AOI22xp5_ASAP7_75t_L U181 ( .A1(rx[25]), .A2(n560), .B1(rx[57]), .B2(n565), 
        .Y(n194) );
  AOI22xp5_ASAP7_75t_L U182 ( .A1(rx[121]), .A2(n568), .B1(rx[89]), .B2(n594), 
        .Y(n193) );
  AOI22xp5_ASAP7_75t_L U184 ( .A1(rx[24]), .A2(n560), .B1(rx[56]), .B2(n565), 
        .Y(n196) );
  AOI22xp5_ASAP7_75t_L U185 ( .A1(rx[120]), .A2(n568), .B1(rx[88]), .B2(n594), 
        .Y(n195) );
  AOI22xp5_ASAP7_75t_L U187 ( .A1(rx[23]), .A2(n560), .B1(rx[55]), .B2(n565), 
        .Y(n198) );
  AOI22xp5_ASAP7_75t_L U188 ( .A1(rx[119]), .A2(n568), .B1(rx[87]), .B2(n594), 
        .Y(n197) );
  AOI22xp5_ASAP7_75t_L U190 ( .A1(rx[22]), .A2(n560), .B1(rx[54]), .B2(n565), 
        .Y(n200) );
  AOI22xp5_ASAP7_75t_L U191 ( .A1(rx[118]), .A2(n568), .B1(rx[86]), .B2(n594), 
        .Y(n199) );
  AOI22xp5_ASAP7_75t_L U193 ( .A1(rx[21]), .A2(n559), .B1(rx[53]), .B2(n565), 
        .Y(n202) );
  AOI22xp5_ASAP7_75t_L U194 ( .A1(rx[117]), .A2(n568), .B1(rx[85]), .B2(n594), 
        .Y(n201) );
  AOI22xp5_ASAP7_75t_L U196 ( .A1(rx[20]), .A2(n560), .B1(rx[52]), .B2(n565), 
        .Y(n204) );
  AOI22xp5_ASAP7_75t_L U197 ( .A1(rx[116]), .A2(n568), .B1(rx[84]), .B2(n594), 
        .Y(n203) );
  AOI22xp5_ASAP7_75t_L U198 ( .A1(ss[1]), .A2(n621), .B1(divider[1]), .B2(n620), .Y(n206) );
  AOI22xp5_ASAP7_75t_L U199 ( .A1(ctrl[1]), .A2(n626), .B1(rx[1]), .B2(n559), 
        .Y(n205) );
  AOI22xp5_ASAP7_75t_L U201 ( .A1(rx[19]), .A2(n559), .B1(rx[51]), .B2(n565), 
        .Y(n209) );
  AOI22xp5_ASAP7_75t_L U202 ( .A1(rx[115]), .A2(n568), .B1(rx[83]), .B2(n594), 
        .Y(n208) );
  AOI22xp5_ASAP7_75t_L U204 ( .A1(rx[18]), .A2(n559), .B1(rx[50]), .B2(n565), 
        .Y(n211) );
  AOI22xp5_ASAP7_75t_L U205 ( .A1(rx[114]), .A2(n568), .B1(rx[82]), .B2(n594), 
        .Y(n210) );
  AOI22xp5_ASAP7_75t_L U207 ( .A1(rx[17]), .A2(n559), .B1(rx[49]), .B2(n565), 
        .Y(n213) );
  AOI22xp5_ASAP7_75t_L U208 ( .A1(rx[113]), .A2(n568), .B1(rx[81]), .B2(n594), 
        .Y(n212) );
  AOI22xp5_ASAP7_75t_L U210 ( .A1(rx[16]), .A2(n559), .B1(rx[48]), .B2(n565), 
        .Y(n215) );
  AOI22xp5_ASAP7_75t_L U211 ( .A1(rx[112]), .A2(n568), .B1(rx[80]), .B2(n594), 
        .Y(n214) );
  AOI22xp5_ASAP7_75t_L U213 ( .A1(rx[111]), .A2(n568), .B1(rx[79]), .B2(n594), 
        .Y(n216) );
  AOI22xp5_ASAP7_75t_L U215 ( .A1(rx[110]), .A2(n568), .B1(rx[78]), .B2(n595), 
        .Y(n218) );
  AOI22xp5_ASAP7_75t_L U220 ( .A1(ss[0]), .A2(n621), .B1(divider[0]), .B2(n620), .Y(n229) );
  AOI22xp5_ASAP7_75t_L U221 ( .A1(ctrl[0]), .A2(n626), .B1(rx[0]), .B2(n559), 
        .Y(n228) );
  OAI22xp5_ASAP7_75t_L U222 ( .A1(n554), .A2(n239), .B1(n237), .B2(n688), .Y(
        n238) );
  NAND2xp5_ASAP7_75t_L U223 ( .A(ss[0]), .B(n240), .Y(ss_pad_o[0]) );
  NAND2xp5_ASAP7_75t_L U224 ( .A(ss[1]), .B(n240), .Y(ss_pad_o[1]) );
  NAND2xp5_ASAP7_75t_L U225 ( .A(ss[2]), .B(n240), .Y(ss_pad_o[2]) );
  NAND2xp5_ASAP7_75t_L U226 ( .A(ss[3]), .B(n240), .Y(ss_pad_o[3]) );
  NAND2xp5_ASAP7_75t_L U227 ( .A(ss[4]), .B(n240), .Y(ss_pad_o[4]) );
  NAND2xp5_ASAP7_75t_L U228 ( .A(ss[5]), .B(n240), .Y(ss_pad_o[5]) );
  NAND2xp5_ASAP7_75t_L U229 ( .A(ss[6]), .B(n240), .Y(ss_pad_o[6]) );
  NAND2xp5_ASAP7_75t_L U230 ( .A(ss[7]), .B(n240), .Y(ss_pad_o[7]) );
  NAND2xp5_ASAP7_75t_L U231 ( .A(ctrl[13]), .B(n688), .Y(n240) );
  NAND2xp5_ASAP7_75t_L U233 ( .A(wb_adr_i[3]), .B(wb_adr_i[2]), .Y(n231) );
  NAND2xp5_ASAP7_75t_L U236 ( .A(n242), .B(wb_adr_i[2]), .Y(n232) );
  NAND2xp5_ASAP7_75t_L U238 ( .A(n242), .B(n629), .Y(n235) );
  NAND2xp5_ASAP7_75t_L U241 ( .A(wb_adr_i[3]), .B(wb_adr_i[4]), .Y(n234) );
  NAND2xp5_ASAP7_75t_L U245 ( .A(wb_adr_i[4]), .B(wb_adr_i[2]), .Y(n233) );
  AOI222xp33_ASAP7_75t_L U258 ( .A1(rx[9]), .A2(n560), .B1(divider[9]), .B2(
        n620), .C1(ctrl[9]), .C2(n626), .Y(n159) );
  AOI222xp33_ASAP7_75t_L U259 ( .A1(rx[73]), .A2(n595), .B1(rx[41]), .B2(n566), 
        .C1(rx[105]), .C2(n569), .Y(n158) );
  AOI222xp33_ASAP7_75t_L U260 ( .A1(rx[8]), .A2(n560), .B1(divider[8]), .B2(
        n620), .C1(ctrl[8]), .C2(n626), .Y(n162) );
  AOI222xp33_ASAP7_75t_L U261 ( .A1(rx[72]), .A2(n596), .B1(rx[40]), .B2(n566), 
        .C1(rx[104]), .C2(n569), .Y(n161) );
  AOI222xp33_ASAP7_75t_L U263 ( .A1(rx[71]), .A2(n596), .B1(rx[39]), .B2(n566), 
        .C1(rx[103]), .C2(n569), .Y(n165) );
  AOI222xp33_ASAP7_75t_L U265 ( .A1(rx[70]), .A2(n596), .B1(rx[38]), .B2(n566), 
        .C1(rx[102]), .C2(n569), .Y(n168) );
  AOI222xp33_ASAP7_75t_L U267 ( .A1(rx[69]), .A2(n596), .B1(rx[37]), .B2(n566), 
        .C1(rx[101]), .C2(n569), .Y(n171) );
  AOI222xp33_ASAP7_75t_L U269 ( .A1(rx[68]), .A2(n596), .B1(rx[36]), .B2(n566), 
        .C1(rx[100]), .C2(n569), .Y(n174) );
  AOI222xp33_ASAP7_75t_L U271 ( .A1(rx[67]), .A2(n595), .B1(rx[35]), .B2(n566), 
        .C1(rx[99]), .C2(n569), .Y(n177) );
  AOI222xp33_ASAP7_75t_L U273 ( .A1(rx[66]), .A2(n595), .B1(rx[34]), .B2(n566), 
        .C1(rx[98]), .C2(n569), .Y(n184) );
  AOI222xp33_ASAP7_75t_L U275 ( .A1(rx[65]), .A2(n595), .B1(rx[33]), .B2(n567), 
        .C1(rx[97]), .C2(n570), .Y(n207) );
  AOI222xp33_ASAP7_75t_L U276 ( .A1(rx[47]), .A2(n566), .B1(divider[15]), .B2(
        n620), .C1(rx[15]), .C2(n561), .Y(n217) );
  AOI222xp33_ASAP7_75t_L U277 ( .A1(rx[46]), .A2(n566), .B1(divider[14]), .B2(
        n620), .C1(rx[14]), .C2(n561), .Y(n219) );
  AOI222xp33_ASAP7_75t_L U278 ( .A1(rx[13]), .A2(n561), .B1(divider[13]), .B2(
        n620), .C1(ctrl[13]), .C2(n626), .Y(n221) );
  AOI222xp33_ASAP7_75t_L U279 ( .A1(rx[77]), .A2(n595), .B1(rx[45]), .B2(n567), 
        .C1(rx[109]), .C2(n570), .Y(n220) );
  AOI222xp33_ASAP7_75t_L U280 ( .A1(rx[12]), .A2(n561), .B1(divider[12]), .B2(
        n620), .C1(ctrl[12]), .C2(n626), .Y(n223) );
  AOI222xp33_ASAP7_75t_L U281 ( .A1(rx[76]), .A2(n595), .B1(rx[44]), .B2(n567), 
        .C1(rx[108]), .C2(n570), .Y(n222) );
  AOI222xp33_ASAP7_75t_L U282 ( .A1(rx[11]), .A2(n561), .B1(divider[11]), .B2(
        n620), .C1(ctrl[11]), .C2(n626), .Y(n225) );
  AOI222xp33_ASAP7_75t_L U283 ( .A1(rx[75]), .A2(n595), .B1(rx[43]), .B2(n567), 
        .C1(rx[107]), .C2(n570), .Y(n224) );
  AOI222xp33_ASAP7_75t_L U284 ( .A1(rx[10]), .A2(n561), .B1(divider[10]), .B2(
        n620), .C1(ctrl[10]), .C2(n626), .Y(n227) );
  AOI222xp33_ASAP7_75t_L U285 ( .A1(rx[74]), .A2(n595), .B1(rx[42]), .B2(n566), 
        .C1(rx[106]), .C2(n570), .Y(n226) );
  AOI222xp33_ASAP7_75t_L U287 ( .A1(rx[64]), .A2(n595), .B1(rx[32]), .B2(n566), 
        .C1(rx[96]), .C2(n570), .Y(n230) );
  AND2x2_ASAP7_75t_L U290 ( .A(pos_edge), .B(n675), .Y(n237) );
  AND2x2_ASAP7_75t_L U291 ( .A(n596), .B(n663), .Y(\_0_net_[2] ) );
  AND2x2_ASAP7_75t_L U292 ( .A(n239), .B(n688), .Y(N51) );
  NAND3xp33_ASAP7_75t_L U293 ( .A(n629), .B(n627), .C(wb_adr_i[4]), .Y(n236)
         );
  NOR5xp2_ASAP7_75t_L U295 ( .A(n241), .B(n662), .C(n233), .D(wb_adr_i[3]), 
        .E(n554), .Y(N40) );
  NAND3xp33_ASAP7_75t_L U296 ( .A(n663), .B(n688), .C(wb_sel_i[0]), .Y(n243)
         );
  NAND3xp33_ASAP7_75t_L U297 ( .A(wb_stb_i), .B(wb_cyc_i), .C(wb_we_i), .Y(
        n241) );
  AND4x1_ASAP7_75t_L \clgen/U81  ( .A(\clgen/n57 ), .B(\clgen/n58 ), .C(
        \clgen/n59 ), .D(\clgen/n60 ), .Y(\clgen/n55 ) );
  A2O1A1Ixp33_ASAP7_75t_L \clgen/U64  ( .A1(ctrl[8]), .A2(n688), .B(sclk_pad_o), .C(n665), .Y(\clgen/n50 ) );
  OAI32xp33_ASAP7_75t_L \clgen/U63  ( .A1(\clgen/n48 ), .A2(n688), .A3(n672), 
        .B1(\clgen/n45 ), .B2(\clgen/n49 ), .Y(\clgen/N41 ) );
  OAI32xp33_ASAP7_75t_L \clgen/U62  ( .A1(\clgen/n45 ), .A2(n675), .A3(
        \clgen/n46 ), .B1(\clgen/n47 ), .B2(n672), .Y(\clgen/n61 ) );
  NAND2xp5_ASAP7_75t_L \clgen/U52  ( .A(\clgen/n55 ), .B(n674), .Y(\clgen/n46 ) );
  NAND2xp5_ASAP7_75t_L \clgen/U50  ( .A(n554), .B(n672), .Y(\clgen/n45 ) );
  NAND2xp5_ASAP7_75t_L \clgen/U49  ( .A(\clgen/cnt [0]), .B(\clgen/n55 ), .Y(
        \clgen/n48 ) );
  DFFASRHQNx1_ASAP7_75t_L \clgen/cnt_reg[14]  ( .D(n256), .CLK(wb_clk_i), 
        .SETN(n318), .RESETN(n556), .QN(\clgen/cnt [14]) );
  DFFASRHQNx1_ASAP7_75t_L \clgen/cnt_reg[13]  ( .D(n257), .CLK(wb_clk_i), 
        .SETN(n318), .RESETN(n557), .QN(\clgen/cnt [13]) );
  DFFASRHQNx1_ASAP7_75t_L \clgen/cnt_reg[12]  ( .D(n258), .CLK(wb_clk_i), 
        .SETN(n318), .RESETN(n556), .QN(\clgen/cnt [12]) );
  DFFASRHQNx1_ASAP7_75t_L \clgen/cnt_reg[11]  ( .D(n259), .CLK(wb_clk_i), 
        .SETN(n318), .RESETN(n557), .QN(\clgen/cnt [11]) );
  DFFASRHQNx1_ASAP7_75t_L \clgen/cnt_reg[10]  ( .D(n261), .CLK(wb_clk_i), 
        .SETN(n318), .RESETN(n557), .QN(\clgen/cnt [10]) );
  DFFASRHQNx1_ASAP7_75t_L \clgen/cnt_reg[9]  ( .D(n263), .CLK(wb_clk_i), 
        .SETN(n318), .RESETN(n557), .QN(\clgen/cnt [9]) );
  DFFASRHQNx1_ASAP7_75t_L \clgen/cnt_reg[8]  ( .D(n264), .CLK(wb_clk_i), 
        .SETN(n318), .RESETN(n557), .QN(\clgen/cnt [8]) );
  DFFASRHQNx1_ASAP7_75t_L \clgen/cnt_reg[7]  ( .D(n265), .CLK(wb_clk_i), 
        .SETN(n318), .RESETN(n557), .QN(\clgen/cnt [7]) );
  DFFASRHQNx1_ASAP7_75t_L \clgen/cnt_reg[6]  ( .D(n268), .CLK(wb_clk_i), 
        .SETN(n318), .RESETN(n556), .QN(\clgen/cnt [6]) );
  DFFASRHQNx1_ASAP7_75t_L \clgen/cnt_reg[5]  ( .D(n270), .CLK(wb_clk_i), 
        .SETN(n318), .RESETN(n557), .QN(\clgen/cnt [5]) );
  DFFASRHQNx1_ASAP7_75t_L \clgen/cnt_reg[3]  ( .D(n276), .CLK(wb_clk_i), 
        .SETN(n318), .RESETN(n557), .QN(\clgen/cnt [3]) );
  DFFASRHQNx1_ASAP7_75t_L \clgen/cnt_reg[2]  ( .D(n275), .CLK(wb_clk_i), 
        .SETN(n318), .RESETN(n556), .QN(\clgen/cnt [2]) );
  DFFASRHQNx1_ASAP7_75t_L \clgen/cnt_reg[1]  ( .D(n274), .CLK(wb_clk_i), 
        .SETN(n318), .RESETN(n557), .QN(\clgen/cnt [1]) );
  DFFASRHQNx1_ASAP7_75t_L \clgen/cnt_reg[15]  ( .D(n255), .CLK(wb_clk_i), 
        .SETN(n318), .RESETN(n557), .QN(\clgen/cnt [15]) );
  DFFASRHQNx1_ASAP7_75t_L \clgen/cnt_reg[0]  ( .D(n273), .CLK(wb_clk_i), 
        .SETN(n318), .RESETN(n557), .QN(\clgen/cnt [0]) );
  OR4x1_ASAP7_75t_L \shift/U832  ( .A(ctrl[0]), .B(ctrl[1]), .C(ctrl[2]), .D(
        ctrl[3]), .Y(\shift/n681 ) );
  NOR5xp2_ASAP7_75t_L \shift/U831  ( .A(\shift/n681 ), .B(n554), .C(ctrl[6]), 
        .D(ctrl[5]), .E(ctrl[4]), .Y(\shift/n680 ) );
  AO22x1_ASAP7_75t_L \shift/U829  ( .A1(n686), .A2(n667), .B1(\shift/N31 ), 
        .B2(ctrl[11]), .Y(\shift/N22 ) );
  AO22x1_ASAP7_75t_L \shift/U828  ( .A1(\shift/N39 ), .A2(n667), .B1(
        \shift/N32 ), .B2(ctrl[11]), .Y(\shift/N23 ) );
  AO22x1_ASAP7_75t_L \shift/U827  ( .A1(\shift/N40 ), .A2(n667), .B1(
        \shift/N33 ), .B2(ctrl[11]), .Y(\shift/N24 ) );
  AO22x1_ASAP7_75t_L \shift/U826  ( .A1(\shift/N41 ), .A2(n667), .B1(
        \shift/N34 ), .B2(ctrl[11]), .Y(\shift/N25 ) );
  AO22x1_ASAP7_75t_L \shift/U825  ( .A1(\shift/N42 ), .A2(n667), .B1(
        \shift/N35 ), .B2(ctrl[11]), .Y(\shift/N26 ) );
  AO22x1_ASAP7_75t_L \shift/U824  ( .A1(\shift/N43 ), .A2(n667), .B1(
        \shift/N36 ), .B2(ctrl[11]), .Y(\shift/N27 ) );
  OR2x2_ASAP7_75t_L \shift/U822  ( .A(n688), .B(pos_edge), .Y(\shift/N518 ) );
  AO22x1_ASAP7_75t_L \shift/U821  ( .A1(\shift/cnt [0]), .A2(n670), .B1(
        \shift/N47 ), .B2(ctrl[9]), .Y(\shift/N54 ) );
  AO22x1_ASAP7_75t_L \shift/U820  ( .A1(\shift/cnt [1]), .A2(n670), .B1(
        \shift/N48 ), .B2(ctrl[9]), .Y(\shift/N55 ) );
  AO22x1_ASAP7_75t_L \shift/U819  ( .A1(\shift/cnt [2]), .A2(n670), .B1(
        \shift/N49 ), .B2(ctrl[9]), .Y(\shift/N56 ) );
  AO22x1_ASAP7_75t_L \shift/U818  ( .A1(\shift/cnt [3]), .A2(n670), .B1(
        \shift/N50 ), .B2(ctrl[9]), .Y(\shift/N57 ) );
  AO22x1_ASAP7_75t_L \shift/U817  ( .A1(\shift/cnt [4]), .A2(n670), .B1(
        \shift/N51 ), .B2(ctrl[9]), .Y(\shift/N58 ) );
  AO22x1_ASAP7_75t_L \shift/U816  ( .A1(\shift/cnt [5]), .A2(n670), .B1(
        \shift/N52 ), .B2(ctrl[9]), .Y(\shift/N59 ) );
  AO22x1_ASAP7_75t_L \shift/U815  ( .A1(\shift/cnt [6]), .A2(n670), .B1(
        \shift/N53 ), .B2(ctrl[9]), .Y(\shift/N60 ) );
  NAND5xp2_ASAP7_75t_L \shift/U810  ( .A(n686), .B(n685), .C(n683), .D(n687), 
        .E(\shift/n679 ), .Y(\shift/n670 ) );
  OAI221xp5_ASAP7_75t_L \shift/U807  ( .A1(\shift/n665 ), .A2(n681), .B1(
        \shift/n666 ), .B2(n683), .C(\shift/n676 ), .Y(\shift/n632 ) );
  OAI221xp5_ASAP7_75t_L \shift/U806  ( .A1(\shift/n665 ), .A2(n682), .B1(
        \shift/n666 ), .B2(n687), .C(\shift/n675 ), .Y(\shift/n631 ) );
  AND2x2_ASAP7_75t_L \shift/U805  ( .A(\shift/n632 ), .B(\shift/n631 ), .Y(
        \shift/n654 ) );
  OAI221xp5_ASAP7_75t_L \shift/U804  ( .A1(\shift/n665 ), .A2(\shift/cnt [0]), 
        .B1(\shift/n666 ), .B2(n686), .C(\shift/n674 ), .Y(\shift/n656 ) );
  OAI221xp5_ASAP7_75t_L \shift/U803  ( .A1(\shift/n665 ), .A2(n684), .B1(
        \shift/n666 ), .B2(n685), .C(\shift/n673 ), .Y(\shift/n655 ) );
  AND2x2_ASAP7_75t_L \shift/U802  ( .A(\shift/n656 ), .B(\shift/n655 ), .Y(
        \shift/n630 ) );
  AND2x2_ASAP7_75t_L \shift/U801  ( .A(\shift/n506 ), .B(n571), .Y(
        \shift/n579 ) );
  AND2x2_ASAP7_75t_L \shift/U800  ( .A(\_0_net_[3] ), .B(n688), .Y(
        \shift/n664 ) );
  OA211x2_ASAP7_75t_L \shift/U799  ( .A1(sclk_pad_o), .A2(\shift/n670 ), .B(
        \shift/n579 ), .C(\shift/n671 ), .Y(\shift/n397 ) );
  OAI221xp5_ASAP7_75t_L \shift/U798  ( .A1(\shift/n665 ), .A2(n680), .B1(
        \shift/n666 ), .B2(n613), .C(\shift/n669 ), .Y(\shift/n433 ) );
  OAI221xp5_ASAP7_75t_L \shift/U797  ( .A1(\shift/n665 ), .A2(n678), .B1(
        \shift/n666 ), .B2(n679), .C(\shift/n668 ), .Y(\shift/n470 ) );
  OAI221xp5_ASAP7_75t_L \shift/U796  ( .A1(\shift/n665 ), .A2(n676), .B1(
        \shift/n666 ), .B2(n677), .C(\shift/n667 ), .Y(\shift/n507 ) );
  OA21x2_ASAP7_75t_L \shift/U794  ( .A1(\shift/n396 ), .A2(\shift/n618 ), .B(
        \shift/n644 ), .Y(\shift/n661 ) );
  AND2x2_ASAP7_75t_L \shift/U792  ( .A(n618), .B(\shift/n655 ), .Y(
        \shift/n627 ) );
  OA21x2_ASAP7_75t_L \shift/U791  ( .A1(\shift/n393 ), .A2(\shift/n618 ), .B(
        \shift/n644 ), .Y(\shift/n659 ) );
  OA21x2_ASAP7_75t_L \shift/U789  ( .A1(\shift/n390 ), .A2(\shift/n618 ), .B(
        \shift/n644 ), .Y(\shift/n657 ) );
  OA21x2_ASAP7_75t_L \shift/U787  ( .A1(\shift/n387 ), .A2(\shift/n618 ), .B(
        \shift/n644 ), .Y(\shift/n652 ) );
  AND2x2_ASAP7_75t_L \shift/U785  ( .A(n617), .B(\shift/n631 ), .Y(
        \shift/n645 ) );
  OA21x2_ASAP7_75t_L \shift/U784  ( .A1(\shift/n384 ), .A2(\shift/n618 ), .B(
        \shift/n644 ), .Y(\shift/n650 ) );
  OA21x2_ASAP7_75t_L \shift/U782  ( .A1(\shift/n381 ), .A2(\shift/n618 ), .B(
        \shift/n644 ), .Y(\shift/n648 ) );
  OA21x2_ASAP7_75t_L \shift/U780  ( .A1(\shift/n378 ), .A2(\shift/n618 ), .B(
        \shift/n644 ), .Y(\shift/n646 ) );
  OA21x2_ASAP7_75t_L \shift/U778  ( .A1(\shift/n374 ), .A2(\shift/n618 ), .B(
        \shift/n644 ), .Y(\shift/n642 ) );
  OA21x2_ASAP7_75t_L \shift/U776  ( .A1(\shift/n371 ), .A2(\shift/n618 ), .B(
        \shift/n619 ), .Y(\shift/n640 ) );
  OA21x2_ASAP7_75t_L \shift/U774  ( .A1(\shift/n368 ), .A2(\shift/n618 ), .B(
        \shift/n619 ), .Y(\shift/n638 ) );
  OA21x2_ASAP7_75t_L \shift/U772  ( .A1(\shift/n365 ), .A2(\shift/n618 ), .B(
        \shift/n619 ), .Y(\shift/n636 ) );
  OA21x2_ASAP7_75t_L \shift/U770  ( .A1(\shift/n362 ), .A2(\shift/n618 ), .B(
        \shift/n619 ), .Y(\shift/n633 ) );
  OA21x2_ASAP7_75t_L \shift/U768  ( .A1(\shift/n359 ), .A2(\shift/n618 ), .B(
        \shift/n619 ), .Y(\shift/n628 ) );
  OA21x2_ASAP7_75t_L \shift/U766  ( .A1(\shift/n356 ), .A2(\shift/n618 ), .B(
        \shift/n619 ), .Y(\shift/n625 ) );
  OA21x2_ASAP7_75t_L \shift/U764  ( .A1(\shift/n353 ), .A2(\shift/n618 ), .B(
        \shift/n619 ), .Y(\shift/n622 ) );
  OA21x2_ASAP7_75t_L \shift/U762  ( .A1(\shift/n349 ), .A2(\shift/n618 ), .B(
        \shift/n619 ), .Y(\shift/n616 ) );
  OA21x2_ASAP7_75t_L \shift/U760  ( .A1(\shift/n396 ), .A2(\shift/n583 ), .B(
        \shift/n601 ), .Y(\shift/n614 ) );
  OA21x2_ASAP7_75t_L \shift/U758  ( .A1(\shift/n393 ), .A2(\shift/n583 ), .B(
        \shift/n601 ), .Y(\shift/n612 ) );
  OA21x2_ASAP7_75t_L \shift/U756  ( .A1(\shift/n390 ), .A2(\shift/n583 ), .B(
        \shift/n601 ), .Y(\shift/n610 ) );
  OA21x2_ASAP7_75t_L \shift/U754  ( .A1(\shift/n387 ), .A2(\shift/n583 ), .B(
        \shift/n601 ), .Y(\shift/n608 ) );
  OA21x2_ASAP7_75t_L \shift/U752  ( .A1(\shift/n384 ), .A2(\shift/n583 ), .B(
        \shift/n601 ), .Y(\shift/n606 ) );
  OA21x2_ASAP7_75t_L \shift/U750  ( .A1(\shift/n381 ), .A2(\shift/n583 ), .B(
        \shift/n601 ), .Y(\shift/n604 ) );
  OA21x2_ASAP7_75t_L \shift/U748  ( .A1(\shift/n378 ), .A2(\shift/n583 ), .B(
        \shift/n601 ), .Y(\shift/n602 ) );
  OA21x2_ASAP7_75t_L \shift/U746  ( .A1(\shift/n374 ), .A2(\shift/n583 ), .B(
        \shift/n601 ), .Y(\shift/n599 ) );
  OA21x2_ASAP7_75t_L \shift/U744  ( .A1(\shift/n371 ), .A2(\shift/n583 ), .B(
        \shift/n584 ), .Y(\shift/n597 ) );
  OA21x2_ASAP7_75t_L \shift/U742  ( .A1(\shift/n368 ), .A2(\shift/n583 ), .B(
        \shift/n584 ), .Y(\shift/n595 ) );
  OA21x2_ASAP7_75t_L \shift/U740  ( .A1(\shift/n365 ), .A2(\shift/n583 ), .B(
        \shift/n584 ), .Y(\shift/n593 ) );
  OA21x2_ASAP7_75t_L \shift/U738  ( .A1(\shift/n362 ), .A2(\shift/n583 ), .B(
        \shift/n584 ), .Y(\shift/n591 ) );
  OA21x2_ASAP7_75t_L \shift/U736  ( .A1(\shift/n359 ), .A2(\shift/n583 ), .B(
        \shift/n584 ), .Y(\shift/n589 ) );
  OA21x2_ASAP7_75t_L \shift/U734  ( .A1(\shift/n356 ), .A2(\shift/n583 ), .B(
        \shift/n584 ), .Y(\shift/n587 ) );
  OA21x2_ASAP7_75t_L \shift/U732  ( .A1(\shift/n353 ), .A2(\shift/n583 ), .B(
        \shift/n584 ), .Y(\shift/n585 ) );
  OA21x2_ASAP7_75t_L \shift/U730  ( .A1(\shift/n349 ), .A2(\shift/n583 ), .B(
        \shift/n584 ), .Y(\shift/n580 ) );
  OA21x2_ASAP7_75t_L \shift/U728  ( .A1(\shift/n396 ), .A2(\shift/n546 ), .B(
        \shift/n564 ), .Y(\shift/n577 ) );
  OA21x2_ASAP7_75t_L \shift/U726  ( .A1(\shift/n393 ), .A2(\shift/n546 ), .B(
        \shift/n564 ), .Y(\shift/n575 ) );
  OA21x2_ASAP7_75t_L \shift/U724  ( .A1(\shift/n390 ), .A2(\shift/n546 ), .B(
        \shift/n564 ), .Y(\shift/n573 ) );
  OA21x2_ASAP7_75t_L \shift/U722  ( .A1(\shift/n387 ), .A2(\shift/n546 ), .B(
        \shift/n564 ), .Y(\shift/n571 ) );
  OA21x2_ASAP7_75t_L \shift/U720  ( .A1(\shift/n384 ), .A2(\shift/n546 ), .B(
        \shift/n564 ), .Y(\shift/n569 ) );
  OA21x2_ASAP7_75t_L \shift/U718  ( .A1(\shift/n381 ), .A2(\shift/n546 ), .B(
        \shift/n564 ), .Y(\shift/n567 ) );
  OA21x2_ASAP7_75t_L \shift/U716  ( .A1(\shift/n378 ), .A2(\shift/n546 ), .B(
        \shift/n564 ), .Y(\shift/n565 ) );
  OA21x2_ASAP7_75t_L \shift/U714  ( .A1(\shift/n374 ), .A2(\shift/n546 ), .B(
        \shift/n564 ), .Y(\shift/n562 ) );
  OA21x2_ASAP7_75t_L \shift/U712  ( .A1(\shift/n371 ), .A2(\shift/n546 ), .B(
        \shift/n547 ), .Y(\shift/n560 ) );
  OA21x2_ASAP7_75t_L \shift/U710  ( .A1(\shift/n368 ), .A2(\shift/n546 ), .B(
        \shift/n547 ), .Y(\shift/n558 ) );
  OA21x2_ASAP7_75t_L \shift/U708  ( .A1(\shift/n365 ), .A2(\shift/n546 ), .B(
        \shift/n547 ), .Y(\shift/n556 ) );
  OA21x2_ASAP7_75t_L \shift/U706  ( .A1(\shift/n362 ), .A2(\shift/n546 ), .B(
        \shift/n547 ), .Y(\shift/n554 ) );
  OA21x2_ASAP7_75t_L \shift/U704  ( .A1(\shift/n359 ), .A2(\shift/n546 ), .B(
        \shift/n547 ), .Y(\shift/n552 ) );
  OA21x2_ASAP7_75t_L \shift/U702  ( .A1(\shift/n356 ), .A2(\shift/n546 ), .B(
        \shift/n547 ), .Y(\shift/n550 ) );
  OA21x2_ASAP7_75t_L \shift/U700  ( .A1(\shift/n353 ), .A2(\shift/n546 ), .B(
        \shift/n547 ), .Y(\shift/n548 ) );
  OA21x2_ASAP7_75t_L \shift/U698  ( .A1(\shift/n349 ), .A2(\shift/n546 ), .B(
        \shift/n547 ), .Y(\shift/n544 ) );
  OA21x2_ASAP7_75t_L \shift/U696  ( .A1(\shift/n396 ), .A2(\shift/n511 ), .B(
        \shift/n529 ), .Y(\shift/n542 ) );
  OA21x2_ASAP7_75t_L \shift/U694  ( .A1(\shift/n393 ), .A2(\shift/n511 ), .B(
        \shift/n529 ), .Y(\shift/n540 ) );
  OA21x2_ASAP7_75t_L \shift/U692  ( .A1(\shift/n390 ), .A2(\shift/n511 ), .B(
        \shift/n529 ), .Y(\shift/n538 ) );
  OA21x2_ASAP7_75t_L \shift/U690  ( .A1(\shift/n387 ), .A2(\shift/n511 ), .B(
        \shift/n529 ), .Y(\shift/n536 ) );
  OA21x2_ASAP7_75t_L \shift/U688  ( .A1(\shift/n384 ), .A2(\shift/n511 ), .B(
        \shift/n529 ), .Y(\shift/n534 ) );
  OA21x2_ASAP7_75t_L \shift/U686  ( .A1(\shift/n381 ), .A2(\shift/n511 ), .B(
        \shift/n529 ), .Y(\shift/n532 ) );
  OA21x2_ASAP7_75t_L \shift/U684  ( .A1(\shift/n378 ), .A2(\shift/n511 ), .B(
        \shift/n529 ), .Y(\shift/n530 ) );
  OA21x2_ASAP7_75t_L \shift/U682  ( .A1(\shift/n374 ), .A2(\shift/n511 ), .B(
        \shift/n529 ), .Y(\shift/n527 ) );
  OA21x2_ASAP7_75t_L \shift/U680  ( .A1(\shift/n371 ), .A2(\shift/n511 ), .B(
        \shift/n512 ), .Y(\shift/n525 ) );
  OA21x2_ASAP7_75t_L \shift/U678  ( .A1(\shift/n368 ), .A2(\shift/n511 ), .B(
        \shift/n512 ), .Y(\shift/n523 ) );
  OA21x2_ASAP7_75t_L \shift/U676  ( .A1(\shift/n365 ), .A2(\shift/n511 ), .B(
        \shift/n512 ), .Y(\shift/n521 ) );
  OA21x2_ASAP7_75t_L \shift/U674  ( .A1(\shift/n362 ), .A2(\shift/n511 ), .B(
        \shift/n512 ), .Y(\shift/n519 ) );
  OA21x2_ASAP7_75t_L \shift/U672  ( .A1(\shift/n359 ), .A2(\shift/n511 ), .B(
        \shift/n512 ), .Y(\shift/n517 ) );
  OA21x2_ASAP7_75t_L \shift/U670  ( .A1(\shift/n356 ), .A2(\shift/n511 ), .B(
        \shift/n512 ), .Y(\shift/n515 ) );
  OA21x2_ASAP7_75t_L \shift/U668  ( .A1(\shift/n353 ), .A2(\shift/n511 ), .B(
        \shift/n512 ), .Y(\shift/n513 ) );
  OA21x2_ASAP7_75t_L \shift/U666  ( .A1(\shift/n349 ), .A2(\shift/n511 ), .B(
        \shift/n512 ), .Y(\shift/n508 ) );
  OA21x2_ASAP7_75t_L \shift/U664  ( .A1(\shift/n396 ), .A2(\shift/n473 ), .B(
        \shift/n491 ), .Y(\shift/n504 ) );
  OA21x2_ASAP7_75t_L \shift/U662  ( .A1(\shift/n393 ), .A2(\shift/n473 ), .B(
        \shift/n491 ), .Y(\shift/n502 ) );
  OA21x2_ASAP7_75t_L \shift/U660  ( .A1(\shift/n390 ), .A2(\shift/n473 ), .B(
        \shift/n491 ), .Y(\shift/n500 ) );
  OA21x2_ASAP7_75t_L \shift/U658  ( .A1(\shift/n387 ), .A2(\shift/n473 ), .B(
        \shift/n491 ), .Y(\shift/n498 ) );
  OA21x2_ASAP7_75t_L \shift/U656  ( .A1(\shift/n384 ), .A2(\shift/n473 ), .B(
        \shift/n491 ), .Y(\shift/n496 ) );
  OA21x2_ASAP7_75t_L \shift/U654  ( .A1(\shift/n381 ), .A2(\shift/n473 ), .B(
        \shift/n491 ), .Y(\shift/n494 ) );
  OA21x2_ASAP7_75t_L \shift/U652  ( .A1(\shift/n378 ), .A2(\shift/n473 ), .B(
        \shift/n491 ), .Y(\shift/n492 ) );
  OA21x2_ASAP7_75t_L \shift/U650  ( .A1(\shift/n374 ), .A2(\shift/n473 ), .B(
        \shift/n491 ), .Y(\shift/n489 ) );
  OA21x2_ASAP7_75t_L \shift/U648  ( .A1(\shift/n371 ), .A2(\shift/n473 ), .B(
        \shift/n474 ), .Y(\shift/n487 ) );
  OA21x2_ASAP7_75t_L \shift/U646  ( .A1(\shift/n368 ), .A2(\shift/n473 ), .B(
        \shift/n474 ), .Y(\shift/n485 ) );
  OA21x2_ASAP7_75t_L \shift/U644  ( .A1(\shift/n365 ), .A2(\shift/n473 ), .B(
        \shift/n474 ), .Y(\shift/n483 ) );
  OA21x2_ASAP7_75t_L \shift/U642  ( .A1(\shift/n362 ), .A2(\shift/n473 ), .B(
        \shift/n474 ), .Y(\shift/n481 ) );
  OA21x2_ASAP7_75t_L \shift/U640  ( .A1(\shift/n359 ), .A2(\shift/n473 ), .B(
        \shift/n474 ), .Y(\shift/n479 ) );
  OA21x2_ASAP7_75t_L \shift/U638  ( .A1(\shift/n356 ), .A2(\shift/n473 ), .B(
        \shift/n474 ), .Y(\shift/n477 ) );
  OA21x2_ASAP7_75t_L \shift/U636  ( .A1(\shift/n353 ), .A2(\shift/n473 ), .B(
        \shift/n474 ), .Y(\shift/n475 ) );
  OA21x2_ASAP7_75t_L \shift/U634  ( .A1(\shift/n349 ), .A2(\shift/n473 ), .B(
        \shift/n474 ), .Y(\shift/n471 ) );
  OA21x2_ASAP7_75t_L \shift/U632  ( .A1(\shift/n396 ), .A2(\shift/n436 ), .B(
        \shift/n455 ), .Y(\shift/n468 ) );
  OA21x2_ASAP7_75t_L \shift/U630  ( .A1(\shift/n393 ), .A2(\shift/n436 ), .B(
        \shift/n455 ), .Y(\shift/n466 ) );
  OA21x2_ASAP7_75t_L \shift/U628  ( .A1(\shift/n390 ), .A2(\shift/n436 ), .B(
        \shift/n455 ), .Y(\shift/n464 ) );
  OA21x2_ASAP7_75t_L \shift/U626  ( .A1(\shift/n387 ), .A2(\shift/n436 ), .B(
        \shift/n455 ), .Y(\shift/n462 ) );
  OA21x2_ASAP7_75t_L \shift/U624  ( .A1(\shift/n384 ), .A2(\shift/n436 ), .B(
        \shift/n455 ), .Y(\shift/n460 ) );
  OA21x2_ASAP7_75t_L \shift/U622  ( .A1(\shift/n381 ), .A2(\shift/n436 ), .B(
        \shift/n455 ), .Y(\shift/n458 ) );
  OA21x2_ASAP7_75t_L \shift/U620  ( .A1(\shift/n378 ), .A2(\shift/n436 ), .B(
        \shift/n455 ), .Y(\shift/n456 ) );
  OA21x2_ASAP7_75t_L \shift/U618  ( .A1(\shift/n374 ), .A2(\shift/n436 ), .B(
        \shift/n455 ), .Y(\shift/n453 ) );
  OA21x2_ASAP7_75t_L \shift/U616  ( .A1(\shift/n371 ), .A2(\shift/n436 ), .B(
        \shift/n437 ), .Y(\shift/n450 ) );
  OA21x2_ASAP7_75t_L \shift/U614  ( .A1(\shift/n368 ), .A2(\shift/n436 ), .B(
        \shift/n437 ), .Y(\shift/n448 ) );
  OA21x2_ASAP7_75t_L \shift/U612  ( .A1(\shift/n365 ), .A2(\shift/n436 ), .B(
        \shift/n437 ), .Y(\shift/n446 ) );
  OA21x2_ASAP7_75t_L \shift/U610  ( .A1(\shift/n362 ), .A2(\shift/n436 ), .B(
        \shift/n437 ), .Y(\shift/n444 ) );
  OA21x2_ASAP7_75t_L \shift/U608  ( .A1(\shift/n359 ), .A2(\shift/n436 ), .B(
        \shift/n437 ), .Y(\shift/n442 ) );
  OA21x2_ASAP7_75t_L \shift/U606  ( .A1(\shift/n356 ), .A2(\shift/n436 ), .B(
        \shift/n437 ), .Y(\shift/n440 ) );
  OA21x2_ASAP7_75t_L \shift/U604  ( .A1(\shift/n353 ), .A2(\shift/n436 ), .B(
        \shift/n437 ), .Y(\shift/n438 ) );
  OA21x2_ASAP7_75t_L \shift/U602  ( .A1(\shift/n349 ), .A2(\shift/n436 ), .B(
        \shift/n437 ), .Y(\shift/n434 ) );
  OA21x2_ASAP7_75t_L \shift/U600  ( .A1(\shift/n396 ), .A2(\shift/n400 ), .B(
        \shift/n418 ), .Y(\shift/n431 ) );
  OA21x2_ASAP7_75t_L \shift/U598  ( .A1(\shift/n393 ), .A2(\shift/n400 ), .B(
        \shift/n418 ), .Y(\shift/n429 ) );
  OA21x2_ASAP7_75t_L \shift/U596  ( .A1(\shift/n390 ), .A2(\shift/n400 ), .B(
        \shift/n418 ), .Y(\shift/n427 ) );
  OA21x2_ASAP7_75t_L \shift/U594  ( .A1(\shift/n387 ), .A2(\shift/n400 ), .B(
        \shift/n418 ), .Y(\shift/n425 ) );
  OA21x2_ASAP7_75t_L \shift/U592  ( .A1(\shift/n384 ), .A2(\shift/n400 ), .B(
        \shift/n418 ), .Y(\shift/n423 ) );
  OA21x2_ASAP7_75t_L \shift/U590  ( .A1(\shift/n381 ), .A2(\shift/n400 ), .B(
        \shift/n418 ), .Y(\shift/n421 ) );
  OA21x2_ASAP7_75t_L \shift/U588  ( .A1(\shift/n378 ), .A2(\shift/n400 ), .B(
        \shift/n418 ), .Y(\shift/n419 ) );
  OA21x2_ASAP7_75t_L \shift/U586  ( .A1(\shift/n374 ), .A2(\shift/n400 ), .B(
        \shift/n418 ), .Y(\shift/n416 ) );
  OA21x2_ASAP7_75t_L \shift/U584  ( .A1(\shift/n371 ), .A2(\shift/n400 ), .B(
        \shift/n401 ), .Y(\shift/n414 ) );
  OA21x2_ASAP7_75t_L \shift/U582  ( .A1(\shift/n368 ), .A2(\shift/n400 ), .B(
        \shift/n401 ), .Y(\shift/n412 ) );
  OA21x2_ASAP7_75t_L \shift/U580  ( .A1(\shift/n365 ), .A2(\shift/n400 ), .B(
        \shift/n401 ), .Y(\shift/n410 ) );
  OA21x2_ASAP7_75t_L \shift/U578  ( .A1(\shift/n362 ), .A2(\shift/n400 ), .B(
        \shift/n401 ), .Y(\shift/n408 ) );
  OA21x2_ASAP7_75t_L \shift/U576  ( .A1(\shift/n359 ), .A2(\shift/n400 ), .B(
        \shift/n401 ), .Y(\shift/n406 ) );
  OA21x2_ASAP7_75t_L \shift/U574  ( .A1(\shift/n356 ), .A2(\shift/n400 ), .B(
        \shift/n401 ), .Y(\shift/n404 ) );
  OA21x2_ASAP7_75t_L \shift/U572  ( .A1(\shift/n353 ), .A2(\shift/n400 ), .B(
        \shift/n401 ), .Y(\shift/n402 ) );
  OA21x2_ASAP7_75t_L \shift/U570  ( .A1(\shift/n349 ), .A2(\shift/n400 ), .B(
        \shift/n401 ), .Y(\shift/n398 ) );
  OA21x2_ASAP7_75t_L \shift/U568  ( .A1(\shift/n348 ), .A2(\shift/n396 ), .B(
        \shift/n375 ), .Y(\shift/n394 ) );
  OA21x2_ASAP7_75t_L \shift/U566  ( .A1(\shift/n348 ), .A2(\shift/n393 ), .B(
        \shift/n375 ), .Y(\shift/n391 ) );
  OA21x2_ASAP7_75t_L \shift/U564  ( .A1(\shift/n348 ), .A2(\shift/n390 ), .B(
        \shift/n375 ), .Y(\shift/n388 ) );
  OA21x2_ASAP7_75t_L \shift/U562  ( .A1(\shift/n348 ), .A2(\shift/n387 ), .B(
        \shift/n375 ), .Y(\shift/n385 ) );
  OA21x2_ASAP7_75t_L \shift/U560  ( .A1(\shift/n348 ), .A2(\shift/n384 ), .B(
        \shift/n375 ), .Y(\shift/n382 ) );
  OA21x2_ASAP7_75t_L \shift/U558  ( .A1(\shift/n348 ), .A2(\shift/n381 ), .B(
        \shift/n375 ), .Y(\shift/n379 ) );
  OA21x2_ASAP7_75t_L \shift/U556  ( .A1(\shift/n348 ), .A2(\shift/n378 ), .B(
        \shift/n375 ), .Y(\shift/n376 ) );
  OA21x2_ASAP7_75t_L \shift/U554  ( .A1(\shift/n348 ), .A2(\shift/n374 ), .B(
        \shift/n375 ), .Y(\shift/n372 ) );
  OA21x2_ASAP7_75t_L \shift/U552  ( .A1(\shift/n348 ), .A2(\shift/n371 ), .B(
        \shift/n350 ), .Y(\shift/n369 ) );
  OA21x2_ASAP7_75t_L \shift/U550  ( .A1(\shift/n348 ), .A2(\shift/n368 ), .B(
        \shift/n350 ), .Y(\shift/n366 ) );
  OA21x2_ASAP7_75t_L \shift/U548  ( .A1(\shift/n348 ), .A2(\shift/n365 ), .B(
        \shift/n350 ), .Y(\shift/n363 ) );
  OA21x2_ASAP7_75t_L \shift/U546  ( .A1(\shift/n348 ), .A2(\shift/n362 ), .B(
        \shift/n350 ), .Y(\shift/n360 ) );
  OA21x2_ASAP7_75t_L \shift/U544  ( .A1(\shift/n348 ), .A2(\shift/n359 ), .B(
        \shift/n350 ), .Y(\shift/n357 ) );
  OA21x2_ASAP7_75t_L \shift/U542  ( .A1(\shift/n348 ), .A2(\shift/n356 ), .B(
        \shift/n350 ), .Y(\shift/n354 ) );
  OA21x2_ASAP7_75t_L \shift/U540  ( .A1(\shift/n348 ), .A2(\shift/n353 ), .B(
        \shift/n350 ), .Y(\shift/n351 ) );
  OA21x2_ASAP7_75t_L \shift/U538  ( .A1(\shift/n348 ), .A2(\shift/n349 ), .B(
        \shift/n350 ), .Y(\shift/n344 ) );
  OR2x2_ASAP7_75t_L \shift/U536  ( .A(\shift/N518 ), .B(neg_edge), .Y(
        \shift/net168 ) );
  AOI22xp5_ASAP7_75t_L \shift/U472  ( .A1(ctrl[10]), .A2(neg_edge), .B1(
        pos_edge), .B2(n669), .Y(\shift/n678 ) );
  OAI21xp5_ASAP7_75t_L \shift/U471  ( .A1(n675), .A2(\shift/n678 ), .B(n554), 
        .Y(\shift/n677 ) );
  NAND2xp5_ASAP7_75t_L \shift/U470  ( .A(n667), .B(n670), .Y(\shift/n665 ) );
  NAND2xp5_ASAP7_75t_L \shift/U469  ( .A(ctrl[9]), .B(n667), .Y(\shift/n666 )
         );
  NAND2xp5_ASAP7_75t_L \shift/U468  ( .A(\shift/N63 ), .B(ctrl[11]), .Y(
        \shift/n676 ) );
  NAND2xp5_ASAP7_75t_L \shift/U467  ( .A(ctrl[11]), .B(\shift/N64 ), .Y(
        \shift/n675 ) );
  NAND2xp5_ASAP7_75t_L \shift/U466  ( .A(\shift/N61 ), .B(ctrl[11]), .Y(
        \shift/n674 ) );
  NAND2xp5_ASAP7_75t_L \shift/U465  ( .A(\shift/N62 ), .B(ctrl[11]), .Y(
        \shift/n673 ) );
  NAND2xp5_ASAP7_75t_L \shift/U464  ( .A(\shift/n654 ), .B(\shift/n630 ), .Y(
        \shift/n396 ) );
  NAND2xp5_ASAP7_75t_L \shift/U463  ( .A(\_0_net_[1] ), .B(n688), .Y(
        \shift/n506 ) );
  NAND2xp5_ASAP7_75t_L \shift/U462  ( .A(\_0_net_[0] ), .B(n688), .Y(
        \shift/n346 ) );
  NAND2xp5_ASAP7_75t_L \shift/U461  ( .A(\_0_net_[2] ), .B(n688), .Y(
        \shift/n663 ) );
  AOI22xp5_ASAP7_75t_L \shift/U460  ( .A1(neg_edge), .A2(ctrl[9]), .B1(
        pos_edge), .B2(n670), .Y(\shift/n672 ) );
  NAND2xp5_ASAP7_75t_L \shift/U458  ( .A(\shift/N65 ), .B(ctrl[11]), .Y(
        \shift/n669 ) );
  NAND2xp5_ASAP7_75t_L \shift/U457  ( .A(\shift/N66 ), .B(ctrl[11]), .Y(
        \shift/n668 ) );
  NAND2xp5_ASAP7_75t_L \shift/U456  ( .A(\shift/N67 ), .B(ctrl[11]), .Y(
        \shift/n667 ) );
  NAND2xp5_ASAP7_75t_L \shift/U454  ( .A(n593), .B(wb_sel_i[3]), .Y(
        \shift/n644 ) );
  NAND2xp5_ASAP7_75t_L \shift/U453  ( .A(miso_pad_i), .B(\shift/n397 ), .Y(
        \shift/n347 ) );
  NAND2xp5_ASAP7_75t_L \shift/U451  ( .A(\shift/n654 ), .B(\shift/n627 ), .Y(
        \shift/n393 ) );
  NAND2xp5_ASAP7_75t_L \shift/U448  ( .A(\shift/n654 ), .B(\shift/n624 ), .Y(
        \shift/n390 ) );
  NAND2xp5_ASAP7_75t_L \shift/U445  ( .A(\shift/n654 ), .B(\shift/n621 ), .Y(
        \shift/n387 ) );
  NAND2xp5_ASAP7_75t_L \shift/U443  ( .A(\shift/n645 ), .B(\shift/n630 ), .Y(
        \shift/n384 ) );
  NAND2xp5_ASAP7_75t_L \shift/U441  ( .A(\shift/n645 ), .B(\shift/n627 ), .Y(
        \shift/n381 ) );
  NAND2xp5_ASAP7_75t_L \shift/U439  ( .A(\shift/n645 ), .B(\shift/n624 ), .Y(
        \shift/n378 ) );
  NAND2xp5_ASAP7_75t_L \shift/U437  ( .A(\shift/n645 ), .B(\shift/n621 ), .Y(
        \shift/n374 ) );
  NAND2xp5_ASAP7_75t_L \shift/U434  ( .A(\shift/n635 ), .B(\shift/n630 ), .Y(
        \shift/n371 ) );
  NAND2xp5_ASAP7_75t_L \shift/U433  ( .A(n593), .B(wb_sel_i[2]), .Y(
        \shift/n619 ) );
  NAND2xp5_ASAP7_75t_L \shift/U431  ( .A(\shift/n635 ), .B(\shift/n627 ), .Y(
        \shift/n368 ) );
  NAND2xp5_ASAP7_75t_L \shift/U429  ( .A(\shift/n635 ), .B(\shift/n624 ), .Y(
        \shift/n365 ) );
  NAND2xp5_ASAP7_75t_L \shift/U427  ( .A(\shift/n635 ), .B(\shift/n621 ), .Y(
        \shift/n362 ) );
  NAND2xp5_ASAP7_75t_L \shift/U424  ( .A(\shift/n630 ), .B(\shift/n620 ), .Y(
        \shift/n359 ) );
  NAND2xp5_ASAP7_75t_L \shift/U422  ( .A(\shift/n627 ), .B(\shift/n620 ), .Y(
        \shift/n356 ) );
  NAND2xp5_ASAP7_75t_L \shift/U420  ( .A(\shift/n624 ), .B(\shift/n620 ), .Y(
        \shift/n353 ) );
  NAND2xp5_ASAP7_75t_L \shift/U418  ( .A(\shift/n620 ), .B(\shift/n621 ), .Y(
        \shift/n349 ) );
  NAND2xp5_ASAP7_75t_L \shift/U415  ( .A(n593), .B(wb_sel_i[1]), .Y(
        \shift/n601 ) );
  NAND2xp5_ASAP7_75t_L \shift/U406  ( .A(n593), .B(wb_sel_i[0]), .Y(
        \shift/n584 ) );
  NAND2xp5_ASAP7_75t_L \shift/U395  ( .A(n591), .B(wb_sel_i[3]), .Y(
        \shift/n564 ) );
  NAND2xp5_ASAP7_75t_L \shift/U386  ( .A(n591), .B(wb_sel_i[2]), .Y(
        \shift/n547 ) );
  NAND2xp5_ASAP7_75t_L \shift/U376  ( .A(n591), .B(wb_sel_i[1]), .Y(
        \shift/n529 ) );
  NAND2xp5_ASAP7_75t_L \shift/U367  ( .A(n591), .B(wb_sel_i[0]), .Y(
        \shift/n512 ) );
  NAND2xp5_ASAP7_75t_L \shift/U356  ( .A(\shift/n452 ), .B(wb_sel_i[3]), .Y(
        \shift/n491 ) );
  NAND2xp5_ASAP7_75t_L \shift/U347  ( .A(\shift/n452 ), .B(wb_sel_i[2]), .Y(
        \shift/n474 ) );
  NAND2xp5_ASAP7_75t_L \shift/U337  ( .A(\shift/n452 ), .B(wb_sel_i[1]), .Y(
        \shift/n455 ) );
  NAND2xp5_ASAP7_75t_L \shift/U328  ( .A(\shift/n452 ), .B(wb_sel_i[0]), .Y(
        \shift/n437 ) );
  NAND2xp5_ASAP7_75t_L \shift/U318  ( .A(wb_sel_i[3]), .B(n572), .Y(
        \shift/n418 ) );
  NAND2xp5_ASAP7_75t_L \shift/U309  ( .A(wb_sel_i[2]), .B(n572), .Y(
        \shift/n401 ) );
  NAND2xp5_ASAP7_75t_L \shift/U299  ( .A(wb_sel_i[1]), .B(n572), .Y(
        \shift/n375 ) );
  NAND2xp5_ASAP7_75t_L \shift/U290  ( .A(wb_sel_i[0]), .B(n572), .Y(
        \shift/n350 ) );
  SNPS_CLOCK_GATE_HIGH_spi_top_0 clk_gate_divider_reg ( .CLK(wb_clk_i), .EN(
        N40), .ENCLK(net144), .TE(\shift/net186 ) );
  SNPS_CLOCK_GATE_HIGH_spi_top_4 clk_gate_divider_reg_0 ( .CLK(wb_clk_i), .EN(
        N39), .ENCLK(net150), .TE(\shift/net186 ) );
  SNPS_CLOCK_GATE_HIGH_spi_top_3 clk_gate_ctrl_reg ( .CLK(wb_clk_i), .EN(N51), 
        .ENCLK(net155), .TE(\shift/net186 ) );
  SNPS_CLOCK_GATE_HIGH_spi_top_2 clk_gate_ctrl_reg_0 ( .CLK(wb_clk_i), .EN(N48), .ENCLK(net160), .TE(\shift/net186 ) );
  SNPS_CLOCK_GATE_HIGH_spi_top_1 clk_gate_ss_reg ( .CLK(wb_clk_i), .EN(N55), 
        .ENCLK(net165), .TE(\shift/net186 ) );
  SNPS_CLOCK_GATE_HIGH_spi_shift_1 \shift/clk_gate_s_out_reg  ( .CLK(wb_clk_i), 
        .EN(\shift/net168 ), .ENCLK(\shift/net191 ), .TE(\shift/net186 ) );
  SNPS_CLOCK_GATE_HIGH_spi_shift_0 \shift/clk_gate_cnt_reg  ( .CLK(wb_clk_i), 
        .EN(\shift/N518 ), .ENCLK(\shift/net185 ), .TE(\shift/net186 ) );
  DFFASRHQNx1_ASAP7_75t_L \clgen/cnt_reg[4]  ( .D(n272), .CLK(wb_clk_i), 
        .SETN(n318), .RESETN(n619), .QN(\clgen/cnt [4]) );
  DFFASRHQNx1_ASAP7_75t_L \divider_reg[15]  ( .D(n646), .CLK(net144), .SETN(
        n619), .RESETN(n318), .QN(divider[15]) );
  DFFASRHQNx1_ASAP7_75t_L \divider_reg[14]  ( .D(n647), .CLK(net144), .SETN(
        n619), .RESETN(n318), .QN(divider[14]) );
  DFFASRHQNx1_ASAP7_75t_L \divider_reg[8]  ( .D(n653), .CLK(net144), .SETN(
        n619), .RESETN(n318), .QN(divider[8]) );
  DFFASRHQNx1_ASAP7_75t_L \ss_reg[0]  ( .D(n661), .CLK(net165), .SETN(n619), 
        .RESETN(n318), .QN(ss[0]) );
  DFFASRHQNx1_ASAP7_75t_L \divider_reg[13]  ( .D(n648), .CLK(net144), .SETN(
        n619), .RESETN(n318), .QN(divider[13]) );
  DFFASRHQNx1_ASAP7_75t_L \divider_reg[12]  ( .D(n649), .CLK(net144), .SETN(
        n619), .RESETN(n318), .QN(divider[12]) );
  DFFASRHQNx1_ASAP7_75t_L \divider_reg[11]  ( .D(n650), .CLK(net144), .SETN(
        n619), .RESETN(n318), .QN(divider[11]) );
  DFFASRHQNx1_ASAP7_75t_L \divider_reg[10]  ( .D(n651), .CLK(net144), .SETN(
        n619), .RESETN(n318), .QN(divider[10]) );
  DFFASRHQNx1_ASAP7_75t_L \divider_reg[9]  ( .D(n652), .CLK(net144), .SETN(
        n619), .RESETN(n318), .QN(divider[9]) );
  DFFASRHQNx1_ASAP7_75t_L \divider_reg[0]  ( .D(n661), .CLK(net150), .SETN(
        n619), .RESETN(n318), .QN(divider[0]) );
  DFFASRHQNx1_ASAP7_75t_L \ctrl_reg[13]  ( .D(n648), .CLK(net155), .SETN(n619), 
        .RESETN(n318), .QN(ctrl[13]) );
  DFFASRHQNx1_ASAP7_75t_L \ctrl_reg[12]  ( .D(n649), .CLK(net155), .SETN(n619), 
        .RESETN(n318), .QN(ctrl[12]) );
  DFFASRHQNx1_ASAP7_75t_L \ctrl_reg[11]  ( .D(n650), .CLK(net155), .SETN(n619), 
        .RESETN(n318), .QN(ctrl[11]) );
  DFFASRHQNx1_ASAP7_75t_L \ctrl_reg[10]  ( .D(n651), .CLK(net155), .SETN(n619), 
        .RESETN(n318), .QN(ctrl[10]) );
  DFFASRHQNx1_ASAP7_75t_L \ctrl_reg[9]  ( .D(n652), .CLK(net155), .SETN(n619), 
        .RESETN(n318), .QN(ctrl[9]) );
  DFFASRHQNx1_ASAP7_75t_L \ss_reg[7]  ( .D(n654), .CLK(net165), .SETN(n619), 
        .RESETN(n318), .QN(ss[7]) );
  DFFASRHQNx1_ASAP7_75t_L \ss_reg[6]  ( .D(n655), .CLK(net165), .SETN(n619), 
        .RESETN(n318), .QN(ss[6]) );
  DFFASRHQNx1_ASAP7_75t_L \ss_reg[5]  ( .D(n656), .CLK(net165), .SETN(n619), 
        .RESETN(n318), .QN(ss[5]) );
  DFFASRHQNx1_ASAP7_75t_L \ss_reg[4]  ( .D(n657), .CLK(net165), .SETN(n619), 
        .RESETN(n318), .QN(ss[4]) );
  DFFASRHQNx1_ASAP7_75t_L \ss_reg[3]  ( .D(n658), .CLK(net165), .SETN(n619), 
        .RESETN(n318), .QN(ss[3]) );
  DFFASRHQNx1_ASAP7_75t_L \ss_reg[2]  ( .D(n659), .CLK(net165), .SETN(n619), 
        .RESETN(n318), .QN(ss[2]) );
  DFFASRHQNx1_ASAP7_75t_L \ss_reg[1]  ( .D(n660), .CLK(net165), .SETN(n619), 
        .RESETN(n318), .QN(ss[1]) );
  DFFASRHQNx1_ASAP7_75t_L \divider_reg[7]  ( .D(n654), .CLK(net150), .SETN(
        n619), .RESETN(n318), .QN(divider[7]) );
  DFFASRHQNx1_ASAP7_75t_L \divider_reg[6]  ( .D(n655), .CLK(net150), .SETN(
        n619), .RESETN(n318), .QN(divider[6]) );
  DFFASRHQNx1_ASAP7_75t_L \divider_reg[5]  ( .D(n656), .CLK(net150), .SETN(
        n619), .RESETN(n318), .QN(divider[5]) );
  DFFASRHQNx1_ASAP7_75t_L \divider_reg[4]  ( .D(n657), .CLK(net150), .SETN(
        n619), .RESETN(n318), .QN(divider[4]) );
  DFFASRHQNx1_ASAP7_75t_L \divider_reg[3]  ( .D(n658), .CLK(net150), .SETN(
        n619), .RESETN(n318), .QN(divider[3]) );
  DFFASRHQNx1_ASAP7_75t_L \divider_reg[2]  ( .D(n659), .CLK(net150), .SETN(
        n619), .RESETN(n318), .QN(divider[2]) );
  DFFASRHQNx1_ASAP7_75t_L \divider_reg[1]  ( .D(n660), .CLK(net150), .SETN(
        n619), .RESETN(n318), .QN(divider[1]) );
  DFFASRHQNx1_ASAP7_75t_L \ctrl_reg[7]  ( .D(n654), .CLK(net160), .SETN(n619), 
        .RESETN(n318), .QN(ctrl[7]) );
  DFFASRHQNx1_ASAP7_75t_L \ctrl_reg[6]  ( .D(n655), .CLK(net160), .SETN(n619), 
        .RESETN(n318), .QN(ctrl[6]) );
  DFFASRHQNx1_ASAP7_75t_L \ctrl_reg[5]  ( .D(n656), .CLK(net160), .SETN(n619), 
        .RESETN(n318), .QN(ctrl[5]) );
  DFFASRHQNx1_ASAP7_75t_L \ctrl_reg[4]  ( .D(n657), .CLK(net160), .SETN(n619), 
        .RESETN(n318), .QN(ctrl[4]) );
  DFFASRHQNx1_ASAP7_75t_L \ctrl_reg[3]  ( .D(n658), .CLK(net160), .SETN(n619), 
        .RESETN(n318), .QN(ctrl[3]) );
  DFFASRHQNx1_ASAP7_75t_L \ctrl_reg[2]  ( .D(n659), .CLK(net160), .SETN(n619), 
        .RESETN(n318), .QN(ctrl[2]) );
  DFFASRHQNx1_ASAP7_75t_L \ctrl_reg[1]  ( .D(n660), .CLK(net160), .SETN(n619), 
        .RESETN(n318), .QN(ctrl[1]) );
  DFFASRHQNx1_ASAP7_75t_L wb_ack_o_reg ( .D(n317), .CLK(wb_clk_i), .SETN(n619), 
        .RESETN(n318), .QN(wb_ack_o) );
  DFFASRHQNx1_ASAP7_75t_L \ctrl_reg[0]  ( .D(n316), .CLK(net160), .SETN(n619), 
        .RESETN(n318), .QN(ctrl[0]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[13]  ( .D(n315), .CLK(wb_clk_i), 
        .SETN(n619), .RESETN(n318), .QN(wb_dat_o[13]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[12]  ( .D(n314), .CLK(wb_clk_i), 
        .SETN(n619), .RESETN(n318), .QN(wb_dat_o[12]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[11]  ( .D(n313), .CLK(wb_clk_i), 
        .SETN(n619), .RESETN(n318), .QN(wb_dat_o[11]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[31]  ( .D(n312), .CLK(wb_clk_i), 
        .SETN(n619), .RESETN(n318), .QN(wb_dat_o[31]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[30]  ( .D(n311), .CLK(wb_clk_i), 
        .SETN(n619), .RESETN(n318), .QN(wb_dat_o[30]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[29]  ( .D(n310), .CLK(wb_clk_i), 
        .SETN(n619), .RESETN(n318), .QN(wb_dat_o[29]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[28]  ( .D(n309), .CLK(wb_clk_i), 
        .SETN(n619), .RESETN(n318), .QN(wb_dat_o[28]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[27]  ( .D(n308), .CLK(wb_clk_i), 
        .SETN(n619), .RESETN(n318), .QN(wb_dat_o[27]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[26]  ( .D(n307), .CLK(wb_clk_i), 
        .SETN(n619), .RESETN(n318), .QN(wb_dat_o[26]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[25]  ( .D(n306), .CLK(wb_clk_i), 
        .SETN(n619), .RESETN(n318), .QN(wb_dat_o[25]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[24]  ( .D(n305), .CLK(wb_clk_i), 
        .SETN(n619), .RESETN(n318), .QN(wb_dat_o[24]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[23]  ( .D(n304), .CLK(wb_clk_i), 
        .SETN(n619), .RESETN(n318), .QN(wb_dat_o[23]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[22]  ( .D(n303), .CLK(wb_clk_i), 
        .SETN(n619), .RESETN(n318), .QN(wb_dat_o[22]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[21]  ( .D(n302), .CLK(wb_clk_i), 
        .SETN(n619), .RESETN(n318), .QN(wb_dat_o[21]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[20]  ( .D(n301), .CLK(wb_clk_i), 
        .SETN(n619), .RESETN(n318), .QN(wb_dat_o[20]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[19]  ( .D(n300), .CLK(wb_clk_i), 
        .SETN(n619), .RESETN(n318), .QN(wb_dat_o[19]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[18]  ( .D(n299), .CLK(wb_clk_i), 
        .SETN(n619), .RESETN(n318), .QN(wb_dat_o[18]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[17]  ( .D(n298), .CLK(wb_clk_i), 
        .SETN(n619), .RESETN(n318), .QN(wb_dat_o[17]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[16]  ( .D(n297), .CLK(wb_clk_i), 
        .SETN(n619), .RESETN(n318), .QN(wb_dat_o[16]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[10]  ( .D(n296), .CLK(wb_clk_i), 
        .SETN(n619), .RESETN(n318), .QN(wb_dat_o[10]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[1]  ( .D(n295), .CLK(wb_clk_i), .SETN(
        n619), .RESETN(n318), .QN(wb_dat_o[1]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[7]  ( .D(n294), .CLK(wb_clk_i), .SETN(
        n619), .RESETN(n318), .QN(wb_dat_o[7]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[6]  ( .D(n293), .CLK(wb_clk_i), .SETN(
        n619), .RESETN(n318), .QN(wb_dat_o[6]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[5]  ( .D(n292), .CLK(wb_clk_i), .SETN(
        n619), .RESETN(n318), .QN(wb_dat_o[5]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[4]  ( .D(n291), .CLK(wb_clk_i), .SETN(
        n619), .RESETN(n318), .QN(wb_dat_o[4]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[9]  ( .D(n290), .CLK(wb_clk_i), .SETN(
        n619), .RESETN(n318), .QN(wb_dat_o[9]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[8]  ( .D(n289), .CLK(wb_clk_i), .SETN(
        n619), .RESETN(n318), .QN(wb_dat_o[8]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[3]  ( .D(n288), .CLK(wb_clk_i), .SETN(
        n619), .RESETN(n318), .QN(wb_dat_o[3]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[2]  ( .D(n287), .CLK(wb_clk_i), .SETN(
        n619), .RESETN(n318), .QN(wb_dat_o[2]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[0]  ( .D(n286), .CLK(wb_clk_i), .SETN(
        n619), .RESETN(n318), .QN(wb_dat_o[0]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[15]  ( .D(n285), .CLK(wb_clk_i), 
        .SETN(n619), .RESETN(n318), .QN(wb_dat_o[15]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[14]  ( .D(n284), .CLK(wb_clk_i), 
        .SETN(n619), .RESETN(n318), .QN(wb_dat_o[14]) );
  DFFASRHQNx1_ASAP7_75t_L wb_int_o_reg ( .D(n283), .CLK(wb_clk_i), .SETN(n619), 
        .RESETN(n318), .QN(wb_int_o) );
  DFFASRHQNx1_ASAP7_75t_L \clgen/neg_edge_reg  ( .D(n666), .CLK(wb_clk_i), 
        .SETN(n619), .RESETN(n318), .QN(neg_edge) );
  DFFASRHQNx1_ASAP7_75t_L \shift/tip_reg  ( .D(n282), .CLK(\shift/net185 ), 
        .SETN(n619), .RESETN(n318), .QN(tip) );
  DFFASRHQNx1_ASAP7_75t_L \shift/cnt_reg[2]  ( .D(n281), .CLK(\shift/net185 ), 
        .SETN(n619), .RESETN(n318), .QN(\shift/cnt [2]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/cnt_reg[1]  ( .D(n280), .CLK(\shift/net185 ), 
        .SETN(n619), .RESETN(n318), .QN(\shift/cnt [1]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/cnt_reg[0]  ( .D(n254), .CLK(\shift/net185 ), 
        .SETN(n619), .RESETN(n318), .QN(\shift/cnt [0]) );
  DFFASRHQNx1_ASAP7_75t_L \clgen/pos_edge_reg  ( .D(n279), .CLK(wb_clk_i), 
        .SETN(n619), .RESETN(n318), .QN(pos_edge) );
  DFFASRHQNx1_ASAP7_75t_L \clgen/clk_out_reg  ( .D(n671), .CLK(wb_clk_i), 
        .SETN(n619), .RESETN(n318), .QN(sclk_pad_o) );
  DFFASRHQNx1_ASAP7_75t_L \ctrl_reg[8]  ( .D(n278), .CLK(\shift/net185 ), 
        .SETN(n619), .RESETN(n318), .QN(ctrl[8]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/cnt_reg[3]  ( .D(n277), .CLK(\shift/net185 ), 
        .SETN(n619), .RESETN(n318), .QN(\shift/cnt [3]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/cnt_reg[4]  ( .D(n271), .CLK(\shift/net185 ), 
        .SETN(n619), .RESETN(n318), .QN(\shift/cnt [4]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/cnt_reg[5]  ( .D(n269), .CLK(\shift/net185 ), 
        .SETN(n619), .RESETN(n318), .QN(\shift/cnt [5]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/cnt_reg[6]  ( .D(n267), .CLK(\shift/net185 ), 
        .SETN(n619), .RESETN(n318), .QN(\shift/cnt [6]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/cnt_reg[7]  ( .D(n266), .CLK(\shift/net185 ), 
        .SETN(n619), .RESETN(n318), .QN(\shift/cnt [7]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/s_out_reg  ( .D(n260), .CLK(\shift/net191 ), 
        .SETN(n619), .RESETN(n318), .QN(mosi_pad_o) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[69]  ( .D(n414), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[69]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[68]  ( .D(n415), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[68]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[65]  ( .D(n416), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[65]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[67]  ( .D(n408), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[67]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[64]  ( .D(n410), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[64]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[66]  ( .D(n409), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[66]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[97]  ( .D(n423), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[97]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[99]  ( .D(n421), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[99]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[101]  ( .D(n419), .CLK(
        \shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[101]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[96]  ( .D(n429), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[96]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[100]  ( .D(n420), .CLK(
        \shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[100]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[98]  ( .D(n417), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[98]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[77]  ( .D(n411), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[77]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[76]  ( .D(n412), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[76]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[73]  ( .D(n413), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[73]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[75]  ( .D(n403), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[75]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[71]  ( .D(n406), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[71]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[70]  ( .D(n407), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[70]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[79]  ( .D(n401), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[79]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[78]  ( .D(n402), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[78]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[72]  ( .D(n405), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[72]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[74]  ( .D(n404), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[74]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[102]  ( .D(n422), .CLK(
        \shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[102]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[105]  ( .D(n426), .CLK(
        \shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[105]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[110]  ( .D(n432), .CLK(
        \shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[110]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[93]  ( .D(n395), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[93]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[92]  ( .D(n396), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[92]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[89]  ( .D(n397), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[89]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[85]  ( .D(n398), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[85]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[84]  ( .D(n399), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[84]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[81]  ( .D(n400), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[81]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[107]  ( .D(n428), .CLK(
        \shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[107]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[95]  ( .D(n385), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[95]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[94]  ( .D(n386), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[94]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[91]  ( .D(n387), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[91]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[87]  ( .D(n390), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[87]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[86]  ( .D(n391), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[86]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[83]  ( .D(n392), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[83]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[109]  ( .D(n427), .CLK(
        \shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[109]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[104]  ( .D(n431), .CLK(
        \shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[104]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[88]  ( .D(n389), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[88]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[80]  ( .D(n394), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[80]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[108]  ( .D(n425), .CLK(
        \shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[108]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[103]  ( .D(n418), .CLK(
        \shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[103]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[106]  ( .D(n424), .CLK(
        \shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[106]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[90]  ( .D(n388), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[90]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[82]  ( .D(n393), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[82]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[111]  ( .D(n430), .CLK(
        \shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[111]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[126]  ( .D(n440), .CLK(
        \shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[126]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[123]  ( .D(n441), .CLK(
        \shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[123]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[118]  ( .D(n443), .CLK(
        \shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[118]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[115]  ( .D(n444), .CLK(
        \shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[115]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[127]  ( .D(n439), .CLK(
        \shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[127]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[119]  ( .D(n442), .CLK(
        \shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[119]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[125]  ( .D(n445), .CLK(
        \shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[125]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[121]  ( .D(n446), .CLK(
        \shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[121]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[117]  ( .D(n447), .CLK(
        \shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[117]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[113]  ( .D(n448), .CLK(
        \shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[113]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[120]  ( .D(n435), .CLK(
        \shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[120]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[112]  ( .D(n436), .CLK(
        \shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[112]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[124]  ( .D(n437), .CLK(
        \shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[124]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[116]  ( .D(n438), .CLK(
        \shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[116]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[122]  ( .D(n433), .CLK(
        \shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[122]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[114]  ( .D(n434), .CLK(
        \shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[114]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[5]  ( .D(n382), .CLK(\shift/net191 ), 
        .SETN(n619), .RESETN(n318), .QN(rx[5]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[4]  ( .D(n383), .CLK(\shift/net191 ), 
        .SETN(n619), .RESETN(n318), .QN(rx[4]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[1]  ( .D(n384), .CLK(\shift/net191 ), 
        .SETN(n619), .RESETN(n318), .QN(rx[1]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[3]  ( .D(n374), .CLK(\shift/net191 ), 
        .SETN(n619), .RESETN(n318), .QN(rx[3]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[0]  ( .D(n375), .CLK(\shift/net191 ), 
        .SETN(n619), .RESETN(n318), .QN(rx[0]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[2]  ( .D(n370), .CLK(\shift/net191 ), 
        .SETN(n619), .RESETN(n318), .QN(rx[2]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[15]  ( .D(n376), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[15]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[14]  ( .D(n377), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[14]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[13]  ( .D(n378), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[13]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[12]  ( .D(n379), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[12]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[9]  ( .D(n381), .CLK(\shift/net191 ), 
        .SETN(n619), .RESETN(n318), .QN(rx[9]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[11]  ( .D(n380), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[11]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[7]  ( .D(n372), .CLK(\shift/net191 ), 
        .SETN(n619), .RESETN(n318), .QN(rx[7]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[6]  ( .D(n373), .CLK(\shift/net191 ), 
        .SETN(n619), .RESETN(n318), .QN(rx[6]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[8]  ( .D(n371), .CLK(\shift/net191 ), 
        .SETN(n619), .RESETN(n318), .QN(rx[8]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[10]  ( .D(n369), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[10]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[29]  ( .D(n345), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[29]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[28]  ( .D(n346), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[28]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[25]  ( .D(n349), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[25]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[21]  ( .D(n353), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[21]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[20]  ( .D(n354), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[20]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[17]  ( .D(n357), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[17]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[31]  ( .D(n343), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[31]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[30]  ( .D(n344), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[30]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[27]  ( .D(n347), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[27]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[23]  ( .D(n351), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[23]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[22]  ( .D(n352), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[22]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[19]  ( .D(n355), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[19]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[24]  ( .D(n350), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[24]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[16]  ( .D(n358), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[16]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[61]  ( .D(n327), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[61]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[60]  ( .D(n328), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[60]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[26]  ( .D(n348), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[26]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[18]  ( .D(n356), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[18]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[63]  ( .D(n325), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[63]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[62]  ( .D(n326), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[62]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[59]  ( .D(n329), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[59]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[58]  ( .D(n321), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[58]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[47]  ( .D(n337), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[47]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[46]  ( .D(n338), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[46]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[45]  ( .D(n359), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[45]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[44]  ( .D(n360), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[44]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[43]  ( .D(n361), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[43]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[42]  ( .D(n339), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[42]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[41]  ( .D(n362), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[41]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[40]  ( .D(n340), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[40]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[39]  ( .D(n363), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[39]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[38]  ( .D(n364), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[38]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[37]  ( .D(n365), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[37]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[36]  ( .D(n366), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[36]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[35]  ( .D(n367), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[35]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[34]  ( .D(n341), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[34]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[33]  ( .D(n368), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[33]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[32]  ( .D(n342), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[32]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[57]  ( .D(n330), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[57]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[56]  ( .D(n322), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[56]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[55]  ( .D(n331), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[55]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[54]  ( .D(n332), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[54]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[53]  ( .D(n333), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[53]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[52]  ( .D(n334), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[52]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[51]  ( .D(n335), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[51]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[50]  ( .D(n323), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[50]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[49]  ( .D(n336), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[49]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[48]  ( .D(n324), .CLK(\shift/net191 ), .SETN(n619), .RESETN(n318), .QN(rx[48]) );
  TIEHIx1_ASAP7_75t_L U299 ( .H(n318) );
  O2A1O1Ixp33_ASAP7_75t_L U300 ( .A1(n645), .A2(n563), .B(n582), .C(
        \shift/n471 ), .Y(\shift/n472 ) );
  O2A1O1Ixp33_ASAP7_75t_L U301 ( .A1(n644), .A2(n563), .B(n582), .C(
        \shift/n475 ), .Y(\shift/n476 ) );
  O2A1O1Ixp33_ASAP7_75t_L U302 ( .A1(n643), .A2(n563), .B(n581), .C(
        \shift/n477 ), .Y(\shift/n478 ) );
  O2A1O1Ixp33_ASAP7_75t_L U303 ( .A1(n642), .A2(n563), .B(n581), .C(
        \shift/n479 ), .Y(\shift/n480 ) );
  O2A1O1Ixp33_ASAP7_75t_L U304 ( .A1(n641), .A2(n563), .B(n581), .C(
        \shift/n481 ), .Y(\shift/n482 ) );
  O2A1O1Ixp33_ASAP7_75t_L U305 ( .A1(n640), .A2(n563), .B(n581), .C(
        \shift/n483 ), .Y(\shift/n484 ) );
  O2A1O1Ixp33_ASAP7_75t_L U306 ( .A1(n639), .A2(n563), .B(n581), .C(
        \shift/n485 ), .Y(\shift/n486 ) );
  O2A1O1Ixp33_ASAP7_75t_L U307 ( .A1(n638), .A2(n563), .B(n581), .C(
        \shift/n487 ), .Y(\shift/n488 ) );
  O2A1O1Ixp33_ASAP7_75t_L U308 ( .A1(n637), .A2(n563), .B(n581), .C(
        \shift/n489 ), .Y(\shift/n490 ) );
  O2A1O1Ixp33_ASAP7_75t_L U309 ( .A1(n636), .A2(n563), .B(n581), .C(
        \shift/n492 ), .Y(\shift/n493 ) );
  O2A1O1Ixp33_ASAP7_75t_L U310 ( .A1(n661), .A2(n562), .B(n583), .C(
        \shift/n434 ), .Y(\shift/n435 ) );
  O2A1O1Ixp33_ASAP7_75t_L U311 ( .A1(n660), .A2(n562), .B(n583), .C(
        \shift/n438 ), .Y(\shift/n439 ) );
  O2A1O1Ixp33_ASAP7_75t_L U312 ( .A1(n659), .A2(n562), .B(n583), .C(
        \shift/n440 ), .Y(\shift/n441 ) );
  O2A1O1Ixp33_ASAP7_75t_L U313 ( .A1(n658), .A2(n562), .B(n583), .C(
        \shift/n442 ), .Y(\shift/n443 ) );
  O2A1O1Ixp33_ASAP7_75t_L U314 ( .A1(n657), .A2(n562), .B(n583), .C(
        \shift/n444 ), .Y(\shift/n445 ) );
  O2A1O1Ixp33_ASAP7_75t_L U315 ( .A1(n656), .A2(n562), .B(n582), .C(
        \shift/n446 ), .Y(\shift/n447 ) );
  O2A1O1Ixp33_ASAP7_75t_L U316 ( .A1(n655), .A2(n562), .B(n582), .C(
        \shift/n448 ), .Y(\shift/n449 ) );
  O2A1O1Ixp33_ASAP7_75t_L U317 ( .A1(n654), .A2(n562), .B(n582), .C(
        \shift/n450 ), .Y(\shift/n451 ) );
  O2A1O1Ixp33_ASAP7_75t_L U318 ( .A1(n653), .A2(n562), .B(n582), .C(
        \shift/n453 ), .Y(\shift/n454 ) );
  O2A1O1Ixp33_ASAP7_75t_L U319 ( .A1(n652), .A2(n562), .B(n582), .C(
        \shift/n456 ), .Y(\shift/n457 ) );
  O2A1O1Ixp33_ASAP7_75t_L U320 ( .A1(n651), .A2(n562), .B(n582), .C(
        \shift/n458 ), .Y(\shift/n459 ) );
  O2A1O1Ixp33_ASAP7_75t_L U321 ( .A1(n650), .A2(n562), .B(n582), .C(
        \shift/n460 ), .Y(\shift/n461 ) );
  O2A1O1Ixp33_ASAP7_75t_L U322 ( .A1(n649), .A2(n562), .B(n582), .C(
        \shift/n462 ), .Y(\shift/n463 ) );
  O2A1O1Ixp33_ASAP7_75t_L U323 ( .A1(n648), .A2(n563), .B(n582), .C(
        \shift/n464 ), .Y(\shift/n465 ) );
  O2A1O1Ixp33_ASAP7_75t_L U324 ( .A1(n647), .A2(n563), .B(n582), .C(
        \shift/n466 ), .Y(\shift/n467 ) );
  O2A1O1Ixp33_ASAP7_75t_L U325 ( .A1(n646), .A2(n563), .B(n582), .C(
        \shift/n468 ), .Y(\shift/n469 ) );
  O2A1O1Ixp33_ASAP7_75t_L U326 ( .A1(n635), .A2(n564), .B(n581), .C(
        \shift/n494 ), .Y(\shift/n495 ) );
  O2A1O1Ixp33_ASAP7_75t_L U327 ( .A1(n634), .A2(n564), .B(n581), .C(
        \shift/n496 ), .Y(\shift/n497 ) );
  O2A1O1Ixp33_ASAP7_75t_L U328 ( .A1(n631), .A2(n564), .B(n581), .C(
        \shift/n502 ), .Y(\shift/n503 ) );
  O2A1O1Ixp33_ASAP7_75t_L U329 ( .A1(n630), .A2(n564), .B(n580), .C(
        \shift/n504 ), .Y(\shift/n505 ) );
  O2A1O1Ixp33_ASAP7_75t_L U330 ( .A1(\shift/n346 ), .A2(n643), .B(n584), .C(
        \shift/n404 ), .Y(\shift/n405 ) );
  O2A1O1Ixp33_ASAP7_75t_L U331 ( .A1(\shift/n346 ), .A2(n635), .B(n583), .C(
        \shift/n421 ), .Y(\shift/n422 ) );
  O2A1O1Ixp33_ASAP7_75t_L U332 ( .A1(n633), .A2(n564), .B(n581), .C(
        \shift/n498 ), .Y(\shift/n499 ) );
  O2A1O1Ixp33_ASAP7_75t_L U333 ( .A1(n632), .A2(n564), .B(n581), .C(
        \shift/n500 ), .Y(\shift/n501 ) );
  O2A1O1Ixp33_ASAP7_75t_L U334 ( .A1(\shift/n346 ), .A2(n645), .B(n584), .C(
        \shift/n398 ), .Y(\shift/n399 ) );
  O2A1O1Ixp33_ASAP7_75t_L U335 ( .A1(\shift/n346 ), .A2(n637), .B(n583), .C(
        \shift/n416 ), .Y(\shift/n417 ) );
  O2A1O1Ixp33_ASAP7_75t_L U336 ( .A1(n571), .A2(n642), .B(n584), .C(
        \shift/n406 ), .Y(\shift/n407 ) );
  O2A1O1Ixp33_ASAP7_75t_L U337 ( .A1(n571), .A2(n639), .B(n584), .C(
        \shift/n412 ), .Y(\shift/n413 ) );
  O2A1O1Ixp33_ASAP7_75t_L U338 ( .A1(\shift/n346 ), .A2(n638), .B(n584), .C(
        \shift/n414 ), .Y(\shift/n415 ) );
  O2A1O1Ixp33_ASAP7_75t_L U339 ( .A1(\shift/n346 ), .A2(n634), .B(n583), .C(
        \shift/n423 ), .Y(\shift/n424 ) );
  O2A1O1Ixp33_ASAP7_75t_L U340 ( .A1(\shift/n346 ), .A2(n631), .B(n583), .C(
        \shift/n429 ), .Y(\shift/n430 ) );
  O2A1O1Ixp33_ASAP7_75t_L U341 ( .A1(\shift/n346 ), .A2(n630), .B(n583), .C(
        \shift/n431 ), .Y(\shift/n432 ) );
  O2A1O1Ixp33_ASAP7_75t_L U342 ( .A1(\shift/n346 ), .A2(n644), .B(n584), .C(
        \shift/n402 ), .Y(\shift/n403 ) );
  O2A1O1Ixp33_ASAP7_75t_L U343 ( .A1(n571), .A2(n641), .B(n584), .C(
        \shift/n408 ), .Y(\shift/n409 ) );
  O2A1O1Ixp33_ASAP7_75t_L U344 ( .A1(n571), .A2(n640), .B(n584), .C(
        \shift/n410 ), .Y(\shift/n411 ) );
  O2A1O1Ixp33_ASAP7_75t_L U345 ( .A1(\shift/n346 ), .A2(n636), .B(n583), .C(
        \shift/n419 ), .Y(\shift/n420 ) );
  O2A1O1Ixp33_ASAP7_75t_L U346 ( .A1(\shift/n346 ), .A2(n633), .B(n583), .C(
        \shift/n425 ), .Y(\shift/n426 ) );
  O2A1O1Ixp33_ASAP7_75t_L U347 ( .A1(\shift/n346 ), .A2(n632), .B(n583), .C(
        \shift/n427 ), .Y(\shift/n428 ) );
  O2A1O1Ixp33_ASAP7_75t_L U348 ( .A1(\shift/n346 ), .A2(n651), .B(n585), .C(
        \shift/n379 ), .Y(\shift/n380 ) );
  O2A1O1Ixp33_ASAP7_75t_L U349 ( .A1(\shift/n346 ), .A2(n653), .B(n585), .C(
        \shift/n372 ), .Y(\shift/n373 ) );
  O2A1O1Ixp33_ASAP7_75t_L U350 ( .A1(\shift/n346 ), .A2(n655), .B(n585), .C(
        \shift/n366 ), .Y(\shift/n367 ) );
  O2A1O1Ixp33_ASAP7_75t_L U351 ( .A1(\shift/n346 ), .A2(n654), .B(n585), .C(
        \shift/n369 ), .Y(\shift/n370 ) );
  O2A1O1Ixp33_ASAP7_75t_L U352 ( .A1(\shift/n346 ), .A2(n650), .B(n584), .C(
        \shift/n382 ), .Y(\shift/n383 ) );
  O2A1O1Ixp33_ASAP7_75t_L U353 ( .A1(\shift/n346 ), .A2(n652), .B(n585), .C(
        \shift/n376 ), .Y(\shift/n377 ) );
  O2A1O1Ixp33_ASAP7_75t_L U354 ( .A1(\shift/n346 ), .A2(n649), .B(n584), .C(
        \shift/n385 ), .Y(\shift/n386 ) );
  O2A1O1Ixp33_ASAP7_75t_L U355 ( .A1(\shift/n346 ), .A2(n648), .B(n584), .C(
        \shift/n388 ), .Y(\shift/n389 ) );
  O2A1O1Ixp33_ASAP7_75t_L U356 ( .A1(\shift/n346 ), .A2(n647), .B(n584), .C(
        \shift/n391 ), .Y(\shift/n392 ) );
  O2A1O1Ixp33_ASAP7_75t_L U357 ( .A1(\shift/n346 ), .A2(n646), .B(n584), .C(
        \shift/n394 ), .Y(\shift/n395 ) );
  O2A1O1Ixp33_ASAP7_75t_L U358 ( .A1(n571), .A2(n659), .B(n585), .C(
        \shift/n354 ), .Y(\shift/n355 ) );
  O2A1O1Ixp33_ASAP7_75t_L U359 ( .A1(n571), .A2(n661), .B(n585), .C(
        \shift/n344 ), .Y(\shift/n345 ) );
  O2A1O1Ixp33_ASAP7_75t_L U360 ( .A1(n571), .A2(n658), .B(n585), .C(
        \shift/n357 ), .Y(\shift/n358 ) );
  O2A1O1Ixp33_ASAP7_75t_L U361 ( .A1(n571), .A2(n660), .B(n585), .C(
        \shift/n351 ), .Y(\shift/n352 ) );
  O2A1O1Ixp33_ASAP7_75t_L U362 ( .A1(n571), .A2(n657), .B(n585), .C(
        \shift/n360 ), .Y(\shift/n361 ) );
  O2A1O1Ixp33_ASAP7_75t_L U363 ( .A1(n571), .A2(n656), .B(n585), .C(
        \shift/n363 ), .Y(\shift/n364 ) );
  O2A1O1Ixp33_ASAP7_75t_L U364 ( .A1(n643), .A2(n592), .B(n577), .C(
        \shift/n625 ), .Y(\shift/n626 ) );
  O2A1O1Ixp33_ASAP7_75t_L U365 ( .A1(n635), .A2(n592), .B(n576), .C(
        \shift/n648 ), .Y(\shift/n649 ) );
  O2A1O1Ixp33_ASAP7_75t_L U366 ( .A1(n641), .A2(n592), .B(n576), .C(
        \shift/n633 ), .Y(\shift/n634 ) );
  O2A1O1Ixp33_ASAP7_75t_L U367 ( .A1(n633), .A2(n592), .B(n576), .C(
        \shift/n652 ), .Y(\shift/n653 ) );
  O2A1O1Ixp33_ASAP7_75t_L U368 ( .A1(n645), .A2(n592), .B(n577), .C(
        \shift/n616 ), .Y(\shift/n617 ) );
  O2A1O1Ixp33_ASAP7_75t_L U369 ( .A1(n637), .A2(n592), .B(n576), .C(
        \shift/n642 ), .Y(\shift/n643 ) );
  O2A1O1Ixp33_ASAP7_75t_L U370 ( .A1(n644), .A2(n592), .B(n577), .C(
        \shift/n622 ), .Y(\shift/n623 ) );
  O2A1O1Ixp33_ASAP7_75t_L U371 ( .A1(n640), .A2(n592), .B(n576), .C(
        \shift/n636 ), .Y(\shift/n637 ) );
  O2A1O1Ixp33_ASAP7_75t_L U372 ( .A1(n636), .A2(n592), .B(n576), .C(
        \shift/n646 ), .Y(\shift/n647 ) );
  O2A1O1Ixp33_ASAP7_75t_L U373 ( .A1(n632), .A2(n592), .B(n576), .C(
        \shift/n657 ), .Y(\shift/n658 ) );
  O2A1O1Ixp33_ASAP7_75t_L U374 ( .A1(n638), .A2(n592), .B(n576), .C(
        \shift/n640 ), .Y(\shift/n641 ) );
  O2A1O1Ixp33_ASAP7_75t_L U375 ( .A1(n630), .A2(n592), .B(n576), .C(
        \shift/n661 ), .Y(\shift/n662 ) );
  O2A1O1Ixp33_ASAP7_75t_L U376 ( .A1(n642), .A2(n592), .B(n576), .C(
        \shift/n628 ), .Y(\shift/n629 ) );
  O2A1O1Ixp33_ASAP7_75t_L U377 ( .A1(n639), .A2(n592), .B(n576), .C(
        \shift/n638 ), .Y(\shift/n639 ) );
  O2A1O1Ixp33_ASAP7_75t_L U378 ( .A1(n634), .A2(n592), .B(n576), .C(
        \shift/n650 ), .Y(\shift/n651 ) );
  O2A1O1Ixp33_ASAP7_75t_L U379 ( .A1(n631), .A2(n592), .B(n576), .C(
        \shift/n659 ), .Y(\shift/n660 ) );
  O2A1O1Ixp33_ASAP7_75t_L U380 ( .A1(n646), .A2(n592), .B(n577), .C(
        \shift/n614 ), .Y(\shift/n615 ) );
  O2A1O1Ixp33_ASAP7_75t_L U381 ( .A1(n643), .A2(n590), .B(n579), .C(
        \shift/n550 ), .Y(\shift/n551 ) );
  O2A1O1Ixp33_ASAP7_75t_L U382 ( .A1(n635), .A2(n590), .B(n578), .C(
        \shift/n567 ), .Y(\shift/n568 ) );
  O2A1O1Ixp33_ASAP7_75t_L U383 ( .A1(n651), .A2(n592), .B(n577), .C(
        \shift/n604 ), .Y(\shift/n605 ) );
  O2A1O1Ixp33_ASAP7_75t_L U384 ( .A1(n654), .A2(n592), .B(n577), .C(
        \shift/n597 ), .Y(\shift/n598 ) );
  O2A1O1Ixp33_ASAP7_75t_L U385 ( .A1(n649), .A2(n592), .B(n577), .C(
        \shift/n608 ), .Y(\shift/n609 ) );
  O2A1O1Ixp33_ASAP7_75t_L U386 ( .A1(n645), .A2(n590), .B(n579), .C(
        \shift/n544 ), .Y(\shift/n545 ) );
  O2A1O1Ixp33_ASAP7_75t_L U387 ( .A1(n637), .A2(n590), .B(n579), .C(
        \shift/n562 ), .Y(\shift/n563 ) );
  O2A1O1Ixp33_ASAP7_75t_L U388 ( .A1(n653), .A2(n592), .B(n577), .C(
        \shift/n599 ), .Y(\shift/n600 ) );
  O2A1O1Ixp33_ASAP7_75t_L U389 ( .A1(n648), .A2(n592), .B(n577), .C(
        \shift/n610 ), .Y(\shift/n611 ) );
  O2A1O1Ixp33_ASAP7_75t_L U390 ( .A1(n642), .A2(n590), .B(n579), .C(
        \shift/n552 ), .Y(\shift/n553 ) );
  O2A1O1Ixp33_ASAP7_75t_L U391 ( .A1(n639), .A2(n590), .B(n579), .C(
        \shift/n558 ), .Y(\shift/n559 ) );
  O2A1O1Ixp33_ASAP7_75t_L U392 ( .A1(n638), .A2(n590), .B(n579), .C(
        \shift/n560 ), .Y(\shift/n561 ) );
  O2A1O1Ixp33_ASAP7_75t_L U393 ( .A1(n634), .A2(n590), .B(n578), .C(
        \shift/n569 ), .Y(\shift/n570 ) );
  O2A1O1Ixp33_ASAP7_75t_L U394 ( .A1(n631), .A2(n590), .B(n578), .C(
        \shift/n575 ), .Y(\shift/n576 ) );
  O2A1O1Ixp33_ASAP7_75t_L U395 ( .A1(n630), .A2(n590), .B(n578), .C(
        \shift/n577 ), .Y(\shift/n578 ) );
  O2A1O1Ixp33_ASAP7_75t_L U396 ( .A1(n650), .A2(n592), .B(n577), .C(
        \shift/n606 ), .Y(\shift/n607 ) );
  O2A1O1Ixp33_ASAP7_75t_L U397 ( .A1(n644), .A2(n590), .B(n579), .C(
        \shift/n548 ), .Y(\shift/n549 ) );
  O2A1O1Ixp33_ASAP7_75t_L U398 ( .A1(n641), .A2(n590), .B(n579), .C(
        \shift/n554 ), .Y(\shift/n555 ) );
  O2A1O1Ixp33_ASAP7_75t_L U399 ( .A1(n640), .A2(n590), .B(n579), .C(
        \shift/n556 ), .Y(\shift/n557 ) );
  O2A1O1Ixp33_ASAP7_75t_L U400 ( .A1(n636), .A2(n590), .B(n578), .C(
        \shift/n565 ), .Y(\shift/n566 ) );
  O2A1O1Ixp33_ASAP7_75t_L U401 ( .A1(n633), .A2(n590), .B(n578), .C(
        \shift/n571 ), .Y(\shift/n572 ) );
  O2A1O1Ixp33_ASAP7_75t_L U402 ( .A1(n632), .A2(n590), .B(n578), .C(
        \shift/n573 ), .Y(\shift/n574 ) );
  O2A1O1Ixp33_ASAP7_75t_L U403 ( .A1(n647), .A2(n592), .B(n577), .C(
        \shift/n612 ), .Y(\shift/n613 ) );
  O2A1O1Ixp33_ASAP7_75t_L U404 ( .A1(n652), .A2(n592), .B(n577), .C(
        \shift/n602 ), .Y(\shift/n603 ) );
  O2A1O1Ixp33_ASAP7_75t_L U405 ( .A1(n655), .A2(n592), .B(n577), .C(
        \shift/n595 ), .Y(\shift/n596 ) );
  O2A1O1Ixp33_ASAP7_75t_L U406 ( .A1(n651), .A2(n590), .B(n580), .C(
        \shift/n532 ), .Y(\shift/n533 ) );
  O2A1O1Ixp33_ASAP7_75t_L U407 ( .A1(n653), .A2(n590), .B(n580), .C(
        \shift/n527 ), .Y(\shift/n528 ) );
  O2A1O1Ixp33_ASAP7_75t_L U408 ( .A1(n647), .A2(n590), .B(n579), .C(
        \shift/n540 ), .Y(\shift/n541 ) );
  O2A1O1Ixp33_ASAP7_75t_L U409 ( .A1(n646), .A2(n590), .B(n579), .C(
        \shift/n542 ), .Y(\shift/n543 ) );
  O2A1O1Ixp33_ASAP7_75t_L U410 ( .A1(n655), .A2(n590), .B(n580), .C(
        \shift/n523 ), .Y(\shift/n524 ) );
  O2A1O1Ixp33_ASAP7_75t_L U411 ( .A1(n654), .A2(n590), .B(n580), .C(
        \shift/n525 ), .Y(\shift/n526 ) );
  O2A1O1Ixp33_ASAP7_75t_L U412 ( .A1(n650), .A2(n590), .B(n580), .C(
        \shift/n534 ), .Y(\shift/n535 ) );
  O2A1O1Ixp33_ASAP7_75t_L U413 ( .A1(n652), .A2(n590), .B(n580), .C(
        \shift/n530 ), .Y(\shift/n531 ) );
  O2A1O1Ixp33_ASAP7_75t_L U414 ( .A1(n649), .A2(n590), .B(n579), .C(
        \shift/n536 ), .Y(\shift/n537 ) );
  O2A1O1Ixp33_ASAP7_75t_L U415 ( .A1(n648), .A2(n590), .B(n579), .C(
        \shift/n538 ), .Y(\shift/n539 ) );
  O2A1O1Ixp33_ASAP7_75t_L U416 ( .A1(n659), .A2(n592), .B(n578), .C(
        \shift/n587 ), .Y(\shift/n588 ) );
  O2A1O1Ixp33_ASAP7_75t_L U417 ( .A1(n657), .A2(n592), .B(n578), .C(
        \shift/n591 ), .Y(\shift/n592 ) );
  O2A1O1Ixp33_ASAP7_75t_L U418 ( .A1(n661), .A2(n592), .B(n578), .C(
        \shift/n580 ), .Y(\shift/n581 ) );
  O2A1O1Ixp33_ASAP7_75t_L U419 ( .A1(n656), .A2(n592), .B(n578), .C(
        \shift/n593 ), .Y(\shift/n594 ) );
  O2A1O1Ixp33_ASAP7_75t_L U420 ( .A1(n658), .A2(n592), .B(n578), .C(
        \shift/n589 ), .Y(\shift/n590 ) );
  O2A1O1Ixp33_ASAP7_75t_L U421 ( .A1(n660), .A2(n592), .B(n578), .C(
        \shift/n585 ), .Y(\shift/n586 ) );
  O2A1O1Ixp33_ASAP7_75t_L U422 ( .A1(n659), .A2(n590), .B(n580), .C(
        \shift/n515 ), .Y(\shift/n516 ) );
  O2A1O1Ixp33_ASAP7_75t_L U423 ( .A1(n661), .A2(n590), .B(n580), .C(
        \shift/n508 ), .Y(\shift/n509 ) );
  O2A1O1Ixp33_ASAP7_75t_L U424 ( .A1(n658), .A2(n590), .B(n580), .C(
        \shift/n517 ), .Y(\shift/n518 ) );
  O2A1O1Ixp33_ASAP7_75t_L U425 ( .A1(n660), .A2(n590), .B(n580), .C(
        \shift/n513 ), .Y(\shift/n514 ) );
  O2A1O1Ixp33_ASAP7_75t_L U426 ( .A1(n657), .A2(n590), .B(n580), .C(
        \shift/n519 ), .Y(\shift/n520 ) );
  O2A1O1Ixp33_ASAP7_75t_L U427 ( .A1(n656), .A2(n590), .B(n580), .C(
        \shift/n521 ), .Y(\shift/n522 ) );
  AOI22xp5_ASAP7_75t_L U428 ( .A1(n686), .A2(n554), .B1(ctrl[0]), .B2(n688), 
        .Y(n254) );
  AOI22xp5_ASAP7_75t_L U429 ( .A1(divider[15]), .A2(\clgen/n56 ), .B1(
        \clgen/N20 ), .B2(n673), .Y(n255) );
  AOI22xp5_ASAP7_75t_L U430 ( .A1(divider[14]), .A2(\clgen/n56 ), .B1(
        \clgen/N19 ), .B2(n673), .Y(n256) );
  AOI22xp5_ASAP7_75t_L U431 ( .A1(divider[13]), .A2(\clgen/n56 ), .B1(
        \clgen/N18 ), .B2(n673), .Y(n257) );
  AOI22xp5_ASAP7_75t_L U432 ( .A1(divider[12]), .A2(\clgen/n56 ), .B1(
        \clgen/N17 ), .B2(n673), .Y(n258) );
  AOI22xp5_ASAP7_75t_L U433 ( .A1(divider[11]), .A2(\clgen/n56 ), .B1(
        \clgen/N16 ), .B2(n673), .Y(n259) );
  AOI22xp5_ASAP7_75t_L U434 ( .A1(\shift/N112 ), .A2(\shift/n677 ), .B1(
        mosi_pad_o), .B2(n668), .Y(n260) );
  AOI22xp5_ASAP7_75t_L U435 ( .A1(divider[10]), .A2(\clgen/n56 ), .B1(
        \clgen/N15 ), .B2(n673), .Y(n261) );
  AOI22xp5_ASAP7_75t_L U436 ( .A1(\shift/N44 ), .A2(n667), .B1(\shift/N37 ), 
        .B2(ctrl[11]), .Y(n262) );
  AOI22xp5_ASAP7_75t_L U437 ( .A1(divider[9]), .A2(\clgen/n56 ), .B1(
        \clgen/N14 ), .B2(n673), .Y(n263) );
  AOI22xp5_ASAP7_75t_L U438 ( .A1(divider[8]), .A2(\clgen/n56 ), .B1(
        \clgen/N13 ), .B2(n673), .Y(n264) );
  AOI22xp5_ASAP7_75t_L U439 ( .A1(divider[7]), .A2(\clgen/n56 ), .B1(
        \clgen/N12 ), .B2(n673), .Y(n265) );
  AOI21xp5_ASAP7_75t_L U440 ( .A1(\shift/N95 ), .A2(n554), .B(\shift/n680 ), 
        .Y(n266) );
  AOI22xp5_ASAP7_75t_L U441 ( .A1(\shift/N94 ), .A2(n554), .B1(ctrl[6]), .B2(
        n688), .Y(n267) );
  AOI22xp5_ASAP7_75t_L U442 ( .A1(divider[6]), .A2(\clgen/n56 ), .B1(
        \clgen/N11 ), .B2(n673), .Y(n268) );
  AOI22xp5_ASAP7_75t_L U443 ( .A1(\shift/N93 ), .A2(n554), .B1(ctrl[5]), .B2(
        n688), .Y(n269) );
  AOI22xp5_ASAP7_75t_L U444 ( .A1(divider[5]), .A2(\clgen/n56 ), .B1(
        \clgen/N10 ), .B2(n673), .Y(n270) );
  AOI22xp5_ASAP7_75t_L U445 ( .A1(\shift/N92 ), .A2(n554), .B1(ctrl[4]), .B2(
        n688), .Y(n271) );
  AOI22xp5_ASAP7_75t_L U446 ( .A1(divider[4]), .A2(\clgen/n56 ), .B1(
        \clgen/N9 ), .B2(n673), .Y(n272) );
  AOI22xp5_ASAP7_75t_L U447 ( .A1(divider[0]), .A2(\clgen/n56 ), .B1(
        \clgen/N5 ), .B2(n673), .Y(n273) );
  AOI22xp5_ASAP7_75t_L U448 ( .A1(divider[1]), .A2(\clgen/n56 ), .B1(
        \clgen/N6 ), .B2(n673), .Y(n274) );
  AOI22xp5_ASAP7_75t_L U449 ( .A1(divider[2]), .A2(\clgen/n56 ), .B1(
        \clgen/N7 ), .B2(n673), .Y(n275) );
  AOI22xp5_ASAP7_75t_L U450 ( .A1(divider[3]), .A2(\clgen/n56 ), .B1(
        \clgen/N8 ), .B2(n673), .Y(n276) );
  AOI22xp5_ASAP7_75t_L U451 ( .A1(\shift/N91 ), .A2(n554), .B1(ctrl[3]), .B2(
        n688), .Y(n277) );
  AOI22xp5_ASAP7_75t_L U452 ( .A1(wb_dat_i[8]), .A2(N51), .B1(ctrl[8]), .B2(
        n238), .Y(n278) );
  OA21x2_ASAP7_75t_L U453 ( .A1(\clgen/n45 ), .A2(\clgen/n48 ), .B(\clgen/n50 ), .Y(n279) );
  AOI22xp5_ASAP7_75t_L U454 ( .A1(\shift/N89 ), .A2(n554), .B1(ctrl[1]), .B2(
        n688), .Y(n280) );
  AOI22xp5_ASAP7_75t_L U455 ( .A1(\shift/N90 ), .A2(n554), .B1(ctrl[2]), .B2(
        n688), .Y(n281) );
  AOI22xp5_ASAP7_75t_L U456 ( .A1(ctrl[8]), .A2(n688), .B1(n554), .B2(
        \shift/n670 ), .Y(n282) );
  AOI32xp33_ASAP7_75t_L U457 ( .A1(n237), .A2(ctrl[12]), .A3(n554), .B1(
        wb_int_o), .B2(n664), .Y(n283) );
  AND2x2_ASAP7_75t_L U458 ( .A(n218), .B(n219), .Y(n284) );
  AND2x2_ASAP7_75t_L U459 ( .A(n216), .B(n217), .Y(n285) );
  AND3x1_ASAP7_75t_L U460 ( .A(n228), .B(n229), .C(n230), .Y(n286) );
  AND3x1_ASAP7_75t_L U461 ( .A(n182), .B(n183), .C(n184), .Y(n287) );
  AND3x1_ASAP7_75t_L U462 ( .A(n175), .B(n176), .C(n177), .Y(n288) );
  AND2x2_ASAP7_75t_L U463 ( .A(n161), .B(n162), .Y(n289) );
  AND2x2_ASAP7_75t_L U464 ( .A(n158), .B(n159), .Y(n290) );
  AND3x1_ASAP7_75t_L U465 ( .A(n172), .B(n173), .C(n174), .Y(n291) );
  AND3x1_ASAP7_75t_L U466 ( .A(n169), .B(n170), .C(n171), .Y(n292) );
  AND3x1_ASAP7_75t_L U467 ( .A(n166), .B(n167), .C(n168), .Y(n293) );
  AND3x1_ASAP7_75t_L U468 ( .A(n163), .B(n164), .C(n165), .Y(n294) );
  AND3x1_ASAP7_75t_L U469 ( .A(n205), .B(n206), .C(n207), .Y(n295) );
  AND2x2_ASAP7_75t_L U470 ( .A(n226), .B(n227), .Y(n296) );
  AND2x2_ASAP7_75t_L U471 ( .A(n214), .B(n215), .Y(n297) );
  AND2x2_ASAP7_75t_L U472 ( .A(n212), .B(n213), .Y(n298) );
  AND2x2_ASAP7_75t_L U473 ( .A(n210), .B(n211), .Y(n299) );
  AND2x2_ASAP7_75t_L U474 ( .A(n208), .B(n209), .Y(n300) );
  AND2x2_ASAP7_75t_L U475 ( .A(n203), .B(n204), .Y(n301) );
  AND2x2_ASAP7_75t_L U476 ( .A(n201), .B(n202), .Y(n302) );
  AND2x2_ASAP7_75t_L U477 ( .A(n199), .B(n200), .Y(n303) );
  AND2x2_ASAP7_75t_L U478 ( .A(n197), .B(n198), .Y(n304) );
  AND2x2_ASAP7_75t_L U479 ( .A(n195), .B(n196), .Y(n305) );
  AND2x2_ASAP7_75t_L U480 ( .A(n193), .B(n194), .Y(n306) );
  AND2x2_ASAP7_75t_L U481 ( .A(n191), .B(n192), .Y(n307) );
  AND2x2_ASAP7_75t_L U482 ( .A(n189), .B(n190), .Y(n308) );
  AND2x2_ASAP7_75t_L U483 ( .A(n187), .B(n188), .Y(n309) );
  AND2x2_ASAP7_75t_L U484 ( .A(n185), .B(n186), .Y(n310) );
  AND2x2_ASAP7_75t_L U485 ( .A(n180), .B(n181), .Y(n311) );
  AND2x2_ASAP7_75t_L U486 ( .A(n178), .B(n179), .Y(n312) );
  AND2x2_ASAP7_75t_L U487 ( .A(n224), .B(n225), .Y(n313) );
  AND2x2_ASAP7_75t_L U488 ( .A(n222), .B(n223), .Y(n314) );
  AND2x2_ASAP7_75t_L U489 ( .A(n220), .B(n221), .Y(n315) );
  NOR2xp33_ASAP7_75t_L U490 ( .A(ctrl[0]), .B(wb_dat_i[0]), .Y(n316) );
  NAND3xp33_ASAP7_75t_L U491 ( .A(wb_stb_i), .B(n664), .C(wb_cyc_i), .Y(n317)
         );
  INVx6_ASAP7_75t_L U492 ( .A(wb_rst_i), .Y(n619) );
  HB1xp67_ASAP7_75t_L U493 ( .A(n319), .Y(n591) );
  INVx1_ASAP7_75t_L U494 ( .A(n319), .Y(n590) );
  HB1xp67_ASAP7_75t_L U495 ( .A(n623), .Y(n562) );
  HB1xp67_ASAP7_75t_L U496 ( .A(n623), .Y(n563) );
  HB1xp67_ASAP7_75t_L U497 ( .A(n623), .Y(n564) );
  INVx1_ASAP7_75t_L U498 ( .A(n573), .Y(n571) );
  HB1xp67_ASAP7_75t_L U499 ( .A(n588), .Y(n577) );
  HB1xp67_ASAP7_75t_L U500 ( .A(n588), .Y(n578) );
  HB1xp67_ASAP7_75t_L U501 ( .A(n587), .Y(n580) );
  HB1xp67_ASAP7_75t_L U502 ( .A(n587), .Y(n582) );
  HB1xp67_ASAP7_75t_L U503 ( .A(n586), .Y(n583) );
  HB1xp67_ASAP7_75t_L U504 ( .A(n588), .Y(n579) );
  HB1xp67_ASAP7_75t_L U505 ( .A(n587), .Y(n581) );
  HB1xp67_ASAP7_75t_L U506 ( .A(n586), .Y(n584) );
  HB1xp67_ASAP7_75t_L U507 ( .A(n586), .Y(n585) );
  AND2x2_ASAP7_75t_L U508 ( .A(n625), .B(\shift/n579 ), .Y(n319) );
  HB1xp67_ASAP7_75t_L U509 ( .A(n622), .Y(n561) );
  HB1xp67_ASAP7_75t_L U510 ( .A(n622), .Y(n560) );
  HB1xp67_ASAP7_75t_L U511 ( .A(n622), .Y(n559) );
  HB1xp67_ASAP7_75t_L U512 ( .A(n558), .Y(n556) );
  HB1xp67_ASAP7_75t_L U513 ( .A(n558), .Y(n557) );
  HB1xp67_ASAP7_75t_L U514 ( .A(n320), .Y(n593) );
  HB1xp67_ASAP7_75t_L U515 ( .A(n574), .Y(n588) );
  HB1xp67_ASAP7_75t_L U516 ( .A(n574), .Y(n587) );
  HB1xp67_ASAP7_75t_L U517 ( .A(n574), .Y(n586) );
  INVx1_ASAP7_75t_L U518 ( .A(n320), .Y(n592) );
  NAND2xp5_ASAP7_75t_L U519 ( .A(n450), .B(n550), .Y(n531) );
  NAND2xp5_ASAP7_75t_L U520 ( .A(n449), .B(n550), .Y(n532) );
  NAND2xp5_ASAP7_75t_L U521 ( .A(n451), .B(n550), .Y(n533) );
  NAND2xp5_ASAP7_75t_L U522 ( .A(n452), .B(n550), .Y(n530) );
  NOR2xp33_ASAP7_75t_L U523 ( .A(\shift/n506 ), .B(n572), .Y(\shift/n452 ) );
  HB1xp67_ASAP7_75t_L U524 ( .A(n573), .Y(n572) );
  INVx1_ASAP7_75t_L U525 ( .A(\clgen/n56 ), .Y(n673) );
  HB1xp67_ASAP7_75t_L U526 ( .A(n624), .Y(n566) );
  HB1xp67_ASAP7_75t_L U527 ( .A(n624), .Y(n567) );
  HB1xp67_ASAP7_75t_L U528 ( .A(n628), .Y(n569) );
  HB1xp67_ASAP7_75t_L U529 ( .A(n628), .Y(n570) );
  HB1xp67_ASAP7_75t_L U530 ( .A(n624), .Y(n565) );
  HB1xp67_ASAP7_75t_L U531 ( .A(n628), .Y(n568) );
  HB1xp67_ASAP7_75t_L U532 ( .A(n555), .Y(n558) );
  INVx1_ASAP7_75t_L U533 ( .A(n554), .Y(n688) );
  NAND4xp25_ASAP7_75t_L U534 ( .A(\shift/n397 ), .B(n614), .C(\shift/n433 ), 
        .D(\shift/n470 ), .Y(\shift/n473 ) );
  NAND4xp25_ASAP7_75t_L U535 ( .A(\shift/n397 ), .B(n614), .C(n616), .D(
        \shift/n470 ), .Y(\shift/n436 ) );
  NAND4xp25_ASAP7_75t_L U536 ( .A(\shift/n397 ), .B(n614), .C(n615), .D(
        \shift/n433 ), .Y(\shift/n400 ) );
  NAND4xp25_ASAP7_75t_L U537 ( .A(\shift/n397 ), .B(n614), .C(n615), .D(n616), 
        .Y(\shift/n348 ) );
  NAND4xp25_ASAP7_75t_L U538 ( .A(\shift/n397 ), .B(n615), .C(\shift/n433 ), 
        .D(\shift/n507 ), .Y(\shift/n546 ) );
  NAND4xp25_ASAP7_75t_L U539 ( .A(\shift/n397 ), .B(n615), .C(n616), .D(
        \shift/n507 ), .Y(\shift/n511 ) );
  NAND4xp25_ASAP7_75t_L U540 ( .A(\shift/n397 ), .B(n616), .C(\shift/n470 ), 
        .D(\shift/n507 ), .Y(\shift/n583 ) );
  NAND4xp25_ASAP7_75t_L U541 ( .A(\shift/n397 ), .B(\shift/n433 ), .C(
        \shift/n470 ), .D(\shift/n507 ), .Y(\shift/n618 ) );
  AND3x1_ASAP7_75t_L U542 ( .A(\shift/n579 ), .B(\shift/n663 ), .C(
        \shift/n664 ), .Y(n320) );
  INVx1_ASAP7_75t_L U543 ( .A(\shift/n346 ), .Y(n573) );
  NOR2xp33_ASAP7_75t_L U544 ( .A(n235), .B(n241), .Y(\_0_net_[0] ) );
  HB1xp67_ASAP7_75t_L U545 ( .A(\shift/n347 ), .Y(n574) );
  HB1xp67_ASAP7_75t_L U546 ( .A(n589), .Y(n576) );
  HB1xp67_ASAP7_75t_L U547 ( .A(n575), .Y(n589) );
  HB1xp67_ASAP7_75t_L U548 ( .A(\shift/n347 ), .Y(n575) );
  NOR2xp33_ASAP7_75t_L U549 ( .A(\shift/n631 ), .B(\shift/n632 ), .Y(
        \shift/n620 ) );
  NOR2xp33_ASAP7_75t_L U550 ( .A(\shift/n631 ), .B(n617), .Y(\shift/n635 ) );
  NAND2xp5_ASAP7_75t_L U551 ( .A(n449), .B(\shift/N22 ), .Y(n535) );
  NAND2xp5_ASAP7_75t_L U552 ( .A(n450), .B(\shift/N22 ), .Y(n534) );
  NAND2xp5_ASAP7_75t_L U553 ( .A(\shift/N22 ), .B(n451), .Y(n538) );
  NAND2xp5_ASAP7_75t_L U554 ( .A(n452), .B(\shift/N22 ), .Y(n536) );
  NOR2xp33_ASAP7_75t_L U555 ( .A(\shift/n655 ), .B(n618), .Y(\shift/n624 ) );
  NOR2xp33_ASAP7_75t_L U556 ( .A(\shift/n655 ), .B(\shift/n656 ), .Y(
        \shift/n621 ) );
  NOR2xp33_ASAP7_75t_L U557 ( .A(n232), .B(n241), .Y(\_0_net_[1] ) );
  HB1xp67_ASAP7_75t_L U558 ( .A(n160), .Y(n596) );
  NAND2xp5_ASAP7_75t_L U559 ( .A(n554), .B(\clgen/n46 ), .Y(\clgen/n56 ) );
  NOR2xp33_ASAP7_75t_L U560 ( .A(n688), .B(\clgen/n46 ), .Y(\clgen/n47 ) );
  NOR2xp33_ASAP7_75t_L U561 ( .A(n236), .B(n243), .Y(N48) );
  HB1xp67_ASAP7_75t_L U562 ( .A(n160), .Y(n595) );
  NOR3xp33_ASAP7_75t_L U563 ( .A(n241), .B(n236), .C(n662), .Y(n239) );
  HB1xp67_ASAP7_75t_L U564 ( .A(n160), .Y(n594) );
  INVx1_ASAP7_75t_L U565 ( .A(n236), .Y(n626) );
  INVx1_ASAP7_75t_L U566 ( .A(n233), .Y(n620) );
  HB1xp67_ASAP7_75t_L U567 ( .A(n619), .Y(n555) );
  HB1xp67_ASAP7_75t_L U568 ( .A(tip), .Y(n554) );
  AOI21xp5_ASAP7_75t_L U569 ( .A1(rx[58]), .A2(\shift/n494 ), .B(\shift/n495 ), 
        .Y(n321) );
  AOI21xp5_ASAP7_75t_L U570 ( .A1(rx[56]), .A2(\shift/n489 ), .B(\shift/n490 ), 
        .Y(n322) );
  AOI21xp5_ASAP7_75t_L U571 ( .A1(rx[50]), .A2(\shift/n477 ), .B(\shift/n478 ), 
        .Y(n323) );
  AOI21xp5_ASAP7_75t_L U572 ( .A1(rx[48]), .A2(\shift/n471 ), .B(\shift/n472 ), 
        .Y(n324) );
  AOI21xp5_ASAP7_75t_L U573 ( .A1(rx[63]), .A2(\shift/n504 ), .B(\shift/n505 ), 
        .Y(n325) );
  AOI21xp5_ASAP7_75t_L U574 ( .A1(rx[62]), .A2(\shift/n502 ), .B(\shift/n503 ), 
        .Y(n326) );
  AOI21xp5_ASAP7_75t_L U575 ( .A1(rx[61]), .A2(\shift/n500 ), .B(\shift/n501 ), 
        .Y(n327) );
  AOI21xp5_ASAP7_75t_L U576 ( .A1(rx[60]), .A2(\shift/n498 ), .B(\shift/n499 ), 
        .Y(n328) );
  AOI21xp5_ASAP7_75t_L U577 ( .A1(rx[59]), .A2(\shift/n496 ), .B(\shift/n497 ), 
        .Y(n329) );
  AOI21xp5_ASAP7_75t_L U578 ( .A1(rx[57]), .A2(\shift/n492 ), .B(\shift/n493 ), 
        .Y(n330) );
  AOI21xp5_ASAP7_75t_L U579 ( .A1(rx[55]), .A2(\shift/n487 ), .B(\shift/n488 ), 
        .Y(n331) );
  AOI21xp5_ASAP7_75t_L U580 ( .A1(rx[54]), .A2(\shift/n485 ), .B(\shift/n486 ), 
        .Y(n332) );
  AOI21xp5_ASAP7_75t_L U581 ( .A1(rx[53]), .A2(\shift/n483 ), .B(\shift/n484 ), 
        .Y(n333) );
  AOI21xp5_ASAP7_75t_L U582 ( .A1(rx[52]), .A2(\shift/n481 ), .B(\shift/n482 ), 
        .Y(n334) );
  AOI21xp5_ASAP7_75t_L U583 ( .A1(rx[51]), .A2(\shift/n479 ), .B(\shift/n480 ), 
        .Y(n335) );
  AOI21xp5_ASAP7_75t_L U584 ( .A1(rx[49]), .A2(\shift/n475 ), .B(\shift/n476 ), 
        .Y(n336) );
  AOI21xp5_ASAP7_75t_L U585 ( .A1(rx[47]), .A2(\shift/n468 ), .B(\shift/n469 ), 
        .Y(n337) );
  AOI21xp5_ASAP7_75t_L U586 ( .A1(rx[46]), .A2(\shift/n466 ), .B(\shift/n467 ), 
        .Y(n338) );
  AOI21xp5_ASAP7_75t_L U587 ( .A1(rx[42]), .A2(\shift/n458 ), .B(\shift/n459 ), 
        .Y(n339) );
  AOI21xp5_ASAP7_75t_L U588 ( .A1(rx[40]), .A2(\shift/n453 ), .B(\shift/n454 ), 
        .Y(n340) );
  AOI21xp5_ASAP7_75t_L U589 ( .A1(rx[34]), .A2(\shift/n440 ), .B(\shift/n441 ), 
        .Y(n341) );
  AOI21xp5_ASAP7_75t_L U590 ( .A1(rx[32]), .A2(\shift/n434 ), .B(\shift/n435 ), 
        .Y(n342) );
  AOI21xp5_ASAP7_75t_L U591 ( .A1(rx[31]), .A2(\shift/n431 ), .B(\shift/n432 ), 
        .Y(n343) );
  AOI21xp5_ASAP7_75t_L U592 ( .A1(rx[30]), .A2(\shift/n429 ), .B(\shift/n430 ), 
        .Y(n344) );
  AOI21xp5_ASAP7_75t_L U593 ( .A1(rx[29]), .A2(\shift/n427 ), .B(\shift/n428 ), 
        .Y(n345) );
  AOI21xp5_ASAP7_75t_L U594 ( .A1(rx[28]), .A2(\shift/n425 ), .B(\shift/n426 ), 
        .Y(n346) );
  AOI21xp5_ASAP7_75t_L U595 ( .A1(rx[27]), .A2(\shift/n423 ), .B(\shift/n424 ), 
        .Y(n347) );
  AOI21xp5_ASAP7_75t_L U596 ( .A1(rx[26]), .A2(\shift/n421 ), .B(\shift/n422 ), 
        .Y(n348) );
  AOI21xp5_ASAP7_75t_L U597 ( .A1(rx[25]), .A2(\shift/n419 ), .B(\shift/n420 ), 
        .Y(n349) );
  AOI21xp5_ASAP7_75t_L U598 ( .A1(rx[24]), .A2(\shift/n416 ), .B(\shift/n417 ), 
        .Y(n350) );
  AOI21xp5_ASAP7_75t_L U599 ( .A1(rx[23]), .A2(\shift/n414 ), .B(\shift/n415 ), 
        .Y(n351) );
  AOI21xp5_ASAP7_75t_L U600 ( .A1(rx[22]), .A2(\shift/n412 ), .B(\shift/n413 ), 
        .Y(n352) );
  AOI21xp5_ASAP7_75t_L U601 ( .A1(rx[21]), .A2(\shift/n410 ), .B(\shift/n411 ), 
        .Y(n353) );
  AOI21xp5_ASAP7_75t_L U602 ( .A1(rx[20]), .A2(\shift/n408 ), .B(\shift/n409 ), 
        .Y(n354) );
  AOI21xp5_ASAP7_75t_L U603 ( .A1(rx[19]), .A2(\shift/n406 ), .B(\shift/n407 ), 
        .Y(n355) );
  AOI21xp5_ASAP7_75t_L U604 ( .A1(rx[18]), .A2(\shift/n404 ), .B(\shift/n405 ), 
        .Y(n356) );
  AOI21xp5_ASAP7_75t_L U605 ( .A1(rx[17]), .A2(\shift/n402 ), .B(\shift/n403 ), 
        .Y(n357) );
  AOI21xp5_ASAP7_75t_L U606 ( .A1(rx[16]), .A2(\shift/n398 ), .B(\shift/n399 ), 
        .Y(n358) );
  AOI21xp5_ASAP7_75t_L U607 ( .A1(rx[45]), .A2(\shift/n464 ), .B(\shift/n465 ), 
        .Y(n359) );
  AOI21xp5_ASAP7_75t_L U608 ( .A1(rx[44]), .A2(\shift/n462 ), .B(\shift/n463 ), 
        .Y(n360) );
  AOI21xp5_ASAP7_75t_L U609 ( .A1(rx[43]), .A2(\shift/n460 ), .B(\shift/n461 ), 
        .Y(n361) );
  AOI21xp5_ASAP7_75t_L U610 ( .A1(rx[41]), .A2(\shift/n456 ), .B(\shift/n457 ), 
        .Y(n362) );
  AOI21xp5_ASAP7_75t_L U611 ( .A1(rx[39]), .A2(\shift/n450 ), .B(\shift/n451 ), 
        .Y(n363) );
  AOI21xp5_ASAP7_75t_L U612 ( .A1(rx[38]), .A2(\shift/n448 ), .B(\shift/n449 ), 
        .Y(n364) );
  AOI21xp5_ASAP7_75t_L U613 ( .A1(rx[37]), .A2(\shift/n446 ), .B(\shift/n447 ), 
        .Y(n365) );
  AOI21xp5_ASAP7_75t_L U614 ( .A1(rx[36]), .A2(\shift/n444 ), .B(\shift/n445 ), 
        .Y(n366) );
  AOI21xp5_ASAP7_75t_L U615 ( .A1(rx[35]), .A2(\shift/n442 ), .B(\shift/n443 ), 
        .Y(n367) );
  AOI21xp5_ASAP7_75t_L U616 ( .A1(rx[33]), .A2(\shift/n438 ), .B(\shift/n439 ), 
        .Y(n368) );
  INVx1_ASAP7_75t_L U617 ( .A(ctrl[9]), .Y(n670) );
  AOI21xp5_ASAP7_75t_L U618 ( .A1(rx[10]), .A2(\shift/n379 ), .B(\shift/n380 ), 
        .Y(n369) );
  AOI21xp5_ASAP7_75t_L U619 ( .A1(rx[2]), .A2(\shift/n354 ), .B(\shift/n355 ), 
        .Y(n370) );
  AOI21xp5_ASAP7_75t_L U620 ( .A1(rx[8]), .A2(\shift/n372 ), .B(\shift/n373 ), 
        .Y(n371) );
  AOI21xp5_ASAP7_75t_L U621 ( .A1(rx[7]), .A2(\shift/n369 ), .B(\shift/n370 ), 
        .Y(n372) );
  AOI21xp5_ASAP7_75t_L U622 ( .A1(rx[6]), .A2(\shift/n366 ), .B(\shift/n367 ), 
        .Y(n373) );
  AOI21xp5_ASAP7_75t_L U623 ( .A1(rx[3]), .A2(\shift/n357 ), .B(\shift/n358 ), 
        .Y(n374) );
  AOI21xp5_ASAP7_75t_L U624 ( .A1(rx[0]), .A2(\shift/n344 ), .B(\shift/n345 ), 
        .Y(n375) );
  AOI21xp5_ASAP7_75t_L U625 ( .A1(rx[15]), .A2(\shift/n394 ), .B(\shift/n395 ), 
        .Y(n376) );
  AOI21xp5_ASAP7_75t_L U626 ( .A1(rx[14]), .A2(\shift/n391 ), .B(\shift/n392 ), 
        .Y(n377) );
  AOI21xp5_ASAP7_75t_L U627 ( .A1(rx[13]), .A2(\shift/n388 ), .B(\shift/n389 ), 
        .Y(n378) );
  AOI21xp5_ASAP7_75t_L U628 ( .A1(rx[12]), .A2(\shift/n385 ), .B(\shift/n386 ), 
        .Y(n379) );
  AOI21xp5_ASAP7_75t_L U629 ( .A1(rx[11]), .A2(\shift/n382 ), .B(\shift/n383 ), 
        .Y(n380) );
  AOI21xp5_ASAP7_75t_L U630 ( .A1(rx[9]), .A2(\shift/n376 ), .B(\shift/n377 ), 
        .Y(n381) );
  AOI21xp5_ASAP7_75t_L U631 ( .A1(rx[5]), .A2(\shift/n363 ), .B(\shift/n364 ), 
        .Y(n382) );
  AOI21xp5_ASAP7_75t_L U632 ( .A1(rx[4]), .A2(\shift/n360 ), .B(\shift/n361 ), 
        .Y(n383) );
  AOI21xp5_ASAP7_75t_L U633 ( .A1(rx[1]), .A2(\shift/n351 ), .B(\shift/n352 ), 
        .Y(n384) );
  AOI21xp5_ASAP7_75t_L U634 ( .A1(rx[95]), .A2(\shift/n577 ), .B(\shift/n578 ), 
        .Y(n385) );
  AOI21xp5_ASAP7_75t_L U635 ( .A1(rx[94]), .A2(\shift/n575 ), .B(\shift/n576 ), 
        .Y(n386) );
  AOI21xp5_ASAP7_75t_L U636 ( .A1(rx[91]), .A2(\shift/n569 ), .B(\shift/n570 ), 
        .Y(n387) );
  AOI21xp5_ASAP7_75t_L U637 ( .A1(rx[90]), .A2(\shift/n567 ), .B(\shift/n568 ), 
        .Y(n388) );
  AOI21xp5_ASAP7_75t_L U638 ( .A1(rx[88]), .A2(\shift/n562 ), .B(\shift/n563 ), 
        .Y(n389) );
  AOI21xp5_ASAP7_75t_L U639 ( .A1(rx[87]), .A2(\shift/n560 ), .B(\shift/n561 ), 
        .Y(n390) );
  AOI21xp5_ASAP7_75t_L U640 ( .A1(rx[86]), .A2(\shift/n558 ), .B(\shift/n559 ), 
        .Y(n391) );
  AOI21xp5_ASAP7_75t_L U641 ( .A1(rx[83]), .A2(\shift/n552 ), .B(\shift/n553 ), 
        .Y(n392) );
  AOI21xp5_ASAP7_75t_L U642 ( .A1(rx[82]), .A2(\shift/n550 ), .B(\shift/n551 ), 
        .Y(n393) );
  AOI21xp5_ASAP7_75t_L U643 ( .A1(rx[80]), .A2(\shift/n544 ), .B(\shift/n545 ), 
        .Y(n394) );
  AOI21xp5_ASAP7_75t_L U644 ( .A1(rx[93]), .A2(\shift/n573 ), .B(\shift/n574 ), 
        .Y(n395) );
  AOI21xp5_ASAP7_75t_L U645 ( .A1(rx[92]), .A2(\shift/n571 ), .B(\shift/n572 ), 
        .Y(n396) );
  AOI21xp5_ASAP7_75t_L U646 ( .A1(rx[89]), .A2(\shift/n565 ), .B(\shift/n566 ), 
        .Y(n397) );
  AOI21xp5_ASAP7_75t_L U647 ( .A1(rx[85]), .A2(\shift/n556 ), .B(\shift/n557 ), 
        .Y(n398) );
  AOI21xp5_ASAP7_75t_L U648 ( .A1(rx[84]), .A2(\shift/n554 ), .B(\shift/n555 ), 
        .Y(n399) );
  AOI21xp5_ASAP7_75t_L U649 ( .A1(rx[81]), .A2(\shift/n548 ), .B(\shift/n549 ), 
        .Y(n400) );
  AOI21xp5_ASAP7_75t_L U650 ( .A1(rx[79]), .A2(\shift/n542 ), .B(\shift/n543 ), 
        .Y(n401) );
  AOI21xp5_ASAP7_75t_L U651 ( .A1(rx[78]), .A2(\shift/n540 ), .B(\shift/n541 ), 
        .Y(n402) );
  AOI21xp5_ASAP7_75t_L U652 ( .A1(rx[75]), .A2(\shift/n534 ), .B(\shift/n535 ), 
        .Y(n403) );
  AOI21xp5_ASAP7_75t_L U653 ( .A1(rx[74]), .A2(\shift/n532 ), .B(\shift/n533 ), 
        .Y(n404) );
  AOI21xp5_ASAP7_75t_L U654 ( .A1(rx[72]), .A2(\shift/n527 ), .B(\shift/n528 ), 
        .Y(n405) );
  AOI21xp5_ASAP7_75t_L U655 ( .A1(rx[71]), .A2(\shift/n525 ), .B(\shift/n526 ), 
        .Y(n406) );
  AOI21xp5_ASAP7_75t_L U656 ( .A1(rx[70]), .A2(\shift/n523 ), .B(\shift/n524 ), 
        .Y(n407) );
  AOI21xp5_ASAP7_75t_L U657 ( .A1(rx[67]), .A2(\shift/n517 ), .B(\shift/n518 ), 
        .Y(n408) );
  AOI21xp5_ASAP7_75t_L U658 ( .A1(rx[66]), .A2(\shift/n515 ), .B(\shift/n516 ), 
        .Y(n409) );
  AOI21xp5_ASAP7_75t_L U659 ( .A1(rx[64]), .A2(\shift/n508 ), .B(\shift/n509 ), 
        .Y(n410) );
  AOI21xp5_ASAP7_75t_L U660 ( .A1(rx[77]), .A2(\shift/n538 ), .B(\shift/n539 ), 
        .Y(n411) );
  AOI21xp5_ASAP7_75t_L U661 ( .A1(rx[76]), .A2(\shift/n536 ), .B(\shift/n537 ), 
        .Y(n412) );
  AOI21xp5_ASAP7_75t_L U662 ( .A1(rx[73]), .A2(\shift/n530 ), .B(\shift/n531 ), 
        .Y(n413) );
  AOI21xp5_ASAP7_75t_L U663 ( .A1(rx[69]), .A2(\shift/n521 ), .B(\shift/n522 ), 
        .Y(n414) );
  AOI21xp5_ASAP7_75t_L U664 ( .A1(rx[68]), .A2(\shift/n519 ), .B(\shift/n520 ), 
        .Y(n415) );
  AOI21xp5_ASAP7_75t_L U665 ( .A1(rx[65]), .A2(\shift/n513 ), .B(\shift/n514 ), 
        .Y(n416) );
  AOI21xp5_ASAP7_75t_L U666 ( .A1(rx[98]), .A2(\shift/n587 ), .B(\shift/n588 ), 
        .Y(n417) );
  AOI21xp5_ASAP7_75t_L U667 ( .A1(rx[103]), .A2(\shift/n597 ), .B(\shift/n598 ), .Y(n418) );
  AOI21xp5_ASAP7_75t_L U668 ( .A1(rx[101]), .A2(\shift/n593 ), .B(\shift/n594 ), .Y(n419) );
  AOI21xp5_ASAP7_75t_L U669 ( .A1(rx[100]), .A2(\shift/n591 ), .B(\shift/n592 ), .Y(n420) );
  AOI21xp5_ASAP7_75t_L U670 ( .A1(rx[99]), .A2(\shift/n589 ), .B(\shift/n590 ), 
        .Y(n421) );
  AOI21xp5_ASAP7_75t_L U671 ( .A1(rx[102]), .A2(\shift/n595 ), .B(\shift/n596 ), .Y(n422) );
  AOI21xp5_ASAP7_75t_L U672 ( .A1(rx[97]), .A2(\shift/n585 ), .B(\shift/n586 ), 
        .Y(n423) );
  AOI21xp5_ASAP7_75t_L U673 ( .A1(rx[106]), .A2(\shift/n604 ), .B(\shift/n605 ), .Y(n424) );
  AOI21xp5_ASAP7_75t_L U674 ( .A1(rx[108]), .A2(\shift/n608 ), .B(\shift/n609 ), .Y(n425) );
  AOI21xp5_ASAP7_75t_L U675 ( .A1(rx[105]), .A2(\shift/n602 ), .B(\shift/n603 ), .Y(n426) );
  AOI21xp5_ASAP7_75t_L U676 ( .A1(rx[109]), .A2(\shift/n610 ), .B(\shift/n611 ), .Y(n427) );
  AOI21xp5_ASAP7_75t_L U677 ( .A1(rx[107]), .A2(\shift/n606 ), .B(\shift/n607 ), .Y(n428) );
  AOI21xp5_ASAP7_75t_L U678 ( .A1(rx[96]), .A2(\shift/n580 ), .B(\shift/n581 ), 
        .Y(n429) );
  AOI21xp5_ASAP7_75t_L U679 ( .A1(rx[111]), .A2(\shift/n614 ), .B(\shift/n615 ), .Y(n430) );
  AOI21xp5_ASAP7_75t_L U680 ( .A1(rx[104]), .A2(\shift/n599 ), .B(\shift/n600 ), .Y(n431) );
  AOI21xp5_ASAP7_75t_L U681 ( .A1(rx[110]), .A2(\shift/n612 ), .B(\shift/n613 ), .Y(n432) );
  AOI21xp5_ASAP7_75t_L U682 ( .A1(rx[122]), .A2(\shift/n648 ), .B(\shift/n649 ), .Y(n433) );
  AOI21xp5_ASAP7_75t_L U683 ( .A1(rx[114]), .A2(\shift/n625 ), .B(\shift/n626 ), .Y(n434) );
  AOI21xp5_ASAP7_75t_L U684 ( .A1(rx[120]), .A2(\shift/n642 ), .B(\shift/n643 ), .Y(n435) );
  AOI21xp5_ASAP7_75t_L U685 ( .A1(rx[112]), .A2(\shift/n616 ), .B(\shift/n617 ), .Y(n436) );
  AOI21xp5_ASAP7_75t_L U686 ( .A1(rx[124]), .A2(\shift/n652 ), .B(\shift/n653 ), .Y(n437) );
  AOI21xp5_ASAP7_75t_L U687 ( .A1(rx[116]), .A2(\shift/n633 ), .B(\shift/n634 ), .Y(n438) );
  AOI21xp5_ASAP7_75t_L U688 ( .A1(rx[127]), .A2(\shift/n661 ), .B(\shift/n662 ), .Y(n439) );
  AOI21xp5_ASAP7_75t_L U689 ( .A1(rx[126]), .A2(\shift/n659 ), .B(\shift/n660 ), .Y(n440) );
  AOI21xp5_ASAP7_75t_L U690 ( .A1(rx[123]), .A2(\shift/n650 ), .B(\shift/n651 ), .Y(n441) );
  AOI21xp5_ASAP7_75t_L U691 ( .A1(rx[119]), .A2(\shift/n640 ), .B(\shift/n641 ), .Y(n442) );
  AOI21xp5_ASAP7_75t_L U692 ( .A1(rx[118]), .A2(\shift/n638 ), .B(\shift/n639 ), .Y(n443) );
  AOI21xp5_ASAP7_75t_L U693 ( .A1(rx[115]), .A2(\shift/n628 ), .B(\shift/n629 ), .Y(n444) );
  AOI21xp5_ASAP7_75t_L U694 ( .A1(rx[125]), .A2(\shift/n657 ), .B(\shift/n658 ), .Y(n445) );
  AOI21xp5_ASAP7_75t_L U695 ( .A1(rx[121]), .A2(\shift/n646 ), .B(\shift/n647 ), .Y(n446) );
  AOI21xp5_ASAP7_75t_L U696 ( .A1(rx[117]), .A2(\shift/n636 ), .B(\shift/n637 ), .Y(n447) );
  AOI21xp5_ASAP7_75t_L U697 ( .A1(rx[113]), .A2(\shift/n622 ), .B(\shift/n623 ), .Y(n448) );
  NOR3xp33_ASAP7_75t_L U698 ( .A(\shift/n664 ), .B(n625), .C(\shift/n672 ), 
        .Y(\shift/n671 ) );
  NOR2xp33_ASAP7_75t_L U699 ( .A(wb_adr_i[3]), .B(wb_adr_i[4]), .Y(n242) );
  INVx1_ASAP7_75t_L U700 ( .A(ctrl[11]), .Y(n667) );
  NOR4xp25_ASAP7_75t_L U701 ( .A(\shift/cnt [7]), .B(\shift/cnt [6]), .C(
        \shift/cnt [5]), .D(\shift/cnt [4]), .Y(\shift/n679 ) );
  NOR3xp33_ASAP7_75t_L U702 ( .A(wb_adr_i[2]), .B(wb_adr_i[4]), .C(n627), .Y(
        n160) );
  NOR3xp33_ASAP7_75t_L U703 ( .A(n241), .B(wb_adr_i[4]), .C(n231), .Y(
        \_0_net_[3] ) );
  NOR4xp25_ASAP7_75t_L U704 ( .A(\clgen/cnt [1]), .B(\clgen/cnt [15]), .C(
        \clgen/cnt [14]), .D(\clgen/cnt [13]), .Y(\clgen/n58 ) );
  NOR3xp33_ASAP7_75t_L U705 ( .A(\clgen/cnt [10]), .B(\clgen/cnt [12]), .C(
        \clgen/cnt [11]), .Y(\clgen/n57 ) );
  NOR4xp25_ASAP7_75t_L U706 ( .A(\clgen/cnt [9]), .B(\clgen/cnt [8]), .C(
        \clgen/cnt [7]), .D(\clgen/cnt [6]), .Y(\clgen/n60 ) );
  NOR4xp25_ASAP7_75t_L U707 ( .A(\clgen/cnt [5]), .B(\clgen/cnt [4]), .C(
        \clgen/cnt [3]), .D(\clgen/cnt [2]), .Y(\clgen/n59 ) );
  NOR3xp33_ASAP7_75t_L U708 ( .A(n243), .B(wb_adr_i[3]), .C(n233), .Y(N39) );
  NOR3xp33_ASAP7_75t_L U709 ( .A(n243), .B(wb_adr_i[2]), .C(n234), .Y(N55) );
  NOR4xp25_ASAP7_75t_L U710 ( .A(divider[5]), .B(divider[4]), .C(divider[3]), 
        .D(divider[2]), .Y(\clgen/n53 ) );
  NAND4xp25_ASAP7_75t_L U711 ( .A(\clgen/n51 ), .B(\clgen/n52 ), .C(
        \clgen/n53 ), .D(\clgen/n54 ), .Y(\clgen/n49 ) );
  NOR4xp25_ASAP7_75t_L U712 ( .A(divider[12]), .B(divider[11]), .C(divider[10]), .D(divider[0]), .Y(\clgen/n51 ) );
  NOR4xp25_ASAP7_75t_L U713 ( .A(divider[1]), .B(divider[15]), .C(divider[14]), 
        .D(divider[13]), .Y(\clgen/n52 ) );
  NOR4xp25_ASAP7_75t_L U714 ( .A(divider[9]), .B(divider[8]), .C(divider[7]), 
        .D(divider[6]), .Y(\clgen/n54 ) );
  TIELOx1_ASAP7_75t_L U715 ( .L(\shift/net186 ) );
  NOR2xp33_ASAP7_75t_L U716 ( .A(\shift/N23 ), .B(\shift/N24 ), .Y(n450) );
  NOR2xp33_ASAP7_75t_L U717 ( .A(n551), .B(\shift/N24 ), .Y(n449) );
  NOR2xp33_ASAP7_75t_L U718 ( .A(\shift/N25 ), .B(\shift/N26 ), .Y(n517) );
  OAI221xp5_ASAP7_75t_L U719 ( .A1(rx[32]), .A2(n531), .B1(rx[34]), .B2(n532), 
        .C(n517), .Y(n456) );
  AND2x2_ASAP7_75t_L U720 ( .A(\shift/N24 ), .B(\shift/N23 ), .Y(n451) );
  AND2x2_ASAP7_75t_L U721 ( .A(\shift/N24 ), .B(n551), .Y(n452) );
  OAI22xp33_ASAP7_75t_L U722 ( .A1(rx[38]), .A2(n533), .B1(rx[36]), .B2(n530), 
        .Y(n455) );
  OAI22xp33_ASAP7_75t_L U723 ( .A1(rx[35]), .A2(n535), .B1(rx[33]), .B2(n534), 
        .Y(n454) );
  OAI22xp33_ASAP7_75t_L U724 ( .A1(rx[39]), .A2(n538), .B1(rx[37]), .B2(n536), 
        .Y(n453) );
  NOR4xp25_ASAP7_75t_L U725 ( .A(n456), .B(n455), .C(n454), .D(n453), .Y(n472)
         );
  NOR2xp33_ASAP7_75t_L U726 ( .A(n552), .B(\shift/N26 ), .Y(n515) );
  OAI221xp5_ASAP7_75t_L U727 ( .A1(rx[40]), .A2(n531), .B1(rx[42]), .B2(n532), 
        .C(n515), .Y(n460) );
  OAI22xp33_ASAP7_75t_L U728 ( .A1(rx[46]), .A2(n533), .B1(rx[44]), .B2(n530), 
        .Y(n459) );
  OAI22xp33_ASAP7_75t_L U729 ( .A1(rx[43]), .A2(n535), .B1(rx[41]), .B2(n534), 
        .Y(n458) );
  OAI22xp33_ASAP7_75t_L U730 ( .A1(rx[47]), .A2(n538), .B1(rx[45]), .B2(n536), 
        .Y(n457) );
  NOR4xp25_ASAP7_75t_L U731 ( .A(n460), .B(n459), .C(n458), .D(n457), .Y(n471)
         );
  AND2x2_ASAP7_75t_L U732 ( .A(\shift/N26 ), .B(n552), .Y(n525) );
  OAI221xp5_ASAP7_75t_L U733 ( .A1(rx[48]), .A2(n531), .B1(rx[50]), .B2(n532), 
        .C(n525), .Y(n464) );
  OAI22xp33_ASAP7_75t_L U734 ( .A1(rx[54]), .A2(n533), .B1(rx[52]), .B2(n530), 
        .Y(n463) );
  OAI22xp33_ASAP7_75t_L U735 ( .A1(rx[51]), .A2(n535), .B1(rx[49]), .B2(n534), 
        .Y(n462) );
  OAI22xp33_ASAP7_75t_L U736 ( .A1(rx[55]), .A2(n538), .B1(rx[53]), .B2(n536), 
        .Y(n461) );
  NOR4xp25_ASAP7_75t_L U737 ( .A(n464), .B(n463), .C(n462), .D(n461), .Y(n470)
         );
  AND2x2_ASAP7_75t_L U738 ( .A(\shift/N26 ), .B(\shift/N25 ), .Y(n537) );
  OAI221xp5_ASAP7_75t_L U739 ( .A1(rx[56]), .A2(n531), .B1(rx[58]), .B2(n532), 
        .C(n537), .Y(n468) );
  OAI22xp33_ASAP7_75t_L U740 ( .A1(rx[62]), .A2(n533), .B1(rx[60]), .B2(n530), 
        .Y(n467) );
  OAI22xp33_ASAP7_75t_L U741 ( .A1(rx[59]), .A2(n535), .B1(rx[57]), .B2(n534), 
        .Y(n466) );
  OAI22xp33_ASAP7_75t_L U742 ( .A1(rx[63]), .A2(n538), .B1(rx[61]), .B2(n536), 
        .Y(n465) );
  NOR4xp25_ASAP7_75t_L U743 ( .A(n468), .B(n467), .C(n466), .D(n465), .Y(n469)
         );
  NOR4xp25_ASAP7_75t_L U744 ( .A(n472), .B(n471), .C(n470), .D(n469), .Y(n494)
         );
  OAI221xp5_ASAP7_75t_L U745 ( .A1(rx[0]), .A2(n531), .B1(rx[2]), .B2(n532), 
        .C(n517), .Y(n476) );
  OAI22xp33_ASAP7_75t_L U746 ( .A1(rx[6]), .A2(n533), .B1(rx[4]), .B2(n530), 
        .Y(n475) );
  OAI22xp33_ASAP7_75t_L U747 ( .A1(rx[3]), .A2(n535), .B1(rx[1]), .B2(n534), 
        .Y(n474) );
  OAI22xp33_ASAP7_75t_L U748 ( .A1(rx[7]), .A2(n538), .B1(rx[5]), .B2(n536), 
        .Y(n473) );
  NOR4xp25_ASAP7_75t_L U749 ( .A(n476), .B(n475), .C(n474), .D(n473), .Y(n492)
         );
  OAI221xp5_ASAP7_75t_L U750 ( .A1(rx[8]), .A2(n531), .B1(rx[10]), .B2(n532), 
        .C(n515), .Y(n480) );
  OAI22xp33_ASAP7_75t_L U751 ( .A1(rx[14]), .A2(n533), .B1(rx[12]), .B2(n530), 
        .Y(n479) );
  OAI22xp33_ASAP7_75t_L U752 ( .A1(rx[11]), .A2(n535), .B1(rx[9]), .B2(n534), 
        .Y(n478) );
  OAI22xp33_ASAP7_75t_L U753 ( .A1(rx[15]), .A2(n538), .B1(rx[13]), .B2(n536), 
        .Y(n477) );
  NOR4xp25_ASAP7_75t_L U754 ( .A(n480), .B(n479), .C(n478), .D(n477), .Y(n491)
         );
  OAI221xp5_ASAP7_75t_L U755 ( .A1(rx[16]), .A2(n531), .B1(rx[18]), .B2(n532), 
        .C(n525), .Y(n484) );
  OAI22xp33_ASAP7_75t_L U756 ( .A1(rx[22]), .A2(n533), .B1(rx[20]), .B2(n530), 
        .Y(n483) );
  OAI22xp33_ASAP7_75t_L U757 ( .A1(rx[19]), .A2(n535), .B1(rx[17]), .B2(n534), 
        .Y(n482) );
  OAI22xp33_ASAP7_75t_L U758 ( .A1(rx[23]), .A2(n538), .B1(rx[21]), .B2(n536), 
        .Y(n481) );
  NOR4xp25_ASAP7_75t_L U759 ( .A(n484), .B(n483), .C(n482), .D(n481), .Y(n490)
         );
  OAI221xp5_ASAP7_75t_L U760 ( .A1(rx[24]), .A2(n531), .B1(rx[26]), .B2(n532), 
        .C(n537), .Y(n488) );
  OAI22xp33_ASAP7_75t_L U761 ( .A1(rx[30]), .A2(n533), .B1(rx[28]), .B2(n530), 
        .Y(n487) );
  OAI22xp33_ASAP7_75t_L U762 ( .A1(rx[27]), .A2(n535), .B1(rx[25]), .B2(n534), 
        .Y(n486) );
  OAI22xp33_ASAP7_75t_L U763 ( .A1(rx[31]), .A2(n538), .B1(rx[29]), .B2(n536), 
        .Y(n485) );
  NOR4xp25_ASAP7_75t_L U764 ( .A(n488), .B(n487), .C(n486), .D(n485), .Y(n489)
         );
  NOR4xp25_ASAP7_75t_L U765 ( .A(n492), .B(n491), .C(n490), .D(n489), .Y(n493)
         );
  OAI22xp33_ASAP7_75t_L U766 ( .A1(n553), .A2(n494), .B1(\shift/N27 ), .B2(
        n493), .Y(n549) );
  OAI221xp5_ASAP7_75t_L U767 ( .A1(rx[64]), .A2(n531), .B1(rx[66]), .B2(n532), 
        .C(n517), .Y(n498) );
  OAI22xp33_ASAP7_75t_L U768 ( .A1(rx[70]), .A2(n533), .B1(rx[68]), .B2(n530), 
        .Y(n497) );
  OAI22xp33_ASAP7_75t_L U769 ( .A1(rx[67]), .A2(n535), .B1(rx[65]), .B2(n534), 
        .Y(n496) );
  OAI22xp33_ASAP7_75t_L U770 ( .A1(rx[71]), .A2(n538), .B1(rx[69]), .B2(n536), 
        .Y(n495) );
  NOR4xp25_ASAP7_75t_L U771 ( .A(n498), .B(n497), .C(n496), .D(n495), .Y(n514)
         );
  OAI221xp5_ASAP7_75t_L U772 ( .A1(rx[72]), .A2(n531), .B1(rx[74]), .B2(n532), 
        .C(n515), .Y(n502) );
  OAI22xp33_ASAP7_75t_L U773 ( .A1(rx[78]), .A2(n533), .B1(rx[76]), .B2(n530), 
        .Y(n501) );
  OAI22xp33_ASAP7_75t_L U774 ( .A1(rx[75]), .A2(n535), .B1(rx[73]), .B2(n534), 
        .Y(n500) );
  OAI22xp33_ASAP7_75t_L U775 ( .A1(rx[79]), .A2(n538), .B1(rx[77]), .B2(n536), 
        .Y(n499) );
  NOR4xp25_ASAP7_75t_L U776 ( .A(n502), .B(n501), .C(n500), .D(n499), .Y(n513)
         );
  OAI221xp5_ASAP7_75t_L U777 ( .A1(rx[80]), .A2(n531), .B1(rx[82]), .B2(n532), 
        .C(n525), .Y(n506) );
  OAI22xp33_ASAP7_75t_L U778 ( .A1(rx[86]), .A2(n533), .B1(rx[84]), .B2(n530), 
        .Y(n505) );
  OAI22xp33_ASAP7_75t_L U779 ( .A1(rx[83]), .A2(n535), .B1(rx[81]), .B2(n534), 
        .Y(n504) );
  OAI22xp33_ASAP7_75t_L U780 ( .A1(rx[87]), .A2(n538), .B1(rx[85]), .B2(n536), 
        .Y(n503) );
  NOR4xp25_ASAP7_75t_L U781 ( .A(n506), .B(n505), .C(n504), .D(n503), .Y(n512)
         );
  OAI221xp5_ASAP7_75t_L U782 ( .A1(rx[88]), .A2(n531), .B1(rx[90]), .B2(n532), 
        .C(n537), .Y(n510) );
  OAI22xp33_ASAP7_75t_L U783 ( .A1(rx[94]), .A2(n533), .B1(rx[92]), .B2(n530), 
        .Y(n509) );
  OAI22xp33_ASAP7_75t_L U784 ( .A1(rx[91]), .A2(n535), .B1(rx[89]), .B2(n534), 
        .Y(n508) );
  OAI22xp33_ASAP7_75t_L U785 ( .A1(rx[95]), .A2(n538), .B1(rx[93]), .B2(n536), 
        .Y(n507) );
  NOR4xp25_ASAP7_75t_L U786 ( .A(n510), .B(n509), .C(n508), .D(n507), .Y(n511)
         );
  NOR4xp25_ASAP7_75t_L U787 ( .A(n514), .B(n513), .C(n512), .D(n511), .Y(n547)
         );
  OA21x2_ASAP7_75t_L U788 ( .A1(rx[111]), .A2(n538), .B(n515), .Y(n516) );
  OAI221xp5_ASAP7_75t_L U789 ( .A1(rx[107]), .A2(n535), .B1(rx[109]), .B2(n536), .C(n516), .Y(n524) );
  OAI222xp33_ASAP7_75t_L U790 ( .A1(rx[106]), .A2(n532), .B1(rx[104]), .B2(
        n531), .C1(rx[108]), .C2(n530), .Y(n523) );
  OAI22xp33_ASAP7_75t_L U791 ( .A1(rx[105]), .A2(n534), .B1(rx[110]), .B2(n533), .Y(n522) );
  OA21x2_ASAP7_75t_L U792 ( .A1(rx[103]), .A2(n538), .B(n517), .Y(n518) );
  OAI221xp5_ASAP7_75t_L U793 ( .A1(rx[99]), .A2(n535), .B1(rx[101]), .B2(n536), 
        .C(n518), .Y(n521) );
  OAI222xp33_ASAP7_75t_L U794 ( .A1(rx[98]), .A2(n532), .B1(rx[96]), .B2(n531), 
        .C1(rx[100]), .C2(n530), .Y(n520) );
  OAI22xp33_ASAP7_75t_L U795 ( .A1(rx[97]), .A2(n534), .B1(rx[102]), .B2(n533), 
        .Y(n519) );
  OAI33xp33_ASAP7_75t_L U796 ( .A1(n524), .A2(n523), .A3(n522), .B1(n521), 
        .B2(n520), .B3(n519), .Y(n545) );
  OAI222xp33_ASAP7_75t_L U797 ( .A1(rx[114]), .A2(n532), .B1(rx[112]), .B2(
        n531), .C1(rx[116]), .C2(n530), .Y(n529) );
  OAI22xp33_ASAP7_75t_L U798 ( .A1(rx[113]), .A2(n534), .B1(rx[118]), .B2(n533), .Y(n528) );
  OAI22xp33_ASAP7_75t_L U799 ( .A1(rx[117]), .A2(n536), .B1(rx[115]), .B2(n535), .Y(n527) );
  OAI21xp33_ASAP7_75t_L U800 ( .A1(rx[119]), .A2(n538), .B(n525), .Y(n526) );
  NOR4xp25_ASAP7_75t_L U801 ( .A(n529), .B(n528), .C(n527), .D(n526), .Y(n544)
         );
  OAI222xp33_ASAP7_75t_L U802 ( .A1(rx[122]), .A2(n532), .B1(rx[120]), .B2(
        n531), .C1(rx[124]), .C2(n530), .Y(n542) );
  OAI22xp33_ASAP7_75t_L U803 ( .A1(rx[121]), .A2(n534), .B1(rx[126]), .B2(n533), .Y(n541) );
  OAI22xp33_ASAP7_75t_L U804 ( .A1(rx[125]), .A2(n536), .B1(rx[123]), .B2(n535), .Y(n540) );
  OAI21xp33_ASAP7_75t_L U805 ( .A1(rx[127]), .A2(n538), .B(n537), .Y(n539) );
  NOR4xp25_ASAP7_75t_L U806 ( .A(n542), .B(n541), .C(n540), .D(n539), .Y(n543)
         );
  OAI31xp33_ASAP7_75t_L U807 ( .A1(n545), .A2(n544), .A3(n543), .B(\shift/N27 ), .Y(n546) );
  O2A1O1Ixp33_ASAP7_75t_L U808 ( .A1(\shift/N27 ), .A2(n547), .B(n546), .C(
        n262), .Y(n548) );
  AO21x1_ASAP7_75t_L U809 ( .A1(n549), .A2(n262), .B(n548), .Y(\shift/N112 )
         );
  INVx1_ASAP7_75t_L U810 ( .A(\shift/N22 ), .Y(n550) );
  INVx1_ASAP7_75t_L U811 ( .A(\shift/N23 ), .Y(n551) );
  INVx1_ASAP7_75t_L U812 ( .A(\shift/N25 ), .Y(n552) );
  INVx1_ASAP7_75t_L U813 ( .A(\shift/N27 ), .Y(n553) );
  NOR2xp33_ASAP7_75t_L U814 ( .A(\shift/cnt [1]), .B(\shift/cnt [0]), .Y(n597)
         );
  AO21x1_ASAP7_75t_L U815 ( .A1(\shift/cnt [0]), .A2(\shift/cnt [1]), .B(n597), 
        .Y(\shift/N89 ) );
  NOR2xp33_ASAP7_75t_L U816 ( .A(n612), .B(\shift/cnt [2]), .Y(n598) );
  AO21x1_ASAP7_75t_L U817 ( .A1(n612), .A2(\shift/cnt [2]), .B(n598), .Y(
        \shift/N90 ) );
  NOR2xp33_ASAP7_75t_L U818 ( .A(n603), .B(\shift/cnt [3]), .Y(n599) );
  AO21x1_ASAP7_75t_L U819 ( .A1(n603), .A2(\shift/cnt [3]), .B(n599), .Y(
        \shift/N91 ) );
  NOR2xp33_ASAP7_75t_L U820 ( .A(n604), .B(\shift/cnt [4]), .Y(n600) );
  AO21x1_ASAP7_75t_L U821 ( .A1(n604), .A2(\shift/cnt [4]), .B(n600), .Y(
        \shift/N92 ) );
  NOR2xp33_ASAP7_75t_L U822 ( .A(n605), .B(\shift/cnt [5]), .Y(n601) );
  AO21x1_ASAP7_75t_L U823 ( .A1(n605), .A2(\shift/cnt [5]), .B(n601), .Y(
        \shift/N93 ) );
  XNOR2xp5_ASAP7_75t_L U824 ( .A(\shift/cnt [6]), .B(n606), .Y(\shift/N94 ) );
  NOR2xp33_ASAP7_75t_L U825 ( .A(\shift/cnt [6]), .B(n606), .Y(n602) );
  XOR2xp5_ASAP7_75t_L U826 ( .A(\shift/cnt [7]), .B(n602), .Y(\shift/N95 ) );
  INVx1_ASAP7_75t_L U827 ( .A(n598), .Y(n603) );
  INVx1_ASAP7_75t_L U828 ( .A(n599), .Y(n604) );
  INVx1_ASAP7_75t_L U829 ( .A(n600), .Y(n605) );
  INVx1_ASAP7_75t_L U830 ( .A(n601), .Y(n606) );
  NOR2xp33_ASAP7_75t_L U831 ( .A(\shift/cnt [1]), .B(\shift/cnt [0]), .Y(n607)
         );
  AO21x1_ASAP7_75t_L U832 ( .A1(\shift/cnt [0]), .A2(\shift/cnt [1]), .B(n607), 
        .Y(\shift/N39 ) );
  NOR2xp33_ASAP7_75t_L U833 ( .A(n612), .B(\shift/cnt [2]), .Y(n608) );
  AO21x1_ASAP7_75t_L U834 ( .A1(n612), .A2(\shift/cnt [2]), .B(n608), .Y(
        \shift/N40 ) );
  NOR2xp33_ASAP7_75t_L U835 ( .A(n603), .B(\shift/cnt [3]), .Y(n609) );
  AO21x1_ASAP7_75t_L U836 ( .A1(n603), .A2(\shift/cnt [3]), .B(n609), .Y(
        \shift/N41 ) );
  NAND2xp33_ASAP7_75t_L U837 ( .A(n609), .B(n613), .Y(n610) );
  OAI21xp33_ASAP7_75t_L U838 ( .A1(n609), .A2(n613), .B(n610), .Y(\shift/N42 )
         );
  XNOR2xp5_ASAP7_75t_L U839 ( .A(\shift/cnt [5]), .B(n610), .Y(\shift/N43 ) );
  NOR2xp33_ASAP7_75t_L U840 ( .A(\shift/cnt [5]), .B(n610), .Y(n611) );
  XOR2xp5_ASAP7_75t_L U841 ( .A(\shift/cnt [6]), .B(n611), .Y(\shift/N44 ) );
  INVx1_ASAP7_75t_L U842 ( .A(n607), .Y(n612) );
  INVx1_ASAP7_75t_L U843 ( .A(\shift/cnt [4]), .Y(n613) );
  INVx1_ASAP7_75t_L U844 ( .A(\shift/n507 ), .Y(n614) );
  INVx1_ASAP7_75t_L U845 ( .A(\shift/n470 ), .Y(n615) );
  INVx1_ASAP7_75t_L U846 ( .A(\shift/n433 ), .Y(n616) );
  INVx1_ASAP7_75t_L U847 ( .A(\shift/n632 ), .Y(n617) );
  INVx1_ASAP7_75t_L U848 ( .A(\shift/n656 ), .Y(n618) );
  INVx1_ASAP7_75t_L U849 ( .A(n234), .Y(n621) );
  INVx1_ASAP7_75t_L U850 ( .A(n235), .Y(n622) );
  INVx1_ASAP7_75t_L U851 ( .A(\shift/n452 ), .Y(n623) );
  INVx1_ASAP7_75t_L U852 ( .A(n232), .Y(n624) );
  INVx1_ASAP7_75t_L U853 ( .A(\shift/n663 ), .Y(n625) );
  INVx1_ASAP7_75t_L U854 ( .A(wb_adr_i[3]), .Y(n627) );
  INVx1_ASAP7_75t_L U855 ( .A(n231), .Y(n628) );
  INVx1_ASAP7_75t_L U856 ( .A(wb_adr_i[2]), .Y(n629) );
  INVx1_ASAP7_75t_L U857 ( .A(wb_dat_i[31]), .Y(n630) );
  INVx1_ASAP7_75t_L U858 ( .A(wb_dat_i[30]), .Y(n631) );
  INVx1_ASAP7_75t_L U859 ( .A(wb_dat_i[29]), .Y(n632) );
  INVx1_ASAP7_75t_L U860 ( .A(wb_dat_i[28]), .Y(n633) );
  INVx1_ASAP7_75t_L U861 ( .A(wb_dat_i[27]), .Y(n634) );
  INVx1_ASAP7_75t_L U862 ( .A(wb_dat_i[26]), .Y(n635) );
  INVx1_ASAP7_75t_L U863 ( .A(wb_dat_i[25]), .Y(n636) );
  INVx1_ASAP7_75t_L U864 ( .A(wb_dat_i[24]), .Y(n637) );
  INVx1_ASAP7_75t_L U865 ( .A(wb_dat_i[23]), .Y(n638) );
  INVx1_ASAP7_75t_L U866 ( .A(wb_dat_i[22]), .Y(n639) );
  INVx1_ASAP7_75t_L U867 ( .A(wb_dat_i[21]), .Y(n640) );
  INVx1_ASAP7_75t_L U868 ( .A(wb_dat_i[20]), .Y(n641) );
  INVx1_ASAP7_75t_L U869 ( .A(wb_dat_i[19]), .Y(n642) );
  INVx1_ASAP7_75t_L U870 ( .A(wb_dat_i[18]), .Y(n643) );
  INVx1_ASAP7_75t_L U871 ( .A(wb_dat_i[17]), .Y(n644) );
  INVx1_ASAP7_75t_L U872 ( .A(wb_dat_i[16]), .Y(n645) );
  INVx1_ASAP7_75t_L U873 ( .A(wb_dat_i[15]), .Y(n646) );
  INVx1_ASAP7_75t_L U874 ( .A(wb_dat_i[14]), .Y(n647) );
  INVx1_ASAP7_75t_L U875 ( .A(wb_dat_i[13]), .Y(n648) );
  INVx1_ASAP7_75t_L U876 ( .A(wb_dat_i[12]), .Y(n649) );
  INVx1_ASAP7_75t_L U877 ( .A(wb_dat_i[11]), .Y(n650) );
  INVx1_ASAP7_75t_L U878 ( .A(wb_dat_i[10]), .Y(n651) );
  INVx1_ASAP7_75t_L U879 ( .A(wb_dat_i[9]), .Y(n652) );
  INVx1_ASAP7_75t_L U880 ( .A(wb_dat_i[8]), .Y(n653) );
  INVx1_ASAP7_75t_L U881 ( .A(wb_dat_i[7]), .Y(n654) );
  INVx1_ASAP7_75t_L U882 ( .A(wb_dat_i[6]), .Y(n655) );
  INVx1_ASAP7_75t_L U883 ( .A(wb_dat_i[5]), .Y(n656) );
  INVx1_ASAP7_75t_L U884 ( .A(wb_dat_i[4]), .Y(n657) );
  INVx1_ASAP7_75t_L U885 ( .A(wb_dat_i[3]), .Y(n658) );
  INVx1_ASAP7_75t_L U886 ( .A(wb_dat_i[2]), .Y(n659) );
  INVx1_ASAP7_75t_L U887 ( .A(wb_dat_i[1]), .Y(n660) );
  INVx1_ASAP7_75t_L U888 ( .A(wb_dat_i[0]), .Y(n661) );
  INVx1_ASAP7_75t_L U889 ( .A(wb_sel_i[1]), .Y(n662) );
  INVx1_ASAP7_75t_L U890 ( .A(n241), .Y(n663) );
  INVx1_ASAP7_75t_L U891 ( .A(wb_ack_o), .Y(n664) );
  INVx1_ASAP7_75t_L U892 ( .A(\clgen/n49 ), .Y(n665) );
  INVx1_ASAP7_75t_L U893 ( .A(\clgen/N41 ), .Y(n666) );
  INVx1_ASAP7_75t_L U894 ( .A(\shift/n677 ), .Y(n668) );
  INVx1_ASAP7_75t_L U895 ( .A(ctrl[10]), .Y(n669) );
  INVx1_ASAP7_75t_L U896 ( .A(\clgen/n61 ), .Y(n671) );
  INVx1_ASAP7_75t_L U897 ( .A(sclk_pad_o), .Y(n672) );
  INVx1_ASAP7_75t_L U898 ( .A(\clgen/cnt [0]), .Y(n674) );
  INVx1_ASAP7_75t_L U899 ( .A(\shift/n670 ), .Y(n675) );
  INVx1_ASAP7_75t_L U900 ( .A(\shift/N44 ), .Y(n676) );
  INVx1_ASAP7_75t_L U901 ( .A(\shift/cnt [6]), .Y(n677) );
  INVx1_ASAP7_75t_L U902 ( .A(\shift/N43 ), .Y(n678) );
  INVx1_ASAP7_75t_L U903 ( .A(\shift/cnt [5]), .Y(n679) );
  INVx1_ASAP7_75t_L U904 ( .A(\shift/N42 ), .Y(n680) );
  INVx1_ASAP7_75t_L U905 ( .A(\shift/N40 ), .Y(n681) );
  INVx1_ASAP7_75t_L U906 ( .A(\shift/N41 ), .Y(n682) );
  INVx1_ASAP7_75t_L U907 ( .A(\shift/cnt [2]), .Y(n683) );
  INVx1_ASAP7_75t_L U908 ( .A(\shift/N39 ), .Y(n684) );
  INVx1_ASAP7_75t_L U909 ( .A(\shift/cnt [1]), .Y(n685) );
  INVx1_ASAP7_75t_L U910 ( .A(\shift/cnt [0]), .Y(n686) );
  INVx1_ASAP7_75t_L U911 ( .A(\shift/cnt [3]), .Y(n687) );
  INVx1_ASAP7_75t_L \shift/sub_82/U20  ( .A(\shift/cnt [3]), .Y(
        \shift/sub_82/n20 ) );
  INVx1_ASAP7_75t_L \shift/sub_82/U19  ( .A(\shift/cnt [0]), .Y(
        \shift/sub_82/n19 ) );
  INVx1_ASAP7_75t_L \shift/sub_82/U18  ( .A(\shift/cnt [1]), .Y(
        \shift/sub_82/n18 ) );
  INVx1_ASAP7_75t_L \shift/sub_82/U17  ( .A(\shift/cnt [2]), .Y(
        \shift/sub_82/n17 ) );
  INVx1_ASAP7_75t_L \shift/sub_82/U16  ( .A(\shift/cnt [4]), .Y(
        \shift/sub_82/n16 ) );
  INVx1_ASAP7_75t_L \shift/sub_82/U15  ( .A(\shift/cnt [5]), .Y(
        \shift/sub_82/n15 ) );
  INVx1_ASAP7_75t_L \shift/sub_82/U14  ( .A(\shift/cnt [6]), .Y(
        \shift/sub_82/n14 ) );
  INVx1_ASAP7_75t_L \shift/sub_82/U13  ( .A(\shift/sub_82/n31 ), .Y(
        \shift/N32 ) );
  INVx1_ASAP7_75t_L \shift/sub_82/U12  ( .A(\shift/sub_82/n30 ), .Y(
        \shift/sub_82/n12 ) );
  INVx1_ASAP7_75t_L \shift/sub_82/U11  ( .A(\shift/sub_82/n29 ), .Y(
        \shift/N33 ) );
  INVx1_ASAP7_75t_L \shift/sub_82/U10  ( .A(\shift/sub_82/n28 ), .Y(
        \shift/sub_82/n10 ) );
  INVx1_ASAP7_75t_L \shift/sub_82/U9  ( .A(\shift/sub_82/n27 ), .Y(\shift/N34 ) );
  INVx1_ASAP7_75t_L \shift/sub_82/U8  ( .A(\shift/sub_82/n26 ), .Y(
        \shift/sub_82/n8 ) );
  INVx1_ASAP7_75t_L \shift/sub_82/U7  ( .A(\shift/sub_82/n25 ), .Y(\shift/N35 ) );
  INVx1_ASAP7_75t_L \shift/sub_82/U6  ( .A(\shift/sub_82/n24 ), .Y(
        \shift/sub_82/n6 ) );
  INVx1_ASAP7_75t_L \shift/sub_82/U5  ( .A(\shift/sub_82/n23 ), .Y(\shift/N36 ) );
  INVx1_ASAP7_75t_L \shift/sub_82/U4  ( .A(\shift/sub_82/n22 ), .Y(
        \shift/sub_82/n4 ) );
  INVx1_ASAP7_75t_L \shift/sub_82/U3  ( .A(\shift/sub_82/n21 ), .Y(\shift/N37 ) );
  OR2x2_ASAP7_75t_L \shift/sub_82/U2  ( .A(\shift/sub_82/n19 ), .B(ctrl[0]), 
        .Y(\shift/sub_82/n2 ) );
  XNOR2xp5_ASAP7_75t_L \shift/sub_82/U1  ( .A(\shift/sub_82/n19 ), .B(ctrl[0]), 
        .Y(\shift/N31 ) );
  FAx1_ASAP7_75t_L \shift/sub_82/U2_1  ( .A(ctrl[1]), .B(\shift/sub_82/n18 ), 
        .CI(\shift/sub_82/n2 ), .CON(\shift/sub_82/n30 ), .SN(
        \shift/sub_82/n31 ) );
  FAx1_ASAP7_75t_L \shift/sub_82/U2_2  ( .A(ctrl[2]), .B(\shift/sub_82/n17 ), 
        .CI(\shift/sub_82/n12 ), .CON(\shift/sub_82/n28 ), .SN(
        \shift/sub_82/n29 ) );
  FAx1_ASAP7_75t_L \shift/sub_82/U2_3  ( .A(ctrl[3]), .B(\shift/sub_82/n20 ), 
        .CI(\shift/sub_82/n10 ), .CON(\shift/sub_82/n26 ), .SN(
        \shift/sub_82/n27 ) );
  FAx1_ASAP7_75t_L \shift/sub_82/U2_4  ( .A(ctrl[4]), .B(\shift/sub_82/n16 ), 
        .CI(\shift/sub_82/n8 ), .CON(\shift/sub_82/n24 ), .SN(
        \shift/sub_82/n25 ) );
  FAx1_ASAP7_75t_L \shift/sub_82/U2_5  ( .A(ctrl[5]), .B(\shift/sub_82/n15 ), 
        .CI(\shift/sub_82/n6 ), .CON(\shift/sub_82/n22 ), .SN(
        \shift/sub_82/n23 ) );
  FAx1_ASAP7_75t_L \shift/sub_82/U2_6  ( .A(ctrl[6]), .B(\shift/sub_82/n14 ), 
        .CI(\shift/sub_82/n4 ), .SN(\shift/sub_82/n21 ) );
  XNOR2xp5_ASAP7_75t_L \shift/add_83/U11  ( .A(\shift/add_83/n11 ), .B(
        \shift/cnt [6]), .Y(\shift/N53 ) );
  INVx1_ASAP7_75t_L \shift/add_83/U10  ( .A(\shift/cnt [0]), .Y(\shift/N47 )
         );
  INVx1_ASAP7_75t_L \shift/add_83/U9  ( .A(\shift/add_83/n20 ), .Y(\shift/N48 ) );
  INVx1_ASAP7_75t_L \shift/add_83/U8  ( .A(\shift/add_83/n19 ), .Y(
        \shift/add_83/n8 ) );
  INVx1_ASAP7_75t_L \shift/add_83/U7  ( .A(\shift/add_83/n18 ), .Y(\shift/N49 ) );
  INVx1_ASAP7_75t_L \shift/add_83/U6  ( .A(\shift/add_83/n17 ), .Y(
        \shift/add_83/n6 ) );
  INVx1_ASAP7_75t_L \shift/add_83/U5  ( .A(\shift/add_83/n16 ), .Y(\shift/N50 ) );
  INVx1_ASAP7_75t_L \shift/add_83/U4  ( .A(\shift/add_83/n15 ), .Y(
        \shift/add_83/n4 ) );
  INVx1_ASAP7_75t_L \shift/add_83/U3  ( .A(\shift/add_83/n14 ), .Y(\shift/N51 ) );
  INVx1_ASAP7_75t_L \shift/add_83/U2  ( .A(\shift/add_83/n13 ), .Y(
        \shift/add_83/n2 ) );
  INVx1_ASAP7_75t_L \shift/add_83/U1  ( .A(\shift/add_83/n12 ), .Y(\shift/N52 ) );
  HAxp5_ASAP7_75t_L \shift/add_83/U1_1_1  ( .A(\shift/cnt [1]), .B(
        \shift/cnt [0]), .CON(\shift/add_83/n19 ), .SN(\shift/add_83/n20 ) );
  HAxp5_ASAP7_75t_L \shift/add_83/U1_1_2  ( .A(\shift/cnt [2]), .B(
        \shift/add_83/n8 ), .CON(\shift/add_83/n17 ), .SN(\shift/add_83/n18 )
         );
  HAxp5_ASAP7_75t_L \shift/add_83/U1_1_3  ( .A(\shift/cnt [3]), .B(
        \shift/add_83/n6 ), .CON(\shift/add_83/n15 ), .SN(\shift/add_83/n16 )
         );
  HAxp5_ASAP7_75t_L \shift/add_83/U1_1_4  ( .A(\shift/cnt [4]), .B(
        \shift/add_83/n4 ), .CON(\shift/add_83/n13 ), .SN(\shift/add_83/n14 )
         );
  HAxp5_ASAP7_75t_L \shift/add_83/U1_1_5  ( .A(\shift/cnt [5]), .B(
        \shift/add_83/n2 ), .CON(\shift/add_83/n11 ), .SN(\shift/add_83/n12 )
         );
  INVx1_ASAP7_75t_L \shift/sub_83/U20  ( .A(\shift/N60 ), .Y(
        \shift/sub_83/n20 ) );
  INVx1_ASAP7_75t_L \shift/sub_83/U19  ( .A(\shift/N59 ), .Y(
        \shift/sub_83/n19 ) );
  INVx1_ASAP7_75t_L \shift/sub_83/U18  ( .A(\shift/N58 ), .Y(
        \shift/sub_83/n18 ) );
  INVx1_ASAP7_75t_L \shift/sub_83/U17  ( .A(\shift/N57 ), .Y(
        \shift/sub_83/n17 ) );
  INVx1_ASAP7_75t_L \shift/sub_83/U16  ( .A(\shift/N56 ), .Y(
        \shift/sub_83/n16 ) );
  INVx1_ASAP7_75t_L \shift/sub_83/U15  ( .A(\shift/N55 ), .Y(
        \shift/sub_83/n15 ) );
  INVx1_ASAP7_75t_L \shift/sub_83/U14  ( .A(\shift/N54 ), .Y(
        \shift/sub_83/n14 ) );
  INVx1_ASAP7_75t_L \shift/sub_83/U13  ( .A(\shift/sub_83/n31 ), .Y(
        \shift/N62 ) );
  INVx1_ASAP7_75t_L \shift/sub_83/U12  ( .A(\shift/sub_83/n30 ), .Y(
        \shift/sub_83/n12 ) );
  INVx1_ASAP7_75t_L \shift/sub_83/U11  ( .A(\shift/sub_83/n29 ), .Y(
        \shift/N63 ) );
  INVx1_ASAP7_75t_L \shift/sub_83/U10  ( .A(\shift/sub_83/n28 ), .Y(
        \shift/sub_83/n10 ) );
  INVx1_ASAP7_75t_L \shift/sub_83/U9  ( .A(\shift/sub_83/n27 ), .Y(\shift/N64 ) );
  INVx1_ASAP7_75t_L \shift/sub_83/U8  ( .A(\shift/sub_83/n26 ), .Y(
        \shift/sub_83/n8 ) );
  INVx1_ASAP7_75t_L \shift/sub_83/U7  ( .A(\shift/sub_83/n25 ), .Y(\shift/N65 ) );
  INVx1_ASAP7_75t_L \shift/sub_83/U6  ( .A(\shift/sub_83/n24 ), .Y(
        \shift/sub_83/n6 ) );
  INVx1_ASAP7_75t_L \shift/sub_83/U5  ( .A(\shift/sub_83/n23 ), .Y(\shift/N66 ) );
  INVx1_ASAP7_75t_L \shift/sub_83/U4  ( .A(\shift/sub_83/n22 ), .Y(
        \shift/sub_83/n4 ) );
  INVx1_ASAP7_75t_L \shift/sub_83/U3  ( .A(\shift/sub_83/n21 ), .Y(\shift/N67 ) );
  OR2x2_ASAP7_75t_L \shift/sub_83/U2  ( .A(\shift/sub_83/n14 ), .B(ctrl[0]), 
        .Y(\shift/sub_83/n2 ) );
  XNOR2xp5_ASAP7_75t_L \shift/sub_83/U1  ( .A(\shift/sub_83/n14 ), .B(ctrl[0]), 
        .Y(\shift/N61 ) );
  FAx1_ASAP7_75t_L \shift/sub_83/U2_1  ( .A(ctrl[1]), .B(\shift/sub_83/n15 ), 
        .CI(\shift/sub_83/n2 ), .CON(\shift/sub_83/n30 ), .SN(
        \shift/sub_83/n31 ) );
  FAx1_ASAP7_75t_L \shift/sub_83/U2_2  ( .A(ctrl[2]), .B(\shift/sub_83/n16 ), 
        .CI(\shift/sub_83/n12 ), .CON(\shift/sub_83/n28 ), .SN(
        \shift/sub_83/n29 ) );
  FAx1_ASAP7_75t_L \shift/sub_83/U2_3  ( .A(ctrl[3]), .B(\shift/sub_83/n17 ), 
        .CI(\shift/sub_83/n10 ), .CON(\shift/sub_83/n26 ), .SN(
        \shift/sub_83/n27 ) );
  FAx1_ASAP7_75t_L \shift/sub_83/U2_4  ( .A(ctrl[4]), .B(\shift/sub_83/n18 ), 
        .CI(\shift/sub_83/n8 ), .CON(\shift/sub_83/n24 ), .SN(
        \shift/sub_83/n25 ) );
  FAx1_ASAP7_75t_L \shift/sub_83/U2_5  ( .A(ctrl[5]), .B(\shift/sub_83/n19 ), 
        .CI(\shift/sub_83/n6 ), .CON(\shift/sub_83/n22 ), .SN(
        \shift/sub_83/n23 ) );
  FAx1_ASAP7_75t_L \shift/sub_83/U2_6  ( .A(ctrl[6]), .B(\shift/sub_83/n20 ), 
        .CI(\shift/sub_83/n4 ), .SN(\shift/sub_83/n21 ) );
  NOR2xp33_ASAP7_75t_L \clgen/sub_80/U42  ( .A(\clgen/cnt [1]), .B(
        \clgen/cnt [0]), .Y(\clgen/sub_80/n22 ) );
  NOR2xp33_ASAP7_75t_L \clgen/sub_80/U41  ( .A(\clgen/sub_80/n12 ), .B(
        \clgen/cnt [2]), .Y(\clgen/sub_80/n21 ) );
  NOR2xp33_ASAP7_75t_L \clgen/sub_80/U40  ( .A(\clgen/sub_80/n11 ), .B(
        \clgen/cnt [3]), .Y(\clgen/sub_80/n20 ) );
  NOR2xp33_ASAP7_75t_L \clgen/sub_80/U39  ( .A(\clgen/sub_80/n10 ), .B(
        \clgen/cnt [4]), .Y(\clgen/sub_80/n19 ) );
  NOR2xp33_ASAP7_75t_L \clgen/sub_80/U38  ( .A(\clgen/sub_80/n9 ), .B(
        \clgen/cnt [5]), .Y(\clgen/sub_80/n18 ) );
  NOR2xp33_ASAP7_75t_L \clgen/sub_80/U37  ( .A(\clgen/sub_80/n8 ), .B(
        \clgen/cnt [6]), .Y(\clgen/sub_80/n17 ) );
  NOR2xp33_ASAP7_75t_L \clgen/sub_80/U36  ( .A(\clgen/sub_80/n7 ), .B(
        \clgen/cnt [7]), .Y(\clgen/sub_80/n16 ) );
  NOR2xp33_ASAP7_75t_L \clgen/sub_80/U35  ( .A(\clgen/sub_80/n6 ), .B(
        \clgen/cnt [8]), .Y(\clgen/sub_80/n15 ) );
  NOR2xp33_ASAP7_75t_L \clgen/sub_80/U34  ( .A(\clgen/sub_80/n5 ), .B(
        \clgen/cnt [9]), .Y(\clgen/sub_80/n14 ) );
  NAND2xp33_ASAP7_75t_L \clgen/sub_80/U33  ( .A(\clgen/sub_80/n14 ), .B(
        \clgen/sub_80/n4 ), .Y(\clgen/sub_80/n27 ) );
  OAI21xp33_ASAP7_75t_L \clgen/sub_80/U32  ( .A1(\clgen/sub_80/n14 ), .A2(
        \clgen/sub_80/n4 ), .B(\clgen/sub_80/n27 ), .Y(\clgen/N15 ) );
  NOR2xp33_ASAP7_75t_L \clgen/sub_80/U31  ( .A(\clgen/sub_80/n27 ), .B(
        \clgen/cnt [11]), .Y(\clgen/sub_80/n26 ) );
  AO21x1_ASAP7_75t_L \clgen/sub_80/U30  ( .A1(\clgen/sub_80/n27 ), .A2(
        \clgen/cnt [11]), .B(\clgen/sub_80/n26 ), .Y(\clgen/N16 ) );
  NOR2xp33_ASAP7_75t_L \clgen/sub_80/U29  ( .A(\clgen/sub_80/n3 ), .B(
        \clgen/cnt [12]), .Y(\clgen/sub_80/n25 ) );
  AO21x1_ASAP7_75t_L \clgen/sub_80/U28  ( .A1(\clgen/sub_80/n3 ), .A2(
        \clgen/cnt [12]), .B(\clgen/sub_80/n25 ), .Y(\clgen/N17 ) );
  NOR2xp33_ASAP7_75t_L \clgen/sub_80/U27  ( .A(\clgen/sub_80/n2 ), .B(
        \clgen/cnt [13]), .Y(\clgen/sub_80/n24 ) );
  AO21x1_ASAP7_75t_L \clgen/sub_80/U26  ( .A1(\clgen/sub_80/n2 ), .A2(
        \clgen/cnt [13]), .B(\clgen/sub_80/n24 ), .Y(\clgen/N18 ) );
  XNOR2xp5_ASAP7_75t_L \clgen/sub_80/U25  ( .A(\clgen/cnt [14]), .B(
        \clgen/sub_80/n1 ), .Y(\clgen/N19 ) );
  NOR2xp33_ASAP7_75t_L \clgen/sub_80/U24  ( .A(\clgen/cnt [14]), .B(
        \clgen/sub_80/n1 ), .Y(\clgen/sub_80/n23 ) );
  XOR2xp5_ASAP7_75t_L \clgen/sub_80/U23  ( .A(\clgen/cnt [15]), .B(
        \clgen/sub_80/n23 ), .Y(\clgen/N20 ) );
  AO21x1_ASAP7_75t_L \clgen/sub_80/U22  ( .A1(\clgen/cnt [0]), .A2(
        \clgen/cnt [1]), .B(\clgen/sub_80/n22 ), .Y(\clgen/N6 ) );
  AO21x1_ASAP7_75t_L \clgen/sub_80/U21  ( .A1(\clgen/sub_80/n12 ), .A2(
        \clgen/cnt [2]), .B(\clgen/sub_80/n21 ), .Y(\clgen/N7 ) );
  AO21x1_ASAP7_75t_L \clgen/sub_80/U20  ( .A1(\clgen/sub_80/n11 ), .A2(
        \clgen/cnt [3]), .B(\clgen/sub_80/n20 ), .Y(\clgen/N8 ) );
  AO21x1_ASAP7_75t_L \clgen/sub_80/U19  ( .A1(\clgen/sub_80/n10 ), .A2(
        \clgen/cnt [4]), .B(\clgen/sub_80/n19 ), .Y(\clgen/N9 ) );
  AO21x1_ASAP7_75t_L \clgen/sub_80/U18  ( .A1(\clgen/sub_80/n9 ), .A2(
        \clgen/cnt [5]), .B(\clgen/sub_80/n18 ), .Y(\clgen/N10 ) );
  AO21x1_ASAP7_75t_L \clgen/sub_80/U17  ( .A1(\clgen/sub_80/n8 ), .A2(
        \clgen/cnt [6]), .B(\clgen/sub_80/n17 ), .Y(\clgen/N11 ) );
  AO21x1_ASAP7_75t_L \clgen/sub_80/U16  ( .A1(\clgen/sub_80/n7 ), .A2(
        \clgen/cnt [7]), .B(\clgen/sub_80/n16 ), .Y(\clgen/N12 ) );
  AO21x1_ASAP7_75t_L \clgen/sub_80/U15  ( .A1(\clgen/sub_80/n6 ), .A2(
        \clgen/cnt [8]), .B(\clgen/sub_80/n15 ), .Y(\clgen/N13 ) );
  AO21x1_ASAP7_75t_L \clgen/sub_80/U14  ( .A1(\clgen/sub_80/n5 ), .A2(
        \clgen/cnt [9]), .B(\clgen/sub_80/n14 ), .Y(\clgen/N14 ) );
  INVx1_ASAP7_75t_L \clgen/sub_80/U13  ( .A(\clgen/cnt [0]), .Y(\clgen/N5 ) );
  INVx1_ASAP7_75t_L \clgen/sub_80/U12  ( .A(\clgen/sub_80/n22 ), .Y(
        \clgen/sub_80/n12 ) );
  INVx1_ASAP7_75t_L \clgen/sub_80/U11  ( .A(\clgen/sub_80/n21 ), .Y(
        \clgen/sub_80/n11 ) );
  INVx1_ASAP7_75t_L \clgen/sub_80/U10  ( .A(\clgen/sub_80/n20 ), .Y(
        \clgen/sub_80/n10 ) );
  INVx1_ASAP7_75t_L \clgen/sub_80/U9  ( .A(\clgen/sub_80/n19 ), .Y(
        \clgen/sub_80/n9 ) );
  INVx1_ASAP7_75t_L \clgen/sub_80/U8  ( .A(\clgen/sub_80/n18 ), .Y(
        \clgen/sub_80/n8 ) );
  INVx1_ASAP7_75t_L \clgen/sub_80/U7  ( .A(\clgen/sub_80/n17 ), .Y(
        \clgen/sub_80/n7 ) );
  INVx1_ASAP7_75t_L \clgen/sub_80/U6  ( .A(\clgen/sub_80/n16 ), .Y(
        \clgen/sub_80/n6 ) );
  INVx1_ASAP7_75t_L \clgen/sub_80/U5  ( .A(\clgen/sub_80/n15 ), .Y(
        \clgen/sub_80/n5 ) );
  INVx1_ASAP7_75t_L \clgen/sub_80/U4  ( .A(\clgen/cnt [10]), .Y(
        \clgen/sub_80/n4 ) );
  INVx1_ASAP7_75t_L \clgen/sub_80/U3  ( .A(\clgen/sub_80/n26 ), .Y(
        \clgen/sub_80/n3 ) );
  INVx1_ASAP7_75t_L \clgen/sub_80/U2  ( .A(\clgen/sub_80/n25 ), .Y(
        \clgen/sub_80/n2 ) );
  INVx1_ASAP7_75t_L \clgen/sub_80/U1  ( .A(\clgen/sub_80/n24 ), .Y(
        \clgen/sub_80/n1 ) );
endmodule

