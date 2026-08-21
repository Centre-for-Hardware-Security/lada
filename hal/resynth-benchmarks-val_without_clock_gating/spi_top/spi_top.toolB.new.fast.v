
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
  wire   \*Logic0* , tip, last_bit, pos_edge, neg_edge, \_0_net_[3] ,
         \_0_net_[2] , \_0_net_[1] , \_0_net_[0] , n160, n161, n162, n163,
         n164, n166, n167, n168, n169, n170, n171, n172, n173, n174, n175,
         n176, n177, n178, n179, n180, n181, n182, n183, n184, n185, n186,
         n187, n188, n189, n190, n191, n192, n193, n194, n195, n196, n197,
         n198, n199, n200, n201, n202, n203, n204, n205, n206, n207, n208,
         n209, n210, n211, n212, n213, n214, n215, n216, n217, n218, n219,
         n220, n221, n222, n223, n224, n225, n226, n227, n228, n229, n230,
         n231, n232, n233, n234, n235, n236, n237, n238, n239, n240, n241,
         n242, n243, n244, n245, n246, n247, n248, n249, n250, n298, n299,
         n300, n301, n302, n303, n304, n305, n306, n307, n308, n309, n310,
         n311, n312, n313, n314, n315, n316, n317, n318, n319, n320, n321,
         n322, n323, n324, n325, n326, n327, n328, n329, n330, n331, n332,
         n333, n334, n335, n336, n337, n338, n339, n340, n341, n342, n343,
         n344, n345, n346, n347, n348, n349, n350, n351, n352, n353, n354,
         n355, n356, n357, n358, n359, n360, n361, n362, n363, n364, n365,
         n366, n367, n368, n369, n370, n371, n372, n373, n374, n375, n376,
         n377, n378, n379, n380, n381, n382, n383, n384, n385, n386, n387,
         n388, n389, n390, n391, n392, n393, \clgen/n26 , \clgen/n25 ,
         \clgen/n24 , \clgen/n23 , \clgen/n22 , \clgen/n21 , \clgen/n20 ,
         \clgen/n19 , \clgen/n18 , \clgen/n17 , \clgen/n16 , \clgen/n15 ,
         \clgen/n14 , \clgen/n13 , \clgen/n12 , \clgen/n11 , \clgen/n10 ,
         \clgen/n9 , \clgen/n8 , \clgen/n7 , \clgen/n6 , \clgen/n5 ,
         \clgen/n4 , \clgen/n3 , \clgen/n2 , \clgen/n1 , \clgen/n61 ,
         \clgen/n60 , \clgen/n59 , \clgen/n58 , \clgen/n57 , \clgen/n56 ,
         \clgen/n55 , \clgen/n54 , \clgen/n53 , \clgen/n52 , \clgen/n51 ,
         \clgen/n50 , \clgen/n49 , \clgen/n48 , \clgen/n47 , \clgen/n46 ,
         \clgen/n45 , \clgen/N41 , \clgen/N20 , \clgen/N19 , \clgen/N18 ,
         \clgen/N17 , \clgen/N16 , \clgen/N15 , \clgen/N14 , \clgen/N13 ,
         \clgen/N12 , \clgen/N11 , \clgen/N10 , \clgen/N9 , \clgen/N8 ,
         \clgen/N7 , \clgen/N6 , \clgen/N5 , \clgen/sub_80/n27 ,
         \clgen/sub_80/n26 , \clgen/sub_80/n25 , \clgen/sub_80/n24 ,
         \clgen/sub_80/n23 , \clgen/sub_80/n22 , \clgen/sub_80/n21 ,
         \clgen/sub_80/n20 , \clgen/sub_80/n19 , \clgen/sub_80/n18 ,
         \clgen/sub_80/n17 , \clgen/sub_80/n16 , \clgen/sub_80/n15 ,
         \clgen/sub_80/n14 , \clgen/sub_80/n13 , \clgen/sub_80/n11 ,
         \clgen/sub_80/n10 , \clgen/sub_80/n9 , \clgen/sub_80/n8 ,
         \clgen/sub_80/n7 , \clgen/sub_80/n6 , \clgen/sub_80/n5 ,
         \clgen/sub_80/n4 , \clgen/sub_80/n3 , \clgen/sub_80/n2 ,
         \clgen/sub_80/n1 , \shift/n696 , \shift/n695 , \shift/n694 ,
         \shift/n693 , \shift/n583 , \shift/n511 , \shift/n344 , \shift/n343 ,
         \shift/n342 , \shift/n341 , \shift/n340 , \shift/n339 , \shift/n338 ,
         \shift/n337 , \shift/n336 , \shift/n335 , \shift/n334 , \shift/n333 ,
         \shift/n332 , \shift/n331 , \shift/n330 , \shift/n329 , \shift/n328 ,
         \shift/n327 , \shift/n326 , \shift/n325 , \shift/n324 , \shift/n323 ,
         \shift/n322 , \shift/n321 , \shift/n320 , \shift/n319 , \shift/n318 ,
         \shift/n317 , \shift/n316 , \shift/n315 , \shift/n314 , \shift/n313 ,
         \shift/n312 , \shift/n311 , \shift/n310 , \shift/n309 , \shift/n307 ,
         \shift/n306 , \shift/n305 , \shift/n304 , \shift/n303 , \shift/n302 ,
         \shift/n301 , \shift/n300 , \shift/n299 , \shift/n298 , \shift/n297 ,
         \shift/n296 , \shift/n295 , \shift/n294 , \shift/n293 , \shift/n292 ,
         \shift/n291 , \shift/n290 , \shift/n289 , \shift/n288 , \shift/n287 ,
         \shift/n286 , \shift/n285 , \shift/n284 , \shift/n283 , \shift/n282 ,
         \shift/n281 , \shift/n280 , \shift/n279 , \shift/n278 , \shift/n277 ,
         \shift/n276 , \shift/n275 , \shift/n274 , \shift/n273 , \shift/n272 ,
         \shift/n271 , \shift/n270 , \shift/n269 , \shift/n268 , \shift/n267 ,
         \shift/n266 , \shift/n265 , \shift/n264 , \shift/n263 , \shift/n262 ,
         \shift/n261 , \shift/n260 , \shift/n259 , \shift/n258 , \shift/n257 ,
         \shift/n256 , \shift/n255 , \shift/n254 , \shift/n253 , \shift/n252 ,
         \shift/n251 , \shift/n250 , \shift/n249 , \shift/n248 , \shift/n247 ,
         \shift/n246 , \shift/n245 , \shift/n244 , \shift/n243 , \shift/n242 ,
         \shift/n241 , \shift/n240 , \shift/n239 , \shift/n238 , \shift/n237 ,
         \shift/n236 , \shift/n235 , \shift/n234 , \shift/n233 , \shift/n232 ,
         \shift/n231 , \shift/n230 , \shift/n229 , \shift/n228 , \shift/n227 ,
         \shift/n226 , \shift/n225 , \shift/n224 , \shift/n223 , \shift/n222 ,
         \shift/n221 , \shift/n220 , \shift/n219 , \shift/n218 , \shift/n217 ,
         \shift/n216 , \shift/n215 , \shift/n214 , \shift/n213 , \shift/n212 ,
         \shift/n211 , \shift/n210 , \shift/n209 , \shift/n208 , \shift/n207 ,
         \shift/n206 , \shift/n205 , \shift/n204 , \shift/n203 , \shift/n202 ,
         \shift/n201 , \shift/n200 , \shift/n199 , \shift/n198 , \shift/n197 ,
         \shift/n196 , \shift/n195 , \shift/n194 , \shift/n193 , \shift/n192 ,
         \shift/n191 , \shift/n190 , \shift/n189 , \shift/n188 , \shift/n187 ,
         \shift/n186 , \shift/n185 , \shift/n184 , \shift/n183 , \shift/n182 ,
         \shift/n181 , \shift/n180 , \shift/n179 , \shift/n178 , \shift/n177 ,
         \shift/n176 , \shift/n175 , \shift/n174 , \shift/n173 , \shift/n172 ,
         \shift/n171 , \shift/n170 , \shift/n169 , \shift/n168 , \shift/n167 ,
         \shift/n166 , \shift/n165 , \shift/n164 , \shift/n163 , \shift/n162 ,
         \shift/n161 , \shift/n160 , \shift/n159 , \shift/n158 , \shift/n157 ,
         \shift/n156 , \shift/n155 , \shift/n154 , \shift/n153 , \shift/n152 ,
         \shift/n151 , \shift/n150 , \shift/n149 , \shift/n148 , \shift/n147 ,
         \shift/n146 , \shift/n145 , \shift/n144 , \shift/n143 , \shift/n142 ,
         \shift/n141 , \shift/n140 , \shift/n139 , \shift/n138 , \shift/n137 ,
         \shift/n136 , \shift/n135 , \shift/n134 , \shift/n133 , \shift/n132 ,
         \shift/n131 , \shift/n130 , \shift/n129 , \shift/n128 , \shift/n127 ,
         \shift/n126 , \shift/n125 , \shift/n124 , \shift/n123 , \shift/n122 ,
         \shift/n121 , \shift/n120 , \shift/n119 , \shift/n118 , \shift/n117 ,
         \shift/n116 , \shift/n115 , \shift/n114 , \shift/n113 , \shift/n112 ,
         \shift/n111 , \shift/n110 , \shift/n109 , \shift/n108 , \shift/n107 ,
         \shift/n106 , \shift/n105 , \shift/n104 , \shift/n103 , \shift/n102 ,
         \shift/n101 , \shift/n100 , \shift/n99 , \shift/n98 , \shift/n97 ,
         \shift/n96 , \shift/n95 , \shift/n94 , \shift/n93 , \shift/n92 ,
         \shift/n91 , \shift/n90 , \shift/n89 , \shift/n88 , \shift/n87 ,
         \shift/n86 , \shift/n85 , \shift/n84 , \shift/n83 , \shift/n82 ,
         \shift/n81 , \shift/n80 , \shift/n79 , \shift/n78 , \shift/n77 ,
         \shift/n76 , \shift/n75 , \shift/n74 , \shift/n73 , \shift/n72 ,
         \shift/n71 , \shift/n70 , \shift/n69 , \shift/n68 , \shift/n67 ,
         \shift/n66 , \shift/n65 , \shift/n64 , \shift/n63 , \shift/n62 ,
         \shift/n61 , \shift/n60 , \shift/n59 , \shift/n58 , \shift/n57 ,
         \shift/n56 , \shift/n55 , \shift/n54 , \shift/n53 , \shift/n52 ,
         \shift/n51 , \shift/n50 , \shift/n49 , \shift/n48 , \shift/n47 ,
         \shift/n46 , \shift/n45 , \shift/n44 , \shift/n43 , \shift/n42 ,
         \shift/n41 , \shift/n40 , \shift/n39 , \shift/n38 , \shift/n37 ,
         \shift/n36 , \shift/n35 , \shift/n34 , \shift/n33 , \shift/n32 ,
         \shift/n31 , \shift/n30 , \shift/n29 , \shift/n28 , \shift/n27 ,
         \shift/n26 , \shift/n25 , \shift/n24 , \shift/n23 , \shift/n22 ,
         \shift/n21 , \shift/n20 , \shift/n19 , \shift/n18 , \shift/n17 ,
         \shift/n16 , \shift/n15 , \shift/n14 , \shift/n13 , \shift/n12 ,
         \shift/n11 , \shift/n10 , \shift/n9 , \shift/n8 , \shift/n7 ,
         \shift/n6 , \shift/n5 , \shift/n4 , \shift/n3 , \shift/n1 ,
         \shift/n692 , \shift/n691 , \shift/n690 , \shift/n689 , \shift/n688 ,
         \shift/n687 , \shift/n686 , \shift/n685 , \shift/n684 , \shift/n683 ,
         \shift/n682 , \shift/n681 , \shift/n680 , \shift/n679 , \shift/n678 ,
         \shift/n677 , \shift/n676 , \shift/n675 , \shift/n674 , \shift/n673 ,
         \shift/n672 , \shift/n671 , \shift/n670 , \shift/n669 , \shift/n668 ,
         \shift/n667 , \shift/n666 , \shift/n665 , \shift/n664 , \shift/n663 ,
         \shift/n662 , \shift/n661 , \shift/n660 , \shift/n659 , \shift/n658 ,
         \shift/n657 , \shift/n656 , \shift/n655 , \shift/n654 , \shift/n653 ,
         \shift/n652 , \shift/n651 , \shift/n650 , \shift/n649 , \shift/n648 ,
         \shift/n647 , \shift/n646 , \shift/n645 , \shift/n644 , \shift/n643 ,
         \shift/n642 , \shift/n641 , \shift/n640 , \shift/n639 , \shift/n638 ,
         \shift/n637 , \shift/n636 , \shift/n635 , \shift/n634 , \shift/n633 ,
         \shift/n632 , \shift/n631 , \shift/n630 , \shift/n629 , \shift/n628 ,
         \shift/n627 , \shift/n626 , \shift/n625 , \shift/n624 , \shift/n623 ,
         \shift/n622 , \shift/n621 , \shift/n620 , \shift/n619 , \shift/n618 ,
         \shift/n617 , \shift/n616 , \shift/n615 , \shift/n614 , \shift/n613 ,
         \shift/n612 , \shift/n611 , \shift/n610 , \shift/n609 , \shift/n608 ,
         \shift/n607 , \shift/n606 , \shift/n605 , \shift/n604 , \shift/n603 ,
         \shift/n602 , \shift/n601 , \shift/n600 , \shift/n599 , \shift/n598 ,
         \shift/n597 , \shift/n596 , \shift/n595 , \shift/n594 , \shift/n593 ,
         \shift/n592 , \shift/n591 , \shift/n590 , \shift/n589 , \shift/n588 ,
         \shift/n587 , \shift/n586 , \shift/n585 , \shift/n584 , \shift/n582 ,
         \shift/n581 , \shift/n580 , \shift/n579 , \shift/n578 , \shift/n577 ,
         \shift/n576 , \shift/n575 , \shift/n574 , \shift/n573 , \shift/n572 ,
         \shift/n571 , \shift/n570 , \shift/n569 , \shift/n568 , \shift/n567 ,
         \shift/n566 , \shift/n565 , \shift/n564 , \shift/n563 , \shift/n562 ,
         \shift/n561 , \shift/n560 , \shift/n559 , \shift/n558 , \shift/n557 ,
         \shift/n556 , \shift/n555 , \shift/n554 , \shift/n553 , \shift/n552 ,
         \shift/n551 , \shift/n550 , \shift/n549 , \shift/n548 , \shift/n547 ,
         \shift/n546 , \shift/n545 , \shift/n544 , \shift/n543 , \shift/n542 ,
         \shift/n541 , \shift/n540 , \shift/n539 , \shift/n538 , \shift/n537 ,
         \shift/n536 , \shift/n535 , \shift/n534 , \shift/n533 , \shift/n532 ,
         \shift/n531 , \shift/n530 , \shift/n529 , \shift/n528 , \shift/n527 ,
         \shift/n526 , \shift/n525 , \shift/n524 , \shift/n523 , \shift/n522 ,
         \shift/n521 , \shift/n520 , \shift/n519 , \shift/n518 , \shift/n517 ,
         \shift/n516 , \shift/n515 , \shift/n514 , \shift/n513 , \shift/n512 ,
         \shift/n510 , \shift/n509 , \shift/n508 , \shift/n507 , \shift/n506 ,
         \shift/n505 , \shift/n504 , \shift/n503 , \shift/n502 , \shift/n501 ,
         \shift/n500 , \shift/n499 , \shift/n498 , \shift/n497 , \shift/n496 ,
         \shift/n495 , \shift/n494 , \shift/n493 , \shift/n492 , \shift/n491 ,
         \shift/n490 , \shift/n489 , \shift/n488 , \shift/n487 , \shift/n486 ,
         \shift/n485 , \shift/n484 , \shift/n483 , \shift/n482 , \shift/n481 ,
         \shift/n480 , \shift/n479 , \shift/n478 , \shift/n477 , \shift/n476 ,
         \shift/n475 , \shift/n474 , \shift/n473 , \shift/n472 , \shift/n471 ,
         \shift/n470 , \shift/n469 , \shift/n468 , \shift/n467 , \shift/n466 ,
         \shift/n465 , \shift/n464 , \shift/n463 , \shift/n462 , \shift/n461 ,
         \shift/n460 , \shift/n459 , \shift/n458 , \shift/n457 , \shift/n456 ,
         \shift/n455 , \shift/n454 , \shift/n453 , \shift/n452 , \shift/n451 ,
         \shift/n450 , \shift/n449 , \shift/n448 , \shift/n447 , \shift/n446 ,
         \shift/n445 , \shift/n444 , \shift/n443 , \shift/n442 , \shift/n441 ,
         \shift/n440 , \shift/n439 , \shift/n438 , \shift/n437 , \shift/n436 ,
         \shift/n435 , \shift/n434 , \shift/n433 , \shift/n432 , \shift/n431 ,
         \shift/n430 , \shift/n429 , \shift/n428 , \shift/n427 , \shift/n426 ,
         \shift/n425 , \shift/n424 , \shift/n423 , \shift/n422 , \shift/n421 ,
         \shift/n420 , \shift/n419 , \shift/n418 , \shift/n417 , \shift/n416 ,
         \shift/n415 , \shift/n414 , \shift/n413 , \shift/n412 , \shift/n411 ,
         \shift/n410 , \shift/n409 , \shift/n408 , \shift/n407 , \shift/n406 ,
         \shift/n405 , \shift/n404 , \shift/n403 , \shift/n402 , \shift/n401 ,
         \shift/n400 , \shift/n399 , \shift/n398 , \shift/n397 , \shift/n396 ,
         \shift/n395 , \shift/n394 , \shift/n393 , \shift/n392 , \shift/n391 ,
         \shift/n390 , \shift/n389 , \shift/n388 , \shift/n387 , \shift/n386 ,
         \shift/n385 , \shift/n384 , \shift/n383 , \shift/n382 , \shift/n381 ,
         \shift/n380 , \shift/n379 , \shift/n378 , \shift/n377 , \shift/n376 ,
         \shift/n375 , \shift/n374 , \shift/n373 , \shift/n372 , \shift/n371 ,
         \shift/n370 , \shift/n369 , \shift/n368 , \shift/n367 , \shift/n366 ,
         \shift/n365 , \shift/n364 , \shift/n363 , \shift/n362 , \shift/n361 ,
         \shift/n360 , \shift/n359 , \shift/n358 , \shift/n357 , \shift/n356 ,
         \shift/n355 , \shift/n354 , \shift/n353 , \shift/n352 , \shift/n351 ,
         \shift/n350 , \shift/n349 , \shift/n348 , \shift/n347 , \shift/n346 ,
         \shift/n345 , \shift/n2 , \shift/N112 , \shift/N95 , \shift/N94 ,
         \shift/N93 , \shift/N92 , \shift/N91 , \shift/N90 , \shift/N89 ,
         \shift/N67 , \shift/N66 , \shift/N65 , \shift/N64 , \shift/N63 ,
         \shift/N62 , \shift/N61 , \shift/N60 , \shift/N59 , \shift/N58 ,
         \shift/N57 , \shift/N56 , \shift/N55 , \shift/N54 , \shift/N53 ,
         \shift/N52 , \shift/N51 , \shift/N50 , \shift/N49 , \shift/N48 ,
         \shift/N47 , \shift/N44 , \shift/N43 , \shift/N42 , \shift/N41 ,
         \shift/N40 , \shift/N39 , \shift/N37 , \shift/N36 , \shift/N35 ,
         \shift/N34 , \shift/N33 , \shift/N32 , \shift/N31 , \shift/N27 ,
         \shift/N26 , \shift/N25 , \shift/N24 , \shift/N23 , \shift/N22 ,
         \shift/sub_83/n31 , \shift/sub_83/n30 , \shift/sub_83/n29 ,
         \shift/sub_83/n28 , \shift/sub_83/n27 , \shift/sub_83/n26 ,
         \shift/sub_83/n25 , \shift/sub_83/n24 , \shift/sub_83/n23 ,
         \shift/sub_83/n22 , \shift/sub_83/n21 , \shift/sub_83/n20 ,
         \shift/sub_83/n19 , \shift/sub_83/n18 , \shift/sub_83/n17 ,
         \shift/sub_83/n16 , \shift/sub_83/n15 , \shift/sub_83/n14 ,
         \shift/sub_83/n12 , \shift/sub_83/n10 , \shift/sub_83/n8 ,
         \shift/sub_83/n6 , \shift/sub_83/n4 , \shift/sub_83/n2 ,
         \shift/add_83/n20 , \shift/add_83/n19 , \shift/add_83/n18 ,
         \shift/add_83/n17 , \shift/add_83/n16 , \shift/add_83/n15 ,
         \shift/add_83/n14 , \shift/add_83/n13 , \shift/add_83/n12 ,
         \shift/add_83/n11 , \shift/add_83/n9 , \shift/add_83/n7 ,
         \shift/add_83/n5 , \shift/add_83/n3 , \shift/sub_82/n31 ,
         \shift/sub_82/n30 , \shift/sub_82/n29 , \shift/sub_82/n28 ,
         \shift/sub_82/n27 , \shift/sub_82/n26 , \shift/sub_82/n25 ,
         \shift/sub_82/n24 , \shift/sub_82/n23 , \shift/sub_82/n22 ,
         \shift/sub_82/n21 , \shift/sub_82/n20 , \shift/sub_82/n19 ,
         \shift/sub_82/n18 , \shift/sub_82/n17 , \shift/sub_82/n16 ,
         \shift/sub_82/n15 , \shift/sub_82/n14 , \shift/sub_82/n12 ,
         \shift/sub_82/n10 , \shift/sub_82/n8 , \shift/sub_82/n6 ,
         \shift/sub_82/n4 , \shift/sub_82/n2 ;
  wire   [127:0] rx;
  wire   [13:0] ctrl;
  wire   [15:0] divider;
  wire   [7:0] ss;
  wire   [15:0] \clgen/cnt ;
  wire   [7:0] \shift/cnt ;
  assign wb_err_o = \*Logic0* ;

  AOI22xp5_ASAP7_75t_L U150 ( .A1(ss[7]), .A2(n171), .B1(divider[7]), .B2(n162), .Y(n169) );
  AOI22xp5_ASAP7_75t_L U151 ( .A1(ctrl[7]), .A2(n163), .B1(rx[7]), .B2(n372), 
        .Y(n168) );
  AOI22xp5_ASAP7_75t_L U152 ( .A1(ss[6]), .A2(n171), .B1(divider[6]), .B2(n162), .Y(n173) );
  AOI22xp5_ASAP7_75t_L U153 ( .A1(ctrl[6]), .A2(n163), .B1(rx[6]), .B2(n372), 
        .Y(n172) );
  AOI22xp5_ASAP7_75t_L U154 ( .A1(ss[5]), .A2(n171), .B1(divider[5]), .B2(n162), .Y(n176) );
  AOI22xp5_ASAP7_75t_L U155 ( .A1(ctrl[5]), .A2(n163), .B1(rx[5]), .B2(n372), 
        .Y(n175) );
  AOI22xp5_ASAP7_75t_L U156 ( .A1(ss[4]), .A2(n171), .B1(divider[4]), .B2(n162), .Y(n179) );
  AOI22xp5_ASAP7_75t_L U157 ( .A1(ctrl[4]), .A2(n163), .B1(rx[4]), .B2(n372), 
        .Y(n178) );
  AOI22xp5_ASAP7_75t_L U158 ( .A1(ss[3]), .A2(n171), .B1(divider[3]), .B2(n162), .Y(n182) );
  AOI22xp5_ASAP7_75t_L U159 ( .A1(ctrl[3]), .A2(n163), .B1(rx[3]), .B2(n372), 
        .Y(n181) );
  AOI22xp5_ASAP7_75t_L U161 ( .A1(rx[31]), .A2(n373), .B1(rx[63]), .B2(n376), 
        .Y(n185) );
  AOI22xp5_ASAP7_75t_L U162 ( .A1(rx[127]), .A2(n378), .B1(rx[95]), .B2(n379), 
        .Y(n184) );
  AOI22xp5_ASAP7_75t_L U164 ( .A1(rx[30]), .A2(n373), .B1(rx[62]), .B2(n376), 
        .Y(n187) );
  AOI22xp5_ASAP7_75t_L U165 ( .A1(rx[126]), .A2(n378), .B1(rx[94]), .B2(n379), 
        .Y(n186) );
  AOI22xp5_ASAP7_75t_L U166 ( .A1(ss[2]), .A2(n171), .B1(divider[2]), .B2(n162), .Y(n189) );
  AOI22xp5_ASAP7_75t_L U167 ( .A1(ctrl[2]), .A2(n163), .B1(rx[2]), .B2(n372), 
        .Y(n188) );
  AOI22xp5_ASAP7_75t_L U169 ( .A1(rx[29]), .A2(n373), .B1(rx[61]), .B2(n376), 
        .Y(n192) );
  AOI22xp5_ASAP7_75t_L U170 ( .A1(rx[125]), .A2(n378), .B1(rx[93]), .B2(n379), 
        .Y(n191) );
  AOI22xp5_ASAP7_75t_L U172 ( .A1(rx[28]), .A2(n373), .B1(rx[60]), .B2(n375), 
        .Y(n194) );
  AOI22xp5_ASAP7_75t_L U173 ( .A1(rx[124]), .A2(n378), .B1(rx[92]), .B2(n164), 
        .Y(n193) );
  AOI22xp5_ASAP7_75t_L U175 ( .A1(rx[27]), .A2(n373), .B1(rx[59]), .B2(n375), 
        .Y(n196) );
  AOI22xp5_ASAP7_75t_L U176 ( .A1(rx[123]), .A2(n378), .B1(rx[91]), .B2(n164), 
        .Y(n195) );
  AOI22xp5_ASAP7_75t_L U178 ( .A1(rx[26]), .A2(n373), .B1(rx[58]), .B2(n375), 
        .Y(n198) );
  AOI22xp5_ASAP7_75t_L U179 ( .A1(rx[122]), .A2(n378), .B1(rx[90]), .B2(n164), 
        .Y(n197) );
  AOI22xp5_ASAP7_75t_L U181 ( .A1(rx[25]), .A2(n373), .B1(rx[57]), .B2(n375), 
        .Y(n200) );
  AOI22xp5_ASAP7_75t_L U182 ( .A1(rx[121]), .A2(n378), .B1(rx[89]), .B2(n164), 
        .Y(n199) );
  AOI22xp5_ASAP7_75t_L U184 ( .A1(rx[24]), .A2(n373), .B1(rx[56]), .B2(n375), 
        .Y(n202) );
  AOI22xp5_ASAP7_75t_L U185 ( .A1(rx[120]), .A2(n378), .B1(rx[88]), .B2(n164), 
        .Y(n201) );
  AOI22xp5_ASAP7_75t_L U187 ( .A1(rx[23]), .A2(n373), .B1(rx[55]), .B2(n375), 
        .Y(n204) );
  AOI22xp5_ASAP7_75t_L U188 ( .A1(rx[119]), .A2(n378), .B1(rx[87]), .B2(n164), 
        .Y(n203) );
  AOI22xp5_ASAP7_75t_L U190 ( .A1(rx[22]), .A2(n373), .B1(rx[54]), .B2(n375), 
        .Y(n206) );
  AOI22xp5_ASAP7_75t_L U191 ( .A1(rx[118]), .A2(n378), .B1(rx[86]), .B2(n164), 
        .Y(n205) );
  AOI22xp5_ASAP7_75t_L U193 ( .A1(rx[21]), .A2(n372), .B1(rx[53]), .B2(n375), 
        .Y(n208) );
  AOI22xp5_ASAP7_75t_L U194 ( .A1(rx[117]), .A2(n378), .B1(rx[85]), .B2(n164), 
        .Y(n207) );
  AOI22xp5_ASAP7_75t_L U196 ( .A1(rx[20]), .A2(n373), .B1(rx[52]), .B2(n375), 
        .Y(n210) );
  AOI22xp5_ASAP7_75t_L U197 ( .A1(rx[116]), .A2(n378), .B1(rx[84]), .B2(n164), 
        .Y(n209) );
  AOI22xp5_ASAP7_75t_L U198 ( .A1(ss[1]), .A2(n171), .B1(divider[1]), .B2(n162), .Y(n212) );
  AOI22xp5_ASAP7_75t_L U199 ( .A1(ctrl[1]), .A2(n163), .B1(rx[1]), .B2(n372), 
        .Y(n211) );
  AOI22xp5_ASAP7_75t_L U201 ( .A1(rx[19]), .A2(n372), .B1(rx[51]), .B2(n375), 
        .Y(n215) );
  AOI22xp5_ASAP7_75t_L U202 ( .A1(rx[115]), .A2(n378), .B1(rx[83]), .B2(n164), 
        .Y(n214) );
  AOI22xp5_ASAP7_75t_L U204 ( .A1(rx[18]), .A2(n372), .B1(rx[50]), .B2(n375), 
        .Y(n217) );
  AOI22xp5_ASAP7_75t_L U205 ( .A1(rx[114]), .A2(n378), .B1(rx[82]), .B2(n379), 
        .Y(n216) );
  AOI22xp5_ASAP7_75t_L U207 ( .A1(rx[17]), .A2(n372), .B1(rx[49]), .B2(n375), 
        .Y(n219) );
  AOI22xp5_ASAP7_75t_L U208 ( .A1(rx[113]), .A2(n378), .B1(rx[81]), .B2(n379), 
        .Y(n218) );
  AOI22xp5_ASAP7_75t_L U210 ( .A1(rx[16]), .A2(n372), .B1(rx[48]), .B2(n375), 
        .Y(n221) );
  AOI22xp5_ASAP7_75t_L U211 ( .A1(rx[112]), .A2(n378), .B1(rx[80]), .B2(n379), 
        .Y(n220) );
  AOI22xp5_ASAP7_75t_L U213 ( .A1(rx[111]), .A2(n378), .B1(rx[79]), .B2(n164), 
        .Y(n222) );
  AOI22xp5_ASAP7_75t_L U215 ( .A1(rx[110]), .A2(n378), .B1(rx[78]), .B2(n164), 
        .Y(n224) );
  AOI22xp5_ASAP7_75t_L U220 ( .A1(ss[0]), .A2(n171), .B1(divider[0]), .B2(n162), .Y(n235) );
  AOI22xp5_ASAP7_75t_L U221 ( .A1(ctrl[0]), .A2(n163), .B1(rx[0]), .B2(n372), 
        .Y(n234) );
  NAND2xp5_ASAP7_75t_L U223 ( .A(wb_sel_i[1]), .B(n244), .Y(n241) );
  NAND2xp5_ASAP7_75t_L U226 ( .A(n244), .B(wb_sel_i[0]), .Y(n243) );
  NAND2xp5_ASAP7_75t_L U228 ( .A(ss[0]), .B(n249), .Y(ss_pad_o[0]) );
  NAND2xp5_ASAP7_75t_L U229 ( .A(ss[1]), .B(n249), .Y(ss_pad_o[1]) );
  NAND2xp5_ASAP7_75t_L U230 ( .A(ss[2]), .B(n249), .Y(ss_pad_o[2]) );
  NAND2xp5_ASAP7_75t_L U231 ( .A(ss[3]), .B(n249), .Y(ss_pad_o[3]) );
  NAND2xp5_ASAP7_75t_L U232 ( .A(ss[4]), .B(n249), .Y(ss_pad_o[4]) );
  NAND2xp5_ASAP7_75t_L U233 ( .A(ss[5]), .B(n249), .Y(ss_pad_o[5]) );
  NAND2xp5_ASAP7_75t_L U234 ( .A(ss[6]), .B(n249), .Y(ss_pad_o[6]) );
  NAND2xp5_ASAP7_75t_L U235 ( .A(ss[7]), .B(n249), .Y(ss_pad_o[7]) );
  NAND2xp5_ASAP7_75t_L U236 ( .A(ctrl[13]), .B(n381), .Y(n249) );
  NAND2xp5_ASAP7_75t_L U242 ( .A(n250), .B(wb_adr_i[2]), .Y(n237) );
  NAND2xp5_ASAP7_75t_L U244 ( .A(n250), .B(n392), .Y(n238) );
  AOI222xp33_ASAP7_75t_L U260 ( .A1(rx[9]), .A2(n373), .B1(divider[9]), .B2(
        n162), .C1(ctrl[9]), .C2(n163), .Y(n161) );
  AOI222xp33_ASAP7_75t_L U261 ( .A1(rx[73]), .A2(n164), .B1(rx[41]), .B2(n376), 
        .C1(rx[105]), .C2(n378), .Y(n160) );
  AOI222xp33_ASAP7_75t_L U262 ( .A1(rx[8]), .A2(n373), .B1(divider[8]), .B2(
        n162), .C1(ctrl[8]), .C2(n163), .Y(n167) );
  AOI222xp33_ASAP7_75t_L U263 ( .A1(rx[72]), .A2(n164), .B1(rx[40]), .B2(n376), 
        .C1(rx[104]), .C2(n378), .Y(n166) );
  AOI222xp33_ASAP7_75t_L U265 ( .A1(rx[71]), .A2(n164), .B1(rx[39]), .B2(n376), 
        .C1(rx[103]), .C2(n378), .Y(n170) );
  AOI222xp33_ASAP7_75t_L U267 ( .A1(rx[70]), .A2(n164), .B1(rx[38]), .B2(n376), 
        .C1(rx[102]), .C2(n378), .Y(n174) );
  AOI222xp33_ASAP7_75t_L U269 ( .A1(rx[69]), .A2(n164), .B1(rx[37]), .B2(n376), 
        .C1(rx[101]), .C2(n378), .Y(n177) );
  AOI222xp33_ASAP7_75t_L U271 ( .A1(rx[68]), .A2(n379), .B1(rx[36]), .B2(n376), 
        .C1(rx[100]), .C2(n378), .Y(n180) );
  AOI222xp33_ASAP7_75t_L U273 ( .A1(rx[67]), .A2(n164), .B1(rx[35]), .B2(n376), 
        .C1(rx[99]), .C2(n378), .Y(n183) );
  AOI222xp33_ASAP7_75t_L U275 ( .A1(rx[66]), .A2(n164), .B1(rx[34]), .B2(n376), 
        .C1(rx[98]), .C2(n378), .Y(n190) );
  AOI222xp33_ASAP7_75t_L U277 ( .A1(rx[65]), .A2(n164), .B1(rx[33]), .B2(n377), 
        .C1(rx[97]), .C2(n378), .Y(n213) );
  AOI222xp33_ASAP7_75t_L U278 ( .A1(rx[47]), .A2(n376), .B1(divider[15]), .B2(
        n162), .C1(rx[15]), .C2(n374), .Y(n223) );
  AOI222xp33_ASAP7_75t_L U279 ( .A1(rx[46]), .A2(n376), .B1(divider[14]), .B2(
        n162), .C1(rx[14]), .C2(n374), .Y(n225) );
  AOI222xp33_ASAP7_75t_L U280 ( .A1(rx[13]), .A2(n374), .B1(divider[13]), .B2(
        n162), .C1(ctrl[13]), .C2(n163), .Y(n227) );
  AOI222xp33_ASAP7_75t_L U281 ( .A1(rx[77]), .A2(n164), .B1(rx[45]), .B2(n377), 
        .C1(rx[109]), .C2(n378), .Y(n226) );
  AOI222xp33_ASAP7_75t_L U282 ( .A1(rx[12]), .A2(n374), .B1(divider[12]), .B2(
        n162), .C1(ctrl[12]), .C2(n163), .Y(n229) );
  AOI222xp33_ASAP7_75t_L U283 ( .A1(rx[76]), .A2(n164), .B1(rx[44]), .B2(n377), 
        .C1(rx[108]), .C2(n378), .Y(n228) );
  AOI222xp33_ASAP7_75t_L U284 ( .A1(rx[11]), .A2(n374), .B1(divider[11]), .B2(
        n162), .C1(ctrl[11]), .C2(n163), .Y(n231) );
  AOI222xp33_ASAP7_75t_L U285 ( .A1(rx[75]), .A2(n164), .B1(rx[43]), .B2(n377), 
        .C1(rx[107]), .C2(n378), .Y(n230) );
  AOI222xp33_ASAP7_75t_L U286 ( .A1(rx[10]), .A2(n374), .B1(divider[10]), .B2(
        n162), .C1(ctrl[10]), .C2(n163), .Y(n233) );
  AOI222xp33_ASAP7_75t_L U287 ( .A1(rx[74]), .A2(n164), .B1(rx[42]), .B2(n376), 
        .C1(rx[106]), .C2(n378), .Y(n232) );
  AOI222xp33_ASAP7_75t_L U289 ( .A1(rx[64]), .A2(n164), .B1(rx[32]), .B2(n376), 
        .C1(rx[96]), .C2(n378), .Y(n236) );
  NAND3xp33_ASAP7_75t_L U313 ( .A(pos_edge), .B(last_bit), .C(tip), .Y(n242)
         );
  AND3x1_ASAP7_75t_L U330 ( .A(n162), .B(n391), .C(n240), .Y(n246) );
  AND2x2_ASAP7_75t_L U333 ( .A(n240), .B(n163), .Y(n244) );
  NAND3xp33_ASAP7_75t_L U335 ( .A(wb_stb_i), .B(wb_cyc_i), .C(wb_we_i), .Y(
        n248) );
  DFFASRHQNx1_ASAP7_75t_L wb_ack_o_reg ( .D(n370), .CLK(wb_clk_i), .SETN(n388), 
        .RESETN(n371), .QN(wb_ack_o) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[13]  ( .D(n369), .CLK(wb_clk_i), 
        .SETN(n388), .RESETN(n371), .QN(wb_dat_o[13]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[12]  ( .D(n368), .CLK(wb_clk_i), 
        .SETN(n388), .RESETN(n371), .QN(wb_dat_o[12]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[11]  ( .D(n367), .CLK(wb_clk_i), 
        .SETN(n388), .RESETN(n371), .QN(wb_dat_o[11]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[31]  ( .D(n366), .CLK(wb_clk_i), 
        .SETN(n388), .RESETN(n371), .QN(wb_dat_o[31]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[30]  ( .D(n365), .CLK(wb_clk_i), 
        .SETN(n388), .RESETN(n371), .QN(wb_dat_o[30]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[29]  ( .D(n364), .CLK(wb_clk_i), 
        .SETN(n388), .RESETN(n371), .QN(wb_dat_o[29]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[28]  ( .D(n363), .CLK(wb_clk_i), 
        .SETN(n388), .RESETN(n371), .QN(wb_dat_o[28]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[27]  ( .D(n362), .CLK(wb_clk_i), 
        .SETN(n388), .RESETN(n371), .QN(wb_dat_o[27]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[26]  ( .D(n361), .CLK(wb_clk_i), 
        .SETN(n388), .RESETN(n371), .QN(wb_dat_o[26]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[25]  ( .D(n360), .CLK(wb_clk_i), 
        .SETN(n388), .RESETN(n371), .QN(wb_dat_o[25]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[24]  ( .D(n359), .CLK(wb_clk_i), 
        .SETN(n388), .RESETN(n371), .QN(wb_dat_o[24]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[23]  ( .D(n358), .CLK(wb_clk_i), 
        .SETN(n388), .RESETN(n371), .QN(wb_dat_o[23]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[22]  ( .D(n357), .CLK(wb_clk_i), 
        .SETN(n388), .RESETN(n371), .QN(wb_dat_o[22]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[21]  ( .D(n356), .CLK(wb_clk_i), 
        .SETN(n388), .RESETN(n371), .QN(wb_dat_o[21]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[20]  ( .D(n355), .CLK(wb_clk_i), 
        .SETN(n388), .RESETN(n371), .QN(wb_dat_o[20]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[19]  ( .D(n354), .CLK(wb_clk_i), 
        .SETN(n388), .RESETN(n371), .QN(wb_dat_o[19]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[18]  ( .D(n353), .CLK(wb_clk_i), 
        .SETN(n388), .RESETN(n371), .QN(wb_dat_o[18]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[17]  ( .D(n352), .CLK(wb_clk_i), 
        .SETN(n388), .RESETN(n371), .QN(wb_dat_o[17]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[16]  ( .D(n351), .CLK(wb_clk_i), 
        .SETN(n388), .RESETN(n371), .QN(wb_dat_o[16]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[10]  ( .D(n350), .CLK(wb_clk_i), 
        .SETN(n388), .RESETN(n371), .QN(wb_dat_o[10]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[1]  ( .D(n349), .CLK(wb_clk_i), .SETN(
        n388), .RESETN(n371), .QN(wb_dat_o[1]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[7]  ( .D(n348), .CLK(wb_clk_i), .SETN(
        n388), .RESETN(n371), .QN(wb_dat_o[7]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[6]  ( .D(n347), .CLK(wb_clk_i), .SETN(
        n388), .RESETN(n371), .QN(wb_dat_o[6]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[5]  ( .D(n346), .CLK(wb_clk_i), .SETN(
        n388), .RESETN(n371), .QN(wb_dat_o[5]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[4]  ( .D(n345), .CLK(wb_clk_i), .SETN(
        n388), .RESETN(n371), .QN(wb_dat_o[4]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[3]  ( .D(n344), .CLK(wb_clk_i), .SETN(
        n388), .RESETN(n371), .QN(wb_dat_o[3]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[2]  ( .D(n343), .CLK(wb_clk_i), .SETN(
        n388), .RESETN(n371), .QN(wb_dat_o[2]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[0]  ( .D(n342), .CLK(wb_clk_i), .SETN(
        n388), .RESETN(n371), .QN(wb_dat_o[0]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[9]  ( .D(n341), .CLK(wb_clk_i), .SETN(
        n388), .RESETN(n371), .QN(wb_dat_o[9]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[8]  ( .D(n340), .CLK(wb_clk_i), .SETN(
        n388), .RESETN(n371), .QN(wb_dat_o[8]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[15]  ( .D(n339), .CLK(wb_clk_i), 
        .SETN(n388), .RESETN(n371), .QN(wb_dat_o[15]) );
  DFFASRHQNx1_ASAP7_75t_L \wb_dat_o_reg[14]  ( .D(n338), .CLK(wb_clk_i), 
        .SETN(n388), .RESETN(n371), .QN(wb_dat_o[14]) );
  DFFASRHQNx1_ASAP7_75t_L wb_int_o_reg ( .D(n337), .CLK(wb_clk_i), .SETN(n388), 
        .RESETN(n371), .QN(wb_int_o) );
  DFFASRHQNx1_ASAP7_75t_L \ctrl_reg[13]  ( .D(n336), .CLK(wb_clk_i), .SETN(
        n388), .RESETN(n371), .QN(ctrl[13]) );
  DFFASRHQNx1_ASAP7_75t_L \ctrl_reg[12]  ( .D(n335), .CLK(wb_clk_i), .SETN(
        n388), .RESETN(n371), .QN(ctrl[12]) );
  DFFASRHQNx1_ASAP7_75t_L \ctrl_reg[10]  ( .D(n334), .CLK(wb_clk_i), .SETN(
        n388), .RESETN(n371), .QN(ctrl[10]) );
  DFFASRHQNx1_ASAP7_75t_L \ctrl_reg[9]  ( .D(n333), .CLK(wb_clk_i), .SETN(n388), .RESETN(n371), .QN(ctrl[9]) );
  DFFASRHQNx1_ASAP7_75t_L \ctrl_reg[11]  ( .D(n332), .CLK(wb_clk_i), .SETN(
        n388), .RESETN(n371), .QN(ctrl[11]) );
  DFFASRHQNx1_ASAP7_75t_L \ss_reg[7]  ( .D(n331), .CLK(wb_clk_i), .SETN(n388), 
        .RESETN(n371), .QN(ss[7]) );
  DFFASRHQNx1_ASAP7_75t_L \ss_reg[6]  ( .D(n330), .CLK(wb_clk_i), .SETN(n388), 
        .RESETN(n371), .QN(ss[6]) );
  DFFASRHQNx1_ASAP7_75t_L \ss_reg[5]  ( .D(n329), .CLK(wb_clk_i), .SETN(n388), 
        .RESETN(n371), .QN(ss[5]) );
  DFFASRHQNx1_ASAP7_75t_L \ss_reg[4]  ( .D(n328), .CLK(wb_clk_i), .SETN(n388), 
        .RESETN(n371), .QN(ss[4]) );
  DFFASRHQNx1_ASAP7_75t_L \ss_reg[3]  ( .D(n327), .CLK(wb_clk_i), .SETN(n388), 
        .RESETN(n371), .QN(ss[3]) );
  DFFASRHQNx1_ASAP7_75t_L \ss_reg[2]  ( .D(n326), .CLK(wb_clk_i), .SETN(n388), 
        .RESETN(n371), .QN(ss[2]) );
  DFFASRHQNx1_ASAP7_75t_L \ss_reg[1]  ( .D(n325), .CLK(wb_clk_i), .SETN(n388), 
        .RESETN(n371), .QN(ss[1]) );
  DFFASRHQNx1_ASAP7_75t_L \ss_reg[0]  ( .D(n324), .CLK(wb_clk_i), .SETN(n388), 
        .RESETN(n371), .QN(ss[0]) );
  DFFASRHQNx1_ASAP7_75t_L \ctrl_reg[8]  ( .D(n322), .CLK(wb_clk_i), .SETN(n388), .RESETN(n371), .QN(ctrl[8]) );
  DFFASRHQNx1_ASAP7_75t_L \ctrl_reg[0]  ( .D(n323), .CLK(wb_clk_i), .SETN(n388), .RESETN(n371), .QN(ctrl[0]) );
  DFFASRHQNx1_ASAP7_75t_L \divider_reg[7]  ( .D(n321), .CLK(wb_clk_i), .SETN(
        n388), .RESETN(n371), .QN(divider[7]) );
  DFFASRHQNx1_ASAP7_75t_L \divider_reg[6]  ( .D(n320), .CLK(wb_clk_i), .SETN(
        n388), .RESETN(n371), .QN(divider[6]) );
  DFFASRHQNx1_ASAP7_75t_L \divider_reg[5]  ( .D(n319), .CLK(wb_clk_i), .SETN(
        n388), .RESETN(n371), .QN(divider[5]) );
  DFFASRHQNx1_ASAP7_75t_L \divider_reg[4]  ( .D(n318), .CLK(wb_clk_i), .SETN(
        n388), .RESETN(n371), .QN(divider[4]) );
  DFFASRHQNx1_ASAP7_75t_L \divider_reg[3]  ( .D(n317), .CLK(wb_clk_i), .SETN(
        n388), .RESETN(n371), .QN(divider[3]) );
  DFFASRHQNx1_ASAP7_75t_L \divider_reg[2]  ( .D(n316), .CLK(wb_clk_i), .SETN(
        n388), .RESETN(n371), .QN(divider[2]) );
  DFFASRHQNx1_ASAP7_75t_L \divider_reg[1]  ( .D(n315), .CLK(wb_clk_i), .SETN(
        n388), .RESETN(n371), .QN(divider[1]) );
  DFFASRHQNx1_ASAP7_75t_L \divider_reg[0]  ( .D(n314), .CLK(wb_clk_i), .SETN(
        n388), .RESETN(n371), .QN(divider[0]) );
  DFFASRHQNx1_ASAP7_75t_L \divider_reg[15]  ( .D(n313), .CLK(wb_clk_i), .SETN(
        n388), .RESETN(n371), .QN(divider[15]) );
  DFFASRHQNx1_ASAP7_75t_L \divider_reg[14]  ( .D(n312), .CLK(wb_clk_i), .SETN(
        n388), .RESETN(n371), .QN(divider[14]) );
  DFFASRHQNx1_ASAP7_75t_L \divider_reg[13]  ( .D(n311), .CLK(wb_clk_i), .SETN(
        n388), .RESETN(n371), .QN(divider[13]) );
  DFFASRHQNx1_ASAP7_75t_L \divider_reg[12]  ( .D(n310), .CLK(wb_clk_i), .SETN(
        n388), .RESETN(n371), .QN(divider[12]) );
  DFFASRHQNx1_ASAP7_75t_L \divider_reg[11]  ( .D(n309), .CLK(wb_clk_i), .SETN(
        n388), .RESETN(n371), .QN(divider[11]) );
  DFFASRHQNx1_ASAP7_75t_L \divider_reg[10]  ( .D(n308), .CLK(wb_clk_i), .SETN(
        n388), .RESETN(n371), .QN(divider[10]) );
  DFFASRHQNx1_ASAP7_75t_L \divider_reg[9]  ( .D(n307), .CLK(wb_clk_i), .SETN(
        n388), .RESETN(n371), .QN(divider[9]) );
  DFFASRHQNx1_ASAP7_75t_L \divider_reg[8]  ( .D(n306), .CLK(wb_clk_i), .SETN(
        n388), .RESETN(n371), .QN(divider[8]) );
  DFFASRHQNx1_ASAP7_75t_L \ctrl_reg[7]  ( .D(n305), .CLK(wb_clk_i), .SETN(n388), .RESETN(n371), .QN(ctrl[7]) );
  DFFASRHQNx1_ASAP7_75t_L \ctrl_reg[5]  ( .D(n304), .CLK(wb_clk_i), .SETN(n388), .RESETN(n371), .QN(ctrl[5]) );
  DFFASRHQNx1_ASAP7_75t_L \ctrl_reg[6]  ( .D(n303), .CLK(wb_clk_i), .SETN(n388), .RESETN(n371), .QN(ctrl[6]) );
  DFFASRHQNx1_ASAP7_75t_L \ctrl_reg[4]  ( .D(n302), .CLK(wb_clk_i), .SETN(n388), .RESETN(n371), .QN(ctrl[4]) );
  DFFASRHQNx1_ASAP7_75t_L \ctrl_reg[2]  ( .D(n301), .CLK(wb_clk_i), .SETN(n388), .RESETN(n371), .QN(ctrl[2]) );
  DFFASRHQNx1_ASAP7_75t_L \ctrl_reg[1]  ( .D(n300), .CLK(wb_clk_i), .SETN(n388), .RESETN(n371), .QN(ctrl[1]) );
  DFFASRHQNx1_ASAP7_75t_L \ctrl_reg[3]  ( .D(n299), .CLK(wb_clk_i), .SETN(n388), .RESETN(n371), .QN(ctrl[3]) );
  TIEHIx1_ASAP7_75t_L U337 ( .H(n371) );
  OR2x2_ASAP7_75t_L U338 ( .A(n391), .B(n392), .Y(n298) );
  AOI22xp5_ASAP7_75t_L U339 ( .A1(n243), .A2(ctrl[3]), .B1(wb_dat_i[3]), .B2(
        n383), .Y(n299) );
  AOI22xp5_ASAP7_75t_L U340 ( .A1(n243), .A2(ctrl[1]), .B1(wb_dat_i[1]), .B2(
        n383), .Y(n300) );
  AOI22xp5_ASAP7_75t_L U341 ( .A1(n243), .A2(ctrl[2]), .B1(wb_dat_i[2]), .B2(
        n383), .Y(n301) );
  AOI22xp5_ASAP7_75t_L U342 ( .A1(n243), .A2(ctrl[4]), .B1(wb_dat_i[4]), .B2(
        n383), .Y(n302) );
  AOI22xp5_ASAP7_75t_L U343 ( .A1(n243), .A2(ctrl[6]), .B1(wb_dat_i[6]), .B2(
        n383), .Y(n303) );
  AOI22xp5_ASAP7_75t_L U344 ( .A1(n243), .A2(ctrl[5]), .B1(wb_dat_i[5]), .B2(
        n383), .Y(n304) );
  AOI22xp5_ASAP7_75t_L U345 ( .A1(n243), .A2(ctrl[7]), .B1(wb_dat_i[7]), .B2(
        n383), .Y(n305) );
  AOI22xp5_ASAP7_75t_L U346 ( .A1(wb_dat_i[8]), .A2(n386), .B1(n245), .B2(
        divider[8]), .Y(n306) );
  AOI22xp5_ASAP7_75t_L U347 ( .A1(wb_dat_i[9]), .A2(n386), .B1(n245), .B2(
        divider[9]), .Y(n307) );
  AOI22xp5_ASAP7_75t_L U348 ( .A1(wb_dat_i[10]), .A2(n386), .B1(n245), .B2(
        divider[10]), .Y(n308) );
  AOI22xp5_ASAP7_75t_L U349 ( .A1(wb_dat_i[11]), .A2(n386), .B1(n245), .B2(
        divider[11]), .Y(n309) );
  AOI22xp5_ASAP7_75t_L U350 ( .A1(wb_dat_i[12]), .A2(n386), .B1(n245), .B2(
        divider[12]), .Y(n310) );
  AOI22xp5_ASAP7_75t_L U351 ( .A1(wb_dat_i[13]), .A2(n386), .B1(n245), .B2(
        divider[13]), .Y(n311) );
  AOI22xp5_ASAP7_75t_L U352 ( .A1(wb_dat_i[14]), .A2(n386), .B1(divider[14]), 
        .B2(n245), .Y(n312) );
  AOI22xp5_ASAP7_75t_L U353 ( .A1(wb_dat_i[15]), .A2(n386), .B1(divider[15]), 
        .B2(n245), .Y(n313) );
  AOI22xp5_ASAP7_75t_L U354 ( .A1(wb_dat_i[0]), .A2(n385), .B1(n247), .B2(
        divider[0]), .Y(n314) );
  AOI22xp5_ASAP7_75t_L U355 ( .A1(wb_dat_i[1]), .A2(n385), .B1(n247), .B2(
        divider[1]), .Y(n315) );
  AOI22xp5_ASAP7_75t_L U356 ( .A1(wb_dat_i[2]), .A2(n385), .B1(n247), .B2(
        divider[2]), .Y(n316) );
  AOI22xp5_ASAP7_75t_L U357 ( .A1(wb_dat_i[3]), .A2(n385), .B1(n247), .B2(
        divider[3]), .Y(n317) );
  AOI22xp5_ASAP7_75t_L U358 ( .A1(wb_dat_i[4]), .A2(n385), .B1(n247), .B2(
        divider[4]), .Y(n318) );
  AOI22xp5_ASAP7_75t_L U359 ( .A1(wb_dat_i[5]), .A2(n385), .B1(n247), .B2(
        divider[5]), .Y(n319) );
  AOI22xp5_ASAP7_75t_L U360 ( .A1(wb_dat_i[6]), .A2(n385), .B1(n247), .B2(
        divider[6]), .Y(n320) );
  AOI22xp5_ASAP7_75t_L U361 ( .A1(wb_dat_i[7]), .A2(n385), .B1(n247), .B2(
        divider[7]), .Y(n321) );
  AOI32xp33_ASAP7_75t_L U362 ( .A1(ctrl[8]), .A2(n241), .A3(n242), .B1(n384), 
        .B2(wb_dat_i[8]), .Y(n322) );
  AOI21xp5_ASAP7_75t_L U363 ( .A1(wb_dat_i[0]), .A2(n383), .B(ctrl[0]), .Y(
        n323) );
  AOI22xp5_ASAP7_75t_L U364 ( .A1(n382), .A2(wb_dat_i[0]), .B1(n239), .B2(
        ss[0]), .Y(n324) );
  AOI22xp5_ASAP7_75t_L U365 ( .A1(n382), .A2(wb_dat_i[1]), .B1(n239), .B2(
        ss[1]), .Y(n325) );
  AOI22xp5_ASAP7_75t_L U366 ( .A1(n382), .A2(wb_dat_i[2]), .B1(n239), .B2(
        ss[2]), .Y(n326) );
  AOI22xp5_ASAP7_75t_L U367 ( .A1(n382), .A2(wb_dat_i[3]), .B1(n239), .B2(
        ss[3]), .Y(n327) );
  AOI22xp5_ASAP7_75t_L U368 ( .A1(n382), .A2(wb_dat_i[4]), .B1(n239), .B2(
        ss[4]), .Y(n328) );
  AOI22xp5_ASAP7_75t_L U369 ( .A1(n382), .A2(wb_dat_i[5]), .B1(n239), .B2(
        ss[5]), .Y(n329) );
  AOI22xp5_ASAP7_75t_L U370 ( .A1(n382), .A2(wb_dat_i[6]), .B1(n239), .B2(
        ss[6]), .Y(n330) );
  AOI22xp5_ASAP7_75t_L U371 ( .A1(n382), .A2(wb_dat_i[7]), .B1(n239), .B2(
        ss[7]), .Y(n331) );
  AOI22xp5_ASAP7_75t_L U372 ( .A1(n241), .A2(ctrl[11]), .B1(n384), .B2(
        wb_dat_i[11]), .Y(n332) );
  AOI22xp5_ASAP7_75t_L U373 ( .A1(n241), .A2(ctrl[9]), .B1(n384), .B2(
        wb_dat_i[9]), .Y(n333) );
  AOI22xp5_ASAP7_75t_L U374 ( .A1(n241), .A2(ctrl[10]), .B1(n384), .B2(
        wb_dat_i[10]), .Y(n334) );
  AOI22xp5_ASAP7_75t_L U375 ( .A1(n241), .A2(ctrl[12]), .B1(n384), .B2(
        wb_dat_i[12]), .Y(n335) );
  AOI22xp5_ASAP7_75t_L U376 ( .A1(n241), .A2(ctrl[13]), .B1(n384), .B2(
        wb_dat_i[13]), .Y(n336) );
  AOI22xp5_ASAP7_75t_L U377 ( .A1(wb_int_o), .A2(n393), .B1(n387), .B2(
        ctrl[12]), .Y(n337) );
  AND2x2_ASAP7_75t_L U378 ( .A(n224), .B(n225), .Y(n338) );
  AND2x2_ASAP7_75t_L U379 ( .A(n222), .B(n223), .Y(n339) );
  AND2x2_ASAP7_75t_L U380 ( .A(n166), .B(n167), .Y(n340) );
  AND2x2_ASAP7_75t_L U381 ( .A(n160), .B(n161), .Y(n341) );
  AND3x1_ASAP7_75t_L U382 ( .A(n234), .B(n235), .C(n236), .Y(n342) );
  AND3x1_ASAP7_75t_L U383 ( .A(n188), .B(n189), .C(n190), .Y(n343) );
  AND3x1_ASAP7_75t_L U384 ( .A(n181), .B(n182), .C(n183), .Y(n344) );
  AND3x1_ASAP7_75t_L U385 ( .A(n178), .B(n179), .C(n180), .Y(n345) );
  AND3x1_ASAP7_75t_L U386 ( .A(n175), .B(n176), .C(n177), .Y(n346) );
  AND3x1_ASAP7_75t_L U387 ( .A(n172), .B(n173), .C(n174), .Y(n347) );
  AND3x1_ASAP7_75t_L U388 ( .A(n168), .B(n169), .C(n170), .Y(n348) );
  AND3x1_ASAP7_75t_L U389 ( .A(n211), .B(n212), .C(n213), .Y(n349) );
  AND2x2_ASAP7_75t_L U390 ( .A(n232), .B(n233), .Y(n350) );
  AND2x2_ASAP7_75t_L U391 ( .A(n220), .B(n221), .Y(n351) );
  AND2x2_ASAP7_75t_L U392 ( .A(n218), .B(n219), .Y(n352) );
  AND2x2_ASAP7_75t_L U393 ( .A(n216), .B(n217), .Y(n353) );
  AND2x2_ASAP7_75t_L U394 ( .A(n214), .B(n215), .Y(n354) );
  AND2x2_ASAP7_75t_L U395 ( .A(n209), .B(n210), .Y(n355) );
  AND2x2_ASAP7_75t_L U396 ( .A(n207), .B(n208), .Y(n356) );
  AND2x2_ASAP7_75t_L U397 ( .A(n205), .B(n206), .Y(n357) );
  AND2x2_ASAP7_75t_L U398 ( .A(n203), .B(n204), .Y(n358) );
  AND2x2_ASAP7_75t_L U399 ( .A(n201), .B(n202), .Y(n359) );
  AND2x2_ASAP7_75t_L U400 ( .A(n199), .B(n200), .Y(n360) );
  AND2x2_ASAP7_75t_L U401 ( .A(n197), .B(n198), .Y(n361) );
  AND2x2_ASAP7_75t_L U402 ( .A(n195), .B(n196), .Y(n362) );
  AND2x2_ASAP7_75t_L U403 ( .A(n193), .B(n194), .Y(n363) );
  AND2x2_ASAP7_75t_L U404 ( .A(n191), .B(n192), .Y(n364) );
  AND2x2_ASAP7_75t_L U405 ( .A(n186), .B(n187), .Y(n365) );
  AND2x2_ASAP7_75t_L U406 ( .A(n184), .B(n185), .Y(n366) );
  AND2x2_ASAP7_75t_L U407 ( .A(n230), .B(n231), .Y(n367) );
  AND2x2_ASAP7_75t_L U408 ( .A(n228), .B(n229), .Y(n368) );
  AND2x2_ASAP7_75t_L U409 ( .A(n226), .B(n227), .Y(n369) );
  NAND3xp33_ASAP7_75t_L U410 ( .A(wb_stb_i), .B(n393), .C(wb_cyc_i), .Y(n370)
         );
  INVx2_ASAP7_75t_L U411 ( .A(wb_rst_i), .Y(n388) );
  HB1xp67_ASAP7_75t_L U412 ( .A(n389), .Y(n374) );
  HB1xp67_ASAP7_75t_L U413 ( .A(n389), .Y(n373) );
  HB1xp67_ASAP7_75t_L U414 ( .A(n389), .Y(n372) );
  INVx1_ASAP7_75t_L U415 ( .A(n298), .Y(n378) );
  HB1xp67_ASAP7_75t_L U416 ( .A(n390), .Y(n376) );
  HB1xp67_ASAP7_75t_L U417 ( .A(n390), .Y(n377) );
  HB1xp67_ASAP7_75t_L U418 ( .A(n390), .Y(n375) );
  NOR2xp33_ASAP7_75t_L U419 ( .A(n238), .B(n248), .Y(\_0_net_[0] ) );
  NOR2xp33_ASAP7_75t_L U420 ( .A(n237), .B(n248), .Y(\_0_net_[1] ) );
  NOR2xp33_ASAP7_75t_L U421 ( .A(n380), .B(n248), .Y(\_0_net_[2] ) );
  INVx1_ASAP7_75t_L U422 ( .A(n379), .Y(n380) );
  NOR2xp33_ASAP7_75t_L U423 ( .A(wb_adr_i[3]), .B(wb_adr_i[4]), .Y(n250) );
  NOR3xp33_ASAP7_75t_L U424 ( .A(n248), .B(wb_adr_i[4]), .C(n298), .Y(
        \_0_net_[3] ) );
  HB1xp67_ASAP7_75t_L U425 ( .A(n164), .Y(n379) );
  NOR3xp33_ASAP7_75t_L U426 ( .A(wb_adr_i[2]), .B(wb_adr_i[4]), .C(n391), .Y(
        n164) );
  NOR2xp33_ASAP7_75t_L U427 ( .A(n248), .B(tip), .Y(n240) );
  NAND2xp5_ASAP7_75t_L U428 ( .A(n246), .B(wb_sel_i[1]), .Y(n245) );
  NAND2xp5_ASAP7_75t_L U429 ( .A(n246), .B(wb_sel_i[0]), .Y(n247) );
  NAND4xp25_ASAP7_75t_L U430 ( .A(wb_sel_i[0]), .B(n240), .C(n171), .D(n392), 
        .Y(n239) );
  AND3x1_ASAP7_75t_L U431 ( .A(n392), .B(n391), .C(wb_adr_i[4]), .Y(n163) );
  AND2x2_ASAP7_75t_L U432 ( .A(wb_adr_i[4]), .B(wb_adr_i[2]), .Y(n162) );
  AND2x2_ASAP7_75t_L U433 ( .A(wb_adr_i[3]), .B(wb_adr_i[4]), .Y(n171) );
  TIELOx1_ASAP7_75t_L U434 ( .L(\*Logic0* ) );
  INVx1_ASAP7_75t_L U435 ( .A(tip), .Y(n381) );
  INVx1_ASAP7_75t_L U436 ( .A(n239), .Y(n382) );
  INVx1_ASAP7_75t_L U437 ( .A(n243), .Y(n383) );
  INVx1_ASAP7_75t_L U438 ( .A(n241), .Y(n384) );
  INVx1_ASAP7_75t_L U439 ( .A(n247), .Y(n385) );
  INVx1_ASAP7_75t_L U440 ( .A(n245), .Y(n386) );
  INVx1_ASAP7_75t_L U441 ( .A(n242), .Y(n387) );
  INVx1_ASAP7_75t_L U442 ( .A(n238), .Y(n389) );
  INVx1_ASAP7_75t_L U443 ( .A(n237), .Y(n390) );
  INVx1_ASAP7_75t_L U444 ( .A(wb_adr_i[3]), .Y(n391) );
  INVx1_ASAP7_75t_L U445 ( .A(wb_adr_i[2]), .Y(n392) );
  INVx1_ASAP7_75t_L U446 ( .A(wb_ack_o), .Y(n393) );
  INVx1_ASAP7_75t_L \clgen/U39  ( .A(\clgen/n49 ), .Y(\clgen/n26 ) );
  INVx1_ASAP7_75t_L \clgen/U38  ( .A(wb_rst_i), .Y(\clgen/n25 ) );
  INVx1_ASAP7_75t_L \clgen/U37  ( .A(sclk_pad_o), .Y(\clgen/n24 ) );
  INVx1_ASAP7_75t_L \clgen/U36  ( .A(\clgen/cnt [0]), .Y(\clgen/n23 ) );
  INVx1_ASAP7_75t_L \clgen/U35  ( .A(tip), .Y(\clgen/n21 ) );
  INVx1_ASAP7_75t_L \clgen/U34  ( .A(\clgen/n61 ), .Y(\clgen/n20 ) );
  INVx1_ASAP7_75t_L \clgen/U33  ( .A(\clgen/N41 ), .Y(\clgen/n19 ) );
  NOR4xp25_ASAP7_75t_L \clgen/U32  ( .A(divider[9]), .B(divider[8]), .C(
        divider[7]), .D(divider[6]), .Y(\clgen/n54 ) );
  NOR4xp25_ASAP7_75t_L \clgen/U31  ( .A(divider[1]), .B(divider[15]), .C(
        divider[14]), .D(divider[13]), .Y(\clgen/n52 ) );
  NOR4xp25_ASAP7_75t_L \clgen/U30  ( .A(divider[12]), .B(divider[11]), .C(
        divider[10]), .D(divider[0]), .Y(\clgen/n51 ) );
  NAND4xp25_ASAP7_75t_L \clgen/U29  ( .A(\clgen/n51 ), .B(\clgen/n52 ), .C(
        \clgen/n53 ), .D(\clgen/n54 ), .Y(\clgen/n49 ) );
  NOR4xp25_ASAP7_75t_L \clgen/U28  ( .A(divider[5]), .B(divider[4]), .C(
        divider[3]), .D(divider[2]), .Y(\clgen/n53 ) );
  NOR4xp25_ASAP7_75t_L \clgen/U27  ( .A(\clgen/cnt [5]), .B(\clgen/cnt [4]), 
        .C(\clgen/cnt [3]), .D(\clgen/cnt [2]), .Y(\clgen/n59 ) );
  NOR4xp25_ASAP7_75t_L \clgen/U26  ( .A(\clgen/cnt [9]), .B(\clgen/cnt [8]), 
        .C(\clgen/cnt [7]), .D(\clgen/cnt [6]), .Y(\clgen/n60 ) );
  NOR3xp33_ASAP7_75t_L \clgen/U25  ( .A(\clgen/cnt [10]), .B(\clgen/cnt [12]), 
        .C(\clgen/cnt [11]), .Y(\clgen/n57 ) );
  NOR4xp25_ASAP7_75t_L \clgen/U24  ( .A(\clgen/cnt [1]), .B(\clgen/cnt [15]), 
        .C(\clgen/cnt [14]), .D(\clgen/cnt [13]), .Y(\clgen/n58 ) );
  NAND2xp5_ASAP7_75t_L \clgen/U23  ( .A(tip), .B(\clgen/n46 ), .Y(\clgen/n56 )
         );
  NOR2xp33_ASAP7_75t_L \clgen/U22  ( .A(\clgen/n21 ), .B(\clgen/n46 ), .Y(
        \clgen/n47 ) );
  INVx1_ASAP7_75t_L \clgen/U21  ( .A(\clgen/n56 ), .Y(\clgen/n22 ) );
  OA21x2_ASAP7_75t_L \clgen/U20  ( .A1(\clgen/n45 ), .A2(\clgen/n48 ), .B(
        \clgen/n50 ), .Y(\clgen/n17 ) );
  AOI22xp5_ASAP7_75t_L \clgen/U19  ( .A1(divider[0]), .A2(\clgen/n56 ), .B1(
        \clgen/N5 ), .B2(\clgen/n22 ), .Y(\clgen/n16 ) );
  AOI22xp5_ASAP7_75t_L \clgen/U18  ( .A1(divider[1]), .A2(\clgen/n56 ), .B1(
        \clgen/N6 ), .B2(\clgen/n22 ), .Y(\clgen/n15 ) );
  AOI22xp5_ASAP7_75t_L \clgen/U17  ( .A1(divider[2]), .A2(\clgen/n56 ), .B1(
        \clgen/N7 ), .B2(\clgen/n22 ), .Y(\clgen/n14 ) );
  AOI22xp5_ASAP7_75t_L \clgen/U16  ( .A1(divider[3]), .A2(\clgen/n56 ), .B1(
        \clgen/N8 ), .B2(\clgen/n22 ), .Y(\clgen/n13 ) );
  AOI22xp5_ASAP7_75t_L \clgen/U15  ( .A1(divider[4]), .A2(\clgen/n56 ), .B1(
        \clgen/N9 ), .B2(\clgen/n22 ), .Y(\clgen/n12 ) );
  AOI22xp5_ASAP7_75t_L \clgen/U14  ( .A1(divider[5]), .A2(\clgen/n56 ), .B1(
        \clgen/N10 ), .B2(\clgen/n22 ), .Y(\clgen/n11 ) );
  AOI22xp5_ASAP7_75t_L \clgen/U13  ( .A1(divider[6]), .A2(\clgen/n56 ), .B1(
        \clgen/N11 ), .B2(\clgen/n22 ), .Y(\clgen/n10 ) );
  AOI22xp5_ASAP7_75t_L \clgen/U12  ( .A1(divider[7]), .A2(\clgen/n56 ), .B1(
        \clgen/N12 ), .B2(\clgen/n22 ), .Y(\clgen/n9 ) );
  AOI22xp5_ASAP7_75t_L \clgen/U11  ( .A1(divider[8]), .A2(\clgen/n56 ), .B1(
        \clgen/N13 ), .B2(\clgen/n22 ), .Y(\clgen/n8 ) );
  AOI22xp5_ASAP7_75t_L \clgen/U10  ( .A1(divider[9]), .A2(\clgen/n56 ), .B1(
        \clgen/N14 ), .B2(\clgen/n22 ), .Y(\clgen/n7 ) );
  AOI22xp5_ASAP7_75t_L \clgen/U9  ( .A1(divider[10]), .A2(\clgen/n56 ), .B1(
        \clgen/N15 ), .B2(\clgen/n22 ), .Y(\clgen/n6 ) );
  AOI22xp5_ASAP7_75t_L \clgen/U8  ( .A1(divider[11]), .A2(\clgen/n56 ), .B1(
        \clgen/N16 ), .B2(\clgen/n22 ), .Y(\clgen/n5 ) );
  AOI22xp5_ASAP7_75t_L \clgen/U7  ( .A1(divider[12]), .A2(\clgen/n56 ), .B1(
        \clgen/N17 ), .B2(\clgen/n22 ), .Y(\clgen/n4 ) );
  AOI22xp5_ASAP7_75t_L \clgen/U6  ( .A1(divider[13]), .A2(\clgen/n56 ), .B1(
        \clgen/N18 ), .B2(\clgen/n22 ), .Y(\clgen/n3 ) );
  AOI22xp5_ASAP7_75t_L \clgen/U5  ( .A1(divider[14]), .A2(\clgen/n56 ), .B1(
        \clgen/N19 ), .B2(\clgen/n22 ), .Y(\clgen/n2 ) );
  AOI22xp5_ASAP7_75t_L \clgen/U4  ( .A1(divider[15]), .A2(\clgen/n56 ), .B1(
        \clgen/N20 ), .B2(\clgen/n22 ), .Y(\clgen/n1 ) );
  TIEHIx1_ASAP7_75t_L \clgen/U3  ( .H(\clgen/n18 ) );
  DFFASRHQNx1_ASAP7_75t_L \clgen/clk_out_reg  ( .D(\clgen/n20 ), .CLK(wb_clk_i), .SETN(\clgen/n25 ), .RESETN(\clgen/n18 ), .QN(sclk_pad_o) );
  DFFASRHQNx1_ASAP7_75t_L \clgen/neg_edge_reg  ( .D(\clgen/n19 ), .CLK(
        wb_clk_i), .SETN(\clgen/n25 ), .RESETN(\clgen/n18 ), .QN(neg_edge) );
  DFFASRHQNx1_ASAP7_75t_L \clgen/pos_edge_reg  ( .D(\clgen/n17 ), .CLK(
        wb_clk_i), .SETN(\clgen/n25 ), .RESETN(\clgen/n18 ), .QN(pos_edge) );
  DFFASRHQNx1_ASAP7_75t_L \clgen/cnt_reg[4]  ( .D(\clgen/n12 ), .CLK(wb_clk_i), 
        .SETN(\clgen/n18 ), .RESETN(\clgen/n25 ), .QN(\clgen/cnt [4]) );
  AND4x1_ASAP7_75t_L \clgen/U81  ( .A(\clgen/n57 ), .B(\clgen/n58 ), .C(
        \clgen/n59 ), .D(\clgen/n60 ), .Y(\clgen/n55 ) );
  A2O1A1Ixp33_ASAP7_75t_L \clgen/U64  ( .A1(ctrl[8]), .A2(\clgen/n21 ), .B(
        sclk_pad_o), .C(\clgen/n26 ), .Y(\clgen/n50 ) );
  OAI32xp33_ASAP7_75t_L \clgen/U63  ( .A1(\clgen/n48 ), .A2(\clgen/n21 ), .A3(
        \clgen/n24 ), .B1(\clgen/n45 ), .B2(\clgen/n49 ), .Y(\clgen/N41 ) );
  OAI32xp33_ASAP7_75t_L \clgen/U62  ( .A1(\clgen/n45 ), .A2(last_bit), .A3(
        \clgen/n46 ), .B1(\clgen/n47 ), .B2(\clgen/n24 ), .Y(\clgen/n61 ) );
  NAND2xp5_ASAP7_75t_L \clgen/U52  ( .A(\clgen/n55 ), .B(\clgen/n23 ), .Y(
        \clgen/n46 ) );
  NAND2xp5_ASAP7_75t_L \clgen/U50  ( .A(tip), .B(\clgen/n24 ), .Y(\clgen/n45 )
         );
  NAND2xp5_ASAP7_75t_L \clgen/U49  ( .A(\clgen/cnt [0]), .B(\clgen/n55 ), .Y(
        \clgen/n48 ) );
  DFFASRHQNx1_ASAP7_75t_L \clgen/cnt_reg[14]  ( .D(\clgen/n2 ), .CLK(wb_clk_i), 
        .SETN(\clgen/n18 ), .RESETN(\clgen/n25 ), .QN(\clgen/cnt [14]) );
  DFFASRHQNx1_ASAP7_75t_L \clgen/cnt_reg[13]  ( .D(\clgen/n3 ), .CLK(wb_clk_i), 
        .SETN(\clgen/n18 ), .RESETN(\clgen/n25 ), .QN(\clgen/cnt [13]) );
  DFFASRHQNx1_ASAP7_75t_L \clgen/cnt_reg[12]  ( .D(\clgen/n4 ), .CLK(wb_clk_i), 
        .SETN(\clgen/n18 ), .RESETN(\clgen/n25 ), .QN(\clgen/cnt [12]) );
  DFFASRHQNx1_ASAP7_75t_L \clgen/cnt_reg[11]  ( .D(\clgen/n5 ), .CLK(wb_clk_i), 
        .SETN(\clgen/n18 ), .RESETN(\clgen/n25 ), .QN(\clgen/cnt [11]) );
  DFFASRHQNx1_ASAP7_75t_L \clgen/cnt_reg[10]  ( .D(\clgen/n6 ), .CLK(wb_clk_i), 
        .SETN(\clgen/n18 ), .RESETN(\clgen/n25 ), .QN(\clgen/cnt [10]) );
  DFFASRHQNx1_ASAP7_75t_L \clgen/cnt_reg[9]  ( .D(\clgen/n7 ), .CLK(wb_clk_i), 
        .SETN(\clgen/n18 ), .RESETN(\clgen/n25 ), .QN(\clgen/cnt [9]) );
  DFFASRHQNx1_ASAP7_75t_L \clgen/cnt_reg[8]  ( .D(\clgen/n8 ), .CLK(wb_clk_i), 
        .SETN(\clgen/n18 ), .RESETN(\clgen/n25 ), .QN(\clgen/cnt [8]) );
  DFFASRHQNx1_ASAP7_75t_L \clgen/cnt_reg[7]  ( .D(\clgen/n9 ), .CLK(wb_clk_i), 
        .SETN(\clgen/n18 ), .RESETN(\clgen/n25 ), .QN(\clgen/cnt [7]) );
  DFFASRHQNx1_ASAP7_75t_L \clgen/cnt_reg[6]  ( .D(\clgen/n10 ), .CLK(wb_clk_i), 
        .SETN(\clgen/n18 ), .RESETN(\clgen/n25 ), .QN(\clgen/cnt [6]) );
  DFFASRHQNx1_ASAP7_75t_L \clgen/cnt_reg[5]  ( .D(\clgen/n11 ), .CLK(wb_clk_i), 
        .SETN(\clgen/n18 ), .RESETN(\clgen/n25 ), .QN(\clgen/cnt [5]) );
  DFFASRHQNx1_ASAP7_75t_L \clgen/cnt_reg[3]  ( .D(\clgen/n13 ), .CLK(wb_clk_i), 
        .SETN(\clgen/n18 ), .RESETN(\clgen/n25 ), .QN(\clgen/cnt [3]) );
  DFFASRHQNx1_ASAP7_75t_L \clgen/cnt_reg[2]  ( .D(\clgen/n14 ), .CLK(wb_clk_i), 
        .SETN(\clgen/n18 ), .RESETN(\clgen/n25 ), .QN(\clgen/cnt [2]) );
  DFFASRHQNx1_ASAP7_75t_L \clgen/cnt_reg[1]  ( .D(\clgen/n15 ), .CLK(wb_clk_i), 
        .SETN(\clgen/n18 ), .RESETN(\clgen/n25 ), .QN(\clgen/cnt [1]) );
  DFFASRHQNx1_ASAP7_75t_L \clgen/cnt_reg[15]  ( .D(\clgen/n1 ), .CLK(wb_clk_i), 
        .SETN(\clgen/n18 ), .RESETN(\clgen/n25 ), .QN(\clgen/cnt [15]) );
  DFFASRHQNx1_ASAP7_75t_L \clgen/cnt_reg[0]  ( .D(\clgen/n16 ), .CLK(wb_clk_i), 
        .SETN(\clgen/n18 ), .RESETN(\clgen/n25 ), .QN(\clgen/cnt [0]) );
  NOR2xp33_ASAP7_75t_L \clgen/sub_80/U42  ( .A(\clgen/cnt [1]), .B(
        \clgen/cnt [0]), .Y(\clgen/sub_80/n22 ) );
  NOR2xp33_ASAP7_75t_L \clgen/sub_80/U41  ( .A(\clgen/sub_80/n11 ), .B(
        \clgen/cnt [2]), .Y(\clgen/sub_80/n21 ) );
  NOR2xp33_ASAP7_75t_L \clgen/sub_80/U40  ( .A(\clgen/sub_80/n10 ), .B(
        \clgen/cnt [3]), .Y(\clgen/sub_80/n20 ) );
  NOR2xp33_ASAP7_75t_L \clgen/sub_80/U39  ( .A(\clgen/sub_80/n9 ), .B(
        \clgen/cnt [4]), .Y(\clgen/sub_80/n19 ) );
  NOR2xp33_ASAP7_75t_L \clgen/sub_80/U38  ( .A(\clgen/sub_80/n8 ), .B(
        \clgen/cnt [5]), .Y(\clgen/sub_80/n18 ) );
  NOR2xp33_ASAP7_75t_L \clgen/sub_80/U37  ( .A(\clgen/sub_80/n7 ), .B(
        \clgen/cnt [6]), .Y(\clgen/sub_80/n17 ) );
  NOR2xp33_ASAP7_75t_L \clgen/sub_80/U36  ( .A(\clgen/sub_80/n6 ), .B(
        \clgen/cnt [7]), .Y(\clgen/sub_80/n16 ) );
  NOR2xp33_ASAP7_75t_L \clgen/sub_80/U35  ( .A(\clgen/sub_80/n5 ), .B(
        \clgen/cnt [8]), .Y(\clgen/sub_80/n15 ) );
  NOR2xp33_ASAP7_75t_L \clgen/sub_80/U34  ( .A(\clgen/sub_80/n4 ), .B(
        \clgen/cnt [9]), .Y(\clgen/sub_80/n14 ) );
  NAND2xp33_ASAP7_75t_L \clgen/sub_80/U33  ( .A(\clgen/sub_80/n14 ), .B(
        \clgen/sub_80/n13 ), .Y(\clgen/sub_80/n27 ) );
  OAI21xp33_ASAP7_75t_L \clgen/sub_80/U32  ( .A1(\clgen/sub_80/n14 ), .A2(
        \clgen/sub_80/n13 ), .B(\clgen/sub_80/n27 ), .Y(\clgen/N15 ) );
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
  AO21x1_ASAP7_75t_L \clgen/sub_80/U21  ( .A1(\clgen/sub_80/n11 ), .A2(
        \clgen/cnt [2]), .B(\clgen/sub_80/n21 ), .Y(\clgen/N7 ) );
  AO21x1_ASAP7_75t_L \clgen/sub_80/U20  ( .A1(\clgen/sub_80/n10 ), .A2(
        \clgen/cnt [3]), .B(\clgen/sub_80/n20 ), .Y(\clgen/N8 ) );
  AO21x1_ASAP7_75t_L \clgen/sub_80/U19  ( .A1(\clgen/sub_80/n9 ), .A2(
        \clgen/cnt [4]), .B(\clgen/sub_80/n19 ), .Y(\clgen/N9 ) );
  AO21x1_ASAP7_75t_L \clgen/sub_80/U18  ( .A1(\clgen/sub_80/n8 ), .A2(
        \clgen/cnt [5]), .B(\clgen/sub_80/n18 ), .Y(\clgen/N10 ) );
  AO21x1_ASAP7_75t_L \clgen/sub_80/U17  ( .A1(\clgen/sub_80/n7 ), .A2(
        \clgen/cnt [6]), .B(\clgen/sub_80/n17 ), .Y(\clgen/N11 ) );
  AO21x1_ASAP7_75t_L \clgen/sub_80/U16  ( .A1(\clgen/sub_80/n6 ), .A2(
        \clgen/cnt [7]), .B(\clgen/sub_80/n16 ), .Y(\clgen/N12 ) );
  AO21x1_ASAP7_75t_L \clgen/sub_80/U15  ( .A1(\clgen/sub_80/n5 ), .A2(
        \clgen/cnt [8]), .B(\clgen/sub_80/n15 ), .Y(\clgen/N13 ) );
  AO21x1_ASAP7_75t_L \clgen/sub_80/U14  ( .A1(\clgen/sub_80/n4 ), .A2(
        \clgen/cnt [9]), .B(\clgen/sub_80/n14 ), .Y(\clgen/N14 ) );
  INVx1_ASAP7_75t_L \clgen/sub_80/U13  ( .A(\clgen/cnt [10]), .Y(
        \clgen/sub_80/n13 ) );
  INVx1_ASAP7_75t_L \clgen/sub_80/U12  ( .A(\clgen/cnt [0]), .Y(\clgen/N5 ) );
  INVx1_ASAP7_75t_L \clgen/sub_80/U11  ( .A(\clgen/sub_80/n22 ), .Y(
        \clgen/sub_80/n11 ) );
  INVx1_ASAP7_75t_L \clgen/sub_80/U10  ( .A(\clgen/sub_80/n21 ), .Y(
        \clgen/sub_80/n10 ) );
  INVx1_ASAP7_75t_L \clgen/sub_80/U9  ( .A(\clgen/sub_80/n20 ), .Y(
        \clgen/sub_80/n9 ) );
  INVx1_ASAP7_75t_L \clgen/sub_80/U8  ( .A(\clgen/sub_80/n19 ), .Y(
        \clgen/sub_80/n8 ) );
  INVx1_ASAP7_75t_L \clgen/sub_80/U7  ( .A(\clgen/sub_80/n18 ), .Y(
        \clgen/sub_80/n7 ) );
  INVx1_ASAP7_75t_L \clgen/sub_80/U6  ( .A(\clgen/sub_80/n17 ), .Y(
        \clgen/sub_80/n6 ) );
  INVx1_ASAP7_75t_L \clgen/sub_80/U5  ( .A(\clgen/sub_80/n16 ), .Y(
        \clgen/sub_80/n5 ) );
  INVx1_ASAP7_75t_L \clgen/sub_80/U4  ( .A(\clgen/sub_80/n15 ), .Y(
        \clgen/sub_80/n4 ) );
  INVx1_ASAP7_75t_L \clgen/sub_80/U3  ( .A(\clgen/sub_80/n26 ), .Y(
        \clgen/sub_80/n3 ) );
  INVx1_ASAP7_75t_L \clgen/sub_80/U2  ( .A(\clgen/sub_80/n25 ), .Y(
        \clgen/sub_80/n2 ) );
  INVx1_ASAP7_75t_L \clgen/sub_80/U1  ( .A(\clgen/sub_80/n24 ), .Y(
        \clgen/sub_80/n1 ) );
  INVx1_ASAP7_75t_L \shift/U579  ( .A(ctrl[10]), .Y(\shift/n695 ) );
  INVx1_ASAP7_75t_L \shift/U577  ( .A(wb_dat_i[0]), .Y(\shift/n693 ) );
  INVx1_ASAP7_75t_L \shift/U575  ( .A(wb_dat_i[1]), .Y(\shift/n583 ) );
  INVx1_ASAP7_75t_L \shift/U573  ( .A(wb_dat_i[2]), .Y(\shift/n511 ) );
  INVx1_ASAP7_75t_L \shift/U571  ( .A(wb_dat_i[3]), .Y(\shift/n344 ) );
  INVx1_ASAP7_75t_L \shift/U569  ( .A(wb_dat_i[4]), .Y(\shift/n343 ) );
  INVx1_ASAP7_75t_L \shift/U567  ( .A(wb_dat_i[5]), .Y(\shift/n342 ) );
  INVx1_ASAP7_75t_L \shift/U565  ( .A(wb_dat_i[6]), .Y(\shift/n341 ) );
  INVx1_ASAP7_75t_L \shift/U563  ( .A(wb_dat_i[7]), .Y(\shift/n340 ) );
  INVx1_ASAP7_75t_L \shift/U561  ( .A(wb_dat_i[8]), .Y(\shift/n339 ) );
  INVx1_ASAP7_75t_L \shift/U559  ( .A(wb_dat_i[9]), .Y(\shift/n338 ) );
  INVx1_ASAP7_75t_L \shift/U557  ( .A(wb_dat_i[10]), .Y(\shift/n337 ) );
  INVx1_ASAP7_75t_L \shift/U555  ( .A(wb_dat_i[11]), .Y(\shift/n336 ) );
  INVx1_ASAP7_75t_L \shift/U553  ( .A(wb_dat_i[12]), .Y(\shift/n335 ) );
  INVx1_ASAP7_75t_L \shift/U552  ( .A(wb_dat_i[13]), .Y(\shift/n334 ) );
  INVx1_ASAP7_75t_L \shift/U551  ( .A(wb_dat_i[14]), .Y(\shift/n333 ) );
  INVx1_ASAP7_75t_L \shift/U550  ( .A(wb_dat_i[15]), .Y(\shift/n332 ) );
  INVx1_ASAP7_75t_L \shift/U549  ( .A(wb_dat_i[16]), .Y(\shift/n331 ) );
  INVx1_ASAP7_75t_L \shift/U548  ( .A(wb_dat_i[17]), .Y(\shift/n330 ) );
  INVx1_ASAP7_75t_L \shift/U547  ( .A(wb_dat_i[18]), .Y(\shift/n329 ) );
  INVx1_ASAP7_75t_L \shift/U546  ( .A(wb_dat_i[19]), .Y(\shift/n328 ) );
  INVx1_ASAP7_75t_L \shift/U545  ( .A(wb_dat_i[20]), .Y(\shift/n327 ) );
  INVx1_ASAP7_75t_L \shift/U544  ( .A(wb_dat_i[21]), .Y(\shift/n326 ) );
  INVx1_ASAP7_75t_L \shift/U543  ( .A(wb_dat_i[22]), .Y(\shift/n325 ) );
  INVx1_ASAP7_75t_L \shift/U542  ( .A(wb_dat_i[23]), .Y(\shift/n324 ) );
  INVx1_ASAP7_75t_L \shift/U541  ( .A(wb_dat_i[24]), .Y(\shift/n323 ) );
  INVx1_ASAP7_75t_L \shift/U540  ( .A(wb_dat_i[25]), .Y(\shift/n322 ) );
  INVx1_ASAP7_75t_L \shift/U539  ( .A(wb_dat_i[26]), .Y(\shift/n321 ) );
  INVx1_ASAP7_75t_L \shift/U538  ( .A(wb_dat_i[27]), .Y(\shift/n320 ) );
  INVx1_ASAP7_75t_L \shift/U537  ( .A(wb_dat_i[28]), .Y(\shift/n319 ) );
  INVx1_ASAP7_75t_L \shift/U536  ( .A(wb_dat_i[29]), .Y(\shift/n318 ) );
  INVx1_ASAP7_75t_L \shift/U535  ( .A(wb_dat_i[30]), .Y(\shift/n317 ) );
  INVx1_ASAP7_75t_L \shift/U534  ( .A(wb_dat_i[31]), .Y(\shift/n316 ) );
  INVx1_ASAP7_75t_L \shift/U533  ( .A(\shift/cnt [6]), .Y(\shift/n314 ) );
  INVx1_ASAP7_75t_L \shift/U532  ( .A(\shift/cnt [5]), .Y(\shift/n313 ) );
  INVx1_ASAP7_75t_L \shift/U531  ( .A(\shift/cnt [3]), .Y(\shift/n312 ) );
  INVx1_ASAP7_75t_L \shift/U530  ( .A(\shift/cnt [2]), .Y(\shift/n311 ) );
  INVx1_ASAP7_75t_L \shift/U529  ( .A(\shift/cnt [1]), .Y(\shift/n310 ) );
  INVx1_ASAP7_75t_L \shift/U528  ( .A(\shift/cnt [0]), .Y(\shift/n309 ) );
  INVx1_ASAP7_75t_L \shift/U527  ( .A(\shift/n671 ), .Y(last_bit) );
  INVx1_ASAP7_75t_L \shift/U526  ( .A(\shift/N44 ), .Y(\shift/n307 ) );
  INVx1_ASAP7_75t_L \shift/U525  ( .A(\shift/N43 ), .Y(\shift/n306 ) );
  INVx1_ASAP7_75t_L \shift/U524  ( .A(\shift/N42 ), .Y(\shift/n305 ) );
  INVx1_ASAP7_75t_L \shift/U523  ( .A(\shift/N41 ), .Y(\shift/n304 ) );
  INVx1_ASAP7_75t_L \shift/U522  ( .A(\shift/N40 ), .Y(\shift/n303 ) );
  INVx1_ASAP7_75t_L \shift/U521  ( .A(\shift/N39 ), .Y(\shift/n302 ) );
  INVx1_ASAP7_75t_L \shift/U520  ( .A(\shift/n678 ), .Y(\shift/n301 ) );
  INVx1_ASAP7_75t_L \shift/U519  ( .A(\shift/n681 ), .Y(\shift/n299 ) );
  INVx1_ASAP7_75t_L \shift/U518  ( .A(\shift/n453 ), .Y(\shift/n298 ) );
  INVx1_ASAP7_75t_L \shift/U517  ( .A(\shift/n664 ), .Y(\shift/n297 ) );
  INVx1_ASAP7_75t_L \shift/U516  ( .A(\shift/n657 ), .Y(\shift/n296 ) );
  INVx1_ASAP7_75t_L \shift/U515  ( .A(\shift/n633 ), .Y(\shift/n295 ) );
  INVx1_ASAP7_75t_L \shift/U514  ( .A(\shift/n434 ), .Y(\shift/n294 ) );
  INVx1_ASAP7_75t_L \shift/U513  ( .A(\shift/n471 ), .Y(\shift/n293 ) );
  INVx1_ASAP7_75t_L \shift/U512  ( .A(\shift/n508 ), .Y(\shift/n292 ) );
  INVx1_ASAP7_75t_L \shift/U511  ( .A(\shift/n286 ), .Y(\shift/n291 ) );
  INVx1_ASAP7_75t_L \shift/U510  ( .A(\shift/n285 ), .Y(\shift/n290 ) );
  INVx1_ASAP7_75t_L \shift/U509  ( .A(\shift/n284 ), .Y(\shift/n289 ) );
  INVx1_ASAP7_75t_L \shift/U508  ( .A(\shift/n283 ), .Y(\shift/n288 ) );
  XOR2xp5_ASAP7_75t_L \shift/U507  ( .A(\shift/cnt [7]), .B(\shift/n287 ), .Y(
        \shift/N95 ) );
  NOR2xp33_ASAP7_75t_L \shift/U506  ( .A(\shift/cnt [6]), .B(\shift/n291 ), 
        .Y(\shift/n287 ) );
  XNOR2xp5_ASAP7_75t_L \shift/U505  ( .A(\shift/cnt [6]), .B(\shift/n291 ), 
        .Y(\shift/N94 ) );
  AO21x1_ASAP7_75t_L \shift/U504  ( .A1(\shift/n290 ), .A2(\shift/cnt [5]), 
        .B(\shift/n286 ), .Y(\shift/N93 ) );
  NOR2xp33_ASAP7_75t_L \shift/U503  ( .A(\shift/n290 ), .B(\shift/cnt [5]), 
        .Y(\shift/n286 ) );
  AO21x1_ASAP7_75t_L \shift/U502  ( .A1(\shift/n289 ), .A2(\shift/cnt [4]), 
        .B(\shift/n285 ), .Y(\shift/N92 ) );
  NOR2xp33_ASAP7_75t_L \shift/U501  ( .A(\shift/n289 ), .B(\shift/cnt [4]), 
        .Y(\shift/n285 ) );
  AO21x1_ASAP7_75t_L \shift/U500  ( .A1(\shift/n288 ), .A2(\shift/cnt [3]), 
        .B(\shift/n284 ), .Y(\shift/N91 ) );
  NOR2xp33_ASAP7_75t_L \shift/U499  ( .A(\shift/n288 ), .B(\shift/cnt [3]), 
        .Y(\shift/n284 ) );
  AO21x1_ASAP7_75t_L \shift/U498  ( .A1(\shift/n281 ), .A2(\shift/cnt [2]), 
        .B(\shift/n283 ), .Y(\shift/N90 ) );
  NOR2xp33_ASAP7_75t_L \shift/U497  ( .A(\shift/n281 ), .B(\shift/cnt [2]), 
        .Y(\shift/n283 ) );
  AO21x1_ASAP7_75t_L \shift/U496  ( .A1(\shift/cnt [0]), .A2(\shift/cnt [1]), 
        .B(\shift/n282 ), .Y(\shift/N89 ) );
  NOR2xp33_ASAP7_75t_L \shift/U495  ( .A(\shift/cnt [1]), .B(\shift/cnt [0]), 
        .Y(\shift/n282 ) );
  INVx1_ASAP7_75t_L \shift/U494  ( .A(\shift/n275 ), .Y(\shift/n281 ) );
  INVx1_ASAP7_75t_L \shift/U493  ( .A(\shift/cnt [4]), .Y(\shift/n280 ) );
  XOR2xp5_ASAP7_75t_L \shift/U492  ( .A(\shift/cnt [6]), .B(\shift/n279 ), .Y(
        \shift/N44 ) );
  NOR2xp33_ASAP7_75t_L \shift/U491  ( .A(\shift/cnt [5]), .B(\shift/n278 ), 
        .Y(\shift/n279 ) );
  XNOR2xp5_ASAP7_75t_L \shift/U490  ( .A(\shift/cnt [5]), .B(\shift/n278 ), 
        .Y(\shift/N43 ) );
  OAI21xp33_ASAP7_75t_L \shift/U489  ( .A1(\shift/n277 ), .A2(\shift/n280 ), 
        .B(\shift/n278 ), .Y(\shift/N42 ) );
  NAND2xp33_ASAP7_75t_L \shift/U488  ( .A(\shift/n277 ), .B(\shift/n280 ), .Y(
        \shift/n278 ) );
  AO21x1_ASAP7_75t_L \shift/U487  ( .A1(\shift/n288 ), .A2(\shift/cnt [3]), 
        .B(\shift/n277 ), .Y(\shift/N41 ) );
  NOR2xp33_ASAP7_75t_L \shift/U485  ( .A(\shift/n288 ), .B(\shift/cnt [3]), 
        .Y(\shift/n277 ) );
  AO21x1_ASAP7_75t_L \shift/U483  ( .A1(\shift/n281 ), .A2(\shift/cnt [2]), 
        .B(\shift/n276 ), .Y(\shift/N40 ) );
  NOR2xp33_ASAP7_75t_L \shift/U481  ( .A(\shift/n281 ), .B(\shift/cnt [2]), 
        .Y(\shift/n276 ) );
  AO21x1_ASAP7_75t_L \shift/U479  ( .A1(\shift/cnt [0]), .A2(\shift/cnt [1]), 
        .B(\shift/n275 ), .Y(\shift/N39 ) );
  NOR2xp33_ASAP7_75t_L \shift/U477  ( .A(\shift/cnt [1]), .B(\shift/cnt [0]), 
        .Y(\shift/n275 ) );
  INVx1_ASAP7_75t_L \shift/U475  ( .A(\shift/N27 ), .Y(\shift/n248 ) );
  INVx1_ASAP7_75t_L \shift/U473  ( .A(\shift/N25 ), .Y(\shift/n247 ) );
  INVx1_ASAP7_75t_L \shift/U459  ( .A(\shift/N23 ), .Y(\shift/n246 ) );
  INVx1_ASAP7_75t_L \shift/U455  ( .A(\shift/N22 ), .Y(\shift/n245 ) );
  AO21x1_ASAP7_75t_L \shift/U452  ( .A1(\shift/n244 ), .A2(\shift/n4 ), .B(
        \shift/n243 ), .Y(\shift/N112 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U450  ( .A1(\shift/N27 ), .A2(\shift/n242 ), 
        .B(\shift/n241 ), .C(\shift/n4 ), .Y(\shift/n243 ) );
  OAI31xp33_ASAP7_75t_L \shift/U449  ( .A1(\shift/n240 ), .A2(\shift/n239 ), 
        .A3(\shift/n238 ), .B(\shift/N27 ), .Y(\shift/n241 ) );
  NOR4xp25_ASAP7_75t_L \shift/U447  ( .A(\shift/n237 ), .B(\shift/n236 ), .C(
        \shift/n235 ), .D(\shift/n234 ), .Y(\shift/n238 ) );
  OAI21xp33_ASAP7_75t_L \shift/U446  ( .A1(rx[127]), .A2(\shift/n233 ), .B(
        \shift/n232 ), .Y(\shift/n234 ) );
  OAI22xp33_ASAP7_75t_L \shift/U444  ( .A1(rx[125]), .A2(\shift/n231 ), .B1(
        rx[123]), .B2(\shift/n230 ), .Y(\shift/n235 ) );
  OAI22xp33_ASAP7_75t_L \shift/U442  ( .A1(rx[121]), .A2(\shift/n229 ), .B1(
        rx[126]), .B2(\shift/n228 ), .Y(\shift/n236 ) );
  OAI222xp33_ASAP7_75t_L \shift/U440  ( .A1(rx[122]), .A2(\shift/n227 ), .B1(
        rx[120]), .B2(\shift/n226 ), .C1(rx[124]), .C2(\shift/n225 ), .Y(
        \shift/n237 ) );
  NOR4xp25_ASAP7_75t_L \shift/U438  ( .A(\shift/n224 ), .B(\shift/n223 ), .C(
        \shift/n222 ), .D(\shift/n221 ), .Y(\shift/n239 ) );
  OAI21xp33_ASAP7_75t_L \shift/U436  ( .A1(rx[119]), .A2(\shift/n233 ), .B(
        \shift/n220 ), .Y(\shift/n221 ) );
  OAI22xp33_ASAP7_75t_L \shift/U435  ( .A1(rx[117]), .A2(\shift/n231 ), .B1(
        rx[115]), .B2(\shift/n230 ), .Y(\shift/n222 ) );
  OAI22xp33_ASAP7_75t_L \shift/U432  ( .A1(rx[113]), .A2(\shift/n229 ), .B1(
        rx[118]), .B2(\shift/n228 ), .Y(\shift/n223 ) );
  OAI222xp33_ASAP7_75t_L \shift/U430  ( .A1(rx[114]), .A2(\shift/n227 ), .B1(
        rx[112]), .B2(\shift/n226 ), .C1(rx[116]), .C2(\shift/n225 ), .Y(
        \shift/n224 ) );
  OAI33xp33_ASAP7_75t_L \shift/U428  ( .A1(\shift/n219 ), .A2(\shift/n218 ), 
        .A3(\shift/n217 ), .B1(\shift/n216 ), .B2(\shift/n215 ), .B3(
        \shift/n214 ), .Y(\shift/n240 ) );
  OAI22xp33_ASAP7_75t_L \shift/U426  ( .A1(rx[97]), .A2(\shift/n229 ), .B1(
        rx[102]), .B2(\shift/n228 ), .Y(\shift/n214 ) );
  OAI222xp33_ASAP7_75t_L \shift/U425  ( .A1(rx[98]), .A2(\shift/n227 ), .B1(
        rx[96]), .B2(\shift/n226 ), .C1(rx[100]), .C2(\shift/n225 ), .Y(
        \shift/n215 ) );
  OAI221xp5_ASAP7_75t_L \shift/U423  ( .A1(rx[99]), .A2(\shift/n230 ), .B1(
        rx[101]), .B2(\shift/n231 ), .C(\shift/n213 ), .Y(\shift/n216 ) );
  OA21x2_ASAP7_75t_L \shift/U421  ( .A1(rx[103]), .A2(\shift/n233 ), .B(
        \shift/n212 ), .Y(\shift/n213 ) );
  OAI22xp33_ASAP7_75t_L \shift/U419  ( .A1(rx[105]), .A2(\shift/n229 ), .B1(
        rx[110]), .B2(\shift/n228 ), .Y(\shift/n217 ) );
  OAI222xp33_ASAP7_75t_L \shift/U417  ( .A1(rx[106]), .A2(\shift/n227 ), .B1(
        rx[104]), .B2(\shift/n226 ), .C1(rx[108]), .C2(\shift/n225 ), .Y(
        \shift/n218 ) );
  OAI221xp5_ASAP7_75t_L \shift/U416  ( .A1(rx[107]), .A2(\shift/n230 ), .B1(
        rx[109]), .B2(\shift/n231 ), .C(\shift/n211 ), .Y(\shift/n219 ) );
  OA21x2_ASAP7_75t_L \shift/U414  ( .A1(rx[111]), .A2(\shift/n233 ), .B(
        \shift/n210 ), .Y(\shift/n211 ) );
  NOR4xp25_ASAP7_75t_L \shift/U413  ( .A(\shift/n209 ), .B(\shift/n208 ), .C(
        \shift/n207 ), .D(\shift/n206 ), .Y(\shift/n242 ) );
  NOR4xp25_ASAP7_75t_L \shift/U412  ( .A(\shift/n205 ), .B(\shift/n204 ), .C(
        \shift/n203 ), .D(\shift/n202 ), .Y(\shift/n206 ) );
  OAI22xp33_ASAP7_75t_L \shift/U411  ( .A1(rx[95]), .A2(\shift/n233 ), .B1(
        rx[93]), .B2(\shift/n231 ), .Y(\shift/n202 ) );
  OAI22xp33_ASAP7_75t_L \shift/U410  ( .A1(rx[91]), .A2(\shift/n230 ), .B1(
        rx[89]), .B2(\shift/n229 ), .Y(\shift/n203 ) );
  OAI22xp33_ASAP7_75t_L \shift/U409  ( .A1(rx[94]), .A2(\shift/n228 ), .B1(
        rx[92]), .B2(\shift/n225 ), .Y(\shift/n204 ) );
  OAI221xp5_ASAP7_75t_L \shift/U408  ( .A1(rx[88]), .A2(\shift/n226 ), .B1(
        rx[90]), .B2(\shift/n227 ), .C(\shift/n232 ), .Y(\shift/n205 ) );
  NOR4xp25_ASAP7_75t_L \shift/U407  ( .A(\shift/n201 ), .B(\shift/n200 ), .C(
        \shift/n199 ), .D(\shift/n198 ), .Y(\shift/n207 ) );
  OAI22xp33_ASAP7_75t_L \shift/U405  ( .A1(rx[87]), .A2(\shift/n233 ), .B1(
        rx[85]), .B2(\shift/n231 ), .Y(\shift/n198 ) );
  OAI22xp33_ASAP7_75t_L \shift/U404  ( .A1(rx[83]), .A2(\shift/n230 ), .B1(
        rx[81]), .B2(\shift/n229 ), .Y(\shift/n199 ) );
  OAI22xp33_ASAP7_75t_L \shift/U403  ( .A1(rx[86]), .A2(\shift/n228 ), .B1(
        rx[84]), .B2(\shift/n225 ), .Y(\shift/n200 ) );
  OAI221xp5_ASAP7_75t_L \shift/U402  ( .A1(rx[80]), .A2(\shift/n226 ), .B1(
        rx[82]), .B2(\shift/n227 ), .C(\shift/n220 ), .Y(\shift/n201 ) );
  NOR4xp25_ASAP7_75t_L \shift/U401  ( .A(\shift/n197 ), .B(\shift/n196 ), .C(
        \shift/n195 ), .D(\shift/n194 ), .Y(\shift/n208 ) );
  OAI22xp33_ASAP7_75t_L \shift/U400  ( .A1(rx[79]), .A2(\shift/n233 ), .B1(
        rx[77]), .B2(\shift/n231 ), .Y(\shift/n194 ) );
  OAI22xp33_ASAP7_75t_L \shift/U399  ( .A1(rx[75]), .A2(\shift/n230 ), .B1(
        rx[73]), .B2(\shift/n229 ), .Y(\shift/n195 ) );
  OAI22xp33_ASAP7_75t_L \shift/U398  ( .A1(rx[78]), .A2(\shift/n228 ), .B1(
        rx[76]), .B2(\shift/n225 ), .Y(\shift/n196 ) );
  OAI221xp5_ASAP7_75t_L \shift/U397  ( .A1(rx[72]), .A2(\shift/n226 ), .B1(
        rx[74]), .B2(\shift/n227 ), .C(\shift/n210 ), .Y(\shift/n197 ) );
  NOR4xp25_ASAP7_75t_L \shift/U396  ( .A(\shift/n193 ), .B(\shift/n192 ), .C(
        \shift/n191 ), .D(\shift/n190 ), .Y(\shift/n209 ) );
  OAI22xp33_ASAP7_75t_L \shift/U394  ( .A1(rx[71]), .A2(\shift/n233 ), .B1(
        rx[69]), .B2(\shift/n231 ), .Y(\shift/n190 ) );
  OAI22xp33_ASAP7_75t_L \shift/U393  ( .A1(rx[67]), .A2(\shift/n230 ), .B1(
        rx[65]), .B2(\shift/n229 ), .Y(\shift/n191 ) );
  OAI22xp33_ASAP7_75t_L \shift/U392  ( .A1(rx[70]), .A2(\shift/n228 ), .B1(
        rx[68]), .B2(\shift/n225 ), .Y(\shift/n192 ) );
  OAI221xp5_ASAP7_75t_L \shift/U391  ( .A1(rx[64]), .A2(\shift/n226 ), .B1(
        rx[66]), .B2(\shift/n227 ), .C(\shift/n212 ), .Y(\shift/n193 ) );
  OAI22xp33_ASAP7_75t_L \shift/U390  ( .A1(\shift/n248 ), .A2(\shift/n189 ), 
        .B1(\shift/N27 ), .B2(\shift/n188 ), .Y(\shift/n244 ) );
  NOR4xp25_ASAP7_75t_L \shift/U389  ( .A(\shift/n187 ), .B(\shift/n186 ), .C(
        \shift/n185 ), .D(\shift/n184 ), .Y(\shift/n188 ) );
  NOR4xp25_ASAP7_75t_L \shift/U388  ( .A(\shift/n183 ), .B(\shift/n182 ), .C(
        \shift/n181 ), .D(\shift/n180 ), .Y(\shift/n184 ) );
  OAI22xp33_ASAP7_75t_L \shift/U387  ( .A1(rx[31]), .A2(\shift/n233 ), .B1(
        rx[29]), .B2(\shift/n231 ), .Y(\shift/n180 ) );
  OAI22xp33_ASAP7_75t_L \shift/U385  ( .A1(rx[27]), .A2(\shift/n230 ), .B1(
        rx[25]), .B2(\shift/n229 ), .Y(\shift/n181 ) );
  OAI22xp33_ASAP7_75t_L \shift/U384  ( .A1(rx[30]), .A2(\shift/n228 ), .B1(
        rx[28]), .B2(\shift/n225 ), .Y(\shift/n182 ) );
  OAI221xp5_ASAP7_75t_L \shift/U383  ( .A1(rx[24]), .A2(\shift/n226 ), .B1(
        rx[26]), .B2(\shift/n227 ), .C(\shift/n232 ), .Y(\shift/n183 ) );
  NOR4xp25_ASAP7_75t_L \shift/U382  ( .A(\shift/n179 ), .B(\shift/n178 ), .C(
        \shift/n177 ), .D(\shift/n176 ), .Y(\shift/n185 ) );
  OAI22xp33_ASAP7_75t_L \shift/U381  ( .A1(rx[23]), .A2(\shift/n233 ), .B1(
        rx[21]), .B2(\shift/n231 ), .Y(\shift/n176 ) );
  OAI22xp33_ASAP7_75t_L \shift/U380  ( .A1(rx[19]), .A2(\shift/n230 ), .B1(
        rx[17]), .B2(\shift/n229 ), .Y(\shift/n177 ) );
  OAI22xp33_ASAP7_75t_L \shift/U379  ( .A1(rx[22]), .A2(\shift/n228 ), .B1(
        rx[20]), .B2(\shift/n225 ), .Y(\shift/n178 ) );
  OAI221xp5_ASAP7_75t_L \shift/U378  ( .A1(rx[16]), .A2(\shift/n226 ), .B1(
        rx[18]), .B2(\shift/n227 ), .C(\shift/n220 ), .Y(\shift/n179 ) );
  NOR4xp25_ASAP7_75t_L \shift/U377  ( .A(\shift/n175 ), .B(\shift/n174 ), .C(
        \shift/n173 ), .D(\shift/n172 ), .Y(\shift/n186 ) );
  OAI22xp33_ASAP7_75t_L \shift/U375  ( .A1(rx[15]), .A2(\shift/n233 ), .B1(
        rx[13]), .B2(\shift/n231 ), .Y(\shift/n172 ) );
  OAI22xp33_ASAP7_75t_L \shift/U374  ( .A1(rx[11]), .A2(\shift/n230 ), .B1(
        rx[9]), .B2(\shift/n229 ), .Y(\shift/n173 ) );
  OAI22xp33_ASAP7_75t_L \shift/U373  ( .A1(rx[14]), .A2(\shift/n228 ), .B1(
        rx[12]), .B2(\shift/n225 ), .Y(\shift/n174 ) );
  OAI221xp5_ASAP7_75t_L \shift/U372  ( .A1(rx[8]), .A2(\shift/n226 ), .B1(
        rx[10]), .B2(\shift/n227 ), .C(\shift/n210 ), .Y(\shift/n175 ) );
  NOR4xp25_ASAP7_75t_L \shift/U371  ( .A(\shift/n171 ), .B(\shift/n170 ), .C(
        \shift/n169 ), .D(\shift/n168 ), .Y(\shift/n187 ) );
  OAI22xp33_ASAP7_75t_L \shift/U370  ( .A1(rx[7]), .A2(\shift/n233 ), .B1(
        rx[5]), .B2(\shift/n231 ), .Y(\shift/n168 ) );
  OAI22xp33_ASAP7_75t_L \shift/U369  ( .A1(rx[3]), .A2(\shift/n230 ), .B1(
        rx[1]), .B2(\shift/n229 ), .Y(\shift/n169 ) );
  OAI22xp33_ASAP7_75t_L \shift/U368  ( .A1(rx[6]), .A2(\shift/n228 ), .B1(
        rx[4]), .B2(\shift/n225 ), .Y(\shift/n170 ) );
  OAI221xp5_ASAP7_75t_L \shift/U366  ( .A1(rx[0]), .A2(\shift/n226 ), .B1(
        rx[2]), .B2(\shift/n227 ), .C(\shift/n212 ), .Y(\shift/n171 ) );
  NOR4xp25_ASAP7_75t_L \shift/U365  ( .A(\shift/n167 ), .B(\shift/n166 ), .C(
        \shift/n165 ), .D(\shift/n164 ), .Y(\shift/n189 ) );
  NOR4xp25_ASAP7_75t_L \shift/U364  ( .A(\shift/n163 ), .B(\shift/n162 ), .C(
        \shift/n161 ), .D(\shift/n160 ), .Y(\shift/n164 ) );
  OAI22xp33_ASAP7_75t_L \shift/U363  ( .A1(rx[63]), .A2(\shift/n233 ), .B1(
        rx[61]), .B2(\shift/n231 ), .Y(\shift/n160 ) );
  OAI22xp33_ASAP7_75t_L \shift/U362  ( .A1(rx[59]), .A2(\shift/n230 ), .B1(
        rx[57]), .B2(\shift/n229 ), .Y(\shift/n161 ) );
  OAI22xp33_ASAP7_75t_L \shift/U361  ( .A1(rx[62]), .A2(\shift/n228 ), .B1(
        rx[60]), .B2(\shift/n225 ), .Y(\shift/n162 ) );
  OAI221xp5_ASAP7_75t_L \shift/U360  ( .A1(rx[56]), .A2(\shift/n226 ), .B1(
        rx[58]), .B2(\shift/n227 ), .C(\shift/n232 ), .Y(\shift/n163 ) );
  AND2x2_ASAP7_75t_L \shift/U359  ( .A(\shift/N26 ), .B(\shift/N25 ), .Y(
        \shift/n232 ) );
  NOR4xp25_ASAP7_75t_L \shift/U358  ( .A(\shift/n159 ), .B(\shift/n158 ), .C(
        \shift/n157 ), .D(\shift/n156 ), .Y(\shift/n165 ) );
  OAI22xp33_ASAP7_75t_L \shift/U357  ( .A1(rx[55]), .A2(\shift/n233 ), .B1(
        rx[53]), .B2(\shift/n231 ), .Y(\shift/n156 ) );
  OAI22xp33_ASAP7_75t_L \shift/U355  ( .A1(rx[51]), .A2(\shift/n230 ), .B1(
        rx[49]), .B2(\shift/n229 ), .Y(\shift/n157 ) );
  OAI22xp33_ASAP7_75t_L \shift/U354  ( .A1(rx[54]), .A2(\shift/n228 ), .B1(
        rx[52]), .B2(\shift/n225 ), .Y(\shift/n158 ) );
  OAI221xp5_ASAP7_75t_L \shift/U353  ( .A1(rx[48]), .A2(\shift/n226 ), .B1(
        rx[50]), .B2(\shift/n227 ), .C(\shift/n220 ), .Y(\shift/n159 ) );
  AND2x2_ASAP7_75t_L \shift/U352  ( .A(\shift/N26 ), .B(\shift/n247 ), .Y(
        \shift/n220 ) );
  NOR4xp25_ASAP7_75t_L \shift/U351  ( .A(\shift/n155 ), .B(\shift/n154 ), .C(
        \shift/n153 ), .D(\shift/n152 ), .Y(\shift/n166 ) );
  OAI22xp33_ASAP7_75t_L \shift/U350  ( .A1(rx[47]), .A2(\shift/n233 ), .B1(
        rx[45]), .B2(\shift/n231 ), .Y(\shift/n152 ) );
  OAI22xp33_ASAP7_75t_L \shift/U349  ( .A1(rx[43]), .A2(\shift/n230 ), .B1(
        rx[41]), .B2(\shift/n229 ), .Y(\shift/n153 ) );
  OAI22xp33_ASAP7_75t_L \shift/U348  ( .A1(rx[46]), .A2(\shift/n228 ), .B1(
        rx[44]), .B2(\shift/n225 ), .Y(\shift/n154 ) );
  OAI221xp5_ASAP7_75t_L \shift/U346  ( .A1(rx[40]), .A2(\shift/n226 ), .B1(
        rx[42]), .B2(\shift/n227 ), .C(\shift/n210 ), .Y(\shift/n155 ) );
  NOR2xp33_ASAP7_75t_L \shift/U345  ( .A(\shift/n247 ), .B(\shift/N26 ), .Y(
        \shift/n210 ) );
  NOR4xp25_ASAP7_75t_L \shift/U344  ( .A(\shift/n151 ), .B(\shift/n150 ), .C(
        \shift/n149 ), .D(\shift/n148 ), .Y(\shift/n167 ) );
  OAI22xp33_ASAP7_75t_L \shift/U343  ( .A1(rx[39]), .A2(\shift/n233 ), .B1(
        rx[37]), .B2(\shift/n231 ), .Y(\shift/n148 ) );
  OAI22xp33_ASAP7_75t_L \shift/U342  ( .A1(rx[35]), .A2(\shift/n230 ), .B1(
        rx[33]), .B2(\shift/n229 ), .Y(\shift/n149 ) );
  OAI22xp33_ASAP7_75t_L \shift/U341  ( .A1(rx[38]), .A2(\shift/n228 ), .B1(
        rx[36]), .B2(\shift/n225 ), .Y(\shift/n150 ) );
  AND2x2_ASAP7_75t_L \shift/U340  ( .A(\shift/N24 ), .B(\shift/n246 ), .Y(
        \shift/n147 ) );
  AND2x2_ASAP7_75t_L \shift/U339  ( .A(\shift/N24 ), .B(\shift/N23 ), .Y(
        \shift/n146 ) );
  OAI221xp5_ASAP7_75t_L \shift/U338  ( .A1(rx[32]), .A2(\shift/n226 ), .B1(
        rx[34]), .B2(\shift/n227 ), .C(\shift/n212 ), .Y(\shift/n151 ) );
  NOR2xp33_ASAP7_75t_L \shift/U336  ( .A(\shift/N25 ), .B(\shift/N26 ), .Y(
        \shift/n212 ) );
  NOR2xp33_ASAP7_75t_L \shift/U335  ( .A(\shift/n246 ), .B(\shift/N24 ), .Y(
        \shift/n144 ) );
  NOR2xp33_ASAP7_75t_L \shift/U334  ( .A(\shift/N23 ), .B(\shift/N24 ), .Y(
        \shift/n145 ) );
  TIELOx1_ASAP7_75t_L \shift/U333  ( .L(\shift/n2 ) );
  NOR2xp33_ASAP7_75t_L \shift/U332  ( .A(\shift/n300 ), .B(pos_edge), .Y(
        \shift/n681 ) );
  NOR4xp25_ASAP7_75t_L \shift/U331  ( .A(\shift/cnt [7]), .B(\shift/cnt [6]), 
        .C(\shift/cnt [5]), .D(\shift/cnt [4]), .Y(\shift/n692 ) );
  INVx1_ASAP7_75t_L \shift/U330  ( .A(ctrl[11]), .Y(\shift/n696 ) );
  NOR3xp33_ASAP7_75t_L \shift/U329  ( .A(\shift/n665 ), .B(\shift/n297 ), .C(
        \shift/n673 ), .Y(\shift/n672 ) );
  INVx1_ASAP7_75t_L \shift/U327  ( .A(tip), .Y(\shift/n300 ) );
  AOI21xp5_ASAP7_75t_L \shift/U326  ( .A1(rx[102]), .A2(\shift/n596 ), .B(
        \shift/n597 ), .Y(\shift/n143 ) );
  AOI21xp5_ASAP7_75t_L \shift/U325  ( .A1(rx[125]), .A2(\shift/n658 ), .B(
        \shift/n659 ), .Y(\shift/n142 ) );
  AOI21xp5_ASAP7_75t_L \shift/U324  ( .A1(rx[121]), .A2(\shift/n647 ), .B(
        \shift/n648 ), .Y(\shift/n141 ) );
  AOI21xp5_ASAP7_75t_L \shift/U323  ( .A1(rx[117]), .A2(\shift/n637 ), .B(
        \shift/n638 ), .Y(\shift/n140 ) );
  AOI21xp5_ASAP7_75t_L \shift/U322  ( .A1(rx[113]), .A2(\shift/n623 ), .B(
        \shift/n624 ), .Y(\shift/n139 ) );
  AOI21xp5_ASAP7_75t_L \shift/U321  ( .A1(rx[109]), .A2(\shift/n611 ), .B(
        \shift/n612 ), .Y(\shift/n138 ) );
  AOI21xp5_ASAP7_75t_L \shift/U320  ( .A1(rx[107]), .A2(\shift/n607 ), .B(
        \shift/n608 ), .Y(\shift/n137 ) );
  AOI21xp5_ASAP7_75t_L \shift/U319  ( .A1(rx[101]), .A2(\shift/n594 ), .B(
        \shift/n595 ), .Y(\shift/n136 ) );
  AOI21xp5_ASAP7_75t_L \shift/U317  ( .A1(rx[99]), .A2(\shift/n590 ), .B(
        \shift/n591 ), .Y(\shift/n135 ) );
  AOI21xp5_ASAP7_75t_L \shift/U316  ( .A1(rx[127]), .A2(\shift/n662 ), .B(
        \shift/n663 ), .Y(\shift/n134 ) );
  AOI21xp5_ASAP7_75t_L \shift/U315  ( .A1(rx[126]), .A2(\shift/n660 ), .B(
        \shift/n661 ), .Y(\shift/n133 ) );
  AOI21xp5_ASAP7_75t_L \shift/U314  ( .A1(rx[123]), .A2(\shift/n651 ), .B(
        \shift/n652 ), .Y(\shift/n132 ) );
  AOI21xp5_ASAP7_75t_L \shift/U313  ( .A1(rx[119]), .A2(\shift/n641 ), .B(
        \shift/n642 ), .Y(\shift/n131 ) );
  AOI21xp5_ASAP7_75t_L \shift/U312  ( .A1(rx[118]), .A2(\shift/n639 ), .B(
        \shift/n640 ), .Y(\shift/n130 ) );
  AOI21xp5_ASAP7_75t_L \shift/U311  ( .A1(rx[115]), .A2(\shift/n629 ), .B(
        \shift/n630 ), .Y(\shift/n129 ) );
  AOI21xp5_ASAP7_75t_L \shift/U310  ( .A1(rx[110]), .A2(\shift/n613 ), .B(
        \shift/n614 ), .Y(\shift/n128 ) );
  AOI21xp5_ASAP7_75t_L \shift/U308  ( .A1(rx[105]), .A2(\shift/n603 ), .B(
        \shift/n604 ), .Y(\shift/n127 ) );
  AOI21xp5_ASAP7_75t_L \shift/U307  ( .A1(rx[97]), .A2(\shift/n586 ), .B(
        \shift/n587 ), .Y(\shift/n126 ) );
  AOI21xp5_ASAP7_75t_L \shift/U306  ( .A1(rx[124]), .A2(\shift/n653 ), .B(
        \shift/n654 ), .Y(\shift/n125 ) );
  AOI21xp5_ASAP7_75t_L \shift/U305  ( .A1(rx[116]), .A2(\shift/n634 ), .B(
        \shift/n635 ), .Y(\shift/n124 ) );
  AOI21xp5_ASAP7_75t_L \shift/U304  ( .A1(rx[104]), .A2(\shift/n600 ), .B(
        \shift/n601 ), .Y(\shift/n123 ) );
  AOI21xp5_ASAP7_75t_L \shift/U303  ( .A1(rx[96]), .A2(\shift/n581 ), .B(
        \shift/n582 ), .Y(\shift/n122 ) );
  AOI21xp5_ASAP7_75t_L \shift/U302  ( .A1(rx[122]), .A2(\shift/n649 ), .B(
        \shift/n650 ), .Y(\shift/n121 ) );
  AOI21xp5_ASAP7_75t_L \shift/U301  ( .A1(rx[120]), .A2(\shift/n643 ), .B(
        \shift/n644 ), .Y(\shift/n120 ) );
  AOI21xp5_ASAP7_75t_L \shift/U300  ( .A1(rx[114]), .A2(\shift/n626 ), .B(
        \shift/n627 ), .Y(\shift/n119 ) );
  AOI21xp5_ASAP7_75t_L \shift/U298  ( .A1(rx[112]), .A2(\shift/n617 ), .B(
        \shift/n618 ), .Y(\shift/n118 ) );
  AOI21xp5_ASAP7_75t_L \shift/U297  ( .A1(rx[111]), .A2(\shift/n615 ), .B(
        \shift/n616 ), .Y(\shift/n117 ) );
  AOI21xp5_ASAP7_75t_L \shift/U296  ( .A1(rx[108]), .A2(\shift/n609 ), .B(
        \shift/n610 ), .Y(\shift/n116 ) );
  AOI21xp5_ASAP7_75t_L \shift/U295  ( .A1(rx[106]), .A2(\shift/n605 ), .B(
        \shift/n606 ), .Y(\shift/n115 ) );
  AOI21xp5_ASAP7_75t_L \shift/U294  ( .A1(rx[103]), .A2(\shift/n598 ), .B(
        \shift/n599 ), .Y(\shift/n114 ) );
  AOI21xp5_ASAP7_75t_L \shift/U293  ( .A1(rx[100]), .A2(\shift/n592 ), .B(
        \shift/n593 ), .Y(\shift/n113 ) );
  AOI21xp5_ASAP7_75t_L \shift/U292  ( .A1(rx[98]), .A2(\shift/n588 ), .B(
        \shift/n589 ), .Y(\shift/n112 ) );
  AOI21xp5_ASAP7_75t_L \shift/U291  ( .A1(rx[79]), .A2(\shift/n543 ), .B(
        \shift/n544 ), .Y(\shift/n111 ) );
  AOI21xp5_ASAP7_75t_L \shift/U289  ( .A1(rx[78]), .A2(\shift/n541 ), .B(
        \shift/n542 ), .Y(\shift/n110 ) );
  AOI21xp5_ASAP7_75t_L \shift/U288  ( .A1(rx[77]), .A2(\shift/n539 ), .B(
        \shift/n540 ), .Y(\shift/n109 ) );
  AOI21xp5_ASAP7_75t_L \shift/U287  ( .A1(rx[76]), .A2(\shift/n537 ), .B(
        \shift/n538 ), .Y(\shift/n108 ) );
  AOI21xp5_ASAP7_75t_L \shift/U286  ( .A1(rx[75]), .A2(\shift/n535 ), .B(
        \shift/n536 ), .Y(\shift/n107 ) );
  AOI21xp5_ASAP7_75t_L \shift/U285  ( .A1(rx[73]), .A2(\shift/n531 ), .B(
        \shift/n532 ), .Y(\shift/n106 ) );
  AOI21xp5_ASAP7_75t_L \shift/U284  ( .A1(rx[72]), .A2(\shift/n528 ), .B(
        \shift/n529 ), .Y(\shift/n105 ) );
  AOI21xp5_ASAP7_75t_L \shift/U283  ( .A1(rx[71]), .A2(\shift/n526 ), .B(
        \shift/n527 ), .Y(\shift/n104 ) );
  AOI21xp5_ASAP7_75t_L \shift/U282  ( .A1(rx[70]), .A2(\shift/n524 ), .B(
        \shift/n525 ), .Y(\shift/n103 ) );
  AOI21xp5_ASAP7_75t_L \shift/U281  ( .A1(rx[69]), .A2(\shift/n522 ), .B(
        \shift/n523 ), .Y(\shift/n102 ) );
  AOI21xp5_ASAP7_75t_L \shift/U280  ( .A1(rx[68]), .A2(\shift/n520 ), .B(
        \shift/n521 ), .Y(\shift/n101 ) );
  AOI21xp5_ASAP7_75t_L \shift/U279  ( .A1(rx[67]), .A2(\shift/n518 ), .B(
        \shift/n519 ), .Y(\shift/n100 ) );
  AOI21xp5_ASAP7_75t_L \shift/U278  ( .A1(rx[65]), .A2(\shift/n514 ), .B(
        \shift/n515 ), .Y(\shift/n99 ) );
  AOI21xp5_ASAP7_75t_L \shift/U277  ( .A1(rx[64]), .A2(\shift/n509 ), .B(
        \shift/n510 ), .Y(\shift/n98 ) );
  AOI21xp5_ASAP7_75t_L \shift/U276  ( .A1(rx[74]), .A2(\shift/n533 ), .B(
        \shift/n534 ), .Y(\shift/n97 ) );
  AOI21xp5_ASAP7_75t_L \shift/U275  ( .A1(rx[66]), .A2(\shift/n516 ), .B(
        \shift/n517 ), .Y(\shift/n96 ) );
  AOI21xp5_ASAP7_75t_L \shift/U274  ( .A1(rx[95]), .A2(\shift/n578 ), .B(
        \shift/n579 ), .Y(\shift/n95 ) );
  AOI21xp5_ASAP7_75t_L \shift/U273  ( .A1(rx[94]), .A2(\shift/n576 ), .B(
        \shift/n577 ), .Y(\shift/n94 ) );
  AOI21xp5_ASAP7_75t_L \shift/U272  ( .A1(rx[93]), .A2(\shift/n574 ), .B(
        \shift/n575 ), .Y(\shift/n93 ) );
  AOI21xp5_ASAP7_75t_L \shift/U271  ( .A1(rx[92]), .A2(\shift/n572 ), .B(
        \shift/n573 ), .Y(\shift/n92 ) );
  AOI21xp5_ASAP7_75t_L \shift/U270  ( .A1(rx[91]), .A2(\shift/n570 ), .B(
        \shift/n571 ), .Y(\shift/n91 ) );
  AOI21xp5_ASAP7_75t_L \shift/U269  ( .A1(rx[89]), .A2(\shift/n566 ), .B(
        \shift/n567 ), .Y(\shift/n90 ) );
  AOI21xp5_ASAP7_75t_L \shift/U268  ( .A1(rx[88]), .A2(\shift/n563 ), .B(
        \shift/n564 ), .Y(\shift/n89 ) );
  AOI21xp5_ASAP7_75t_L \shift/U267  ( .A1(rx[87]), .A2(\shift/n561 ), .B(
        \shift/n562 ), .Y(\shift/n88 ) );
  AOI21xp5_ASAP7_75t_L \shift/U266  ( .A1(rx[86]), .A2(\shift/n559 ), .B(
        \shift/n560 ), .Y(\shift/n87 ) );
  AOI21xp5_ASAP7_75t_L \shift/U265  ( .A1(rx[85]), .A2(\shift/n557 ), .B(
        \shift/n558 ), .Y(\shift/n86 ) );
  AOI21xp5_ASAP7_75t_L \shift/U264  ( .A1(rx[84]), .A2(\shift/n555 ), .B(
        \shift/n556 ), .Y(\shift/n85 ) );
  AOI21xp5_ASAP7_75t_L \shift/U263  ( .A1(rx[83]), .A2(\shift/n553 ), .B(
        \shift/n554 ), .Y(\shift/n84 ) );
  AOI21xp5_ASAP7_75t_L \shift/U262  ( .A1(rx[81]), .A2(\shift/n549 ), .B(
        \shift/n550 ), .Y(\shift/n83 ) );
  AOI21xp5_ASAP7_75t_L \shift/U261  ( .A1(rx[80]), .A2(\shift/n545 ), .B(
        \shift/n546 ), .Y(\shift/n82 ) );
  AOI21xp5_ASAP7_75t_L \shift/U260  ( .A1(rx[90]), .A2(\shift/n568 ), .B(
        \shift/n569 ), .Y(\shift/n81 ) );
  AOI21xp5_ASAP7_75t_L \shift/U259  ( .A1(rx[82]), .A2(\shift/n551 ), .B(
        \shift/n552 ), .Y(\shift/n80 ) );
  AOI21xp5_ASAP7_75t_L \shift/U258  ( .A1(rx[15]), .A2(\shift/n395 ), .B(
        \shift/n396 ), .Y(\shift/n79 ) );
  AOI21xp5_ASAP7_75t_L \shift/U257  ( .A1(rx[14]), .A2(\shift/n392 ), .B(
        \shift/n393 ), .Y(\shift/n78 ) );
  AOI21xp5_ASAP7_75t_L \shift/U256  ( .A1(rx[13]), .A2(\shift/n389 ), .B(
        \shift/n390 ), .Y(\shift/n77 ) );
  AOI21xp5_ASAP7_75t_L \shift/U255  ( .A1(rx[12]), .A2(\shift/n386 ), .B(
        \shift/n387 ), .Y(\shift/n76 ) );
  AOI21xp5_ASAP7_75t_L \shift/U254  ( .A1(rx[9]), .A2(\shift/n377 ), .B(
        \shift/n378 ), .Y(\shift/n75 ) );
  AOI21xp5_ASAP7_75t_L \shift/U253  ( .A1(rx[11]), .A2(\shift/n383 ), .B(
        \shift/n384 ), .Y(\shift/n74 ) );
  AOI21xp5_ASAP7_75t_L \shift/U252  ( .A1(rx[5]), .A2(\shift/n364 ), .B(
        \shift/n365 ), .Y(\shift/n73 ) );
  AOI21xp5_ASAP7_75t_L \shift/U251  ( .A1(rx[4]), .A2(\shift/n361 ), .B(
        \shift/n362 ), .Y(\shift/n72 ) );
  AOI21xp5_ASAP7_75t_L \shift/U250  ( .A1(rx[1]), .A2(\shift/n352 ), .B(
        \shift/n353 ), .Y(\shift/n71 ) );
  AOI21xp5_ASAP7_75t_L \shift/U249  ( .A1(rx[10]), .A2(\shift/n380 ), .B(
        \shift/n381 ), .Y(\shift/n70 ) );
  AOI21xp5_ASAP7_75t_L \shift/U248  ( .A1(rx[8]), .A2(\shift/n373 ), .B(
        \shift/n374 ), .Y(\shift/n69 ) );
  AOI21xp5_ASAP7_75t_L \shift/U247  ( .A1(rx[7]), .A2(\shift/n370 ), .B(
        \shift/n371 ), .Y(\shift/n68 ) );
  AOI21xp5_ASAP7_75t_L \shift/U246  ( .A1(rx[6]), .A2(\shift/n367 ), .B(
        \shift/n368 ), .Y(\shift/n67 ) );
  AOI21xp5_ASAP7_75t_L \shift/U245  ( .A1(rx[3]), .A2(\shift/n358 ), .B(
        \shift/n359 ), .Y(\shift/n66 ) );
  AOI21xp5_ASAP7_75t_L \shift/U244  ( .A1(rx[0]), .A2(\shift/n345 ), .B(
        \shift/n346 ), .Y(\shift/n65 ) );
  AOI21xp5_ASAP7_75t_L \shift/U243  ( .A1(rx[2]), .A2(\shift/n355 ), .B(
        \shift/n356 ), .Y(\shift/n64 ) );
  INVx1_ASAP7_75t_L \shift/U242  ( .A(ctrl[9]), .Y(\shift/n694 ) );
  AOI21xp5_ASAP7_75t_L \shift/U241  ( .A1(rx[47]), .A2(\shift/n469 ), .B(
        \shift/n470 ), .Y(\shift/n63 ) );
  AOI21xp5_ASAP7_75t_L \shift/U240  ( .A1(rx[46]), .A2(\shift/n467 ), .B(
        \shift/n468 ), .Y(\shift/n62 ) );
  AOI21xp5_ASAP7_75t_L \shift/U239  ( .A1(rx[45]), .A2(\shift/n465 ), .B(
        \shift/n466 ), .Y(\shift/n61 ) );
  AOI21xp5_ASAP7_75t_L \shift/U238  ( .A1(rx[44]), .A2(\shift/n463 ), .B(
        \shift/n464 ), .Y(\shift/n60 ) );
  AOI21xp5_ASAP7_75t_L \shift/U237  ( .A1(rx[43]), .A2(\shift/n461 ), .B(
        \shift/n462 ), .Y(\shift/n59 ) );
  AOI21xp5_ASAP7_75t_L \shift/U236  ( .A1(rx[41]), .A2(\shift/n457 ), .B(
        \shift/n458 ), .Y(\shift/n58 ) );
  AOI21xp5_ASAP7_75t_L \shift/U235  ( .A1(rx[40]), .A2(\shift/n454 ), .B(
        \shift/n455 ), .Y(\shift/n57 ) );
  AOI21xp5_ASAP7_75t_L \shift/U234  ( .A1(rx[39]), .A2(\shift/n451 ), .B(
        \shift/n452 ), .Y(\shift/n56 ) );
  AOI21xp5_ASAP7_75t_L \shift/U233  ( .A1(rx[38]), .A2(\shift/n449 ), .B(
        \shift/n450 ), .Y(\shift/n55 ) );
  AOI21xp5_ASAP7_75t_L \shift/U232  ( .A1(rx[37]), .A2(\shift/n447 ), .B(
        \shift/n448 ), .Y(\shift/n54 ) );
  AOI21xp5_ASAP7_75t_L \shift/U231  ( .A1(rx[36]), .A2(\shift/n445 ), .B(
        \shift/n446 ), .Y(\shift/n53 ) );
  AOI21xp5_ASAP7_75t_L \shift/U230  ( .A1(rx[35]), .A2(\shift/n443 ), .B(
        \shift/n444 ), .Y(\shift/n52 ) );
  AOI21xp5_ASAP7_75t_L \shift/U229  ( .A1(rx[33]), .A2(\shift/n439 ), .B(
        \shift/n440 ), .Y(\shift/n51 ) );
  AOI21xp5_ASAP7_75t_L \shift/U228  ( .A1(rx[32]), .A2(\shift/n435 ), .B(
        \shift/n436 ), .Y(\shift/n50 ) );
  AOI21xp5_ASAP7_75t_L \shift/U227  ( .A1(rx[29]), .A2(\shift/n428 ), .B(
        \shift/n429 ), .Y(\shift/n49 ) );
  AOI21xp5_ASAP7_75t_L \shift/U226  ( .A1(rx[28]), .A2(\shift/n426 ), .B(
        \shift/n427 ), .Y(\shift/n48 ) );
  AOI21xp5_ASAP7_75t_L \shift/U225  ( .A1(rx[25]), .A2(\shift/n420 ), .B(
        \shift/n421 ), .Y(\shift/n47 ) );
  AOI21xp5_ASAP7_75t_L \shift/U224  ( .A1(rx[21]), .A2(\shift/n411 ), .B(
        \shift/n412 ), .Y(\shift/n46 ) );
  AOI21xp5_ASAP7_75t_L \shift/U223  ( .A1(rx[20]), .A2(\shift/n409 ), .B(
        \shift/n410 ), .Y(\shift/n45 ) );
  AOI21xp5_ASAP7_75t_L \shift/U222  ( .A1(rx[17]), .A2(\shift/n403 ), .B(
        \shift/n404 ), .Y(\shift/n44 ) );
  AOI21xp5_ASAP7_75t_L \shift/U221  ( .A1(rx[42]), .A2(\shift/n459 ), .B(
        \shift/n460 ), .Y(\shift/n43 ) );
  AOI21xp5_ASAP7_75t_L \shift/U220  ( .A1(rx[34]), .A2(\shift/n441 ), .B(
        \shift/n442 ), .Y(\shift/n42 ) );
  AOI21xp5_ASAP7_75t_L \shift/U219  ( .A1(rx[31]), .A2(\shift/n432 ), .B(
        \shift/n433 ), .Y(\shift/n41 ) );
  AOI21xp5_ASAP7_75t_L \shift/U218  ( .A1(rx[30]), .A2(\shift/n430 ), .B(
        \shift/n431 ), .Y(\shift/n40 ) );
  AOI21xp5_ASAP7_75t_L \shift/U217  ( .A1(rx[27]), .A2(\shift/n424 ), .B(
        \shift/n425 ), .Y(\shift/n39 ) );
  AOI21xp5_ASAP7_75t_L \shift/U216  ( .A1(rx[26]), .A2(\shift/n422 ), .B(
        \shift/n423 ), .Y(\shift/n38 ) );
  AOI21xp5_ASAP7_75t_L \shift/U215  ( .A1(rx[24]), .A2(\shift/n417 ), .B(
        \shift/n418 ), .Y(\shift/n37 ) );
  AOI21xp5_ASAP7_75t_L \shift/U214  ( .A1(rx[23]), .A2(\shift/n415 ), .B(
        \shift/n416 ), .Y(\shift/n36 ) );
  AOI21xp5_ASAP7_75t_L \shift/U213  ( .A1(rx[22]), .A2(\shift/n413 ), .B(
        \shift/n414 ), .Y(\shift/n35 ) );
  AOI21xp5_ASAP7_75t_L \shift/U212  ( .A1(rx[19]), .A2(\shift/n407 ), .B(
        \shift/n408 ), .Y(\shift/n34 ) );
  AOI21xp5_ASAP7_75t_L \shift/U211  ( .A1(rx[18]), .A2(\shift/n405 ), .B(
        \shift/n406 ), .Y(\shift/n33 ) );
  AOI21xp5_ASAP7_75t_L \shift/U210  ( .A1(rx[16]), .A2(\shift/n399 ), .B(
        \shift/n400 ), .Y(\shift/n32 ) );
  AOI21xp5_ASAP7_75t_L \shift/U209  ( .A1(rx[63]), .A2(\shift/n505 ), .B(
        \shift/n506 ), .Y(\shift/n31 ) );
  AOI21xp5_ASAP7_75t_L \shift/U208  ( .A1(rx[62]), .A2(\shift/n503 ), .B(
        \shift/n504 ), .Y(\shift/n30 ) );
  AOI21xp5_ASAP7_75t_L \shift/U207  ( .A1(rx[61]), .A2(\shift/n501 ), .B(
        \shift/n502 ), .Y(\shift/n29 ) );
  AOI21xp5_ASAP7_75t_L \shift/U206  ( .A1(rx[60]), .A2(\shift/n499 ), .B(
        \shift/n500 ), .Y(\shift/n28 ) );
  AOI21xp5_ASAP7_75t_L \shift/U205  ( .A1(rx[59]), .A2(\shift/n497 ), .B(
        \shift/n498 ), .Y(\shift/n27 ) );
  AOI21xp5_ASAP7_75t_L \shift/U204  ( .A1(rx[57]), .A2(\shift/n493 ), .B(
        \shift/n494 ), .Y(\shift/n26 ) );
  AOI21xp5_ASAP7_75t_L \shift/U203  ( .A1(rx[56]), .A2(\shift/n490 ), .B(
        \shift/n491 ), .Y(\shift/n25 ) );
  AOI21xp5_ASAP7_75t_L \shift/U202  ( .A1(rx[55]), .A2(\shift/n488 ), .B(
        \shift/n489 ), .Y(\shift/n24 ) );
  AOI21xp5_ASAP7_75t_L \shift/U201  ( .A1(rx[54]), .A2(\shift/n486 ), .B(
        \shift/n487 ), .Y(\shift/n23 ) );
  AOI21xp5_ASAP7_75t_L \shift/U200  ( .A1(rx[53]), .A2(\shift/n484 ), .B(
        \shift/n485 ), .Y(\shift/n22 ) );
  AOI21xp5_ASAP7_75t_L \shift/U199  ( .A1(rx[52]), .A2(\shift/n482 ), .B(
        \shift/n483 ), .Y(\shift/n21 ) );
  AOI21xp5_ASAP7_75t_L \shift/U198  ( .A1(rx[51]), .A2(\shift/n480 ), .B(
        \shift/n481 ), .Y(\shift/n20 ) );
  AOI21xp5_ASAP7_75t_L \shift/U197  ( .A1(rx[49]), .A2(\shift/n476 ), .B(
        \shift/n477 ), .Y(\shift/n19 ) );
  AOI21xp5_ASAP7_75t_L \shift/U196  ( .A1(rx[48]), .A2(\shift/n472 ), .B(
        \shift/n473 ), .Y(\shift/n18 ) );
  AOI21xp5_ASAP7_75t_L \shift/U195  ( .A1(rx[58]), .A2(\shift/n495 ), .B(
        \shift/n496 ), .Y(\shift/n17 ) );
  AOI21xp5_ASAP7_75t_L \shift/U194  ( .A1(rx[50]), .A2(\shift/n478 ), .B(
        \shift/n479 ), .Y(\shift/n16 ) );
  NOR2xp33_ASAP7_75t_L \shift/U193  ( .A(\shift/n300 ), .B(\shift/n681 ), .Y(
        \shift/n680 ) );
  NOR2xp33_ASAP7_75t_L \shift/U192  ( .A(\shift/n656 ), .B(\shift/n657 ), .Y(
        \shift/n622 ) );
  NOR2xp33_ASAP7_75t_L \shift/U191  ( .A(\shift/n656 ), .B(\shift/n296 ), .Y(
        \shift/n625 ) );
  NAND2xp5_ASAP7_75t_L \shift/U190  ( .A(\shift/n147 ), .B(\shift/N22 ), .Y(
        \shift/n231 ) );
  NAND2xp5_ASAP7_75t_L \shift/U189  ( .A(\shift/N22 ), .B(\shift/n146 ), .Y(
        \shift/n233 ) );
  NAND2xp5_ASAP7_75t_L \shift/U188  ( .A(\shift/n145 ), .B(\shift/N22 ), .Y(
        \shift/n229 ) );
  NAND2xp5_ASAP7_75t_L \shift/U187  ( .A(\shift/n144 ), .B(\shift/N22 ), .Y(
        \shift/n230 ) );
  NOR2xp33_ASAP7_75t_L \shift/U186  ( .A(\shift/n632 ), .B(\shift/n295 ), .Y(
        \shift/n636 ) );
  NOR2xp33_ASAP7_75t_L \shift/U185  ( .A(\shift/n632 ), .B(\shift/n633 ), .Y(
        \shift/n621 ) );
  HB1xp67_ASAP7_75t_L \shift/U184  ( .A(\shift/n348 ), .Y(\shift/n257 ) );
  HB1xp67_ASAP7_75t_L \shift/U183  ( .A(\shift/n257 ), .Y(\shift/n271 ) );
  HB1xp67_ASAP7_75t_L \shift/U182  ( .A(\shift/n271 ), .Y(\shift/n258 ) );
  HB1xp67_ASAP7_75t_L \shift/U181  ( .A(\shift/n348 ), .Y(\shift/n256 ) );
  INVx1_ASAP7_75t_L \shift/U180  ( .A(\shift/n347 ), .Y(\shift/n274 ) );
  AND3x1_ASAP7_75t_L \shift/U179  ( .A(\shift/n580 ), .B(\shift/n664 ), .C(
        \shift/n665 ), .Y(\shift/n15 ) );
  NAND4xp25_ASAP7_75t_L \shift/U178  ( .A(\shift/n398 ), .B(\shift/n294 ), .C(
        \shift/n471 ), .D(\shift/n508 ), .Y(\shift/n584 ) );
  NAND4xp25_ASAP7_75t_L \shift/U177  ( .A(\shift/n398 ), .B(\shift/n434 ), .C(
        \shift/n471 ), .D(\shift/n508 ), .Y(\shift/n619 ) );
  NAND4xp25_ASAP7_75t_L \shift/U176  ( .A(\shift/n398 ), .B(\shift/n293 ), .C(
        \shift/n294 ), .D(\shift/n508 ), .Y(\shift/n512 ) );
  NAND4xp25_ASAP7_75t_L \shift/U175  ( .A(\shift/n398 ), .B(\shift/n293 ), .C(
        \shift/n434 ), .D(\shift/n508 ), .Y(\shift/n547 ) );
  NAND4xp25_ASAP7_75t_L \shift/U174  ( .A(\shift/n398 ), .B(\shift/n292 ), .C(
        \shift/n293 ), .D(\shift/n294 ), .Y(\shift/n349 ) );
  NAND4xp25_ASAP7_75t_L \shift/U173  ( .A(\shift/n398 ), .B(\shift/n292 ), .C(
        \shift/n294 ), .D(\shift/n471 ), .Y(\shift/n437 ) );
  NAND4xp25_ASAP7_75t_L \shift/U172  ( .A(\shift/n398 ), .B(\shift/n292 ), .C(
        \shift/n293 ), .D(\shift/n434 ), .Y(\shift/n401 ) );
  NAND4xp25_ASAP7_75t_L \shift/U171  ( .A(\shift/n398 ), .B(\shift/n292 ), .C(
        \shift/n434 ), .D(\shift/n471 ), .Y(\shift/n474 ) );
  HB1xp67_ASAP7_75t_L \shift/U170  ( .A(\shift/n274 ), .Y(\shift/n273 ) );
  NOR2xp33_ASAP7_75t_L \shift/U169  ( .A(\shift/n507 ), .B(\shift/n273 ), .Y(
        \shift/n453 ) );
  NAND2xp5_ASAP7_75t_L \shift/U168  ( .A(\shift/n147 ), .B(\shift/n245 ), .Y(
        \shift/n225 ) );
  NAND2xp5_ASAP7_75t_L \shift/U167  ( .A(\shift/n146 ), .B(\shift/n245 ), .Y(
        \shift/n228 ) );
  NAND2xp5_ASAP7_75t_L \shift/U166  ( .A(\shift/n144 ), .B(\shift/n245 ), .Y(
        \shift/n227 ) );
  NAND2xp5_ASAP7_75t_L \shift/U165  ( .A(\shift/n145 ), .B(\shift/n245 ), .Y(
        \shift/n226 ) );
  INVx1_ASAP7_75t_L \shift/U164  ( .A(\shift/n15 ), .Y(\shift/n252 ) );
  HB1xp67_ASAP7_75t_L \shift/U163  ( .A(\shift/n256 ), .Y(\shift/n270 ) );
  HB1xp67_ASAP7_75t_L \shift/U162  ( .A(\shift/n256 ), .Y(\shift/n269 ) );
  HB1xp67_ASAP7_75t_L \shift/U161  ( .A(\shift/n256 ), .Y(\shift/n268 ) );
  HB1xp67_ASAP7_75t_L \shift/U160  ( .A(\shift/n15 ), .Y(\shift/n253 ) );
  AND2x2_ASAP7_75t_L \shift/U159  ( .A(\shift/n297 ), .B(\shift/n580 ), .Y(
        \shift/n14 ) );
  HB1xp67_ASAP7_75t_L \shift/U158  ( .A(\shift/n268 ), .Y(\shift/n267 ) );
  HB1xp67_ASAP7_75t_L \shift/U157  ( .A(\shift/n268 ), .Y(\shift/n266 ) );
  HB1xp67_ASAP7_75t_L \shift/U156  ( .A(\shift/n270 ), .Y(\shift/n259 ) );
  HB1xp67_ASAP7_75t_L \shift/U155  ( .A(\shift/n270 ), .Y(\shift/n260 ) );
  HB1xp67_ASAP7_75t_L \shift/U154  ( .A(\shift/n270 ), .Y(\shift/n261 ) );
  HB1xp67_ASAP7_75t_L \shift/U153  ( .A(\shift/n269 ), .Y(\shift/n262 ) );
  HB1xp67_ASAP7_75t_L \shift/U152  ( .A(\shift/n269 ), .Y(\shift/n263 ) );
  HB1xp67_ASAP7_75t_L \shift/U151  ( .A(\shift/n269 ), .Y(\shift/n264 ) );
  HB1xp67_ASAP7_75t_L \shift/U150  ( .A(\shift/n268 ), .Y(\shift/n265 ) );
  INVx1_ASAP7_75t_L \shift/U149  ( .A(\shift/n274 ), .Y(\shift/n272 ) );
  HB1xp67_ASAP7_75t_L \shift/U148  ( .A(\shift/n298 ), .Y(\shift/n251 ) );
  HB1xp67_ASAP7_75t_L \shift/U147  ( .A(\shift/n298 ), .Y(\shift/n250 ) );
  HB1xp67_ASAP7_75t_L \shift/U146  ( .A(\shift/n298 ), .Y(\shift/n249 ) );
  INVx1_ASAP7_75t_L \shift/U145  ( .A(\shift/n14 ), .Y(\shift/n254 ) );
  HB1xp67_ASAP7_75t_L \shift/U144  ( .A(\shift/n14 ), .Y(\shift/n255 ) );
  INVx4_ASAP7_75t_L \shift/U143  ( .A(wb_rst_i), .Y(\shift/n315 ) );
  XOR2xp5_ASAP7_75t_L \shift/U142  ( .A(tip), .B(\shift/n691 ), .Y(\shift/n12 ) );
  OA21x2_ASAP7_75t_L \shift/U141  ( .A1(\shift/n312 ), .A2(\shift/n299 ), .B(
        \shift/n687 ), .Y(\shift/n11 ) );
  OA21x2_ASAP7_75t_L \shift/U140  ( .A1(\shift/n311 ), .A2(\shift/n299 ), .B(
        \shift/n688 ), .Y(\shift/n10 ) );
  OA21x2_ASAP7_75t_L \shift/U139  ( .A1(\shift/n310 ), .A2(\shift/n299 ), .B(
        \shift/n689 ), .Y(\shift/n9 ) );
  OA21x2_ASAP7_75t_L \shift/U138  ( .A1(\shift/n280 ), .A2(\shift/n299 ), .B(
        \shift/n686 ), .Y(\shift/n8 ) );
  OA21x2_ASAP7_75t_L \shift/U137  ( .A1(\shift/n313 ), .A2(\shift/n299 ), .B(
        \shift/n685 ), .Y(\shift/n7 ) );
  OA21x2_ASAP7_75t_L \shift/U136  ( .A1(\shift/n314 ), .A2(\shift/n299 ), .B(
        \shift/n684 ), .Y(\shift/n6 ) );
  AOI221xp5_ASAP7_75t_L \shift/U135  ( .A1(\shift/N95 ), .A2(\shift/n680 ), 
        .B1(\shift/cnt [7]), .B2(\shift/n681 ), .C(\shift/n682 ), .Y(
        \shift/n5 ) );
  AOI22xp5_ASAP7_75t_L \shift/U134  ( .A1(\shift/N44 ), .A2(\shift/n696 ), 
        .B1(\shift/N37 ), .B2(ctrl[11]), .Y(\shift/n4 ) );
  AOI22xp5_ASAP7_75t_L \shift/U133  ( .A1(\shift/N112 ), .A2(\shift/n678 ), 
        .B1(mosi_pad_o), .B2(\shift/n301 ), .Y(\shift/n3 ) );
  OA21x2_ASAP7_75t_L \shift/U132  ( .A1(\shift/n309 ), .A2(\shift/n299 ), .B(
        \shift/n690 ), .Y(\shift/n1 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U131  ( .A1(\shift/n342 ), .A2(\shift/n254 ), 
        .B(\shift/n262 ), .C(\shift/n522 ), .Y(\shift/n523 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U130  ( .A1(\shift/n343 ), .A2(\shift/n254 ), 
        .B(\shift/n262 ), .C(\shift/n520 ), .Y(\shift/n521 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U129  ( .A1(\shift/n583 ), .A2(\shift/n254 ), 
        .B(\shift/n262 ), .C(\shift/n514 ), .Y(\shift/n515 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U128  ( .A1(\shift/n344 ), .A2(\shift/n254 ), 
        .B(\shift/n262 ), .C(\shift/n518 ), .Y(\shift/n519 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U127  ( .A1(\shift/n693 ), .A2(\shift/n254 ), 
        .B(\shift/n262 ), .C(\shift/n509 ), .Y(\shift/n510 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U126  ( .A1(\shift/n511 ), .A2(\shift/n254 ), 
        .B(\shift/n262 ), .C(\shift/n516 ), .Y(\shift/n517 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U125  ( .A1(\shift/n583 ), .A2(\shift/n252 ), 
        .B(\shift/n260 ), .C(\shift/n586 ), .Y(\shift/n587 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U124  ( .A1(\shift/n344 ), .A2(\shift/n252 ), 
        .B(\shift/n260 ), .C(\shift/n590 ), .Y(\shift/n591 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U123  ( .A1(\shift/n342 ), .A2(\shift/n252 ), 
        .B(\shift/n260 ), .C(\shift/n594 ), .Y(\shift/n595 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U122  ( .A1(\shift/n693 ), .A2(\shift/n252 ), 
        .B(\shift/n260 ), .C(\shift/n581 ), .Y(\shift/n582 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U121  ( .A1(\shift/n343 ), .A2(\shift/n252 ), 
        .B(\shift/n260 ), .C(\shift/n592 ), .Y(\shift/n593 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U120  ( .A1(\shift/n511 ), .A2(\shift/n252 ), 
        .B(\shift/n260 ), .C(\shift/n588 ), .Y(\shift/n589 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U119  ( .A1(\shift/n334 ), .A2(\shift/n254 ), 
        .B(\shift/n261 ), .C(\shift/n539 ), .Y(\shift/n540 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U118  ( .A1(\shift/n335 ), .A2(\shift/n254 ), 
        .B(\shift/n261 ), .C(\shift/n537 ), .Y(\shift/n538 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U117  ( .A1(\shift/n338 ), .A2(\shift/n254 ), 
        .B(\shift/n262 ), .C(\shift/n531 ), .Y(\shift/n532 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U116  ( .A1(\shift/n336 ), .A2(\shift/n254 ), 
        .B(\shift/n262 ), .C(\shift/n535 ), .Y(\shift/n536 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U115  ( .A1(\shift/n340 ), .A2(\shift/n254 ), 
        .B(\shift/n262 ), .C(\shift/n526 ), .Y(\shift/n527 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U114  ( .A1(\shift/n341 ), .A2(\shift/n254 ), 
        .B(\shift/n262 ), .C(\shift/n524 ), .Y(\shift/n525 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U113  ( .A1(\shift/n332 ), .A2(\shift/n254 ), 
        .B(\shift/n261 ), .C(\shift/n543 ), .Y(\shift/n544 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U112  ( .A1(\shift/n333 ), .A2(\shift/n254 ), 
        .B(\shift/n261 ), .C(\shift/n541 ), .Y(\shift/n542 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U111  ( .A1(\shift/n339 ), .A2(\shift/n254 ), 
        .B(\shift/n262 ), .C(\shift/n528 ), .Y(\shift/n529 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U110  ( .A1(\shift/n337 ), .A2(\shift/n254 ), 
        .B(\shift/n262 ), .C(\shift/n533 ), .Y(\shift/n534 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U109  ( .A1(\shift/n341 ), .A2(\shift/n252 ), 
        .B(\shift/n259 ), .C(\shift/n596 ), .Y(\shift/n597 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U108  ( .A1(\shift/n338 ), .A2(\shift/n252 ), 
        .B(\shift/n259 ), .C(\shift/n603 ), .Y(\shift/n604 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U107  ( .A1(\shift/n333 ), .A2(\shift/n252 ), 
        .B(\shift/n259 ), .C(\shift/n613 ), .Y(\shift/n614 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U106  ( .A1(\shift/n318 ), .A2(\shift/n254 ), 
        .B(\shift/n260 ), .C(\shift/n574 ), .Y(\shift/n575 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U105  ( .A1(\shift/n319 ), .A2(\shift/n254 ), 
        .B(\shift/n260 ), .C(\shift/n572 ), .Y(\shift/n573 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U104  ( .A1(\shift/n322 ), .A2(\shift/n254 ), 
        .B(\shift/n260 ), .C(\shift/n566 ), .Y(\shift/n567 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U103  ( .A1(\shift/n326 ), .A2(\shift/n254 ), 
        .B(\shift/n261 ), .C(\shift/n557 ), .Y(\shift/n558 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U102  ( .A1(\shift/n327 ), .A2(\shift/n254 ), 
        .B(\shift/n261 ), .C(\shift/n555 ), .Y(\shift/n556 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U101  ( .A1(\shift/n330 ), .A2(\shift/n254 ), 
        .B(\shift/n261 ), .C(\shift/n549 ), .Y(\shift/n550 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U100  ( .A1(\shift/n336 ), .A2(\shift/n252 ), 
        .B(\shift/n259 ), .C(\shift/n607 ), .Y(\shift/n608 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U99  ( .A1(\shift/n316 ), .A2(\shift/n254 ), 
        .B(\shift/n260 ), .C(\shift/n578 ), .Y(\shift/n579 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U98  ( .A1(\shift/n317 ), .A2(\shift/n254 ), 
        .B(\shift/n260 ), .C(\shift/n576 ), .Y(\shift/n577 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U97  ( .A1(\shift/n320 ), .A2(\shift/n254 ), 
        .B(\shift/n260 ), .C(\shift/n570 ), .Y(\shift/n571 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U96  ( .A1(\shift/n324 ), .A2(\shift/n254 ), 
        .B(\shift/n261 ), .C(\shift/n561 ), .Y(\shift/n562 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U95  ( .A1(\shift/n325 ), .A2(\shift/n254 ), 
        .B(\shift/n261 ), .C(\shift/n559 ), .Y(\shift/n560 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U94  ( .A1(\shift/n328 ), .A2(\shift/n254 ), 
        .B(\shift/n261 ), .C(\shift/n553 ), .Y(\shift/n554 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U93  ( .A1(\shift/n334 ), .A2(\shift/n252 ), 
        .B(\shift/n259 ), .C(\shift/n611 ), .Y(\shift/n612 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U92  ( .A1(\shift/n339 ), .A2(\shift/n252 ), 
        .B(\shift/n259 ), .C(\shift/n600 ), .Y(\shift/n601 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U91  ( .A1(\shift/n323 ), .A2(\shift/n254 ), 
        .B(\shift/n261 ), .C(\shift/n563 ), .Y(\shift/n564 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U90  ( .A1(\shift/n331 ), .A2(\shift/n254 ), 
        .B(\shift/n261 ), .C(\shift/n545 ), .Y(\shift/n546 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U89  ( .A1(\shift/n335 ), .A2(\shift/n252 ), 
        .B(\shift/n259 ), .C(\shift/n609 ), .Y(\shift/n610 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U88  ( .A1(\shift/n340 ), .A2(\shift/n252 ), 
        .B(\shift/n259 ), .C(\shift/n598 ), .Y(\shift/n599 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U87  ( .A1(\shift/n337 ), .A2(\shift/n252 ), 
        .B(\shift/n259 ), .C(\shift/n605 ), .Y(\shift/n606 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U86  ( .A1(\shift/n321 ), .A2(\shift/n254 ), 
        .B(\shift/n260 ), .C(\shift/n568 ), .Y(\shift/n569 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U85  ( .A1(\shift/n329 ), .A2(\shift/n254 ), 
        .B(\shift/n261 ), .C(\shift/n551 ), .Y(\shift/n552 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U84  ( .A1(\shift/n332 ), .A2(\shift/n252 ), 
        .B(\shift/n259 ), .C(\shift/n615 ), .Y(\shift/n616 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U83  ( .A1(\shift/n317 ), .A2(\shift/n252 ), 
        .B(\shift/n258 ), .C(\shift/n660 ), .Y(\shift/n661 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U82  ( .A1(\shift/n320 ), .A2(\shift/n252 ), 
        .B(\shift/n258 ), .C(\shift/n651 ), .Y(\shift/n652 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U81  ( .A1(\shift/n325 ), .A2(\shift/n252 ), 
        .B(\shift/n258 ), .C(\shift/n639 ), .Y(\shift/n640 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U80  ( .A1(\shift/n328 ), .A2(\shift/n252 ), 
        .B(\shift/n258 ), .C(\shift/n629 ), .Y(\shift/n630 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U79  ( .A1(\shift/n316 ), .A2(\shift/n252 ), 
        .B(\shift/n258 ), .C(\shift/n662 ), .Y(\shift/n663 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U78  ( .A1(\shift/n324 ), .A2(\shift/n252 ), 
        .B(\shift/n258 ), .C(\shift/n641 ), .Y(\shift/n642 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U77  ( .A1(\shift/n318 ), .A2(\shift/n252 ), 
        .B(\shift/n258 ), .C(\shift/n658 ), .Y(\shift/n659 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U76  ( .A1(\shift/n322 ), .A2(\shift/n252 ), 
        .B(\shift/n258 ), .C(\shift/n647 ), .Y(\shift/n648 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U75  ( .A1(\shift/n326 ), .A2(\shift/n252 ), 
        .B(\shift/n258 ), .C(\shift/n637 ), .Y(\shift/n638 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U74  ( .A1(\shift/n330 ), .A2(\shift/n252 ), 
        .B(\shift/n259 ), .C(\shift/n623 ), .Y(\shift/n624 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U73  ( .A1(\shift/n323 ), .A2(\shift/n252 ), 
        .B(\shift/n258 ), .C(\shift/n643 ), .Y(\shift/n644 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U72  ( .A1(\shift/n331 ), .A2(\shift/n252 ), 
        .B(\shift/n259 ), .C(\shift/n617 ), .Y(\shift/n618 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U71  ( .A1(\shift/n319 ), .A2(\shift/n252 ), 
        .B(\shift/n258 ), .C(\shift/n653 ), .Y(\shift/n654 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U70  ( .A1(\shift/n327 ), .A2(\shift/n252 ), 
        .B(\shift/n258 ), .C(\shift/n634 ), .Y(\shift/n635 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U69  ( .A1(\shift/n321 ), .A2(\shift/n252 ), 
        .B(\shift/n258 ), .C(\shift/n649 ), .Y(\shift/n650 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U68  ( .A1(\shift/n329 ), .A2(\shift/n252 ), 
        .B(\shift/n259 ), .C(\shift/n626 ), .Y(\shift/n627 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U67  ( .A1(\shift/n272 ), .A2(\shift/n342 ), 
        .B(\shift/n267 ), .C(\shift/n364 ), .Y(\shift/n365 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U66  ( .A1(\shift/n272 ), .A2(\shift/n343 ), 
        .B(\shift/n267 ), .C(\shift/n361 ), .Y(\shift/n362 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U65  ( .A1(\shift/n272 ), .A2(\shift/n583 ), 
        .B(\shift/n267 ), .C(\shift/n352 ), .Y(\shift/n353 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U64  ( .A1(\shift/n272 ), .A2(\shift/n344 ), 
        .B(\shift/n267 ), .C(\shift/n358 ), .Y(\shift/n359 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U63  ( .A1(\shift/n272 ), .A2(\shift/n693 ), 
        .B(\shift/n267 ), .C(\shift/n345 ), .Y(\shift/n346 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U62  ( .A1(\shift/n272 ), .A2(\shift/n511 ), 
        .B(\shift/n267 ), .C(\shift/n355 ), .Y(\shift/n356 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U61  ( .A1(\shift/n347 ), .A2(\shift/n332 ), 
        .B(\shift/n266 ), .C(\shift/n395 ), .Y(\shift/n396 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U60  ( .A1(\shift/n347 ), .A2(\shift/n333 ), 
        .B(\shift/n266 ), .C(\shift/n392 ), .Y(\shift/n393 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U59  ( .A1(\shift/n347 ), .A2(\shift/n334 ), 
        .B(\shift/n266 ), .C(\shift/n389 ), .Y(\shift/n390 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U58  ( .A1(\shift/n347 ), .A2(\shift/n335 ), 
        .B(\shift/n266 ), .C(\shift/n386 ), .Y(\shift/n387 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U57  ( .A1(\shift/n272 ), .A2(\shift/n338 ), 
        .B(\shift/n267 ), .C(\shift/n377 ), .Y(\shift/n378 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U56  ( .A1(\shift/n347 ), .A2(\shift/n336 ), 
        .B(\shift/n266 ), .C(\shift/n383 ), .Y(\shift/n384 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U55  ( .A1(\shift/n272 ), .A2(\shift/n340 ), 
        .B(\shift/n267 ), .C(\shift/n370 ), .Y(\shift/n371 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U54  ( .A1(\shift/n272 ), .A2(\shift/n341 ), 
        .B(\shift/n267 ), .C(\shift/n367 ), .Y(\shift/n368 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U53  ( .A1(\shift/n272 ), .A2(\shift/n339 ), 
        .B(\shift/n267 ), .C(\shift/n373 ), .Y(\shift/n374 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U52  ( .A1(\shift/n347 ), .A2(\shift/n337 ), 
        .B(\shift/n267 ), .C(\shift/n380 ), .Y(\shift/n381 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U51  ( .A1(\shift/n347 ), .A2(\shift/n318 ), 
        .B(\shift/n265 ), .C(\shift/n428 ), .Y(\shift/n429 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U50  ( .A1(\shift/n347 ), .A2(\shift/n319 ), 
        .B(\shift/n265 ), .C(\shift/n426 ), .Y(\shift/n427 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U49  ( .A1(\shift/n347 ), .A2(\shift/n322 ), 
        .B(\shift/n265 ), .C(\shift/n420 ), .Y(\shift/n421 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U48  ( .A1(\shift/n347 ), .A2(\shift/n326 ), 
        .B(\shift/n266 ), .C(\shift/n411 ), .Y(\shift/n412 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U47  ( .A1(\shift/n347 ), .A2(\shift/n327 ), 
        .B(\shift/n266 ), .C(\shift/n409 ), .Y(\shift/n410 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U46  ( .A1(\shift/n347 ), .A2(\shift/n330 ), 
        .B(\shift/n266 ), .C(\shift/n403 ), .Y(\shift/n404 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U45  ( .A1(\shift/n347 ), .A2(\shift/n316 ), 
        .B(\shift/n265 ), .C(\shift/n432 ), .Y(\shift/n433 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U44  ( .A1(\shift/n347 ), .A2(\shift/n317 ), 
        .B(\shift/n265 ), .C(\shift/n430 ), .Y(\shift/n431 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U43  ( .A1(\shift/n347 ), .A2(\shift/n320 ), 
        .B(\shift/n265 ), .C(\shift/n424 ), .Y(\shift/n425 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U42  ( .A1(\shift/n347 ), .A2(\shift/n324 ), 
        .B(\shift/n266 ), .C(\shift/n415 ), .Y(\shift/n416 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U41  ( .A1(\shift/n347 ), .A2(\shift/n325 ), 
        .B(\shift/n266 ), .C(\shift/n413 ), .Y(\shift/n414 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U40  ( .A1(\shift/n347 ), .A2(\shift/n328 ), 
        .B(\shift/n266 ), .C(\shift/n407 ), .Y(\shift/n408 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U39  ( .A1(\shift/n347 ), .A2(\shift/n323 ), 
        .B(\shift/n265 ), .C(\shift/n417 ), .Y(\shift/n418 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U38  ( .A1(\shift/n347 ), .A2(\shift/n331 ), 
        .B(\shift/n266 ), .C(\shift/n399 ), .Y(\shift/n400 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U37  ( .A1(\shift/n318 ), .A2(\shift/n251 ), 
        .B(\shift/n263 ), .C(\shift/n501 ), .Y(\shift/n502 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U36  ( .A1(\shift/n319 ), .A2(\shift/n251 ), 
        .B(\shift/n263 ), .C(\shift/n499 ), .Y(\shift/n500 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U35  ( .A1(\shift/n347 ), .A2(\shift/n321 ), 
        .B(\shift/n265 ), .C(\shift/n422 ), .Y(\shift/n423 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U34  ( .A1(\shift/n347 ), .A2(\shift/n329 ), 
        .B(\shift/n266 ), .C(\shift/n405 ), .Y(\shift/n406 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U33  ( .A1(\shift/n316 ), .A2(\shift/n251 ), 
        .B(\shift/n262 ), .C(\shift/n505 ), .Y(\shift/n506 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U32  ( .A1(\shift/n317 ), .A2(\shift/n251 ), 
        .B(\shift/n263 ), .C(\shift/n503 ), .Y(\shift/n504 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U31  ( .A1(\shift/n320 ), .A2(\shift/n251 ), 
        .B(\shift/n263 ), .C(\shift/n497 ), .Y(\shift/n498 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U30  ( .A1(\shift/n321 ), .A2(\shift/n251 ), 
        .B(\shift/n263 ), .C(\shift/n495 ), .Y(\shift/n496 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U29  ( .A1(\shift/n332 ), .A2(\shift/n250 ), 
        .B(\shift/n264 ), .C(\shift/n469 ), .Y(\shift/n470 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U28  ( .A1(\shift/n333 ), .A2(\shift/n250 ), 
        .B(\shift/n264 ), .C(\shift/n467 ), .Y(\shift/n468 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U27  ( .A1(\shift/n334 ), .A2(\shift/n250 ), 
        .B(\shift/n264 ), .C(\shift/n465 ), .Y(\shift/n466 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U26  ( .A1(\shift/n335 ), .A2(\shift/n249 ), 
        .B(\shift/n264 ), .C(\shift/n463 ), .Y(\shift/n464 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U25  ( .A1(\shift/n336 ), .A2(\shift/n249 ), 
        .B(\shift/n264 ), .C(\shift/n461 ), .Y(\shift/n462 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U24  ( .A1(\shift/n337 ), .A2(\shift/n249 ), 
        .B(\shift/n264 ), .C(\shift/n459 ), .Y(\shift/n460 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U23  ( .A1(\shift/n338 ), .A2(\shift/n249 ), 
        .B(\shift/n264 ), .C(\shift/n457 ), .Y(\shift/n458 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U22  ( .A1(\shift/n339 ), .A2(\shift/n249 ), 
        .B(\shift/n264 ), .C(\shift/n454 ), .Y(\shift/n455 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U21  ( .A1(\shift/n340 ), .A2(\shift/n249 ), 
        .B(\shift/n264 ), .C(\shift/n451 ), .Y(\shift/n452 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U20  ( .A1(\shift/n341 ), .A2(\shift/n249 ), 
        .B(\shift/n264 ), .C(\shift/n449 ), .Y(\shift/n450 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U19  ( .A1(\shift/n342 ), .A2(\shift/n249 ), 
        .B(\shift/n264 ), .C(\shift/n447 ), .Y(\shift/n448 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U18  ( .A1(\shift/n343 ), .A2(\shift/n249 ), 
        .B(\shift/n265 ), .C(\shift/n445 ), .Y(\shift/n446 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U17  ( .A1(\shift/n344 ), .A2(\shift/n249 ), 
        .B(\shift/n265 ), .C(\shift/n443 ), .Y(\shift/n444 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U16  ( .A1(\shift/n511 ), .A2(\shift/n249 ), 
        .B(\shift/n265 ), .C(\shift/n441 ), .Y(\shift/n442 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U15  ( .A1(\shift/n583 ), .A2(\shift/n249 ), 
        .B(\shift/n265 ), .C(\shift/n439 ), .Y(\shift/n440 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U14  ( .A1(\shift/n693 ), .A2(\shift/n249 ), 
        .B(\shift/n265 ), .C(\shift/n435 ), .Y(\shift/n436 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U13  ( .A1(\shift/n322 ), .A2(\shift/n250 ), 
        .B(\shift/n263 ), .C(\shift/n493 ), .Y(\shift/n494 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U12  ( .A1(\shift/n323 ), .A2(\shift/n250 ), 
        .B(\shift/n263 ), .C(\shift/n490 ), .Y(\shift/n491 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U11  ( .A1(\shift/n324 ), .A2(\shift/n250 ), 
        .B(\shift/n263 ), .C(\shift/n488 ), .Y(\shift/n489 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U10  ( .A1(\shift/n325 ), .A2(\shift/n250 ), 
        .B(\shift/n263 ), .C(\shift/n486 ), .Y(\shift/n487 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U9  ( .A1(\shift/n326 ), .A2(\shift/n250 ), 
        .B(\shift/n263 ), .C(\shift/n484 ), .Y(\shift/n485 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U8  ( .A1(\shift/n327 ), .A2(\shift/n250 ), 
        .B(\shift/n263 ), .C(\shift/n482 ), .Y(\shift/n483 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U7  ( .A1(\shift/n328 ), .A2(\shift/n250 ), 
        .B(\shift/n263 ), .C(\shift/n480 ), .Y(\shift/n481 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U6  ( .A1(\shift/n329 ), .A2(\shift/n250 ), 
        .B(\shift/n263 ), .C(\shift/n478 ), .Y(\shift/n479 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U5  ( .A1(\shift/n330 ), .A2(\shift/n250 ), 
        .B(\shift/n264 ), .C(\shift/n476 ), .Y(\shift/n477 ) );
  O2A1O1Ixp33_ASAP7_75t_L \shift/U4  ( .A1(\shift/n331 ), .A2(\shift/n250 ), 
        .B(\shift/n264 ), .C(\shift/n472 ), .Y(\shift/n473 ) );
  TIEHIx1_ASAP7_75t_L \shift/U3  ( .H(\shift/n13 ) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[48]  ( .D(\shift/n18 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[48]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[49]  ( .D(\shift/n19 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[49]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[50]  ( .D(\shift/n16 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[50]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[51]  ( .D(\shift/n20 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[51]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[52]  ( .D(\shift/n21 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[52]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[53]  ( .D(\shift/n22 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[53]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[54]  ( .D(\shift/n23 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[54]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[55]  ( .D(\shift/n24 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[55]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[56]  ( .D(\shift/n25 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[56]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[57]  ( .D(\shift/n26 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[57]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[32]  ( .D(\shift/n50 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[32]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[33]  ( .D(\shift/n51 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[33]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[34]  ( .D(\shift/n42 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[34]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[35]  ( .D(\shift/n52 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[35]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[36]  ( .D(\shift/n53 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[36]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[37]  ( .D(\shift/n54 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[37]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[38]  ( .D(\shift/n55 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[38]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[39]  ( .D(\shift/n56 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[39]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[40]  ( .D(\shift/n57 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[40]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[41]  ( .D(\shift/n58 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[41]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[42]  ( .D(\shift/n43 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[42]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[43]  ( .D(\shift/n59 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[43]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[44]  ( .D(\shift/n60 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[44]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[45]  ( .D(\shift/n61 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[45]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[46]  ( .D(\shift/n62 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[46]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[47]  ( .D(\shift/n63 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[47]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[58]  ( .D(\shift/n17 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[58]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[59]  ( .D(\shift/n27 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[59]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[62]  ( .D(\shift/n30 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[62]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[63]  ( .D(\shift/n31 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[63]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[18]  ( .D(\shift/n33 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[18]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[26]  ( .D(\shift/n38 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[26]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[60]  ( .D(\shift/n28 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[60]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[61]  ( .D(\shift/n29 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[61]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[16]  ( .D(\shift/n32 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[16]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[24]  ( .D(\shift/n37 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[24]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[19]  ( .D(\shift/n34 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[19]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[22]  ( .D(\shift/n35 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[22]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[23]  ( .D(\shift/n36 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[23]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[27]  ( .D(\shift/n39 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[27]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[30]  ( .D(\shift/n40 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[30]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[31]  ( .D(\shift/n41 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[31]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[17]  ( .D(\shift/n44 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[17]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[20]  ( .D(\shift/n45 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[20]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[21]  ( .D(\shift/n46 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[21]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[25]  ( .D(\shift/n47 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[25]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[28]  ( .D(\shift/n48 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[28]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[29]  ( .D(\shift/n49 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[29]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[10]  ( .D(\shift/n70 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[10]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[8]  ( .D(\shift/n69 ), .CLK(wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[8]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[6]  ( .D(\shift/n67 ), .CLK(wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[6]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[7]  ( .D(\shift/n68 ), .CLK(wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[7]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[11]  ( .D(\shift/n74 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[11]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[9]  ( .D(\shift/n75 ), .CLK(wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[9]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[12]  ( .D(\shift/n76 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[12]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[13]  ( .D(\shift/n77 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[13]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[14]  ( .D(\shift/n78 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[14]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[15]  ( .D(\shift/n79 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[15]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[2]  ( .D(\shift/n64 ), .CLK(wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[2]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[0]  ( .D(\shift/n65 ), .CLK(wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[0]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[3]  ( .D(\shift/n66 ), .CLK(wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[3]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[1]  ( .D(\shift/n71 ), .CLK(wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[1]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[4]  ( .D(\shift/n72 ), .CLK(wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[4]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[5]  ( .D(\shift/n73 ), .CLK(wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[5]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[114]  ( .D(\shift/n119 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[114]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[122]  ( .D(\shift/n121 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[122]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[116]  ( .D(\shift/n124 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[116]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[124]  ( .D(\shift/n125 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[124]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[112]  ( .D(\shift/n118 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[112]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[120]  ( .D(\shift/n120 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[120]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[113]  ( .D(\shift/n139 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[113]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[117]  ( .D(\shift/n140 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[117]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[121]  ( .D(\shift/n141 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[121]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[125]  ( .D(\shift/n142 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[125]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[119]  ( .D(\shift/n131 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[119]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[127]  ( .D(\shift/n134 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[127]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[115]  ( .D(\shift/n129 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[115]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[118]  ( .D(\shift/n130 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[118]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[123]  ( .D(\shift/n132 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[123]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[126]  ( .D(\shift/n133 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[126]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[111]  ( .D(\shift/n117 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[111]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[82]  ( .D(\shift/n80 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[82]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[90]  ( .D(\shift/n81 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[90]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[106]  ( .D(\shift/n115 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[106]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[103]  ( .D(\shift/n114 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[103]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[108]  ( .D(\shift/n116 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[108]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[80]  ( .D(\shift/n82 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[80]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[88]  ( .D(\shift/n89 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[88]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[104]  ( .D(\shift/n123 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[104]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[109]  ( .D(\shift/n138 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[109]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[83]  ( .D(\shift/n84 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[83]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[86]  ( .D(\shift/n87 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[86]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[87]  ( .D(\shift/n88 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[87]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[91]  ( .D(\shift/n91 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[91]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[94]  ( .D(\shift/n94 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[94]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[95]  ( .D(\shift/n95 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[95]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[107]  ( .D(\shift/n137 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[107]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[81]  ( .D(\shift/n83 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[81]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[84]  ( .D(\shift/n85 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[84]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[85]  ( .D(\shift/n86 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[85]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[89]  ( .D(\shift/n90 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[89]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[92]  ( .D(\shift/n92 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[92]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[93]  ( .D(\shift/n93 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[93]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[110]  ( .D(\shift/n128 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[110]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[105]  ( .D(\shift/n127 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[105]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[102]  ( .D(\shift/n143 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[102]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[74]  ( .D(\shift/n97 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[74]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[72]  ( .D(\shift/n105 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[72]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[78]  ( .D(\shift/n110 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[78]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[79]  ( .D(\shift/n111 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[79]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[70]  ( .D(\shift/n103 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[70]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[71]  ( .D(\shift/n104 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[71]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[75]  ( .D(\shift/n107 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[75]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[73]  ( .D(\shift/n106 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[73]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[76]  ( .D(\shift/n108 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[76]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[77]  ( .D(\shift/n109 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[77]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[98]  ( .D(\shift/n112 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[98]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[100]  ( .D(\shift/n113 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[100]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[96]  ( .D(\shift/n122 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[96]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[101]  ( .D(\shift/n136 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[101]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[99]  ( .D(\shift/n135 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[99]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[97]  ( .D(\shift/n126 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[97]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[66]  ( .D(\shift/n96 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[66]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[64]  ( .D(\shift/n98 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[64]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[67]  ( .D(\shift/n100 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[67]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[65]  ( .D(\shift/n99 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[65]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[68]  ( .D(\shift/n101 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[68]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/data_reg[69]  ( .D(\shift/n102 ), .CLK(
        wb_clk_i), .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(rx[69]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/s_out_reg  ( .D(\shift/n3 ), .CLK(wb_clk_i), 
        .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(mosi_pad_o) );
  DFFASRHQNx1_ASAP7_75t_L \shift/cnt_reg[7]  ( .D(\shift/n5 ), .CLK(wb_clk_i), 
        .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(\shift/cnt [7]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/cnt_reg[6]  ( .D(\shift/n6 ), .CLK(wb_clk_i), 
        .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(\shift/cnt [6]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/cnt_reg[5]  ( .D(\shift/n7 ), .CLK(wb_clk_i), 
        .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(\shift/cnt [5]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/cnt_reg[4]  ( .D(\shift/n8 ), .CLK(wb_clk_i), 
        .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(\shift/cnt [4]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/cnt_reg[0]  ( .D(\shift/n1 ), .CLK(wb_clk_i), 
        .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(\shift/cnt [0]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/cnt_reg[1]  ( .D(\shift/n9 ), .CLK(wb_clk_i), 
        .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(\shift/cnt [1]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/cnt_reg[2]  ( .D(\shift/n10 ), .CLK(wb_clk_i), 
        .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(\shift/cnt [2]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/cnt_reg[3]  ( .D(\shift/n11 ), .CLK(wb_clk_i), 
        .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(\shift/cnt [3]) );
  DFFASRHQNx1_ASAP7_75t_L \shift/tip_reg  ( .D(\shift/n12 ), .CLK(wb_clk_i), 
        .SETN(\shift/n315 ), .RESETN(\shift/n13 ), .QN(tip) );
  AO22x1_ASAP7_75t_L \shift/U844  ( .A1(\shift/n309 ), .A2(\shift/n696 ), .B1(
        \shift/N31 ), .B2(ctrl[11]), .Y(\shift/N22 ) );
  AO22x1_ASAP7_75t_L \shift/U843  ( .A1(\shift/N39 ), .A2(\shift/n696 ), .B1(
        \shift/N32 ), .B2(ctrl[11]), .Y(\shift/N23 ) );
  AO22x1_ASAP7_75t_L \shift/U842  ( .A1(\shift/N40 ), .A2(\shift/n696 ), .B1(
        \shift/N33 ), .B2(ctrl[11]), .Y(\shift/N24 ) );
  AO22x1_ASAP7_75t_L \shift/U841  ( .A1(\shift/N41 ), .A2(\shift/n696 ), .B1(
        \shift/N34 ), .B2(ctrl[11]), .Y(\shift/N25 ) );
  AO22x1_ASAP7_75t_L \shift/U840  ( .A1(\shift/N42 ), .A2(\shift/n696 ), .B1(
        \shift/N35 ), .B2(ctrl[11]), .Y(\shift/N26 ) );
  AO22x1_ASAP7_75t_L \shift/U839  ( .A1(\shift/N43 ), .A2(\shift/n696 ), .B1(
        \shift/N36 ), .B2(ctrl[11]), .Y(\shift/N27 ) );
  AO22x1_ASAP7_75t_L \shift/U837  ( .A1(\shift/cnt [0]), .A2(\shift/n694 ), 
        .B1(\shift/N47 ), .B2(ctrl[9]), .Y(\shift/N54 ) );
  AO22x1_ASAP7_75t_L \shift/U836  ( .A1(\shift/cnt [1]), .A2(\shift/n694 ), 
        .B1(\shift/N48 ), .B2(ctrl[9]), .Y(\shift/N55 ) );
  AO22x1_ASAP7_75t_L \shift/U835  ( .A1(\shift/cnt [2]), .A2(\shift/n694 ), 
        .B1(\shift/N49 ), .B2(ctrl[9]), .Y(\shift/N56 ) );
  AO22x1_ASAP7_75t_L \shift/U834  ( .A1(\shift/cnt [3]), .A2(\shift/n694 ), 
        .B1(\shift/N50 ), .B2(ctrl[9]), .Y(\shift/N57 ) );
  AO22x1_ASAP7_75t_L \shift/U833  ( .A1(\shift/cnt [4]), .A2(\shift/n694 ), 
        .B1(\shift/N51 ), .B2(ctrl[9]), .Y(\shift/N58 ) );
  AO22x1_ASAP7_75t_L \shift/U832  ( .A1(\shift/cnt [5]), .A2(\shift/n694 ), 
        .B1(\shift/N52 ), .B2(ctrl[9]), .Y(\shift/N59 ) );
  AO22x1_ASAP7_75t_L \shift/U831  ( .A1(\shift/cnt [6]), .A2(\shift/n694 ), 
        .B1(\shift/N53 ), .B2(ctrl[9]), .Y(\shift/N60 ) );
  NAND5xp2_ASAP7_75t_L \shift/U830  ( .A(\shift/n309 ), .B(\shift/n310 ), .C(
        \shift/n311 ), .D(\shift/n312 ), .E(\shift/n692 ), .Y(\shift/n671 ) );
  AOI32xp33_ASAP7_75t_L \shift/U829  ( .A1(last_bit), .A2(pos_edge), .A3(tip), 
        .B1(ctrl[8]), .B2(\shift/n300 ), .Y(\shift/n691 ) );
  OR4x1_ASAP7_75t_L \shift/U827  ( .A(ctrl[0]), .B(ctrl[1]), .C(ctrl[2]), .D(
        ctrl[3]), .Y(\shift/n683 ) );
  NOR5xp2_ASAP7_75t_L \shift/U826  ( .A(\shift/n683 ), .B(tip), .C(ctrl[6]), 
        .D(ctrl[5]), .E(ctrl[4]), .Y(\shift/n682 ) );
  OAI221xp5_ASAP7_75t_L \shift/U823  ( .A1(\shift/n666 ), .A2(\shift/n303 ), 
        .B1(\shift/n667 ), .B2(\shift/n311 ), .C(\shift/n677 ), .Y(
        \shift/n633 ) );
  OAI221xp5_ASAP7_75t_L \shift/U822  ( .A1(\shift/n666 ), .A2(\shift/n304 ), 
        .B1(\shift/n667 ), .B2(\shift/n312 ), .C(\shift/n676 ), .Y(
        \shift/n632 ) );
  AND2x2_ASAP7_75t_L \shift/U821  ( .A(\shift/n633 ), .B(\shift/n632 ), .Y(
        \shift/n655 ) );
  OAI221xp5_ASAP7_75t_L \shift/U820  ( .A1(\shift/n666 ), .A2(\shift/cnt [0]), 
        .B1(\shift/n667 ), .B2(\shift/n309 ), .C(\shift/n675 ), .Y(
        \shift/n657 ) );
  OAI221xp5_ASAP7_75t_L \shift/U819  ( .A1(\shift/n666 ), .A2(\shift/n302 ), 
        .B1(\shift/n667 ), .B2(\shift/n310 ), .C(\shift/n674 ), .Y(
        \shift/n656 ) );
  AND2x2_ASAP7_75t_L \shift/U818  ( .A(\shift/n657 ), .B(\shift/n656 ), .Y(
        \shift/n631 ) );
  AND2x2_ASAP7_75t_L \shift/U817  ( .A(\shift/n507 ), .B(\shift/n272 ), .Y(
        \shift/n580 ) );
  AND2x2_ASAP7_75t_L \shift/U816  ( .A(\_0_net_[3] ), .B(\shift/n300 ), .Y(
        \shift/n665 ) );
  OA211x2_ASAP7_75t_L \shift/U815  ( .A1(sclk_pad_o), .A2(\shift/n671 ), .B(
        \shift/n580 ), .C(\shift/n672 ), .Y(\shift/n398 ) );
  OAI221xp5_ASAP7_75t_L \shift/U814  ( .A1(\shift/n666 ), .A2(\shift/n305 ), 
        .B1(\shift/n667 ), .B2(\shift/n280 ), .C(\shift/n670 ), .Y(
        \shift/n434 ) );
  OAI221xp5_ASAP7_75t_L \shift/U813  ( .A1(\shift/n666 ), .A2(\shift/n306 ), 
        .B1(\shift/n667 ), .B2(\shift/n313 ), .C(\shift/n669 ), .Y(
        \shift/n471 ) );
  OAI221xp5_ASAP7_75t_L \shift/U812  ( .A1(\shift/n666 ), .A2(\shift/n307 ), 
        .B1(\shift/n667 ), .B2(\shift/n314 ), .C(\shift/n668 ), .Y(
        \shift/n508 ) );
  OA21x2_ASAP7_75t_L \shift/U810  ( .A1(\shift/n397 ), .A2(\shift/n619 ), .B(
        \shift/n645 ), .Y(\shift/n662 ) );
  AND2x2_ASAP7_75t_L \shift/U808  ( .A(\shift/n296 ), .B(\shift/n656 ), .Y(
        \shift/n628 ) );
  OA21x2_ASAP7_75t_L \shift/U807  ( .A1(\shift/n394 ), .A2(\shift/n619 ), .B(
        \shift/n645 ), .Y(\shift/n660 ) );
  OA21x2_ASAP7_75t_L \shift/U805  ( .A1(\shift/n391 ), .A2(\shift/n619 ), .B(
        \shift/n645 ), .Y(\shift/n658 ) );
  OA21x2_ASAP7_75t_L \shift/U803  ( .A1(\shift/n388 ), .A2(\shift/n619 ), .B(
        \shift/n645 ), .Y(\shift/n653 ) );
  AND2x2_ASAP7_75t_L \shift/U801  ( .A(\shift/n295 ), .B(\shift/n632 ), .Y(
        \shift/n646 ) );
  OA21x2_ASAP7_75t_L \shift/U800  ( .A1(\shift/n385 ), .A2(\shift/n619 ), .B(
        \shift/n645 ), .Y(\shift/n651 ) );
  OA21x2_ASAP7_75t_L \shift/U798  ( .A1(\shift/n382 ), .A2(\shift/n619 ), .B(
        \shift/n645 ), .Y(\shift/n649 ) );
  OA21x2_ASAP7_75t_L \shift/U796  ( .A1(\shift/n379 ), .A2(\shift/n619 ), .B(
        \shift/n645 ), .Y(\shift/n647 ) );
  OA21x2_ASAP7_75t_L \shift/U794  ( .A1(\shift/n375 ), .A2(\shift/n619 ), .B(
        \shift/n645 ), .Y(\shift/n643 ) );
  OA21x2_ASAP7_75t_L \shift/U792  ( .A1(\shift/n372 ), .A2(\shift/n619 ), .B(
        \shift/n620 ), .Y(\shift/n641 ) );
  OA21x2_ASAP7_75t_L \shift/U790  ( .A1(\shift/n369 ), .A2(\shift/n619 ), .B(
        \shift/n620 ), .Y(\shift/n639 ) );
  OA21x2_ASAP7_75t_L \shift/U788  ( .A1(\shift/n366 ), .A2(\shift/n619 ), .B(
        \shift/n620 ), .Y(\shift/n637 ) );
  OA21x2_ASAP7_75t_L \shift/U786  ( .A1(\shift/n363 ), .A2(\shift/n619 ), .B(
        \shift/n620 ), .Y(\shift/n634 ) );
  OA21x2_ASAP7_75t_L \shift/U784  ( .A1(\shift/n360 ), .A2(\shift/n619 ), .B(
        \shift/n620 ), .Y(\shift/n629 ) );
  OA21x2_ASAP7_75t_L \shift/U782  ( .A1(\shift/n357 ), .A2(\shift/n619 ), .B(
        \shift/n620 ), .Y(\shift/n626 ) );
  OA21x2_ASAP7_75t_L \shift/U780  ( .A1(\shift/n354 ), .A2(\shift/n619 ), .B(
        \shift/n620 ), .Y(\shift/n623 ) );
  OA21x2_ASAP7_75t_L \shift/U778  ( .A1(\shift/n350 ), .A2(\shift/n619 ), .B(
        \shift/n620 ), .Y(\shift/n617 ) );
  OA21x2_ASAP7_75t_L \shift/U776  ( .A1(\shift/n397 ), .A2(\shift/n584 ), .B(
        \shift/n602 ), .Y(\shift/n615 ) );
  OA21x2_ASAP7_75t_L \shift/U774  ( .A1(\shift/n394 ), .A2(\shift/n584 ), .B(
        \shift/n602 ), .Y(\shift/n613 ) );
  OA21x2_ASAP7_75t_L \shift/U772  ( .A1(\shift/n391 ), .A2(\shift/n584 ), .B(
        \shift/n602 ), .Y(\shift/n611 ) );
  OA21x2_ASAP7_75t_L \shift/U770  ( .A1(\shift/n388 ), .A2(\shift/n584 ), .B(
        \shift/n602 ), .Y(\shift/n609 ) );
  OA21x2_ASAP7_75t_L \shift/U768  ( .A1(\shift/n385 ), .A2(\shift/n584 ), .B(
        \shift/n602 ), .Y(\shift/n607 ) );
  OA21x2_ASAP7_75t_L \shift/U766  ( .A1(\shift/n382 ), .A2(\shift/n584 ), .B(
        \shift/n602 ), .Y(\shift/n605 ) );
  OA21x2_ASAP7_75t_L \shift/U764  ( .A1(\shift/n379 ), .A2(\shift/n584 ), .B(
        \shift/n602 ), .Y(\shift/n603 ) );
  OA21x2_ASAP7_75t_L \shift/U762  ( .A1(\shift/n375 ), .A2(\shift/n584 ), .B(
        \shift/n602 ), .Y(\shift/n600 ) );
  OA21x2_ASAP7_75t_L \shift/U760  ( .A1(\shift/n372 ), .A2(\shift/n584 ), .B(
        \shift/n585 ), .Y(\shift/n598 ) );
  OA21x2_ASAP7_75t_L \shift/U758  ( .A1(\shift/n369 ), .A2(\shift/n584 ), .B(
        \shift/n585 ), .Y(\shift/n596 ) );
  OA21x2_ASAP7_75t_L \shift/U756  ( .A1(\shift/n366 ), .A2(\shift/n584 ), .B(
        \shift/n585 ), .Y(\shift/n594 ) );
  OA21x2_ASAP7_75t_L \shift/U754  ( .A1(\shift/n363 ), .A2(\shift/n584 ), .B(
        \shift/n585 ), .Y(\shift/n592 ) );
  OA21x2_ASAP7_75t_L \shift/U752  ( .A1(\shift/n360 ), .A2(\shift/n584 ), .B(
        \shift/n585 ), .Y(\shift/n590 ) );
  OA21x2_ASAP7_75t_L \shift/U750  ( .A1(\shift/n357 ), .A2(\shift/n584 ), .B(
        \shift/n585 ), .Y(\shift/n588 ) );
  OA21x2_ASAP7_75t_L \shift/U748  ( .A1(\shift/n354 ), .A2(\shift/n584 ), .B(
        \shift/n585 ), .Y(\shift/n586 ) );
  OA21x2_ASAP7_75t_L \shift/U746  ( .A1(\shift/n350 ), .A2(\shift/n584 ), .B(
        \shift/n585 ), .Y(\shift/n581 ) );
  OA21x2_ASAP7_75t_L \shift/U744  ( .A1(\shift/n397 ), .A2(\shift/n547 ), .B(
        \shift/n565 ), .Y(\shift/n578 ) );
  OA21x2_ASAP7_75t_L \shift/U742  ( .A1(\shift/n394 ), .A2(\shift/n547 ), .B(
        \shift/n565 ), .Y(\shift/n576 ) );
  OA21x2_ASAP7_75t_L \shift/U740  ( .A1(\shift/n391 ), .A2(\shift/n547 ), .B(
        \shift/n565 ), .Y(\shift/n574 ) );
  OA21x2_ASAP7_75t_L \shift/U738  ( .A1(\shift/n388 ), .A2(\shift/n547 ), .B(
        \shift/n565 ), .Y(\shift/n572 ) );
  OA21x2_ASAP7_75t_L \shift/U736  ( .A1(\shift/n385 ), .A2(\shift/n547 ), .B(
        \shift/n565 ), .Y(\shift/n570 ) );
  OA21x2_ASAP7_75t_L \shift/U734  ( .A1(\shift/n382 ), .A2(\shift/n547 ), .B(
        \shift/n565 ), .Y(\shift/n568 ) );
  OA21x2_ASAP7_75t_L \shift/U732  ( .A1(\shift/n379 ), .A2(\shift/n547 ), .B(
        \shift/n565 ), .Y(\shift/n566 ) );
  OA21x2_ASAP7_75t_L \shift/U730  ( .A1(\shift/n375 ), .A2(\shift/n547 ), .B(
        \shift/n565 ), .Y(\shift/n563 ) );
  OA21x2_ASAP7_75t_L \shift/U728  ( .A1(\shift/n372 ), .A2(\shift/n547 ), .B(
        \shift/n548 ), .Y(\shift/n561 ) );
  OA21x2_ASAP7_75t_L \shift/U726  ( .A1(\shift/n369 ), .A2(\shift/n547 ), .B(
        \shift/n548 ), .Y(\shift/n559 ) );
  OA21x2_ASAP7_75t_L \shift/U724  ( .A1(\shift/n366 ), .A2(\shift/n547 ), .B(
        \shift/n548 ), .Y(\shift/n557 ) );
  OA21x2_ASAP7_75t_L \shift/U722  ( .A1(\shift/n363 ), .A2(\shift/n547 ), .B(
        \shift/n548 ), .Y(\shift/n555 ) );
  OA21x2_ASAP7_75t_L \shift/U720  ( .A1(\shift/n360 ), .A2(\shift/n547 ), .B(
        \shift/n548 ), .Y(\shift/n553 ) );
  OA21x2_ASAP7_75t_L \shift/U718  ( .A1(\shift/n357 ), .A2(\shift/n547 ), .B(
        \shift/n548 ), .Y(\shift/n551 ) );
  OA21x2_ASAP7_75t_L \shift/U716  ( .A1(\shift/n354 ), .A2(\shift/n547 ), .B(
        \shift/n548 ), .Y(\shift/n549 ) );
  OA21x2_ASAP7_75t_L \shift/U714  ( .A1(\shift/n350 ), .A2(\shift/n547 ), .B(
        \shift/n548 ), .Y(\shift/n545 ) );
  OA21x2_ASAP7_75t_L \shift/U712  ( .A1(\shift/n397 ), .A2(\shift/n512 ), .B(
        \shift/n530 ), .Y(\shift/n543 ) );
  OA21x2_ASAP7_75t_L \shift/U710  ( .A1(\shift/n394 ), .A2(\shift/n512 ), .B(
        \shift/n530 ), .Y(\shift/n541 ) );
  OA21x2_ASAP7_75t_L \shift/U708  ( .A1(\shift/n391 ), .A2(\shift/n512 ), .B(
        \shift/n530 ), .Y(\shift/n539 ) );
  OA21x2_ASAP7_75t_L \shift/U706  ( .A1(\shift/n388 ), .A2(\shift/n512 ), .B(
        \shift/n530 ), .Y(\shift/n537 ) );
  OA21x2_ASAP7_75t_L \shift/U704  ( .A1(\shift/n385 ), .A2(\shift/n512 ), .B(
        \shift/n530 ), .Y(\shift/n535 ) );
  OA21x2_ASAP7_75t_L \shift/U702  ( .A1(\shift/n382 ), .A2(\shift/n512 ), .B(
        \shift/n530 ), .Y(\shift/n533 ) );
  OA21x2_ASAP7_75t_L \shift/U700  ( .A1(\shift/n379 ), .A2(\shift/n512 ), .B(
        \shift/n530 ), .Y(\shift/n531 ) );
  OA21x2_ASAP7_75t_L \shift/U698  ( .A1(\shift/n375 ), .A2(\shift/n512 ), .B(
        \shift/n530 ), .Y(\shift/n528 ) );
  OA21x2_ASAP7_75t_L \shift/U696  ( .A1(\shift/n372 ), .A2(\shift/n512 ), .B(
        \shift/n513 ), .Y(\shift/n526 ) );
  OA21x2_ASAP7_75t_L \shift/U694  ( .A1(\shift/n369 ), .A2(\shift/n512 ), .B(
        \shift/n513 ), .Y(\shift/n524 ) );
  OA21x2_ASAP7_75t_L \shift/U692  ( .A1(\shift/n366 ), .A2(\shift/n512 ), .B(
        \shift/n513 ), .Y(\shift/n522 ) );
  OA21x2_ASAP7_75t_L \shift/U690  ( .A1(\shift/n363 ), .A2(\shift/n512 ), .B(
        \shift/n513 ), .Y(\shift/n520 ) );
  OA21x2_ASAP7_75t_L \shift/U688  ( .A1(\shift/n360 ), .A2(\shift/n512 ), .B(
        \shift/n513 ), .Y(\shift/n518 ) );
  OA21x2_ASAP7_75t_L \shift/U686  ( .A1(\shift/n357 ), .A2(\shift/n512 ), .B(
        \shift/n513 ), .Y(\shift/n516 ) );
  OA21x2_ASAP7_75t_L \shift/U684  ( .A1(\shift/n354 ), .A2(\shift/n512 ), .B(
        \shift/n513 ), .Y(\shift/n514 ) );
  OA21x2_ASAP7_75t_L \shift/U682  ( .A1(\shift/n350 ), .A2(\shift/n512 ), .B(
        \shift/n513 ), .Y(\shift/n509 ) );
  OA21x2_ASAP7_75t_L \shift/U680  ( .A1(\shift/n397 ), .A2(\shift/n474 ), .B(
        \shift/n492 ), .Y(\shift/n505 ) );
  OA21x2_ASAP7_75t_L \shift/U678  ( .A1(\shift/n394 ), .A2(\shift/n474 ), .B(
        \shift/n492 ), .Y(\shift/n503 ) );
  OA21x2_ASAP7_75t_L \shift/U676  ( .A1(\shift/n391 ), .A2(\shift/n474 ), .B(
        \shift/n492 ), .Y(\shift/n501 ) );
  OA21x2_ASAP7_75t_L \shift/U674  ( .A1(\shift/n388 ), .A2(\shift/n474 ), .B(
        \shift/n492 ), .Y(\shift/n499 ) );
  OA21x2_ASAP7_75t_L \shift/U672  ( .A1(\shift/n385 ), .A2(\shift/n474 ), .B(
        \shift/n492 ), .Y(\shift/n497 ) );
  OA21x2_ASAP7_75t_L \shift/U670  ( .A1(\shift/n382 ), .A2(\shift/n474 ), .B(
        \shift/n492 ), .Y(\shift/n495 ) );
  OA21x2_ASAP7_75t_L \shift/U668  ( .A1(\shift/n379 ), .A2(\shift/n474 ), .B(
        \shift/n492 ), .Y(\shift/n493 ) );
  OA21x2_ASAP7_75t_L \shift/U666  ( .A1(\shift/n375 ), .A2(\shift/n474 ), .B(
        \shift/n492 ), .Y(\shift/n490 ) );
  OA21x2_ASAP7_75t_L \shift/U664  ( .A1(\shift/n372 ), .A2(\shift/n474 ), .B(
        \shift/n475 ), .Y(\shift/n488 ) );
  OA21x2_ASAP7_75t_L \shift/U662  ( .A1(\shift/n369 ), .A2(\shift/n474 ), .B(
        \shift/n475 ), .Y(\shift/n486 ) );
  OA21x2_ASAP7_75t_L \shift/U660  ( .A1(\shift/n366 ), .A2(\shift/n474 ), .B(
        \shift/n475 ), .Y(\shift/n484 ) );
  OA21x2_ASAP7_75t_L \shift/U658  ( .A1(\shift/n363 ), .A2(\shift/n474 ), .B(
        \shift/n475 ), .Y(\shift/n482 ) );
  OA21x2_ASAP7_75t_L \shift/U656  ( .A1(\shift/n360 ), .A2(\shift/n474 ), .B(
        \shift/n475 ), .Y(\shift/n480 ) );
  OA21x2_ASAP7_75t_L \shift/U654  ( .A1(\shift/n357 ), .A2(\shift/n474 ), .B(
        \shift/n475 ), .Y(\shift/n478 ) );
  OA21x2_ASAP7_75t_L \shift/U652  ( .A1(\shift/n354 ), .A2(\shift/n474 ), .B(
        \shift/n475 ), .Y(\shift/n476 ) );
  OA21x2_ASAP7_75t_L \shift/U650  ( .A1(\shift/n350 ), .A2(\shift/n474 ), .B(
        \shift/n475 ), .Y(\shift/n472 ) );
  OA21x2_ASAP7_75t_L \shift/U648  ( .A1(\shift/n397 ), .A2(\shift/n437 ), .B(
        \shift/n456 ), .Y(\shift/n469 ) );
  OA21x2_ASAP7_75t_L \shift/U646  ( .A1(\shift/n394 ), .A2(\shift/n437 ), .B(
        \shift/n456 ), .Y(\shift/n467 ) );
  OA21x2_ASAP7_75t_L \shift/U644  ( .A1(\shift/n391 ), .A2(\shift/n437 ), .B(
        \shift/n456 ), .Y(\shift/n465 ) );
  OA21x2_ASAP7_75t_L \shift/U642  ( .A1(\shift/n388 ), .A2(\shift/n437 ), .B(
        \shift/n456 ), .Y(\shift/n463 ) );
  OA21x2_ASAP7_75t_L \shift/U640  ( .A1(\shift/n385 ), .A2(\shift/n437 ), .B(
        \shift/n456 ), .Y(\shift/n461 ) );
  OA21x2_ASAP7_75t_L \shift/U638  ( .A1(\shift/n382 ), .A2(\shift/n437 ), .B(
        \shift/n456 ), .Y(\shift/n459 ) );
  OA21x2_ASAP7_75t_L \shift/U636  ( .A1(\shift/n379 ), .A2(\shift/n437 ), .B(
        \shift/n456 ), .Y(\shift/n457 ) );
  OA21x2_ASAP7_75t_L \shift/U634  ( .A1(\shift/n375 ), .A2(\shift/n437 ), .B(
        \shift/n456 ), .Y(\shift/n454 ) );
  OA21x2_ASAP7_75t_L \shift/U632  ( .A1(\shift/n372 ), .A2(\shift/n437 ), .B(
        \shift/n438 ), .Y(\shift/n451 ) );
  OA21x2_ASAP7_75t_L \shift/U630  ( .A1(\shift/n369 ), .A2(\shift/n437 ), .B(
        \shift/n438 ), .Y(\shift/n449 ) );
  OA21x2_ASAP7_75t_L \shift/U628  ( .A1(\shift/n366 ), .A2(\shift/n437 ), .B(
        \shift/n438 ), .Y(\shift/n447 ) );
  OA21x2_ASAP7_75t_L \shift/U626  ( .A1(\shift/n363 ), .A2(\shift/n437 ), .B(
        \shift/n438 ), .Y(\shift/n445 ) );
  OA21x2_ASAP7_75t_L \shift/U624  ( .A1(\shift/n360 ), .A2(\shift/n437 ), .B(
        \shift/n438 ), .Y(\shift/n443 ) );
  OA21x2_ASAP7_75t_L \shift/U622  ( .A1(\shift/n357 ), .A2(\shift/n437 ), .B(
        \shift/n438 ), .Y(\shift/n441 ) );
  OA21x2_ASAP7_75t_L \shift/U620  ( .A1(\shift/n354 ), .A2(\shift/n437 ), .B(
        \shift/n438 ), .Y(\shift/n439 ) );
  OA21x2_ASAP7_75t_L \shift/U618  ( .A1(\shift/n350 ), .A2(\shift/n437 ), .B(
        \shift/n438 ), .Y(\shift/n435 ) );
  OA21x2_ASAP7_75t_L \shift/U616  ( .A1(\shift/n397 ), .A2(\shift/n401 ), .B(
        \shift/n419 ), .Y(\shift/n432 ) );
  OA21x2_ASAP7_75t_L \shift/U614  ( .A1(\shift/n394 ), .A2(\shift/n401 ), .B(
        \shift/n419 ), .Y(\shift/n430 ) );
  OA21x2_ASAP7_75t_L \shift/U612  ( .A1(\shift/n391 ), .A2(\shift/n401 ), .B(
        \shift/n419 ), .Y(\shift/n428 ) );
  OA21x2_ASAP7_75t_L \shift/U610  ( .A1(\shift/n388 ), .A2(\shift/n401 ), .B(
        \shift/n419 ), .Y(\shift/n426 ) );
  OA21x2_ASAP7_75t_L \shift/U608  ( .A1(\shift/n385 ), .A2(\shift/n401 ), .B(
        \shift/n419 ), .Y(\shift/n424 ) );
  OA21x2_ASAP7_75t_L \shift/U606  ( .A1(\shift/n382 ), .A2(\shift/n401 ), .B(
        \shift/n419 ), .Y(\shift/n422 ) );
  OA21x2_ASAP7_75t_L \shift/U604  ( .A1(\shift/n379 ), .A2(\shift/n401 ), .B(
        \shift/n419 ), .Y(\shift/n420 ) );
  OA21x2_ASAP7_75t_L \shift/U602  ( .A1(\shift/n375 ), .A2(\shift/n401 ), .B(
        \shift/n419 ), .Y(\shift/n417 ) );
  OA21x2_ASAP7_75t_L \shift/U600  ( .A1(\shift/n372 ), .A2(\shift/n401 ), .B(
        \shift/n402 ), .Y(\shift/n415 ) );
  OA21x2_ASAP7_75t_L \shift/U598  ( .A1(\shift/n369 ), .A2(\shift/n401 ), .B(
        \shift/n402 ), .Y(\shift/n413 ) );
  OA21x2_ASAP7_75t_L \shift/U596  ( .A1(\shift/n366 ), .A2(\shift/n401 ), .B(
        \shift/n402 ), .Y(\shift/n411 ) );
  OA21x2_ASAP7_75t_L \shift/U594  ( .A1(\shift/n363 ), .A2(\shift/n401 ), .B(
        \shift/n402 ), .Y(\shift/n409 ) );
  OA21x2_ASAP7_75t_L \shift/U592  ( .A1(\shift/n360 ), .A2(\shift/n401 ), .B(
        \shift/n402 ), .Y(\shift/n407 ) );
  OA21x2_ASAP7_75t_L \shift/U590  ( .A1(\shift/n357 ), .A2(\shift/n401 ), .B(
        \shift/n402 ), .Y(\shift/n405 ) );
  OA21x2_ASAP7_75t_L \shift/U588  ( .A1(\shift/n354 ), .A2(\shift/n401 ), .B(
        \shift/n402 ), .Y(\shift/n403 ) );
  OA21x2_ASAP7_75t_L \shift/U586  ( .A1(\shift/n350 ), .A2(\shift/n401 ), .B(
        \shift/n402 ), .Y(\shift/n399 ) );
  OA21x2_ASAP7_75t_L \shift/U584  ( .A1(\shift/n349 ), .A2(\shift/n397 ), .B(
        \shift/n376 ), .Y(\shift/n395 ) );
  OA21x2_ASAP7_75t_L \shift/U582  ( .A1(\shift/n349 ), .A2(\shift/n394 ), .B(
        \shift/n376 ), .Y(\shift/n392 ) );
  OA21x2_ASAP7_75t_L \shift/U580  ( .A1(\shift/n349 ), .A2(\shift/n391 ), .B(
        \shift/n376 ), .Y(\shift/n389 ) );
  OA21x2_ASAP7_75t_L \shift/U578  ( .A1(\shift/n349 ), .A2(\shift/n388 ), .B(
        \shift/n376 ), .Y(\shift/n386 ) );
  OA21x2_ASAP7_75t_L \shift/U576  ( .A1(\shift/n349 ), .A2(\shift/n385 ), .B(
        \shift/n376 ), .Y(\shift/n383 ) );
  OA21x2_ASAP7_75t_L \shift/U574  ( .A1(\shift/n349 ), .A2(\shift/n382 ), .B(
        \shift/n376 ), .Y(\shift/n380 ) );
  OA21x2_ASAP7_75t_L \shift/U572  ( .A1(\shift/n349 ), .A2(\shift/n379 ), .B(
        \shift/n376 ), .Y(\shift/n377 ) );
  OA21x2_ASAP7_75t_L \shift/U570  ( .A1(\shift/n349 ), .A2(\shift/n375 ), .B(
        \shift/n376 ), .Y(\shift/n373 ) );
  OA21x2_ASAP7_75t_L \shift/U568  ( .A1(\shift/n349 ), .A2(\shift/n372 ), .B(
        \shift/n351 ), .Y(\shift/n370 ) );
  OA21x2_ASAP7_75t_L \shift/U566  ( .A1(\shift/n349 ), .A2(\shift/n369 ), .B(
        \shift/n351 ), .Y(\shift/n367 ) );
  OA21x2_ASAP7_75t_L \shift/U564  ( .A1(\shift/n349 ), .A2(\shift/n366 ), .B(
        \shift/n351 ), .Y(\shift/n364 ) );
  OA21x2_ASAP7_75t_L \shift/U562  ( .A1(\shift/n349 ), .A2(\shift/n363 ), .B(
        \shift/n351 ), .Y(\shift/n361 ) );
  OA21x2_ASAP7_75t_L \shift/U560  ( .A1(\shift/n349 ), .A2(\shift/n360 ), .B(
        \shift/n351 ), .Y(\shift/n358 ) );
  OA21x2_ASAP7_75t_L \shift/U558  ( .A1(\shift/n349 ), .A2(\shift/n357 ), .B(
        \shift/n351 ), .Y(\shift/n355 ) );
  OA21x2_ASAP7_75t_L \shift/U556  ( .A1(\shift/n349 ), .A2(\shift/n354 ), .B(
        \shift/n351 ), .Y(\shift/n352 ) );
  OA21x2_ASAP7_75t_L \shift/U554  ( .A1(\shift/n349 ), .A2(\shift/n350 ), .B(
        \shift/n351 ), .Y(\shift/n345 ) );
  AOI22xp5_ASAP7_75t_L \shift/U486  ( .A1(ctrl[0]), .A2(\shift/n300 ), .B1(
        \shift/n309 ), .B2(\shift/n680 ), .Y(\shift/n690 ) );
  AOI22xp5_ASAP7_75t_L \shift/U484  ( .A1(ctrl[1]), .A2(\shift/n300 ), .B1(
        \shift/N89 ), .B2(\shift/n680 ), .Y(\shift/n689 ) );
  AOI22xp5_ASAP7_75t_L \shift/U482  ( .A1(ctrl[2]), .A2(\shift/n300 ), .B1(
        \shift/N90 ), .B2(\shift/n680 ), .Y(\shift/n688 ) );
  AOI22xp5_ASAP7_75t_L \shift/U480  ( .A1(ctrl[3]), .A2(\shift/n300 ), .B1(
        \shift/N91 ), .B2(\shift/n680 ), .Y(\shift/n687 ) );
  AOI22xp5_ASAP7_75t_L \shift/U478  ( .A1(ctrl[4]), .A2(\shift/n300 ), .B1(
        \shift/N92 ), .B2(\shift/n680 ), .Y(\shift/n686 ) );
  AOI22xp5_ASAP7_75t_L \shift/U476  ( .A1(ctrl[5]), .A2(\shift/n300 ), .B1(
        \shift/N93 ), .B2(\shift/n680 ), .Y(\shift/n685 ) );
  AOI22xp5_ASAP7_75t_L \shift/U474  ( .A1(ctrl[6]), .A2(\shift/n300 ), .B1(
        \shift/N94 ), .B2(\shift/n680 ), .Y(\shift/n684 ) );
  AOI22xp5_ASAP7_75t_L \shift/U472  ( .A1(ctrl[10]), .A2(neg_edge), .B1(
        pos_edge), .B2(\shift/n695 ), .Y(\shift/n679 ) );
  OAI21xp5_ASAP7_75t_L \shift/U471  ( .A1(last_bit), .A2(\shift/n679 ), .B(tip), .Y(\shift/n678 ) );
  NAND2xp5_ASAP7_75t_L \shift/U470  ( .A(\shift/n696 ), .B(\shift/n694 ), .Y(
        \shift/n666 ) );
  NAND2xp5_ASAP7_75t_L \shift/U469  ( .A(ctrl[9]), .B(\shift/n696 ), .Y(
        \shift/n667 ) );
  NAND2xp5_ASAP7_75t_L \shift/U468  ( .A(\shift/N63 ), .B(ctrl[11]), .Y(
        \shift/n677 ) );
  NAND2xp5_ASAP7_75t_L \shift/U467  ( .A(ctrl[11]), .B(\shift/N64 ), .Y(
        \shift/n676 ) );
  NAND2xp5_ASAP7_75t_L \shift/U466  ( .A(\shift/N61 ), .B(ctrl[11]), .Y(
        \shift/n675 ) );
  NAND2xp5_ASAP7_75t_L \shift/U465  ( .A(\shift/N62 ), .B(ctrl[11]), .Y(
        \shift/n674 ) );
  NAND2xp5_ASAP7_75t_L \shift/U464  ( .A(\shift/n655 ), .B(\shift/n631 ), .Y(
        \shift/n397 ) );
  NAND2xp5_ASAP7_75t_L \shift/U463  ( .A(\_0_net_[1] ), .B(\shift/n300 ), .Y(
        \shift/n507 ) );
  NAND2xp5_ASAP7_75t_L \shift/U462  ( .A(\_0_net_[0] ), .B(\shift/n300 ), .Y(
        \shift/n347 ) );
  NAND2xp5_ASAP7_75t_L \shift/U461  ( .A(\_0_net_[2] ), .B(\shift/n300 ), .Y(
        \shift/n664 ) );
  AOI22xp5_ASAP7_75t_L \shift/U460  ( .A1(neg_edge), .A2(ctrl[9]), .B1(
        pos_edge), .B2(\shift/n694 ), .Y(\shift/n673 ) );
  NAND2xp5_ASAP7_75t_L \shift/U458  ( .A(\shift/N65 ), .B(ctrl[11]), .Y(
        \shift/n670 ) );
  NAND2xp5_ASAP7_75t_L \shift/U457  ( .A(\shift/N66 ), .B(ctrl[11]), .Y(
        \shift/n669 ) );
  NAND2xp5_ASAP7_75t_L \shift/U456  ( .A(\shift/N67 ), .B(ctrl[11]), .Y(
        \shift/n668 ) );
  NAND2xp5_ASAP7_75t_L \shift/U454  ( .A(\shift/n253 ), .B(wb_sel_i[3]), .Y(
        \shift/n645 ) );
  NAND2xp5_ASAP7_75t_L \shift/U453  ( .A(miso_pad_i), .B(\shift/n398 ), .Y(
        \shift/n348 ) );
  NAND2xp5_ASAP7_75t_L \shift/U451  ( .A(\shift/n655 ), .B(\shift/n628 ), .Y(
        \shift/n394 ) );
  NAND2xp5_ASAP7_75t_L \shift/U448  ( .A(\shift/n655 ), .B(\shift/n625 ), .Y(
        \shift/n391 ) );
  NAND2xp5_ASAP7_75t_L \shift/U445  ( .A(\shift/n655 ), .B(\shift/n622 ), .Y(
        \shift/n388 ) );
  NAND2xp5_ASAP7_75t_L \shift/U443  ( .A(\shift/n646 ), .B(\shift/n631 ), .Y(
        \shift/n385 ) );
  NAND2xp5_ASAP7_75t_L \shift/U441  ( .A(\shift/n646 ), .B(\shift/n628 ), .Y(
        \shift/n382 ) );
  NAND2xp5_ASAP7_75t_L \shift/U439  ( .A(\shift/n646 ), .B(\shift/n625 ), .Y(
        \shift/n379 ) );
  NAND2xp5_ASAP7_75t_L \shift/U437  ( .A(\shift/n646 ), .B(\shift/n622 ), .Y(
        \shift/n375 ) );
  NAND2xp5_ASAP7_75t_L \shift/U434  ( .A(\shift/n636 ), .B(\shift/n631 ), .Y(
        \shift/n372 ) );
  NAND2xp5_ASAP7_75t_L \shift/U433  ( .A(\shift/n253 ), .B(wb_sel_i[2]), .Y(
        \shift/n620 ) );
  NAND2xp5_ASAP7_75t_L \shift/U431  ( .A(\shift/n636 ), .B(\shift/n628 ), .Y(
        \shift/n369 ) );
  NAND2xp5_ASAP7_75t_L \shift/U429  ( .A(\shift/n636 ), .B(\shift/n625 ), .Y(
        \shift/n366 ) );
  NAND2xp5_ASAP7_75t_L \shift/U427  ( .A(\shift/n636 ), .B(\shift/n622 ), .Y(
        \shift/n363 ) );
  NAND2xp5_ASAP7_75t_L \shift/U424  ( .A(\shift/n631 ), .B(\shift/n621 ), .Y(
        \shift/n360 ) );
  NAND2xp5_ASAP7_75t_L \shift/U422  ( .A(\shift/n628 ), .B(\shift/n621 ), .Y(
        \shift/n357 ) );
  NAND2xp5_ASAP7_75t_L \shift/U420  ( .A(\shift/n625 ), .B(\shift/n621 ), .Y(
        \shift/n354 ) );
  NAND2xp5_ASAP7_75t_L \shift/U418  ( .A(\shift/n621 ), .B(\shift/n622 ), .Y(
        \shift/n350 ) );
  NAND2xp5_ASAP7_75t_L \shift/U415  ( .A(\shift/n253 ), .B(wb_sel_i[1]), .Y(
        \shift/n602 ) );
  NAND2xp5_ASAP7_75t_L \shift/U406  ( .A(\shift/n253 ), .B(wb_sel_i[0]), .Y(
        \shift/n585 ) );
  NAND2xp5_ASAP7_75t_L \shift/U395  ( .A(\shift/n255 ), .B(wb_sel_i[3]), .Y(
        \shift/n565 ) );
  NAND2xp5_ASAP7_75t_L \shift/U386  ( .A(\shift/n255 ), .B(wb_sel_i[2]), .Y(
        \shift/n548 ) );
  NAND2xp5_ASAP7_75t_L \shift/U376  ( .A(\shift/n255 ), .B(wb_sel_i[1]), .Y(
        \shift/n530 ) );
  NAND2xp5_ASAP7_75t_L \shift/U367  ( .A(\shift/n255 ), .B(wb_sel_i[0]), .Y(
        \shift/n513 ) );
  NAND2xp5_ASAP7_75t_L \shift/U356  ( .A(\shift/n453 ), .B(wb_sel_i[3]), .Y(
        \shift/n492 ) );
  NAND2xp5_ASAP7_75t_L \shift/U347  ( .A(\shift/n453 ), .B(wb_sel_i[2]), .Y(
        \shift/n475 ) );
  NAND2xp5_ASAP7_75t_L \shift/U337  ( .A(\shift/n453 ), .B(wb_sel_i[1]), .Y(
        \shift/n456 ) );
  NAND2xp5_ASAP7_75t_L \shift/U328  ( .A(\shift/n453 ), .B(wb_sel_i[0]), .Y(
        \shift/n438 ) );
  NAND2xp5_ASAP7_75t_L \shift/U318  ( .A(wb_sel_i[3]), .B(\shift/n273 ), .Y(
        \shift/n419 ) );
  NAND2xp5_ASAP7_75t_L \shift/U309  ( .A(wb_sel_i[2]), .B(\shift/n273 ), .Y(
        \shift/n402 ) );
  NAND2xp5_ASAP7_75t_L \shift/U299  ( .A(wb_sel_i[1]), .B(\shift/n273 ), .Y(
        \shift/n376 ) );
  NAND2xp5_ASAP7_75t_L \shift/U290  ( .A(wb_sel_i[0]), .B(\shift/n273 ), .Y(
        \shift/n351 ) );
  INVx1_ASAP7_75t_L \shift/sub_83/U20  ( .A(\shift/N55 ), .Y(
        \shift/sub_83/n20 ) );
  INVx1_ASAP7_75t_L \shift/sub_83/U19  ( .A(\shift/N56 ), .Y(
        \shift/sub_83/n19 ) );
  INVx1_ASAP7_75t_L \shift/sub_83/U18  ( .A(\shift/N57 ), .Y(
        \shift/sub_83/n18 ) );
  INVx1_ASAP7_75t_L \shift/sub_83/U17  ( .A(\shift/N58 ), .Y(
        \shift/sub_83/n17 ) );
  INVx1_ASAP7_75t_L \shift/sub_83/U16  ( .A(\shift/N59 ), .Y(
        \shift/sub_83/n16 ) );
  INVx1_ASAP7_75t_L \shift/sub_83/U15  ( .A(\shift/N60 ), .Y(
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
  FAx1_ASAP7_75t_L \shift/sub_83/U2_1  ( .A(ctrl[1]), .B(\shift/sub_83/n20 ), 
        .CI(\shift/sub_83/n2 ), .CON(\shift/sub_83/n30 ), .SN(
        \shift/sub_83/n31 ) );
  FAx1_ASAP7_75t_L \shift/sub_83/U2_2  ( .A(ctrl[2]), .B(\shift/sub_83/n19 ), 
        .CI(\shift/sub_83/n12 ), .CON(\shift/sub_83/n28 ), .SN(
        \shift/sub_83/n29 ) );
  FAx1_ASAP7_75t_L \shift/sub_83/U2_3  ( .A(ctrl[3]), .B(\shift/sub_83/n18 ), 
        .CI(\shift/sub_83/n10 ), .CON(\shift/sub_83/n26 ), .SN(
        \shift/sub_83/n27 ) );
  FAx1_ASAP7_75t_L \shift/sub_83/U2_4  ( .A(ctrl[4]), .B(\shift/sub_83/n17 ), 
        .CI(\shift/sub_83/n8 ), .CON(\shift/sub_83/n24 ), .SN(
        \shift/sub_83/n25 ) );
  FAx1_ASAP7_75t_L \shift/sub_83/U2_5  ( .A(ctrl[5]), .B(\shift/sub_83/n16 ), 
        .CI(\shift/sub_83/n6 ), .CON(\shift/sub_83/n22 ), .SN(
        \shift/sub_83/n23 ) );
  FAx1_ASAP7_75t_L \shift/sub_83/U2_6  ( .A(ctrl[6]), .B(\shift/sub_83/n15 ), 
        .CI(\shift/sub_83/n4 ), .SN(\shift/sub_83/n21 ) );
  XNOR2xp5_ASAP7_75t_L \shift/add_83/U11  ( .A(\shift/add_83/n11 ), .B(
        \shift/cnt [6]), .Y(\shift/N53 ) );
  INVx1_ASAP7_75t_L \shift/add_83/U10  ( .A(\shift/add_83/n20 ), .Y(
        \shift/N48 ) );
  INVx1_ASAP7_75t_L \shift/add_83/U9  ( .A(\shift/add_83/n19 ), .Y(
        \shift/add_83/n9 ) );
  INVx1_ASAP7_75t_L \shift/add_83/U8  ( .A(\shift/add_83/n18 ), .Y(\shift/N49 ) );
  INVx1_ASAP7_75t_L \shift/add_83/U7  ( .A(\shift/add_83/n17 ), .Y(
        \shift/add_83/n7 ) );
  INVx1_ASAP7_75t_L \shift/add_83/U6  ( .A(\shift/add_83/n16 ), .Y(\shift/N50 ) );
  INVx1_ASAP7_75t_L \shift/add_83/U5  ( .A(\shift/add_83/n15 ), .Y(
        \shift/add_83/n5 ) );
  INVx1_ASAP7_75t_L \shift/add_83/U4  ( .A(\shift/add_83/n14 ), .Y(\shift/N51 ) );
  INVx1_ASAP7_75t_L \shift/add_83/U3  ( .A(\shift/add_83/n13 ), .Y(
        \shift/add_83/n3 ) );
  INVx1_ASAP7_75t_L \shift/add_83/U2  ( .A(\shift/add_83/n12 ), .Y(\shift/N52 ) );
  INVx1_ASAP7_75t_L \shift/add_83/U1  ( .A(\shift/cnt [0]), .Y(\shift/N47 ) );
  HAxp5_ASAP7_75t_L \shift/add_83/U1_1_1  ( .A(\shift/cnt [1]), .B(
        \shift/cnt [0]), .CON(\shift/add_83/n19 ), .SN(\shift/add_83/n20 ) );
  HAxp5_ASAP7_75t_L \shift/add_83/U1_1_2  ( .A(\shift/cnt [2]), .B(
        \shift/add_83/n9 ), .CON(\shift/add_83/n17 ), .SN(\shift/add_83/n18 )
         );
  HAxp5_ASAP7_75t_L \shift/add_83/U1_1_3  ( .A(\shift/cnt [3]), .B(
        \shift/add_83/n7 ), .CON(\shift/add_83/n15 ), .SN(\shift/add_83/n16 )
         );
  HAxp5_ASAP7_75t_L \shift/add_83/U1_1_4  ( .A(\shift/cnt [4]), .B(
        \shift/add_83/n5 ), .CON(\shift/add_83/n13 ), .SN(\shift/add_83/n14 )
         );
  HAxp5_ASAP7_75t_L \shift/add_83/U1_1_5  ( .A(\shift/cnt [5]), .B(
        \shift/add_83/n3 ), .CON(\shift/add_83/n11 ), .SN(\shift/add_83/n12 )
         );
  INVx1_ASAP7_75t_L \shift/sub_82/U20  ( .A(\shift/cnt [6]), .Y(
        \shift/sub_82/n20 ) );
  INVx1_ASAP7_75t_L \shift/sub_82/U19  ( .A(\shift/cnt [5]), .Y(
        \shift/sub_82/n19 ) );
  INVx1_ASAP7_75t_L \shift/sub_82/U18  ( .A(\shift/cnt [4]), .Y(
        \shift/sub_82/n18 ) );
  INVx1_ASAP7_75t_L \shift/sub_82/U17  ( .A(\shift/cnt [3]), .Y(
        \shift/sub_82/n17 ) );
  INVx1_ASAP7_75t_L \shift/sub_82/U16  ( .A(\shift/cnt [2]), .Y(
        \shift/sub_82/n16 ) );
  INVx1_ASAP7_75t_L \shift/sub_82/U15  ( .A(\shift/cnt [1]), .Y(
        \shift/sub_82/n15 ) );
  INVx1_ASAP7_75t_L \shift/sub_82/U14  ( .A(\shift/cnt [0]), .Y(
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
  OR2x2_ASAP7_75t_L \shift/sub_82/U2  ( .A(\shift/sub_82/n14 ), .B(ctrl[0]), 
        .Y(\shift/sub_82/n2 ) );
  XNOR2xp5_ASAP7_75t_L \shift/sub_82/U1  ( .A(\shift/sub_82/n14 ), .B(ctrl[0]), 
        .Y(\shift/N31 ) );
  FAx1_ASAP7_75t_L \shift/sub_82/U2_1  ( .A(ctrl[1]), .B(\shift/sub_82/n15 ), 
        .CI(\shift/sub_82/n2 ), .CON(\shift/sub_82/n30 ), .SN(
        \shift/sub_82/n31 ) );
  FAx1_ASAP7_75t_L \shift/sub_82/U2_2  ( .A(ctrl[2]), .B(\shift/sub_82/n16 ), 
        .CI(\shift/sub_82/n12 ), .CON(\shift/sub_82/n28 ), .SN(
        \shift/sub_82/n29 ) );
  FAx1_ASAP7_75t_L \shift/sub_82/U2_3  ( .A(ctrl[3]), .B(\shift/sub_82/n17 ), 
        .CI(\shift/sub_82/n10 ), .CON(\shift/sub_82/n26 ), .SN(
        \shift/sub_82/n27 ) );
  FAx1_ASAP7_75t_L \shift/sub_82/U2_4  ( .A(ctrl[4]), .B(\shift/sub_82/n18 ), 
        .CI(\shift/sub_82/n8 ), .CON(\shift/sub_82/n24 ), .SN(
        \shift/sub_82/n25 ) );
  FAx1_ASAP7_75t_L \shift/sub_82/U2_5  ( .A(ctrl[5]), .B(\shift/sub_82/n19 ), 
        .CI(\shift/sub_82/n6 ), .CON(\shift/sub_82/n22 ), .SN(
        \shift/sub_82/n23 ) );
  FAx1_ASAP7_75t_L \shift/sub_82/U2_6  ( .A(ctrl[6]), .B(\shift/sub_82/n20 ), 
        .CI(\shift/sub_82/n4 ), .SN(\shift/sub_82/n21 ) );
endmodule

