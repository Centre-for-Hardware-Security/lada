
module PresentEnc ( plaintext, key, ciphertext, start, clk, reset, ready );
  input [63:0] plaintext;
  input [79:0] key;
  output [63:0] ciphertext;
  input start, clk, reset;
  output ready;
  wire   mux_ctrl, cnt_res, \regText/n129 , \regText/n126 , \regText/n124 ,
         \regText/n122 , \regText/n120 , \regText/n118 , \regText/n116 ,
         \regText/n114 , \regText/n112 , \regText/n110 , \regText/n108 ,
         \regText/n106 , \regText/n104 , \regText/n102 , \regText/n100 ,
         \regText/n98 , \regText/n96 , \regText/n94 , \regText/n92 ,
         \regText/n90 , \regText/n88 , \regText/n86 , \regText/n84 ,
         \regText/n82 , \regText/n80 , \regText/n78 , \regText/n76 ,
         \regText/n74 , \regText/n72 , \regText/n70 , \regText/n68 ,
         \regText/n66 , \regText/n64 , \regText/n62 , \regText/n60 ,
         \regText/n58 , \regText/n56 , \regText/n54 , \regText/n52 ,
         \regText/n50 , \regText/n48 , \regText/n46 , \regText/n44 ,
         \regText/n42 , \regText/n40 , \regText/n38 , \regText/n36 ,
         \regText/n34 , \regText/n32 , \regText/n30 , \regText/n28 ,
         \regText/n26 , \regText/n24 , \regText/n22 , \regText/n20 ,
         \regText/n18 , \regText/n16 , \regText/n14 , \regText/n12 ,
         \regText/n10 , \regText/n8 , \regText/n6 , \regText/n4 , \regText/n2 ,
         \regKey/n161 , \regKey/n158 , \regKey/n156 , \regKey/n154 ,
         \regKey/n152 , \regKey/n150 , \regKey/n148 , \regKey/n146 ,
         \regKey/n144 , \regKey/n142 , \regKey/n140 , \regKey/n138 ,
         \regKey/n136 , \regKey/n134 , \regKey/n132 , \regKey/n130 ,
         \regKey/n128 , \regKey/n126 , \regKey/n124 , \regKey/n122 ,
         \regKey/n120 , \regKey/n118 , \regKey/n116 , \regKey/n114 ,
         \regKey/n112 , \regKey/n110 , \regKey/n108 , \regKey/n106 ,
         \regKey/n104 , \regKey/n102 , \regKey/n100 , \regKey/n98 ,
         \regKey/n96 , \regKey/n94 , \regKey/n92 , \regKey/n90 , \regKey/n88 ,
         \regKey/n86 , \regKey/n84 , \regKey/n82 , \regKey/n80 , \regKey/n78 ,
         \regKey/n76 , \regKey/n74 , \regKey/n72 , \regKey/n70 , \regKey/n68 ,
         \regKey/n66 , \regKey/n64 , \regKey/n62 , \regKey/n60 , \regKey/n58 ,
         \regKey/n56 , \regKey/n54 , \regKey/n52 , \regKey/n50 , \regKey/n48 ,
         \regKey/n46 , \regKey/n44 , \regKey/n42 , \regKey/n40 , \regKey/n38 ,
         \regKey/n36 , \regKey/n34 , \regKey/n32 , \regKey/n30 , \regKey/n28 ,
         \regKey/n26 , \regKey/n24 , \regKey/n22 , \regKey/n20 , \regKey/n18 ,
         \regKey/n16 , \regKey/n14 , \regKey/n12 , \regKey/n10 , \regKey/n8 ,
         \regKey/n6 , \regKey/n4 , \regKey/n2 , \s_x_15/n19 , \s_x_15/n18 ,
         \s_x_15/n17 , \s_x_15/n16 , \s_x_15/n15 , \s_x_15/n14 , \s_x_15/n13 ,
         \s_x_15/n12 , \s_x_15/n11 , \s_x_15/n10 , \s_x_15/n9 , \s_x_15/n8 ,
         \s_x_15/n7 , \s_x_15/n6 , \SM/n12 , \SM/n11 , \SM/n10 , \count/n11 ,
         \count/n8 , \count/n6 , \count/n4 , \count/n2 , \count/N6 ,
         \count/N5 , \count/N4 , \count/N3 , \count/N2 , n1, n2, n3, n4, n5,
         n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18, n19, n20,
         n21, n22, n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34,
         n35, n36, n37, n38, n39, n40, n41, n42, n43, n44, n45, n46, n47, n48,
         n49, n50, n51, n52, n53, n54, n55, n56, n57, n58, n59, n60, n61, n62,
         n63, n64, n65, n66, n67, n68, n69, n70, n71, n72, n73, n74, n75, n76,
         n77, n78, n79, n80, n81, n82, n83, n84, n85, n86, n87, n88, n89, n90,
         n91, n92, n93, n94, n95, n96, n97, n98, n99, n100, n101, n102, n103,
         n104, n105, n106, n107, n108, n109, n110, n111, n112, n113, n114,
         n115, n116, n117, n118, n119, n120, n121, n122, n123, n124, n125,
         n126, n127, n128, n129, n130, n131, n132, n133, n134, n135, n136,
         n137, n138, n139, n140, n141, n142, n143, n144, n145, n146, n147,
         n148, n149, n150, n151, n152, n153, n154, n155, n156, n157, n158,
         n159, n160, n161, n162, n163, n164, n165, n166, n167, n168, n169,
         n170, n171, n172, n173, n174, n175, n176, n177, n178, n179, n180,
         n181, n182, n183, n184, n185, n186, n187, n188, n189, n190, n191,
         n192, n193, n194, n195, n196, n197, n198, n199, n200, n201, n202,
         n203, n204, n205, n206, n207, n208, n209, n210, n211, n212, n213,
         n214, n215, n216, n217, n218, n219, n220, n221, n222, n223, n224,
         n225, n226, n227, n228, n229, n230, n231, n232, n233, n234, n235,
         n236, n237, n238, n239, n240, n241, n242, n243, n244, n245, n246,
         n247, n248, n249, n250, n251, n252, n253, n254, n255, n256, n257,
         n258, n259, n260, n261, n262, n263, n264, n265, n266, n267, n268,
         n269, n270, n271, n272, n273, n274, n275, n276, n277, n278, n279,
         n280, n281, n282, n283, n284, n285, n286, n287, n288, n289, n290,
         n291, n292, n293, n294, n295, n296, n297, n298, n299, n300, n301,
         n302, n303, n304, n305, n306, n307, n308, n309, n310, n311, n312,
         n313, n314, n315, n316, n317, n318, n319, n320, n321, n322, n323,
         n324, n325, n326, n327, n328, n329, n330, n331, n332, n333, n334,
         n335, n336, n337, n338, n339, n340, n341, n342, n343, n344, n345,
         n346, n347, n348, n349, n350, n351, n352, n353, n354, n355, n356,
         n357, n358, n359, n360;
  wire   [63:0] Pout;
  wire   [63:0] textToReg;
  wire   [63:0] toXor;
  wire   [79:0] kupd;
  wire   [79:0] keyToReg;
  wire   [79:0] keyfout;
  wire   [4:0] keynum;
  wire   [1:0] \SM/next_state ;
  wire   [1:0] \SM/state ;

  XOR2xp5_ASAP7_75t_L U1 ( .A(toXor[9]), .B(kupd[6]), .Y(ciphertext[9]) );
  XOR2xp5_ASAP7_75t_L U2 ( .A(toXor[8]), .B(kupd[5]), .Y(ciphertext[8]) );
  XOR2xp5_ASAP7_75t_L U3 ( .A(toXor[7]), .B(kupd[4]), .Y(ciphertext[7]) );
  XOR2xp5_ASAP7_75t_L U4 ( .A(toXor[6]), .B(kupd[3]), .Y(ciphertext[6]) );
  XOR2xp5_ASAP7_75t_L U5 ( .A(toXor[63]), .B(kupd[60]), .Y(ciphertext[63]) );
  XOR2xp5_ASAP7_75t_L U6 ( .A(toXor[62]), .B(kupd[59]), .Y(ciphertext[62]) );
  XOR2xp5_ASAP7_75t_L U7 ( .A(toXor[61]), .B(kupd[58]), .Y(ciphertext[61]) );
  XOR2xp5_ASAP7_75t_L U8 ( .A(toXor[60]), .B(kupd[57]), .Y(ciphertext[60]) );
  XOR2xp5_ASAP7_75t_L U9 ( .A(toXor[5]), .B(kupd[2]), .Y(ciphertext[5]) );
  XOR2xp5_ASAP7_75t_L U10 ( .A(toXor[59]), .B(kupd[56]), .Y(ciphertext[59]) );
  XOR2xp5_ASAP7_75t_L U11 ( .A(toXor[58]), .B(kupd[55]), .Y(ciphertext[58]) );
  XOR2xp5_ASAP7_75t_L U12 ( .A(toXor[57]), .B(kupd[54]), .Y(ciphertext[57]) );
  XOR2xp5_ASAP7_75t_L U13 ( .A(toXor[56]), .B(kupd[53]), .Y(ciphertext[56]) );
  XOR2xp5_ASAP7_75t_L U14 ( .A(toXor[55]), .B(kupd[52]), .Y(ciphertext[55]) );
  XOR2xp5_ASAP7_75t_L U15 ( .A(toXor[54]), .B(kupd[51]), .Y(ciphertext[54]) );
  XOR2xp5_ASAP7_75t_L U16 ( .A(toXor[53]), .B(kupd[50]), .Y(ciphertext[53]) );
  XOR2xp5_ASAP7_75t_L U17 ( .A(toXor[52]), .B(kupd[49]), .Y(ciphertext[52]) );
  XOR2xp5_ASAP7_75t_L U18 ( .A(toXor[51]), .B(kupd[48]), .Y(ciphertext[51]) );
  XOR2xp5_ASAP7_75t_L U19 ( .A(toXor[50]), .B(kupd[47]), .Y(ciphertext[50]) );
  XOR2xp5_ASAP7_75t_L U20 ( .A(toXor[4]), .B(kupd[1]), .Y(ciphertext[4]) );
  XOR2xp5_ASAP7_75t_L U21 ( .A(toXor[49]), .B(kupd[46]), .Y(ciphertext[49]) );
  XOR2xp5_ASAP7_75t_L U22 ( .A(toXor[48]), .B(kupd[45]), .Y(ciphertext[48]) );
  XOR2xp5_ASAP7_75t_L U23 ( .A(toXor[47]), .B(kupd[44]), .Y(ciphertext[47]) );
  XOR2xp5_ASAP7_75t_L U24 ( .A(toXor[46]), .B(kupd[43]), .Y(ciphertext[46]) );
  XOR2xp5_ASAP7_75t_L U25 ( .A(toXor[45]), .B(kupd[42]), .Y(ciphertext[45]) );
  XOR2xp5_ASAP7_75t_L U26 ( .A(toXor[44]), .B(kupd[41]), .Y(ciphertext[44]) );
  XOR2xp5_ASAP7_75t_L U27 ( .A(toXor[43]), .B(kupd[40]), .Y(ciphertext[43]) );
  XOR2xp5_ASAP7_75t_L U28 ( .A(toXor[42]), .B(kupd[39]), .Y(ciphertext[42]) );
  XOR2xp5_ASAP7_75t_L U29 ( .A(toXor[41]), .B(kupd[38]), .Y(ciphertext[41]) );
  XOR2xp5_ASAP7_75t_L U30 ( .A(toXor[40]), .B(kupd[37]), .Y(ciphertext[40]) );
  XOR2xp5_ASAP7_75t_L U31 ( .A(toXor[3]), .B(kupd[0]), .Y(ciphertext[3]) );
  XOR2xp5_ASAP7_75t_L U32 ( .A(toXor[39]), .B(kupd[36]), .Y(ciphertext[39]) );
  XOR2xp5_ASAP7_75t_L U33 ( .A(toXor[38]), .B(kupd[35]), .Y(ciphertext[38]) );
  XOR2xp5_ASAP7_75t_L U34 ( .A(toXor[37]), .B(kupd[34]), .Y(ciphertext[37]) );
  XOR2xp5_ASAP7_75t_L U35 ( .A(toXor[36]), .B(kupd[33]), .Y(ciphertext[36]) );
  XOR2xp5_ASAP7_75t_L U36 ( .A(toXor[35]), .B(kupd[32]), .Y(ciphertext[35]) );
  XOR2xp5_ASAP7_75t_L U37 ( .A(toXor[34]), .B(kupd[31]), .Y(ciphertext[34]) );
  XOR2xp5_ASAP7_75t_L U38 ( .A(toXor[33]), .B(kupd[30]), .Y(ciphertext[33]) );
  XOR2xp5_ASAP7_75t_L U39 ( .A(toXor[32]), .B(kupd[29]), .Y(ciphertext[32]) );
  XOR2xp5_ASAP7_75t_L U40 ( .A(toXor[31]), .B(kupd[28]), .Y(ciphertext[31]) );
  XOR2xp5_ASAP7_75t_L U41 ( .A(toXor[30]), .B(kupd[27]), .Y(ciphertext[30]) );
  XOR2xp5_ASAP7_75t_L U42 ( .A(toXor[2]), .B(keyfout[18]), .Y(ciphertext[2])
         );
  XOR2xp5_ASAP7_75t_L U43 ( .A(toXor[29]), .B(kupd[26]), .Y(ciphertext[29]) );
  XOR2xp5_ASAP7_75t_L U44 ( .A(toXor[28]), .B(kupd[25]), .Y(ciphertext[28]) );
  XOR2xp5_ASAP7_75t_L U45 ( .A(toXor[27]), .B(kupd[24]), .Y(ciphertext[27]) );
  XOR2xp5_ASAP7_75t_L U46 ( .A(toXor[26]), .B(kupd[23]), .Y(ciphertext[26]) );
  XOR2xp5_ASAP7_75t_L U47 ( .A(toXor[25]), .B(kupd[22]), .Y(ciphertext[25]) );
  XOR2xp5_ASAP7_75t_L U48 ( .A(toXor[24]), .B(kupd[21]), .Y(ciphertext[24]) );
  XOR2xp5_ASAP7_75t_L U49 ( .A(toXor[23]), .B(kupd[20]), .Y(ciphertext[23]) );
  XOR2xp5_ASAP7_75t_L U50 ( .A(toXor[22]), .B(keyfout[38]), .Y(ciphertext[22])
         );
  XOR2xp5_ASAP7_75t_L U51 ( .A(toXor[21]), .B(keyfout[37]), .Y(ciphertext[21])
         );
  XOR2xp5_ASAP7_75t_L U52 ( .A(toXor[20]), .B(keyfout[36]), .Y(ciphertext[20])
         );
  XOR2xp5_ASAP7_75t_L U53 ( .A(toXor[1]), .B(keyfout[17]), .Y(ciphertext[1])
         );
  XOR2xp5_ASAP7_75t_L U54 ( .A(toXor[19]), .B(keyfout[35]), .Y(ciphertext[19])
         );
  XOR2xp5_ASAP7_75t_L U55 ( .A(toXor[18]), .B(keyfout[34]), .Y(ciphertext[18])
         );
  XOR2xp5_ASAP7_75t_L U56 ( .A(toXor[17]), .B(kupd[14]), .Y(ciphertext[17]) );
  XOR2xp5_ASAP7_75t_L U57 ( .A(toXor[16]), .B(kupd[13]), .Y(ciphertext[16]) );
  XOR2xp5_ASAP7_75t_L U58 ( .A(toXor[15]), .B(kupd[12]), .Y(ciphertext[15]) );
  XOR2xp5_ASAP7_75t_L U59 ( .A(toXor[14]), .B(kupd[11]), .Y(ciphertext[14]) );
  XOR2xp5_ASAP7_75t_L U60 ( .A(toXor[13]), .B(kupd[10]), .Y(ciphertext[13]) );
  XOR2xp5_ASAP7_75t_L U61 ( .A(toXor[12]), .B(kupd[9]), .Y(ciphertext[12]) );
  XOR2xp5_ASAP7_75t_L U62 ( .A(toXor[11]), .B(kupd[8]), .Y(ciphertext[11]) );
  XOR2xp5_ASAP7_75t_L U63 ( .A(toXor[10]), .B(kupd[7]), .Y(ciphertext[10]) );
  XOR2xp5_ASAP7_75t_L U64 ( .A(toXor[0]), .B(keyfout[16]), .Y(ciphertext[0])
         );
  AO22x1_ASAP7_75t_L \mux_64/U65  ( .A1(Pout[0]), .A2(n35), .B1(plaintext[0]), 
        .B2(n27), .Y(textToReg[0]) );
  AO22x1_ASAP7_75t_L \mux_64/U64  ( .A1(Pout[10]), .A2(n35), .B1(plaintext[10]), .B2(n27), .Y(textToReg[10]) );
  AO22x1_ASAP7_75t_L \mux_64/U63  ( .A1(Pout[11]), .A2(n35), .B1(plaintext[11]), .B2(n26), .Y(textToReg[11]) );
  AO22x1_ASAP7_75t_L \mux_64/U62  ( .A1(Pout[12]), .A2(n35), .B1(plaintext[12]), .B2(n27), .Y(textToReg[12]) );
  AO22x1_ASAP7_75t_L \mux_64/U61  ( .A1(Pout[13]), .A2(n35), .B1(plaintext[13]), .B2(n26), .Y(textToReg[13]) );
  AO22x1_ASAP7_75t_L \mux_64/U60  ( .A1(Pout[14]), .A2(n35), .B1(plaintext[14]), .B2(n27), .Y(textToReg[14]) );
  AO22x1_ASAP7_75t_L \mux_64/U59  ( .A1(Pout[15]), .A2(n35), .B1(plaintext[15]), .B2(n26), .Y(textToReg[15]) );
  AO22x1_ASAP7_75t_L \mux_64/U58  ( .A1(Pout[16]), .A2(n35), .B1(plaintext[16]), .B2(n27), .Y(textToReg[16]) );
  AO22x1_ASAP7_75t_L \mux_64/U57  ( .A1(Pout[17]), .A2(n36), .B1(plaintext[17]), .B2(n26), .Y(textToReg[17]) );
  AO22x1_ASAP7_75t_L \mux_64/U56  ( .A1(Pout[18]), .A2(n36), .B1(plaintext[18]), .B2(n29), .Y(textToReg[18]) );
  AO22x1_ASAP7_75t_L \mux_64/U55  ( .A1(Pout[19]), .A2(n36), .B1(plaintext[19]), .B2(n27), .Y(textToReg[19]) );
  AO22x1_ASAP7_75t_L \mux_64/U54  ( .A1(Pout[1]), .A2(n36), .B1(plaintext[1]), 
        .B2(n26), .Y(textToReg[1]) );
  AO22x1_ASAP7_75t_L \mux_64/U53  ( .A1(Pout[20]), .A2(n36), .B1(plaintext[20]), .B2(n26), .Y(textToReg[20]) );
  AO22x1_ASAP7_75t_L \mux_64/U52  ( .A1(Pout[21]), .A2(n36), .B1(plaintext[21]), .B2(n26), .Y(textToReg[21]) );
  AO22x1_ASAP7_75t_L \mux_64/U51  ( .A1(Pout[22]), .A2(n36), .B1(plaintext[22]), .B2(n26), .Y(textToReg[22]) );
  AO22x1_ASAP7_75t_L \mux_64/U50  ( .A1(Pout[23]), .A2(n36), .B1(plaintext[23]), .B2(n26), .Y(textToReg[23]) );
  AO22x1_ASAP7_75t_L \mux_64/U49  ( .A1(Pout[24]), .A2(n36), .B1(plaintext[24]), .B2(n26), .Y(textToReg[24]) );
  AO22x1_ASAP7_75t_L \mux_64/U48  ( .A1(Pout[25]), .A2(n36), .B1(plaintext[25]), .B2(n26), .Y(textToReg[25]) );
  AO22x1_ASAP7_75t_L \mux_64/U47  ( .A1(Pout[26]), .A2(n36), .B1(plaintext[26]), .B2(n26), .Y(textToReg[26]) );
  AO22x1_ASAP7_75t_L \mux_64/U46  ( .A1(Pout[27]), .A2(n36), .B1(plaintext[27]), .B2(n26), .Y(textToReg[27]) );
  AO22x1_ASAP7_75t_L \mux_64/U45  ( .A1(Pout[28]), .A2(n36), .B1(plaintext[28]), .B2(n26), .Y(textToReg[28]) );
  AO22x1_ASAP7_75t_L \mux_64/U44  ( .A1(Pout[29]), .A2(n36), .B1(plaintext[29]), .B2(n26), .Y(textToReg[29]) );
  AO22x1_ASAP7_75t_L \mux_64/U43  ( .A1(Pout[2]), .A2(n36), .B1(plaintext[2]), 
        .B2(n26), .Y(textToReg[2]) );
  AO22x1_ASAP7_75t_L \mux_64/U42  ( .A1(Pout[30]), .A2(n36), .B1(plaintext[30]), .B2(n26), .Y(textToReg[30]) );
  AO22x1_ASAP7_75t_L \mux_64/U41  ( .A1(Pout[31]), .A2(n36), .B1(plaintext[31]), .B2(n26), .Y(textToReg[31]) );
  AO22x1_ASAP7_75t_L \mux_64/U40  ( .A1(Pout[32]), .A2(n36), .B1(plaintext[32]), .B2(n25), .Y(textToReg[32]) );
  AO22x1_ASAP7_75t_L \mux_64/U39  ( .A1(Pout[33]), .A2(n36), .B1(plaintext[33]), .B2(n24), .Y(textToReg[33]) );
  AO22x1_ASAP7_75t_L \mux_64/U38  ( .A1(Pout[34]), .A2(n36), .B1(plaintext[34]), .B2(n25), .Y(textToReg[34]) );
  AO22x1_ASAP7_75t_L \mux_64/U37  ( .A1(Pout[35]), .A2(n36), .B1(plaintext[35]), .B2(n24), .Y(textToReg[35]) );
  AO22x1_ASAP7_75t_L \mux_64/U36  ( .A1(Pout[36]), .A2(n36), .B1(plaintext[36]), .B2(n25), .Y(textToReg[36]) );
  AO22x1_ASAP7_75t_L \mux_64/U35  ( .A1(Pout[37]), .A2(n36), .B1(plaintext[37]), .B2(n24), .Y(textToReg[37]) );
  AO22x1_ASAP7_75t_L \mux_64/U34  ( .A1(Pout[38]), .A2(n36), .B1(plaintext[38]), .B2(n25), .Y(textToReg[38]) );
  AO22x1_ASAP7_75t_L \mux_64/U33  ( .A1(Pout[39]), .A2(n36), .B1(plaintext[39]), .B2(n26), .Y(textToReg[39]) );
  AO22x1_ASAP7_75t_L \mux_64/U32  ( .A1(Pout[3]), .A2(n36), .B1(plaintext[3]), 
        .B2(n24), .Y(textToReg[3]) );
  AO22x1_ASAP7_75t_L \mux_64/U31  ( .A1(Pout[40]), .A2(n36), .B1(plaintext[40]), .B2(n27), .Y(textToReg[40]) );
  AO22x1_ASAP7_75t_L \mux_64/U30  ( .A1(Pout[41]), .A2(n36), .B1(plaintext[41]), .B2(n24), .Y(textToReg[41]) );
  AO22x1_ASAP7_75t_L \mux_64/U29  ( .A1(Pout[42]), .A2(n36), .B1(plaintext[42]), .B2(n25), .Y(textToReg[42]) );
  AO22x1_ASAP7_75t_L \mux_64/U28  ( .A1(Pout[43]), .A2(n36), .B1(plaintext[43]), .B2(n30), .Y(textToReg[43]) );
  AO22x1_ASAP7_75t_L \mux_64/U27  ( .A1(Pout[44]), .A2(n36), .B1(plaintext[44]), .B2(n25), .Y(textToReg[44]) );
  AO22x1_ASAP7_75t_L \mux_64/U26  ( .A1(Pout[45]), .A2(n36), .B1(plaintext[45]), .B2(n25), .Y(textToReg[45]) );
  AO22x1_ASAP7_75t_L \mux_64/U25  ( .A1(Pout[46]), .A2(n36), .B1(plaintext[46]), .B2(n25), .Y(textToReg[46]) );
  AO22x1_ASAP7_75t_L \mux_64/U24  ( .A1(Pout[47]), .A2(n36), .B1(plaintext[47]), .B2(n25), .Y(textToReg[47]) );
  AO22x1_ASAP7_75t_L \mux_64/U23  ( .A1(Pout[48]), .A2(n36), .B1(plaintext[48]), .B2(n25), .Y(textToReg[48]) );
  AO22x1_ASAP7_75t_L \mux_64/U22  ( .A1(Pout[49]), .A2(n36), .B1(plaintext[49]), .B2(n25), .Y(textToReg[49]) );
  AO22x1_ASAP7_75t_L \mux_64/U21  ( .A1(Pout[4]), .A2(n36), .B1(plaintext[4]), 
        .B2(n25), .Y(textToReg[4]) );
  AO22x1_ASAP7_75t_L \mux_64/U20  ( .A1(Pout[50]), .A2(n36), .B1(plaintext[50]), .B2(n25), .Y(textToReg[50]) );
  AO22x1_ASAP7_75t_L \mux_64/U19  ( .A1(Pout[51]), .A2(n36), .B1(plaintext[51]), .B2(n25), .Y(textToReg[51]) );
  AO22x1_ASAP7_75t_L \mux_64/U18  ( .A1(Pout[52]), .A2(n36), .B1(plaintext[52]), .B2(n25), .Y(textToReg[52]) );
  AO22x1_ASAP7_75t_L \mux_64/U17  ( .A1(Pout[53]), .A2(n36), .B1(plaintext[53]), .B2(n25), .Y(textToReg[53]) );
  AO22x1_ASAP7_75t_L \mux_64/U16  ( .A1(Pout[54]), .A2(n36), .B1(plaintext[54]), .B2(n25), .Y(textToReg[54]) );
  AO22x1_ASAP7_75t_L \mux_64/U15  ( .A1(Pout[55]), .A2(n36), .B1(plaintext[55]), .B2(n25), .Y(textToReg[55]) );
  AO22x1_ASAP7_75t_L \mux_64/U14  ( .A1(Pout[56]), .A2(n36), .B1(plaintext[56]), .B2(n24), .Y(textToReg[56]) );
  AO22x1_ASAP7_75t_L \mux_64/U13  ( .A1(Pout[57]), .A2(n36), .B1(plaintext[57]), .B2(n24), .Y(textToReg[57]) );
  AO22x1_ASAP7_75t_L \mux_64/U12  ( .A1(Pout[58]), .A2(n36), .B1(plaintext[58]), .B2(n24), .Y(textToReg[58]) );
  AO22x1_ASAP7_75t_L \mux_64/U11  ( .A1(Pout[59]), .A2(n36), .B1(plaintext[59]), .B2(n24), .Y(textToReg[59]) );
  AO22x1_ASAP7_75t_L \mux_64/U10  ( .A1(Pout[5]), .A2(n36), .B1(plaintext[5]), 
        .B2(n24), .Y(textToReg[5]) );
  AO22x1_ASAP7_75t_L \mux_64/U9  ( .A1(Pout[60]), .A2(n36), .B1(plaintext[60]), 
        .B2(n24), .Y(textToReg[60]) );
  AO22x1_ASAP7_75t_L \mux_64/U8  ( .A1(Pout[61]), .A2(n36), .B1(plaintext[61]), 
        .B2(n24), .Y(textToReg[61]) );
  AO22x1_ASAP7_75t_L \mux_64/U7  ( .A1(Pout[62]), .A2(n36), .B1(plaintext[62]), 
        .B2(n24), .Y(textToReg[62]) );
  AO22x1_ASAP7_75t_L \mux_64/U6  ( .A1(Pout[63]), .A2(n36), .B1(plaintext[63]), 
        .B2(n24), .Y(textToReg[63]) );
  AO22x1_ASAP7_75t_L \mux_64/U5  ( .A1(Pout[6]), .A2(n36), .B1(plaintext[6]), 
        .B2(n24), .Y(textToReg[6]) );
  AO22x1_ASAP7_75t_L \mux_64/U4  ( .A1(Pout[7]), .A2(n36), .B1(plaintext[7]), 
        .B2(n24), .Y(textToReg[7]) );
  AO22x1_ASAP7_75t_L \mux_64/U3  ( .A1(Pout[8]), .A2(n36), .B1(plaintext[8]), 
        .B2(n24), .Y(textToReg[8]) );
  AO22x1_ASAP7_75t_L \mux_64/U2  ( .A1(Pout[9]), .A2(n36), .B1(plaintext[9]), 
        .B2(n24), .Y(textToReg[9]) );
  AO22x1_ASAP7_75t_L \mux_80/U81  ( .A1(kupd[0]), .A2(n35), .B1(key[0]), .B2(
        n30), .Y(keyToReg[0]) );
  AO22x1_ASAP7_75t_L \mux_80/U80  ( .A1(kupd[10]), .A2(n35), .B1(key[10]), 
        .B2(n30), .Y(keyToReg[10]) );
  AO22x1_ASAP7_75t_L \mux_80/U79  ( .A1(kupd[11]), .A2(n35), .B1(key[11]), 
        .B2(n30), .Y(keyToReg[11]) );
  AO22x1_ASAP7_75t_L \mux_80/U78  ( .A1(kupd[12]), .A2(n35), .B1(key[12]), 
        .B2(n30), .Y(keyToReg[12]) );
  AO22x1_ASAP7_75t_L \mux_80/U77  ( .A1(kupd[13]), .A2(n35), .B1(key[13]), 
        .B2(n30), .Y(keyToReg[13]) );
  AO22x1_ASAP7_75t_L \mux_80/U76  ( .A1(kupd[14]), .A2(n35), .B1(key[14]), 
        .B2(n30), .Y(keyToReg[14]) );
  AO22x1_ASAP7_75t_L \mux_80/U75  ( .A1(kupd[15]), .A2(n35), .B1(key[15]), 
        .B2(n30), .Y(keyToReg[15]) );
  AO22x1_ASAP7_75t_L \mux_80/U74  ( .A1(kupd[16]), .A2(n35), .B1(key[16]), 
        .B2(n30), .Y(keyToReg[16]) );
  AO22x1_ASAP7_75t_L \mux_80/U73  ( .A1(kupd[17]), .A2(n35), .B1(key[17]), 
        .B2(n30), .Y(keyToReg[17]) );
  AO22x1_ASAP7_75t_L \mux_80/U72  ( .A1(kupd[18]), .A2(n35), .B1(key[18]), 
        .B2(n30), .Y(keyToReg[18]) );
  AO22x1_ASAP7_75t_L \mux_80/U71  ( .A1(kupd[19]), .A2(n35), .B1(key[19]), 
        .B2(n30), .Y(keyToReg[19]) );
  AO22x1_ASAP7_75t_L \mux_80/U70  ( .A1(kupd[1]), .A2(n35), .B1(key[1]), .B2(
        n30), .Y(keyToReg[1]) );
  AO22x1_ASAP7_75t_L \mux_80/U69  ( .A1(kupd[20]), .A2(n35), .B1(key[20]), 
        .B2(n30), .Y(keyToReg[20]) );
  AO22x1_ASAP7_75t_L \mux_80/U68  ( .A1(kupd[21]), .A2(n35), .B1(key[21]), 
        .B2(n30), .Y(keyToReg[21]) );
  AO22x1_ASAP7_75t_L \mux_80/U67  ( .A1(kupd[22]), .A2(n35), .B1(key[22]), 
        .B2(n30), .Y(keyToReg[22]) );
  AO22x1_ASAP7_75t_L \mux_80/U66  ( .A1(kupd[23]), .A2(n35), .B1(key[23]), 
        .B2(n30), .Y(keyToReg[23]) );
  AO22x1_ASAP7_75t_L \mux_80/U65  ( .A1(kupd[24]), .A2(n35), .B1(key[24]), 
        .B2(n30), .Y(keyToReg[24]) );
  AO22x1_ASAP7_75t_L \mux_80/U64  ( .A1(kupd[25]), .A2(n35), .B1(key[25]), 
        .B2(n30), .Y(keyToReg[25]) );
  AO22x1_ASAP7_75t_L \mux_80/U63  ( .A1(kupd[26]), .A2(n35), .B1(key[26]), 
        .B2(n30), .Y(keyToReg[26]) );
  AO22x1_ASAP7_75t_L \mux_80/U62  ( .A1(kupd[27]), .A2(n35), .B1(key[27]), 
        .B2(n30), .Y(keyToReg[27]) );
  AO22x1_ASAP7_75t_L \mux_80/U61  ( .A1(kupd[28]), .A2(n35), .B1(key[28]), 
        .B2(n30), .Y(keyToReg[28]) );
  AO22x1_ASAP7_75t_L \mux_80/U60  ( .A1(kupd[29]), .A2(n35), .B1(key[29]), 
        .B2(n30), .Y(keyToReg[29]) );
  AO22x1_ASAP7_75t_L \mux_80/U59  ( .A1(kupd[2]), .A2(n35), .B1(key[2]), .B2(
        n30), .Y(keyToReg[2]) );
  AO22x1_ASAP7_75t_L \mux_80/U58  ( .A1(kupd[30]), .A2(n35), .B1(key[30]), 
        .B2(n30), .Y(keyToReg[30]) );
  AO22x1_ASAP7_75t_L \mux_80/U57  ( .A1(kupd[31]), .A2(n35), .B1(key[31]), 
        .B2(n26), .Y(keyToReg[31]) );
  AO22x1_ASAP7_75t_L \mux_80/U56  ( .A1(kupd[32]), .A2(n35), .B1(key[32]), 
        .B2(n28), .Y(keyToReg[32]) );
  AO22x1_ASAP7_75t_L \mux_80/U55  ( .A1(kupd[33]), .A2(n35), .B1(key[33]), 
        .B2(n25), .Y(keyToReg[33]) );
  AO22x1_ASAP7_75t_L \mux_80/U54  ( .A1(kupd[34]), .A2(n35), .B1(key[34]), 
        .B2(n29), .Y(keyToReg[34]) );
  AO22x1_ASAP7_75t_L \mux_80/U53  ( .A1(kupd[35]), .A2(n35), .B1(key[35]), 
        .B2(n29), .Y(keyToReg[35]) );
  AO22x1_ASAP7_75t_L \mux_80/U52  ( .A1(kupd[36]), .A2(n35), .B1(key[36]), 
        .B2(n29), .Y(keyToReg[36]) );
  AO22x1_ASAP7_75t_L \mux_80/U51  ( .A1(kupd[37]), .A2(n35), .B1(key[37]), 
        .B2(n29), .Y(keyToReg[37]) );
  AO22x1_ASAP7_75t_L \mux_80/U50  ( .A1(kupd[38]), .A2(n35), .B1(key[38]), 
        .B2(n29), .Y(keyToReg[38]) );
  AO22x1_ASAP7_75t_L \mux_80/U49  ( .A1(kupd[39]), .A2(n35), .B1(key[39]), 
        .B2(n29), .Y(keyToReg[39]) );
  AO22x1_ASAP7_75t_L \mux_80/U48  ( .A1(kupd[3]), .A2(n35), .B1(key[3]), .B2(
        n29), .Y(keyToReg[3]) );
  AO22x1_ASAP7_75t_L \mux_80/U47  ( .A1(kupd[40]), .A2(n35), .B1(key[40]), 
        .B2(n29), .Y(keyToReg[40]) );
  AO22x1_ASAP7_75t_L \mux_80/U46  ( .A1(kupd[41]), .A2(n35), .B1(key[41]), 
        .B2(n29), .Y(keyToReg[41]) );
  AO22x1_ASAP7_75t_L \mux_80/U45  ( .A1(kupd[42]), .A2(n35), .B1(key[42]), 
        .B2(n29), .Y(keyToReg[42]) );
  AO22x1_ASAP7_75t_L \mux_80/U44  ( .A1(kupd[43]), .A2(n35), .B1(key[43]), 
        .B2(n29), .Y(keyToReg[43]) );
  AO22x1_ASAP7_75t_L \mux_80/U43  ( .A1(kupd[44]), .A2(n35), .B1(key[44]), 
        .B2(n29), .Y(keyToReg[44]) );
  AO22x1_ASAP7_75t_L \mux_80/U42  ( .A1(kupd[45]), .A2(n35), .B1(key[45]), 
        .B2(n29), .Y(keyToReg[45]) );
  AO22x1_ASAP7_75t_L \mux_80/U41  ( .A1(kupd[46]), .A2(n35), .B1(key[46]), 
        .B2(n28), .Y(keyToReg[46]) );
  AO22x1_ASAP7_75t_L \mux_80/U40  ( .A1(kupd[47]), .A2(n35), .B1(key[47]), 
        .B2(n28), .Y(keyToReg[47]) );
  AO22x1_ASAP7_75t_L \mux_80/U39  ( .A1(kupd[48]), .A2(n35), .B1(key[48]), 
        .B2(n29), .Y(keyToReg[48]) );
  AO22x1_ASAP7_75t_L \mux_80/U38  ( .A1(kupd[49]), .A2(n35), .B1(key[49]), 
        .B2(n28), .Y(keyToReg[49]) );
  AO22x1_ASAP7_75t_L \mux_80/U37  ( .A1(kupd[4]), .A2(n35), .B1(key[4]), .B2(
        n24), .Y(keyToReg[4]) );
  AO22x1_ASAP7_75t_L \mux_80/U36  ( .A1(kupd[50]), .A2(n35), .B1(key[50]), 
        .B2(n29), .Y(keyToReg[50]) );
  AO22x1_ASAP7_75t_L \mux_80/U35  ( .A1(kupd[51]), .A2(n35), .B1(key[51]), 
        .B2(n28), .Y(keyToReg[51]) );
  AO22x1_ASAP7_75t_L \mux_80/U34  ( .A1(kupd[52]), .A2(n35), .B1(key[52]), 
        .B2(n29), .Y(keyToReg[52]) );
  AO22x1_ASAP7_75t_L \mux_80/U33  ( .A1(kupd[53]), .A2(n35), .B1(key[53]), 
        .B2(n28), .Y(keyToReg[53]) );
  AO22x1_ASAP7_75t_L \mux_80/U32  ( .A1(kupd[54]), .A2(n35), .B1(key[54]), 
        .B2(n29), .Y(keyToReg[54]) );
  AO22x1_ASAP7_75t_L \mux_80/U31  ( .A1(kupd[55]), .A2(n35), .B1(key[55]), 
        .B2(n28), .Y(keyToReg[55]) );
  AO22x1_ASAP7_75t_L \mux_80/U30  ( .A1(kupd[56]), .A2(n35), .B1(key[56]), 
        .B2(n29), .Y(keyToReg[56]) );
  AO22x1_ASAP7_75t_L \mux_80/U29  ( .A1(kupd[57]), .A2(n35), .B1(key[57]), 
        .B2(n28), .Y(keyToReg[57]) );
  AO22x1_ASAP7_75t_L \mux_80/U28  ( .A1(kupd[58]), .A2(n35), .B1(key[58]), 
        .B2(n28), .Y(keyToReg[58]) );
  AO22x1_ASAP7_75t_L \mux_80/U27  ( .A1(kupd[59]), .A2(n35), .B1(key[59]), 
        .B2(n28), .Y(keyToReg[59]) );
  AO22x1_ASAP7_75t_L \mux_80/U26  ( .A1(kupd[5]), .A2(n35), .B1(key[5]), .B2(
        n28), .Y(keyToReg[5]) );
  AO22x1_ASAP7_75t_L \mux_80/U25  ( .A1(kupd[60]), .A2(n35), .B1(key[60]), 
        .B2(n28), .Y(keyToReg[60]) );
  AO22x1_ASAP7_75t_L \mux_80/U24  ( .A1(kupd[61]), .A2(n35), .B1(key[61]), 
        .B2(n28), .Y(keyToReg[61]) );
  AO22x1_ASAP7_75t_L \mux_80/U23  ( .A1(kupd[62]), .A2(n35), .B1(key[62]), 
        .B2(n28), .Y(keyToReg[62]) );
  AO22x1_ASAP7_75t_L \mux_80/U22  ( .A1(kupd[63]), .A2(n35), .B1(key[63]), 
        .B2(n28), .Y(keyToReg[63]) );
  AO22x1_ASAP7_75t_L \mux_80/U21  ( .A1(kupd[64]), .A2(n35), .B1(key[64]), 
        .B2(n28), .Y(keyToReg[64]) );
  AO22x1_ASAP7_75t_L \mux_80/U20  ( .A1(kupd[65]), .A2(n35), .B1(key[65]), 
        .B2(n28), .Y(keyToReg[65]) );
  AO22x1_ASAP7_75t_L \mux_80/U19  ( .A1(kupd[66]), .A2(n35), .B1(key[66]), 
        .B2(n28), .Y(keyToReg[66]) );
  AO22x1_ASAP7_75t_L \mux_80/U18  ( .A1(kupd[67]), .A2(n35), .B1(key[67]), 
        .B2(n28), .Y(keyToReg[67]) );
  AO22x1_ASAP7_75t_L \mux_80/U17  ( .A1(kupd[68]), .A2(n35), .B1(key[68]), 
        .B2(n28), .Y(keyToReg[68]) );
  AO22x1_ASAP7_75t_L \mux_80/U16  ( .A1(kupd[69]), .A2(n35), .B1(key[69]), 
        .B2(n28), .Y(keyToReg[69]) );
  AO22x1_ASAP7_75t_L \mux_80/U15  ( .A1(kupd[6]), .A2(n35), .B1(key[6]), .B2(
        n27), .Y(keyToReg[6]) );
  AO22x1_ASAP7_75t_L \mux_80/U14  ( .A1(kupd[70]), .A2(n35), .B1(key[70]), 
        .B2(n27), .Y(keyToReg[70]) );
  AO22x1_ASAP7_75t_L \mux_80/U13  ( .A1(kupd[71]), .A2(n35), .B1(key[71]), 
        .B2(n27), .Y(keyToReg[71]) );
  AO22x1_ASAP7_75t_L \mux_80/U12  ( .A1(kupd[72]), .A2(n35), .B1(key[72]), 
        .B2(n27), .Y(keyToReg[72]) );
  AO22x1_ASAP7_75t_L \mux_80/U11  ( .A1(kupd[73]), .A2(n35), .B1(key[73]), 
        .B2(n27), .Y(keyToReg[73]) );
  AO22x1_ASAP7_75t_L \mux_80/U10  ( .A1(kupd[74]), .A2(n35), .B1(key[74]), 
        .B2(n27), .Y(keyToReg[74]) );
  AO22x1_ASAP7_75t_L \mux_80/U9  ( .A1(kupd[75]), .A2(n35), .B1(key[75]), .B2(
        n27), .Y(keyToReg[75]) );
  AO22x1_ASAP7_75t_L \mux_80/U8  ( .A1(kupd[76]), .A2(n35), .B1(key[76]), .B2(
        n27), .Y(keyToReg[76]) );
  AO22x1_ASAP7_75t_L \mux_80/U7  ( .A1(kupd[77]), .A2(n35), .B1(key[77]), .B2(
        n27), .Y(keyToReg[77]) );
  AO22x1_ASAP7_75t_L \mux_80/U6  ( .A1(kupd[78]), .A2(n35), .B1(key[78]), .B2(
        n27), .Y(keyToReg[78]) );
  AO22x1_ASAP7_75t_L \mux_80/U5  ( .A1(kupd[79]), .A2(n35), .B1(key[79]), .B2(
        n27), .Y(keyToReg[79]) );
  AO22x1_ASAP7_75t_L \mux_80/U4  ( .A1(kupd[7]), .A2(n35), .B1(key[7]), .B2(
        n27), .Y(keyToReg[7]) );
  AO22x1_ASAP7_75t_L \mux_80/U3  ( .A1(kupd[8]), .A2(n35), .B1(key[8]), .B2(
        n27), .Y(keyToReg[8]) );
  AO22x1_ASAP7_75t_L \mux_80/U2  ( .A1(kupd[9]), .A2(n35), .B1(key[9]), .B2(
        n29), .Y(keyToReg[9]) );
  FAx1_ASAP7_75t_L \s_x_15/U25  ( .A(n128), .B(\s_x_15/n12 ), .CI(n124), .SN(
        Pout[15]) );
  OAI322xp33_ASAP7_75t_L \s_x_15/U24  ( .A1(n125), .A2(n127), .A3(n128), .B1(
        ciphertext[60]), .B2(\s_x_15/n12 ), .C1(ciphertext[63]), .C2(
        \s_x_15/n12 ), .Y(\s_x_15/n19 ) );
  AND2x2_ASAP7_75t_L \s_x_15/U23  ( .A(\s_x_15/n17 ), .B(\s_x_15/n10 ), .Y(
        \s_x_15/n11 ) );
  AND2x2_ASAP7_75t_L \s_x_15/U22  ( .A(\s_x_15/n9 ), .B(n126), .Y(\s_x_15/n15 ) );
  AND3x1_ASAP7_75t_L \s_x_15/U21  ( .A(\s_x_15/n10 ), .B(n128), .C(
        ciphertext[62]), .Y(\s_x_15/n18 ) );
  OAI211xp5_ASAP7_75t_L \s_x_15/U20  ( .A1(\s_x_15/n12 ), .A2(n128), .B(
        \s_x_15/n6 ), .C(\s_x_15/n13 ), .Y(Pout[47]) );
  OA33x2_ASAP7_75t_L \s_x_15/U19  ( .A1(n125), .A2(ciphertext[63]), .A3(n127), 
        .B1(\s_x_15/n12 ), .B2(ciphertext[63]), .B3(ciphertext[60]), .Y(
        \s_x_15/n7 ) );
  AOI321xp33_ASAP7_75t_L \s_x_15/U18  ( .A1(\s_x_15/n9 ), .A2(n126), .A3(n124), 
        .B1(\s_x_15/n9 ), .B2(\s_x_15/n10 ), .C(\s_x_15/n11 ), .Y(\s_x_15/n8 )
         );
  NAND3xp33_ASAP7_75t_L \s_x_15/U17  ( .A(\s_x_15/n6 ), .B(\s_x_15/n7 ), .C(
        \s_x_15/n8 ), .Y(Pout[63]) );
  NAND2xp5_ASAP7_75t_L \s_x_15/U11  ( .A(ciphertext[62]), .B(n126), .Y(
        \s_x_15/n12 ) );
  XOR2xp5_ASAP7_75t_L \mixer/U5  ( .A(keynum[0]), .B(keyfout[34]), .Y(kupd[15]) );
  XOR2xp5_ASAP7_75t_L \mixer/U4  ( .A(keynum[1]), .B(keyfout[35]), .Y(kupd[16]) );
  XOR2xp5_ASAP7_75t_L \mixer/U3  ( .A(keynum[2]), .B(keyfout[36]), .Y(kupd[17]) );
  XOR2xp5_ASAP7_75t_L \mixer/U2  ( .A(keynum[3]), .B(keyfout[37]), .Y(kupd[18]) );
  XOR2xp5_ASAP7_75t_L \mixer/U1  ( .A(keynum[4]), .B(keyfout[38]), .Y(kupd[19]) );
  AND2x2_ASAP7_75t_L \SM/U19  ( .A(\SM/state [0]), .B(n135), .Y(cnt_res) );
  NOR5xp2_ASAP7_75t_L \SM/U18  ( .A(keynum[1]), .B(keynum[0]), .C(keynum[2]), 
        .D(keynum[4]), .E(keynum[3]), .Y(\SM/n12 ) );
  NAND5xp2_ASAP7_75t_L \SM/U17  ( .A(keynum[1]), .B(keynum[0]), .C(keynum[2]), 
        .D(keynum[4]), .E(keynum[3]), .Y(\SM/n10 ) );
  OAI32xp33_ASAP7_75t_L \SM/U16  ( .A1(n47), .A2(\SM/state [1]), .A3(
        \SM/state [0]), .B1(n136), .B2(\SM/n11 ), .Y(\SM/next_state [0]) );
  NAND2xp5_ASAP7_75t_L \SM/U10  ( .A(start), .B(n21), .Y(\SM/n11 ) );
  OAI22xp5_ASAP7_75t_L \SM/U9  ( .A1(n47), .A2(n134), .B1(\SM/n12 ), .B2(
        \SM/n11 ), .Y(mux_ctrl) );
  OAI22xp5_ASAP7_75t_L \SM/U8  ( .A1(n47), .A2(n134), .B1(\SM/n10 ), .B2(
        \SM/n11 ), .Y(\SM/next_state [1]) );
  FAx1_ASAP7_75t_L \mixer/s1/U25  ( .A(n133), .B(n353), .CI(n129), .SN(
        kupd[76]) );
  OAI322xp33_ASAP7_75t_L \mixer/s1/U24  ( .A1(n130), .A2(n132), .A3(n133), 
        .B1(keyfout[15]), .B2(n353), .C1(keyfout[18]), .C2(n353), .Y(n360) );
  AND2x2_ASAP7_75t_L \mixer/s1/U23  ( .A(n358), .B(n351), .Y(n352) );
  AND2x2_ASAP7_75t_L \mixer/s1/U22  ( .A(n350), .B(n131), .Y(n356) );
  AND3x1_ASAP7_75t_L \mixer/s1/U21  ( .A(n351), .B(n133), .C(keyfout[17]), .Y(
        n359) );
  OAI211xp5_ASAP7_75t_L \mixer/s1/U20  ( .A1(n353), .A2(n133), .B(n347), .C(
        n354), .Y(kupd[78]) );
  OA33x2_ASAP7_75t_L \mixer/s1/U19  ( .A1(n130), .A2(keyfout[18]), .A3(n132), 
        .B1(n353), .B2(keyfout[18]), .B3(keyfout[15]), .Y(n348) );
  AOI321xp33_ASAP7_75t_L \mixer/s1/U18  ( .A1(n350), .A2(n131), .A3(n129), 
        .B1(n350), .B2(n351), .C(n352), .Y(n349) );
  NAND3xp33_ASAP7_75t_L \mixer/s1/U17  ( .A(n347), .B(n348), .C(n349), .Y(
        kupd[79]) );
  NAND2xp5_ASAP7_75t_L \mixer/s1/U11  ( .A(keyfout[17]), .B(n131), .Y(n353) );
  FAx1_ASAP7_75t_L \s_x_0/U25  ( .A(n53), .B(n339), .CI(n49), .SN(Pout[0]) );
  OAI322xp33_ASAP7_75t_L \s_x_0/U24  ( .A1(n50), .A2(n52), .A3(n53), .B1(
        ciphertext[0]), .B2(n339), .C1(ciphertext[3]), .C2(n339), .Y(n346) );
  AND2x2_ASAP7_75t_L \s_x_0/U23  ( .A(n344), .B(n337), .Y(n338) );
  AND2x2_ASAP7_75t_L \s_x_0/U22  ( .A(n336), .B(n51), .Y(n342) );
  AND3x1_ASAP7_75t_L \s_x_0/U21  ( .A(n337), .B(n53), .C(ciphertext[2]), .Y(
        n345) );
  OAI211xp5_ASAP7_75t_L \s_x_0/U20  ( .A1(n339), .A2(n53), .B(n333), .C(n340), 
        .Y(Pout[32]) );
  OA33x2_ASAP7_75t_L \s_x_0/U19  ( .A1(n50), .A2(ciphertext[3]), .A3(n52), 
        .B1(n339), .B2(ciphertext[3]), .B3(ciphertext[0]), .Y(n334) );
  AOI321xp33_ASAP7_75t_L \s_x_0/U18  ( .A1(n336), .A2(n51), .A3(n49), .B1(n336), .B2(n337), .C(n338), .Y(n335) );
  NAND3xp33_ASAP7_75t_L \s_x_0/U17  ( .A(n333), .B(n334), .C(n335), .Y(
        Pout[48]) );
  NAND2xp5_ASAP7_75t_L \s_x_0/U11  ( .A(ciphertext[2]), .B(n51), .Y(n339) );
  FAx1_ASAP7_75t_L \s_x_1/U25  ( .A(n58), .B(n325), .CI(n54), .SN(Pout[1]) );
  OAI322xp33_ASAP7_75t_L \s_x_1/U24  ( .A1(n55), .A2(n57), .A3(n58), .B1(
        ciphertext[4]), .B2(n325), .C1(ciphertext[7]), .C2(n325), .Y(n332) );
  AND2x2_ASAP7_75t_L \s_x_1/U23  ( .A(n330), .B(n323), .Y(n324) );
  AND2x2_ASAP7_75t_L \s_x_1/U22  ( .A(n322), .B(n56), .Y(n328) );
  AND3x1_ASAP7_75t_L \s_x_1/U21  ( .A(n323), .B(n58), .C(ciphertext[6]), .Y(
        n331) );
  OAI211xp5_ASAP7_75t_L \s_x_1/U20  ( .A1(n325), .A2(n58), .B(n319), .C(n326), 
        .Y(Pout[33]) );
  OA33x2_ASAP7_75t_L \s_x_1/U19  ( .A1(n55), .A2(ciphertext[7]), .A3(n57), 
        .B1(n325), .B2(ciphertext[7]), .B3(ciphertext[4]), .Y(n320) );
  AOI321xp33_ASAP7_75t_L \s_x_1/U18  ( .A1(n322), .A2(n56), .A3(n54), .B1(n322), .B2(n323), .C(n324), .Y(n321) );
  NAND3xp33_ASAP7_75t_L \s_x_1/U17  ( .A(n319), .B(n320), .C(n321), .Y(
        Pout[49]) );
  NAND2xp5_ASAP7_75t_L \s_x_1/U11  ( .A(ciphertext[6]), .B(n56), .Y(n325) );
  FAx1_ASAP7_75t_L \s_x_2/U25  ( .A(n63), .B(n311), .CI(n59), .SN(Pout[2]) );
  OAI322xp33_ASAP7_75t_L \s_x_2/U24  ( .A1(n60), .A2(n62), .A3(n63), .B1(
        ciphertext[8]), .B2(n311), .C1(ciphertext[11]), .C2(n311), .Y(n318) );
  AND2x2_ASAP7_75t_L \s_x_2/U23  ( .A(n316), .B(n309), .Y(n310) );
  AND2x2_ASAP7_75t_L \s_x_2/U22  ( .A(n308), .B(n61), .Y(n314) );
  AND3x1_ASAP7_75t_L \s_x_2/U21  ( .A(n309), .B(n63), .C(ciphertext[10]), .Y(
        n317) );
  OAI211xp5_ASAP7_75t_L \s_x_2/U20  ( .A1(n311), .A2(n63), .B(n305), .C(n312), 
        .Y(Pout[34]) );
  OA33x2_ASAP7_75t_L \s_x_2/U19  ( .A1(n60), .A2(ciphertext[11]), .A3(n62), 
        .B1(n311), .B2(ciphertext[11]), .B3(ciphertext[8]), .Y(n306) );
  AOI321xp33_ASAP7_75t_L \s_x_2/U18  ( .A1(n308), .A2(n61), .A3(n59), .B1(n308), .B2(n309), .C(n310), .Y(n307) );
  NAND3xp33_ASAP7_75t_L \s_x_2/U17  ( .A(n305), .B(n306), .C(n307), .Y(
        Pout[50]) );
  NAND2xp5_ASAP7_75t_L \s_x_2/U11  ( .A(ciphertext[10]), .B(n61), .Y(n311) );
  FAx1_ASAP7_75t_L \s_x_3/U25  ( .A(n68), .B(n297), .CI(n64), .SN(Pout[3]) );
  OAI322xp33_ASAP7_75t_L \s_x_3/U24  ( .A1(n65), .A2(n67), .A3(n68), .B1(
        ciphertext[12]), .B2(n297), .C1(ciphertext[15]), .C2(n297), .Y(n304)
         );
  AND2x2_ASAP7_75t_L \s_x_3/U23  ( .A(n302), .B(n295), .Y(n296) );
  AND2x2_ASAP7_75t_L \s_x_3/U22  ( .A(n294), .B(n66), .Y(n300) );
  AND3x1_ASAP7_75t_L \s_x_3/U21  ( .A(n295), .B(n68), .C(ciphertext[14]), .Y(
        n303) );
  OAI211xp5_ASAP7_75t_L \s_x_3/U20  ( .A1(n297), .A2(n68), .B(n291), .C(n298), 
        .Y(Pout[35]) );
  OA33x2_ASAP7_75t_L \s_x_3/U19  ( .A1(n65), .A2(ciphertext[15]), .A3(n67), 
        .B1(n297), .B2(ciphertext[15]), .B3(ciphertext[12]), .Y(n292) );
  AOI321xp33_ASAP7_75t_L \s_x_3/U18  ( .A1(n294), .A2(n66), .A3(n64), .B1(n294), .B2(n295), .C(n296), .Y(n293) );
  NAND3xp33_ASAP7_75t_L \s_x_3/U17  ( .A(n291), .B(n292), .C(n293), .Y(
        Pout[51]) );
  NAND2xp5_ASAP7_75t_L \s_x_3/U11  ( .A(ciphertext[14]), .B(n66), .Y(n297) );
  FAx1_ASAP7_75t_L \s_x_4/U25  ( .A(n73), .B(n283), .CI(n69), .SN(Pout[4]) );
  OAI322xp33_ASAP7_75t_L \s_x_4/U24  ( .A1(n70), .A2(n72), .A3(n73), .B1(
        ciphertext[16]), .B2(n283), .C1(ciphertext[19]), .C2(n283), .Y(n290)
         );
  AND2x2_ASAP7_75t_L \s_x_4/U23  ( .A(n288), .B(n281), .Y(n282) );
  AND2x2_ASAP7_75t_L \s_x_4/U22  ( .A(n280), .B(n71), .Y(n286) );
  AND3x1_ASAP7_75t_L \s_x_4/U21  ( .A(n281), .B(n73), .C(ciphertext[18]), .Y(
        n289) );
  OAI211xp5_ASAP7_75t_L \s_x_4/U20  ( .A1(n283), .A2(n73), .B(n277), .C(n284), 
        .Y(Pout[36]) );
  OA33x2_ASAP7_75t_L \s_x_4/U19  ( .A1(n70), .A2(ciphertext[19]), .A3(n72), 
        .B1(n283), .B2(ciphertext[19]), .B3(ciphertext[16]), .Y(n278) );
  AOI321xp33_ASAP7_75t_L \s_x_4/U18  ( .A1(n280), .A2(n71), .A3(n69), .B1(n280), .B2(n281), .C(n282), .Y(n279) );
  NAND3xp33_ASAP7_75t_L \s_x_4/U17  ( .A(n277), .B(n278), .C(n279), .Y(
        Pout[52]) );
  NAND2xp5_ASAP7_75t_L \s_x_4/U11  ( .A(ciphertext[18]), .B(n71), .Y(n283) );
  FAx1_ASAP7_75t_L \s_x_5/U25  ( .A(n78), .B(n269), .CI(n74), .SN(Pout[5]) );
  OAI322xp33_ASAP7_75t_L \s_x_5/U24  ( .A1(n75), .A2(n77), .A3(n78), .B1(
        ciphertext[20]), .B2(n269), .C1(ciphertext[23]), .C2(n269), .Y(n276)
         );
  AND2x2_ASAP7_75t_L \s_x_5/U23  ( .A(n274), .B(n267), .Y(n268) );
  AND2x2_ASAP7_75t_L \s_x_5/U22  ( .A(n266), .B(n76), .Y(n272) );
  AND3x1_ASAP7_75t_L \s_x_5/U21  ( .A(n267), .B(n78), .C(ciphertext[22]), .Y(
        n275) );
  OAI211xp5_ASAP7_75t_L \s_x_5/U20  ( .A1(n269), .A2(n78), .B(n263), .C(n270), 
        .Y(Pout[37]) );
  OA33x2_ASAP7_75t_L \s_x_5/U19  ( .A1(n75), .A2(ciphertext[23]), .A3(n77), 
        .B1(n269), .B2(ciphertext[23]), .B3(ciphertext[20]), .Y(n264) );
  AOI321xp33_ASAP7_75t_L \s_x_5/U18  ( .A1(n266), .A2(n76), .A3(n74), .B1(n266), .B2(n267), .C(n268), .Y(n265) );
  NAND3xp33_ASAP7_75t_L \s_x_5/U17  ( .A(n263), .B(n264), .C(n265), .Y(
        Pout[53]) );
  NAND2xp5_ASAP7_75t_L \s_x_5/U11  ( .A(ciphertext[22]), .B(n76), .Y(n269) );
  FAx1_ASAP7_75t_L \s_x_6/U25  ( .A(n83), .B(n255), .CI(n79), .SN(Pout[6]) );
  OAI322xp33_ASAP7_75t_L \s_x_6/U24  ( .A1(n80), .A2(n82), .A3(n83), .B1(
        ciphertext[24]), .B2(n255), .C1(ciphertext[27]), .C2(n255), .Y(n262)
         );
  AND2x2_ASAP7_75t_L \s_x_6/U23  ( .A(n260), .B(n253), .Y(n254) );
  AND2x2_ASAP7_75t_L \s_x_6/U22  ( .A(n252), .B(n81), .Y(n258) );
  AND3x1_ASAP7_75t_L \s_x_6/U21  ( .A(n253), .B(n83), .C(ciphertext[26]), .Y(
        n261) );
  OAI211xp5_ASAP7_75t_L \s_x_6/U20  ( .A1(n255), .A2(n83), .B(n249), .C(n256), 
        .Y(Pout[38]) );
  OA33x2_ASAP7_75t_L \s_x_6/U19  ( .A1(n80), .A2(ciphertext[27]), .A3(n82), 
        .B1(n255), .B2(ciphertext[27]), .B3(ciphertext[24]), .Y(n250) );
  AOI321xp33_ASAP7_75t_L \s_x_6/U18  ( .A1(n252), .A2(n81), .A3(n79), .B1(n252), .B2(n253), .C(n254), .Y(n251) );
  NAND3xp33_ASAP7_75t_L \s_x_6/U17  ( .A(n249), .B(n250), .C(n251), .Y(
        Pout[54]) );
  NAND2xp5_ASAP7_75t_L \s_x_6/U11  ( .A(ciphertext[26]), .B(n81), .Y(n255) );
  FAx1_ASAP7_75t_L \s_x_7/U25  ( .A(n88), .B(n241), .CI(n84), .SN(Pout[7]) );
  OAI322xp33_ASAP7_75t_L \s_x_7/U24  ( .A1(n85), .A2(n87), .A3(n88), .B1(
        ciphertext[28]), .B2(n241), .C1(ciphertext[31]), .C2(n241), .Y(n248)
         );
  AND2x2_ASAP7_75t_L \s_x_7/U23  ( .A(n246), .B(n239), .Y(n240) );
  AND2x2_ASAP7_75t_L \s_x_7/U22  ( .A(n238), .B(n86), .Y(n244) );
  AND3x1_ASAP7_75t_L \s_x_7/U21  ( .A(n239), .B(n88), .C(ciphertext[30]), .Y(
        n247) );
  OAI211xp5_ASAP7_75t_L \s_x_7/U20  ( .A1(n241), .A2(n88), .B(n235), .C(n242), 
        .Y(Pout[39]) );
  OA33x2_ASAP7_75t_L \s_x_7/U19  ( .A1(n85), .A2(ciphertext[31]), .A3(n87), 
        .B1(n241), .B2(ciphertext[31]), .B3(ciphertext[28]), .Y(n236) );
  AOI321xp33_ASAP7_75t_L \s_x_7/U18  ( .A1(n238), .A2(n86), .A3(n84), .B1(n238), .B2(n239), .C(n240), .Y(n237) );
  NAND3xp33_ASAP7_75t_L \s_x_7/U17  ( .A(n235), .B(n236), .C(n237), .Y(
        Pout[55]) );
  NAND2xp5_ASAP7_75t_L \s_x_7/U11  ( .A(ciphertext[30]), .B(n86), .Y(n241) );
  FAx1_ASAP7_75t_L \s_x_8/U25  ( .A(n93), .B(n227), .CI(n89), .SN(Pout[8]) );
  OAI322xp33_ASAP7_75t_L \s_x_8/U24  ( .A1(n90), .A2(n92), .A3(n93), .B1(
        ciphertext[32]), .B2(n227), .C1(ciphertext[35]), .C2(n227), .Y(n234)
         );
  AND2x2_ASAP7_75t_L \s_x_8/U23  ( .A(n232), .B(n225), .Y(n226) );
  AND2x2_ASAP7_75t_L \s_x_8/U22  ( .A(n224), .B(n91), .Y(n230) );
  AND3x1_ASAP7_75t_L \s_x_8/U21  ( .A(n225), .B(n93), .C(ciphertext[34]), .Y(
        n233) );
  OAI211xp5_ASAP7_75t_L \s_x_8/U20  ( .A1(n227), .A2(n93), .B(n221), .C(n228), 
        .Y(Pout[40]) );
  OA33x2_ASAP7_75t_L \s_x_8/U19  ( .A1(n90), .A2(ciphertext[35]), .A3(n92), 
        .B1(n227), .B2(ciphertext[35]), .B3(ciphertext[32]), .Y(n222) );
  AOI321xp33_ASAP7_75t_L \s_x_8/U18  ( .A1(n224), .A2(n91), .A3(n89), .B1(n224), .B2(n225), .C(n226), .Y(n223) );
  NAND3xp33_ASAP7_75t_L \s_x_8/U17  ( .A(n221), .B(n222), .C(n223), .Y(
        Pout[56]) );
  NAND2xp5_ASAP7_75t_L \s_x_8/U11  ( .A(ciphertext[34]), .B(n91), .Y(n227) );
  FAx1_ASAP7_75t_L \s_x_9/U25  ( .A(n98), .B(n213), .CI(n94), .SN(Pout[9]) );
  OAI322xp33_ASAP7_75t_L \s_x_9/U24  ( .A1(n95), .A2(n97), .A3(n98), .B1(
        ciphertext[36]), .B2(n213), .C1(ciphertext[39]), .C2(n213), .Y(n220)
         );
  AND2x2_ASAP7_75t_L \s_x_9/U23  ( .A(n218), .B(n211), .Y(n212) );
  AND2x2_ASAP7_75t_L \s_x_9/U22  ( .A(n210), .B(n96), .Y(n216) );
  AND3x1_ASAP7_75t_L \s_x_9/U21  ( .A(n211), .B(n98), .C(ciphertext[38]), .Y(
        n219) );
  OAI211xp5_ASAP7_75t_L \s_x_9/U20  ( .A1(n213), .A2(n98), .B(n207), .C(n214), 
        .Y(Pout[41]) );
  OA33x2_ASAP7_75t_L \s_x_9/U19  ( .A1(n95), .A2(ciphertext[39]), .A3(n97), 
        .B1(n213), .B2(ciphertext[39]), .B3(ciphertext[36]), .Y(n208) );
  AOI321xp33_ASAP7_75t_L \s_x_9/U18  ( .A1(n210), .A2(n96), .A3(n94), .B1(n210), .B2(n211), .C(n212), .Y(n209) );
  NAND3xp33_ASAP7_75t_L \s_x_9/U17  ( .A(n207), .B(n208), .C(n209), .Y(
        Pout[57]) );
  NAND2xp5_ASAP7_75t_L \s_x_9/U11  ( .A(ciphertext[38]), .B(n96), .Y(n213) );
  FAx1_ASAP7_75t_L \s_x_10/U25  ( .A(n103), .B(n199), .CI(n99), .SN(Pout[10])
         );
  OAI322xp33_ASAP7_75t_L \s_x_10/U24  ( .A1(n100), .A2(n102), .A3(n103), .B1(
        ciphertext[40]), .B2(n199), .C1(ciphertext[43]), .C2(n199), .Y(n206)
         );
  AND2x2_ASAP7_75t_L \s_x_10/U23  ( .A(n204), .B(n197), .Y(n198) );
  AND2x2_ASAP7_75t_L \s_x_10/U22  ( .A(n196), .B(n101), .Y(n202) );
  AND3x1_ASAP7_75t_L \s_x_10/U21  ( .A(n197), .B(n103), .C(ciphertext[42]), 
        .Y(n205) );
  OAI211xp5_ASAP7_75t_L \s_x_10/U20  ( .A1(n199), .A2(n103), .B(n193), .C(n200), .Y(Pout[42]) );
  OA33x2_ASAP7_75t_L \s_x_10/U19  ( .A1(n100), .A2(ciphertext[43]), .A3(n102), 
        .B1(n199), .B2(ciphertext[43]), .B3(ciphertext[40]), .Y(n194) );
  AOI321xp33_ASAP7_75t_L \s_x_10/U18  ( .A1(n196), .A2(n101), .A3(n99), .B1(
        n196), .B2(n197), .C(n198), .Y(n195) );
  NAND3xp33_ASAP7_75t_L \s_x_10/U17  ( .A(n193), .B(n194), .C(n195), .Y(
        Pout[58]) );
  NAND2xp5_ASAP7_75t_L \s_x_10/U11  ( .A(ciphertext[42]), .B(n101), .Y(n199)
         );
  FAx1_ASAP7_75t_L \s_x_11/U25  ( .A(n108), .B(n185), .CI(n104), .SN(Pout[11])
         );
  OAI322xp33_ASAP7_75t_L \s_x_11/U24  ( .A1(n105), .A2(n107), .A3(n108), .B1(
        ciphertext[44]), .B2(n185), .C1(ciphertext[47]), .C2(n185), .Y(n192)
         );
  AND2x2_ASAP7_75t_L \s_x_11/U23  ( .A(n190), .B(n183), .Y(n184) );
  AND2x2_ASAP7_75t_L \s_x_11/U22  ( .A(n182), .B(n106), .Y(n188) );
  AND3x1_ASAP7_75t_L \s_x_11/U21  ( .A(n183), .B(n108), .C(ciphertext[46]), 
        .Y(n191) );
  OAI211xp5_ASAP7_75t_L \s_x_11/U20  ( .A1(n185), .A2(n108), .B(n179), .C(n186), .Y(Pout[43]) );
  OA33x2_ASAP7_75t_L \s_x_11/U19  ( .A1(n105), .A2(ciphertext[47]), .A3(n107), 
        .B1(n185), .B2(ciphertext[47]), .B3(ciphertext[44]), .Y(n180) );
  AOI321xp33_ASAP7_75t_L \s_x_11/U18  ( .A1(n182), .A2(n106), .A3(n104), .B1(
        n182), .B2(n183), .C(n184), .Y(n181) );
  NAND3xp33_ASAP7_75t_L \s_x_11/U17  ( .A(n179), .B(n180), .C(n181), .Y(
        Pout[59]) );
  NAND2xp5_ASAP7_75t_L \s_x_11/U11  ( .A(ciphertext[46]), .B(n106), .Y(n185)
         );
  FAx1_ASAP7_75t_L \s_x_12/U25  ( .A(n113), .B(n171), .CI(n109), .SN(Pout[12])
         );
  OAI322xp33_ASAP7_75t_L \s_x_12/U24  ( .A1(n110), .A2(n112), .A3(n113), .B1(
        ciphertext[48]), .B2(n171), .C1(ciphertext[51]), .C2(n171), .Y(n178)
         );
  AND2x2_ASAP7_75t_L \s_x_12/U23  ( .A(n176), .B(n169), .Y(n170) );
  AND2x2_ASAP7_75t_L \s_x_12/U22  ( .A(n168), .B(n111), .Y(n174) );
  AND3x1_ASAP7_75t_L \s_x_12/U21  ( .A(n169), .B(n113), .C(ciphertext[50]), 
        .Y(n177) );
  OAI211xp5_ASAP7_75t_L \s_x_12/U20  ( .A1(n171), .A2(n113), .B(n165), .C(n172), .Y(Pout[44]) );
  OA33x2_ASAP7_75t_L \s_x_12/U19  ( .A1(n110), .A2(ciphertext[51]), .A3(n112), 
        .B1(n171), .B2(ciphertext[51]), .B3(ciphertext[48]), .Y(n166) );
  AOI321xp33_ASAP7_75t_L \s_x_12/U18  ( .A1(n168), .A2(n111), .A3(n109), .B1(
        n168), .B2(n169), .C(n170), .Y(n167) );
  NAND3xp33_ASAP7_75t_L \s_x_12/U17  ( .A(n165), .B(n166), .C(n167), .Y(
        Pout[60]) );
  NAND2xp5_ASAP7_75t_L \s_x_12/U11  ( .A(ciphertext[50]), .B(n111), .Y(n171)
         );
  FAx1_ASAP7_75t_L \s_x_13/U25  ( .A(n118), .B(n157), .CI(n114), .SN(Pout[13])
         );
  OAI322xp33_ASAP7_75t_L \s_x_13/U24  ( .A1(n115), .A2(n117), .A3(n118), .B1(
        ciphertext[52]), .B2(n157), .C1(ciphertext[55]), .C2(n157), .Y(n164)
         );
  AND2x2_ASAP7_75t_L \s_x_13/U23  ( .A(n162), .B(n155), .Y(n156) );
  AND2x2_ASAP7_75t_L \s_x_13/U22  ( .A(n154), .B(n116), .Y(n160) );
  AND3x1_ASAP7_75t_L \s_x_13/U21  ( .A(n155), .B(n118), .C(ciphertext[54]), 
        .Y(n163) );
  OAI211xp5_ASAP7_75t_L \s_x_13/U20  ( .A1(n157), .A2(n118), .B(n151), .C(n158), .Y(Pout[45]) );
  OA33x2_ASAP7_75t_L \s_x_13/U19  ( .A1(n115), .A2(ciphertext[55]), .A3(n117), 
        .B1(n157), .B2(ciphertext[55]), .B3(ciphertext[52]), .Y(n152) );
  AOI321xp33_ASAP7_75t_L \s_x_13/U18  ( .A1(n154), .A2(n116), .A3(n114), .B1(
        n154), .B2(n155), .C(n156), .Y(n153) );
  NAND3xp33_ASAP7_75t_L \s_x_13/U17  ( .A(n151), .B(n152), .C(n153), .Y(
        Pout[61]) );
  NAND2xp5_ASAP7_75t_L \s_x_13/U11  ( .A(ciphertext[54]), .B(n116), .Y(n157)
         );
  FAx1_ASAP7_75t_L \s_x_14/U25  ( .A(n123), .B(n143), .CI(n119), .SN(Pout[14])
         );
  OAI322xp33_ASAP7_75t_L \s_x_14/U24  ( .A1(n120), .A2(n122), .A3(n123), .B1(
        ciphertext[56]), .B2(n143), .C1(ciphertext[59]), .C2(n143), .Y(n150)
         );
  AND2x2_ASAP7_75t_L \s_x_14/U23  ( .A(n148), .B(n141), .Y(n142) );
  AND2x2_ASAP7_75t_L \s_x_14/U22  ( .A(n140), .B(n121), .Y(n146) );
  AND3x1_ASAP7_75t_L \s_x_14/U21  ( .A(n141), .B(n123), .C(ciphertext[58]), 
        .Y(n149) );
  OAI211xp5_ASAP7_75t_L \s_x_14/U20  ( .A1(n143), .A2(n123), .B(n137), .C(n144), .Y(Pout[46]) );
  OA33x2_ASAP7_75t_L \s_x_14/U19  ( .A1(n120), .A2(ciphertext[59]), .A3(n122), 
        .B1(n143), .B2(ciphertext[59]), .B3(ciphertext[56]), .Y(n138) );
  AOI321xp33_ASAP7_75t_L \s_x_14/U18  ( .A1(n140), .A2(n121), .A3(n119), .B1(
        n140), .B2(n141), .C(n142), .Y(n139) );
  NAND3xp33_ASAP7_75t_L \s_x_14/U17  ( .A(n137), .B(n138), .C(n139), .Y(
        Pout[62]) );
  NAND2xp5_ASAP7_75t_L \s_x_14/U11  ( .A(ciphertext[58]), .B(n121), .Y(n143)
         );
  OAI22xp5_ASAP7_75t_L \regText/U65  ( .A1(textToReg[63]), .A2(n6), .B1(
        toXor[63]), .B2(n2), .Y(\regText/n129 ) );
  OAI22xp5_ASAP7_75t_L \regText/U64  ( .A1(textToReg[62]), .A2(n6), .B1(
        toXor[62]), .B2(n21), .Y(\regText/n126 ) );
  OAI22xp5_ASAP7_75t_L \regText/U63  ( .A1(textToReg[61]), .A2(n6), .B1(
        toXor[61]), .B2(n21), .Y(\regText/n124 ) );
  OAI22xp5_ASAP7_75t_L \regText/U62  ( .A1(textToReg[60]), .A2(n6), .B1(
        toXor[60]), .B2(n21), .Y(\regText/n122 ) );
  OAI22xp5_ASAP7_75t_L \regText/U61  ( .A1(textToReg[59]), .A2(n6), .B1(
        toXor[59]), .B2(n21), .Y(\regText/n120 ) );
  OAI22xp5_ASAP7_75t_L \regText/U60  ( .A1(textToReg[58]), .A2(n6), .B1(
        toXor[58]), .B2(n21), .Y(\regText/n118 ) );
  OAI22xp5_ASAP7_75t_L \regText/U59  ( .A1(textToReg[57]), .A2(n6), .B1(
        toXor[57]), .B2(n21), .Y(\regText/n116 ) );
  OAI22xp5_ASAP7_75t_L \regText/U58  ( .A1(textToReg[56]), .A2(n6), .B1(
        toXor[56]), .B2(n21), .Y(\regText/n114 ) );
  OAI22xp5_ASAP7_75t_L \regText/U57  ( .A1(textToReg[55]), .A2(n6), .B1(
        toXor[55]), .B2(n21), .Y(\regText/n112 ) );
  OAI22xp5_ASAP7_75t_L \regText/U56  ( .A1(textToReg[54]), .A2(n6), .B1(
        toXor[54]), .B2(n21), .Y(\regText/n110 ) );
  OAI22xp5_ASAP7_75t_L \regText/U55  ( .A1(textToReg[53]), .A2(n6), .B1(
        toXor[53]), .B2(n21), .Y(\regText/n108 ) );
  OAI22xp5_ASAP7_75t_L \regText/U54  ( .A1(textToReg[52]), .A2(n6), .B1(
        toXor[52]), .B2(n21), .Y(\regText/n106 ) );
  OAI22xp5_ASAP7_75t_L \regText/U53  ( .A1(textToReg[51]), .A2(n7), .B1(
        toXor[51]), .B2(n21), .Y(\regText/n104 ) );
  OAI22xp5_ASAP7_75t_L \regText/U52  ( .A1(textToReg[50]), .A2(n7), .B1(
        toXor[50]), .B2(n21), .Y(\regText/n102 ) );
  OAI22xp5_ASAP7_75t_L \regText/U51  ( .A1(textToReg[49]), .A2(n7), .B1(
        toXor[49]), .B2(n21), .Y(\regText/n100 ) );
  OAI22xp5_ASAP7_75t_L \regText/U50  ( .A1(textToReg[48]), .A2(n7), .B1(
        toXor[48]), .B2(n21), .Y(\regText/n98 ) );
  OAI22xp5_ASAP7_75t_L \regText/U49  ( .A1(textToReg[47]), .A2(n7), .B1(
        toXor[47]), .B2(n21), .Y(\regText/n96 ) );
  OAI22xp5_ASAP7_75t_L \regText/U48  ( .A1(textToReg[46]), .A2(n7), .B1(
        toXor[46]), .B2(n21), .Y(\regText/n94 ) );
  OAI22xp5_ASAP7_75t_L \regText/U47  ( .A1(textToReg[45]), .A2(n7), .B1(
        toXor[45]), .B2(n21), .Y(\regText/n92 ) );
  OAI22xp5_ASAP7_75t_L \regText/U46  ( .A1(textToReg[44]), .A2(n7), .B1(
        toXor[44]), .B2(n21), .Y(\regText/n90 ) );
  OAI22xp5_ASAP7_75t_L \regText/U45  ( .A1(textToReg[43]), .A2(n7), .B1(
        toXor[43]), .B2(n21), .Y(\regText/n88 ) );
  OAI22xp5_ASAP7_75t_L \regText/U44  ( .A1(textToReg[42]), .A2(n7), .B1(
        toXor[42]), .B2(n21), .Y(\regText/n86 ) );
  OAI22xp5_ASAP7_75t_L \regText/U43  ( .A1(textToReg[41]), .A2(n7), .B1(
        toXor[41]), .B2(n21), .Y(\regText/n84 ) );
  OAI22xp5_ASAP7_75t_L \regText/U42  ( .A1(textToReg[40]), .A2(n7), .B1(
        toXor[40]), .B2(n21), .Y(\regText/n82 ) );
  OAI22xp5_ASAP7_75t_L \regText/U41  ( .A1(textToReg[39]), .A2(n8), .B1(
        toXor[39]), .B2(n21), .Y(\regText/n80 ) );
  OAI22xp5_ASAP7_75t_L \regText/U40  ( .A1(textToReg[38]), .A2(n8), .B1(
        toXor[38]), .B2(n21), .Y(\regText/n78 ) );
  OAI22xp5_ASAP7_75t_L \regText/U39  ( .A1(textToReg[37]), .A2(n8), .B1(
        toXor[37]), .B2(n21), .Y(\regText/n76 ) );
  OAI22xp5_ASAP7_75t_L \regText/U38  ( .A1(textToReg[36]), .A2(n8), .B1(
        toXor[36]), .B2(n21), .Y(\regText/n74 ) );
  OAI22xp5_ASAP7_75t_L \regText/U37  ( .A1(textToReg[35]), .A2(n8), .B1(
        toXor[35]), .B2(n21), .Y(\regText/n72 ) );
  OAI22xp5_ASAP7_75t_L \regText/U36  ( .A1(textToReg[34]), .A2(n8), .B1(
        toXor[34]), .B2(n21), .Y(\regText/n70 ) );
  OAI22xp5_ASAP7_75t_L \regText/U35  ( .A1(textToReg[33]), .A2(n8), .B1(
        toXor[33]), .B2(n21), .Y(\regText/n68 ) );
  OAI22xp5_ASAP7_75t_L \regText/U34  ( .A1(textToReg[32]), .A2(n8), .B1(
        toXor[32]), .B2(n21), .Y(\regText/n66 ) );
  OAI22xp5_ASAP7_75t_L \regText/U33  ( .A1(textToReg[31]), .A2(n8), .B1(
        toXor[31]), .B2(n21), .Y(\regText/n64 ) );
  OAI22xp5_ASAP7_75t_L \regText/U32  ( .A1(textToReg[30]), .A2(n8), .B1(
        toXor[30]), .B2(n21), .Y(\regText/n62 ) );
  OAI22xp5_ASAP7_75t_L \regText/U31  ( .A1(textToReg[29]), .A2(n8), .B1(
        toXor[29]), .B2(n21), .Y(\regText/n60 ) );
  OAI22xp5_ASAP7_75t_L \regText/U30  ( .A1(textToReg[28]), .A2(n8), .B1(
        toXor[28]), .B2(n21), .Y(\regText/n58 ) );
  OAI22xp5_ASAP7_75t_L \regText/U29  ( .A1(textToReg[27]), .A2(n12), .B1(
        toXor[27]), .B2(n21), .Y(\regText/n56 ) );
  OAI22xp5_ASAP7_75t_L \regText/U28  ( .A1(textToReg[26]), .A2(n11), .B1(
        toXor[26]), .B2(n21), .Y(\regText/n54 ) );
  OAI22xp5_ASAP7_75t_L \regText/U27  ( .A1(textToReg[25]), .A2(n5), .B1(
        toXor[25]), .B2(n21), .Y(\regText/n52 ) );
  OAI22xp5_ASAP7_75t_L \regText/U26  ( .A1(textToReg[24]), .A2(n7), .B1(
        toXor[24]), .B2(n20), .Y(\regText/n50 ) );
  OAI22xp5_ASAP7_75t_L \regText/U25  ( .A1(textToReg[23]), .A2(n8), .B1(
        toXor[23]), .B2(n21), .Y(\regText/n48 ) );
  OAI22xp5_ASAP7_75t_L \regText/U24  ( .A1(textToReg[22]), .A2(n13), .B1(
        toXor[22]), .B2(n20), .Y(\regText/n46 ) );
  OAI22xp5_ASAP7_75t_L \regText/U23  ( .A1(textToReg[21]), .A2(n12), .B1(
        toXor[21]), .B2(n20), .Y(\regText/n44 ) );
  OAI22xp5_ASAP7_75t_L \regText/U22  ( .A1(textToReg[20]), .A2(n11), .B1(
        toXor[20]), .B2(n20), .Y(\regText/n42 ) );
  OAI22xp5_ASAP7_75t_L \regText/U21  ( .A1(textToReg[19]), .A2(n8), .B1(
        toXor[19]), .B2(n20), .Y(\regText/n40 ) );
  OAI22xp5_ASAP7_75t_L \regText/U20  ( .A1(textToReg[18]), .A2(n7), .B1(
        toXor[18]), .B2(n20), .Y(\regText/n38 ) );
  OAI22xp5_ASAP7_75t_L \regText/U19  ( .A1(textToReg[17]), .A2(n8), .B1(
        toXor[17]), .B2(n20), .Y(\regText/n36 ) );
  OAI22xp5_ASAP7_75t_L \regText/U18  ( .A1(textToReg[16]), .A2(n7), .B1(
        toXor[16]), .B2(n20), .Y(\regText/n34 ) );
  OAI22xp5_ASAP7_75t_L \regText/U17  ( .A1(textToReg[15]), .A2(n8), .B1(
        toXor[15]), .B2(n20), .Y(\regText/n32 ) );
  OAI22xp5_ASAP7_75t_L \regText/U16  ( .A1(textToReg[14]), .A2(n7), .B1(
        toXor[14]), .B2(n20), .Y(\regText/n30 ) );
  OAI22xp5_ASAP7_75t_L \regText/U15  ( .A1(textToReg[13]), .A2(n9), .B1(
        toXor[13]), .B2(n20), .Y(\regText/n28 ) );
  OAI22xp5_ASAP7_75t_L \regText/U14  ( .A1(textToReg[12]), .A2(n10), .B1(
        toXor[12]), .B2(n20), .Y(\regText/n26 ) );
  OAI22xp5_ASAP7_75t_L \regText/U13  ( .A1(textToReg[11]), .A2(n9), .B1(
        toXor[11]), .B2(n20), .Y(\regText/n24 ) );
  OAI22xp5_ASAP7_75t_L \regText/U12  ( .A1(textToReg[10]), .A2(n10), .B1(
        toXor[10]), .B2(n20), .Y(\regText/n22 ) );
  OAI22xp5_ASAP7_75t_L \regText/U11  ( .A1(textToReg[9]), .A2(n9), .B1(
        toXor[9]), .B2(n20), .Y(\regText/n20 ) );
  OAI22xp5_ASAP7_75t_L \regText/U10  ( .A1(textToReg[8]), .A2(n10), .B1(
        toXor[8]), .B2(n20), .Y(\regText/n18 ) );
  OAI22xp5_ASAP7_75t_L \regText/U9  ( .A1(textToReg[7]), .A2(n9), .B1(toXor[7]), .B2(n20), .Y(\regText/n16 ) );
  OAI22xp5_ASAP7_75t_L \regText/U8  ( .A1(textToReg[6]), .A2(n10), .B1(
        toXor[6]), .B2(n20), .Y(\regText/n14 ) );
  OAI22xp5_ASAP7_75t_L \regText/U7  ( .A1(textToReg[5]), .A2(n9), .B1(toXor[5]), .B2(n20), .Y(\regText/n12 ) );
  OAI22xp5_ASAP7_75t_L \regText/U6  ( .A1(textToReg[4]), .A2(n10), .B1(
        toXor[4]), .B2(n20), .Y(\regText/n10 ) );
  OAI22xp5_ASAP7_75t_L \regText/U5  ( .A1(textToReg[3]), .A2(n9), .B1(toXor[3]), .B2(n20), .Y(\regText/n8 ) );
  OAI22xp5_ASAP7_75t_L \regText/U4  ( .A1(textToReg[2]), .A2(n9), .B1(toXor[2]), .B2(n20), .Y(\regText/n6 ) );
  OAI22xp5_ASAP7_75t_L \regText/U3  ( .A1(textToReg[1]), .A2(n9), .B1(toXor[1]), .B2(n20), .Y(\regText/n4 ) );
  OAI22xp5_ASAP7_75t_L \regText/U2  ( .A1(textToReg[0]), .A2(n9), .B1(toXor[0]), .B2(n20), .Y(\regText/n2 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U81  ( .A1(keyToReg[79]), .A2(n9), .B1(kupd[60]), .B2(n20), .Y(\regKey/n161 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U80  ( .A1(keyToReg[78]), .A2(n9), .B1(kupd[59]), .B2(n20), .Y(\regKey/n158 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U79  ( .A1(keyToReg[77]), .A2(n9), .B1(kupd[58]), .B2(n20), .Y(\regKey/n156 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U78  ( .A1(keyToReg[76]), .A2(n9), .B1(kupd[57]), .B2(n20), .Y(\regKey/n154 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U77  ( .A1(keyToReg[75]), .A2(n9), .B1(kupd[56]), .B2(n20), .Y(\regKey/n152 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U76  ( .A1(keyToReg[74]), .A2(n9), .B1(kupd[55]), .B2(n20), .Y(\regKey/n150 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U75  ( .A1(keyToReg[73]), .A2(n9), .B1(kupd[54]), .B2(n20), .Y(\regKey/n148 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U74  ( .A1(keyToReg[72]), .A2(n9), .B1(kupd[53]), .B2(n20), .Y(\regKey/n146 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U73  ( .A1(keyToReg[71]), .A2(n10), .B1(
        kupd[52]), .B2(n20), .Y(\regKey/n144 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U72  ( .A1(keyToReg[70]), .A2(n10), .B1(
        kupd[51]), .B2(n20), .Y(\regKey/n142 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U71  ( .A1(keyToReg[69]), .A2(n10), .B1(
        kupd[50]), .B2(n20), .Y(\regKey/n140 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U70  ( .A1(keyToReg[68]), .A2(n10), .B1(
        kupd[49]), .B2(n20), .Y(\regKey/n138 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U69  ( .A1(keyToReg[67]), .A2(n10), .B1(
        kupd[48]), .B2(n20), .Y(\regKey/n136 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U68  ( .A1(keyToReg[66]), .A2(n10), .B1(
        kupd[47]), .B2(n20), .Y(\regKey/n134 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U67  ( .A1(keyToReg[65]), .A2(n10), .B1(
        kupd[46]), .B2(n20), .Y(\regKey/n132 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U66  ( .A1(keyToReg[64]), .A2(n10), .B1(
        kupd[45]), .B2(n20), .Y(\regKey/n130 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U65  ( .A1(keyToReg[63]), .A2(n10), .B1(
        kupd[44]), .B2(n20), .Y(\regKey/n128 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U64  ( .A1(keyToReg[62]), .A2(n10), .B1(
        kupd[43]), .B2(n20), .Y(\regKey/n126 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U63  ( .A1(keyToReg[61]), .A2(n10), .B1(
        kupd[42]), .B2(n20), .Y(\regKey/n124 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U62  ( .A1(keyToReg[60]), .A2(n10), .B1(
        kupd[41]), .B2(n20), .Y(\regKey/n122 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U61  ( .A1(keyToReg[59]), .A2(n11), .B1(
        kupd[40]), .B2(n20), .Y(\regKey/n120 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U60  ( .A1(keyToReg[58]), .A2(n11), .B1(
        kupd[39]), .B2(n20), .Y(\regKey/n118 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U59  ( .A1(keyToReg[57]), .A2(n11), .B1(
        kupd[38]), .B2(n20), .Y(\regKey/n116 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U58  ( .A1(keyToReg[56]), .A2(n11), .B1(
        kupd[37]), .B2(n20), .Y(\regKey/n114 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U57  ( .A1(keyToReg[55]), .A2(n11), .B1(
        kupd[36]), .B2(n20), .Y(\regKey/n112 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U56  ( .A1(keyToReg[54]), .A2(n11), .B1(
        kupd[35]), .B2(n20), .Y(\regKey/n110 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U55  ( .A1(keyToReg[53]), .A2(n11), .B1(
        kupd[34]), .B2(n20), .Y(\regKey/n108 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U54  ( .A1(keyToReg[52]), .A2(n11), .B1(
        kupd[33]), .B2(n20), .Y(\regKey/n106 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U53  ( .A1(keyToReg[51]), .A2(n11), .B1(
        kupd[32]), .B2(n20), .Y(\regKey/n104 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U52  ( .A1(keyToReg[50]), .A2(n11), .B1(
        kupd[31]), .B2(n20), .Y(\regKey/n102 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U51  ( .A1(keyToReg[49]), .A2(n11), .B1(
        kupd[30]), .B2(n20), .Y(\regKey/n100 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U50  ( .A1(keyToReg[48]), .A2(n11), .B1(
        kupd[29]), .B2(n20), .Y(\regKey/n98 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U49  ( .A1(keyToReg[47]), .A2(n12), .B1(
        kupd[28]), .B2(n20), .Y(\regKey/n96 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U48  ( .A1(keyToReg[46]), .A2(n12), .B1(
        kupd[27]), .B2(n20), .Y(\regKey/n94 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U47  ( .A1(keyToReg[45]), .A2(n12), .B1(
        kupd[26]), .B2(n20), .Y(\regKey/n92 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U46  ( .A1(keyToReg[44]), .A2(n12), .B1(
        kupd[25]), .B2(n20), .Y(\regKey/n90 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U45  ( .A1(keyToReg[43]), .A2(n12), .B1(
        kupd[24]), .B2(n20), .Y(\regKey/n88 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U44  ( .A1(keyToReg[42]), .A2(n12), .B1(
        kupd[23]), .B2(n20), .Y(\regKey/n86 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U43  ( .A1(keyToReg[41]), .A2(n12), .B1(
        kupd[22]), .B2(n20), .Y(\regKey/n84 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U42  ( .A1(keyToReg[40]), .A2(n12), .B1(
        kupd[21]), .B2(n20), .Y(\regKey/n82 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U41  ( .A1(keyToReg[39]), .A2(n12), .B1(
        kupd[20]), .B2(n20), .Y(\regKey/n80 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U40  ( .A1(keyToReg[38]), .A2(n12), .B1(
        keyfout[38]), .B2(n3), .Y(\regKey/n78 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U39  ( .A1(keyToReg[37]), .A2(n12), .B1(
        keyfout[37]), .B2(n4), .Y(\regKey/n76 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U38  ( .A1(keyToReg[36]), .A2(n12), .B1(
        keyfout[36]), .B2(n18), .Y(\regKey/n74 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U37  ( .A1(keyToReg[35]), .A2(n13), .B1(
        keyfout[35]), .B2(n16), .Y(\regKey/n72 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U36  ( .A1(keyToReg[34]), .A2(n13), .B1(
        keyfout[34]), .B2(n20), .Y(\regKey/n70 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U35  ( .A1(keyToReg[33]), .A2(n13), .B1(
        kupd[14]), .B2(n17), .Y(\regKey/n68 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U34  ( .A1(keyToReg[32]), .A2(n13), .B1(
        kupd[13]), .B2(n4), .Y(\regKey/n66 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U33  ( .A1(keyToReg[31]), .A2(n13), .B1(
        kupd[12]), .B2(n4), .Y(\regKey/n64 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U32  ( .A1(keyToReg[30]), .A2(n13), .B1(
        kupd[11]), .B2(n4), .Y(\regKey/n62 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U31  ( .A1(keyToReg[29]), .A2(n13), .B1(
        kupd[10]), .B2(n4), .Y(\regKey/n60 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U30  ( .A1(keyToReg[28]), .A2(n13), .B1(kupd[9]), .B2(n4), .Y(\regKey/n58 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U29  ( .A1(keyToReg[27]), .A2(n13), .B1(kupd[8]), .B2(n4), .Y(\regKey/n56 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U28  ( .A1(keyToReg[26]), .A2(n13), .B1(kupd[7]), .B2(n4), .Y(\regKey/n54 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U27  ( .A1(keyToReg[25]), .A2(n13), .B1(kupd[6]), .B2(n4), .Y(\regKey/n52 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U26  ( .A1(keyToReg[24]), .A2(n13), .B1(kupd[5]), .B2(n4), .Y(\regKey/n50 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U25  ( .A1(keyToReg[23]), .A2(n14), .B1(kupd[4]), .B2(n4), .Y(\regKey/n48 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U24  ( .A1(keyToReg[22]), .A2(n14), .B1(kupd[3]), .B2(n4), .Y(\regKey/n46 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U23  ( .A1(keyToReg[21]), .A2(n14), .B1(kupd[2]), .B2(n4), .Y(\regKey/n44 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U22  ( .A1(keyToReg[20]), .A2(n14), .B1(kupd[1]), .B2(n4), .Y(\regKey/n42 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U21  ( .A1(keyToReg[19]), .A2(n14), .B1(kupd[0]), .B2(n3), .Y(\regKey/n40 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U20  ( .A1(keyToReg[18]), .A2(n14), .B1(
        keyfout[18]), .B2(n3), .Y(\regKey/n38 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U19  ( .A1(keyToReg[17]), .A2(n14), .B1(
        keyfout[17]), .B2(n3), .Y(\regKey/n36 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U18  ( .A1(keyToReg[16]), .A2(n14), .B1(
        keyfout[16]), .B2(n3), .Y(\regKey/n34 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U17  ( .A1(keyToReg[15]), .A2(n14), .B1(
        keyfout[15]), .B2(n3), .Y(\regKey/n32 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U16  ( .A1(keyToReg[14]), .A2(n14), .B1(
        kupd[75]), .B2(n3), .Y(\regKey/n30 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U15  ( .A1(keyToReg[13]), .A2(n14), .B1(
        kupd[74]), .B2(n3), .Y(\regKey/n28 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U14  ( .A1(keyToReg[12]), .A2(n14), .B1(
        kupd[73]), .B2(n3), .Y(\regKey/n26 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U13  ( .A1(keyToReg[11]), .A2(n13), .B1(
        kupd[72]), .B2(n3), .Y(\regKey/n24 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U12  ( .A1(keyToReg[10]), .A2(n12), .B1(
        kupd[71]), .B2(n3), .Y(\regKey/n22 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U11  ( .A1(keyToReg[9]), .A2(n11), .B1(kupd[70]), .B2(n3), .Y(\regKey/n20 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U10  ( .A1(keyToReg[8]), .A2(n13), .B1(kupd[69]), .B2(n3), .Y(\regKey/n18 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U9  ( .A1(keyToReg[7]), .A2(n14), .B1(kupd[68]), 
        .B2(n3), .Y(\regKey/n16 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U8  ( .A1(keyToReg[6]), .A2(n8), .B1(kupd[67]), 
        .B2(n2), .Y(\regKey/n14 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U7  ( .A1(keyToReg[5]), .A2(n7), .B1(kupd[66]), 
        .B2(n2), .Y(\regKey/n12 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U6  ( .A1(keyToReg[4]), .A2(n5), .B1(kupd[65]), 
        .B2(n2), .Y(\regKey/n10 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U5  ( .A1(keyToReg[3]), .A2(n14), .B1(kupd[64]), 
        .B2(n2), .Y(\regKey/n8 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U4  ( .A1(keyToReg[2]), .A2(n14), .B1(kupd[63]), 
        .B2(n2), .Y(\regKey/n6 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U3  ( .A1(keyToReg[1]), .A2(n14), .B1(kupd[62]), 
        .B2(n2), .Y(\regKey/n4 ) );
  OAI22xp5_ASAP7_75t_L \regKey/U2  ( .A1(keyToReg[0]), .A2(n14), .B1(kupd[61]), 
        .B2(n2), .Y(\regKey/n2 ) );
  OAI22xp5_ASAP7_75t_L \count/U7  ( .A1(keynum[0]), .A2(n2), .B1(\count/N2 ), 
        .B2(n14), .Y(\count/n11 ) );
  OAI22xp5_ASAP7_75t_L \count/U6  ( .A1(keynum[1]), .A2(n2), .B1(\count/N3 ), 
        .B2(n14), .Y(\count/n8 ) );
  OAI22xp5_ASAP7_75t_L \count/U5  ( .A1(keynum[2]), .A2(n2), .B1(\count/N4 ), 
        .B2(n14), .Y(\count/n6 ) );
  OAI22xp5_ASAP7_75t_L \count/U4  ( .A1(keynum[3]), .A2(n2), .B1(\count/N5 ), 
        .B2(n14), .Y(\count/n4 ) );
  OAI22xp5_ASAP7_75t_L \count/U3  ( .A1(keynum[4]), .A2(n2), .B1(\count/N6 ), 
        .B2(n14), .Y(\count/n2 ) );
  HAxp5_ASAP7_75t_L \count/add_67/U1_1_1  ( .A(keynum[1]), .B(keynum[0]), 
        .CON(n38), .SN(n37) );
  HAxp5_ASAP7_75t_L \count/add_67/U1_1_2  ( .A(keynum[2]), .B(n43), .CON(n40), 
        .SN(n39) );
  HAxp5_ASAP7_75t_L \count/add_67/U1_1_3  ( .A(keynum[3]), .B(n44), .CON(n42), 
        .SN(n41) );
  DFFASRHQNx1_ASAP7_75t_L \count/cnt_reg[4]  ( .D(\count/n2 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(keynum[4]) );
  DFFASRHQNx1_ASAP7_75t_L \count/cnt_reg[3]  ( .D(\count/n4 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(keynum[3]) );
  DFFASRHQNx1_ASAP7_75t_L \count/cnt_reg[2]  ( .D(\count/n6 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(keynum[2]) );
  DFFASRHQNx1_ASAP7_75t_L \count/cnt_reg[1]  ( .D(\count/n8 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(keynum[1]) );
  DFFASRHQNx1_ASAP7_75t_L \count/cnt_reg[0]  ( .D(\count/n11 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(keynum[0]) );
  DFFASRHQNx1_ASAP7_75t_L \SM/state_reg[1]  ( .D(n46), .CLK(clk), .SETN(n48), 
        .RESETN(n1), .QN(\SM/state [1]) );
  DFFASRHQNx1_ASAP7_75t_L \SM/state_reg[0]  ( .D(n45), .CLK(clk), .SETN(n48), 
        .RESETN(n1), .QN(\SM/state [0]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[63]  ( .D(\regText/n129 ), .CLK(clk), .SETN(n48), .RESETN(n1), .QN(toXor[63]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[24]  ( .D(\regText/n50 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[24]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[22]  ( .D(\regText/n46 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[22]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[21]  ( .D(\regText/n44 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[21]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[20]  ( .D(\regText/n42 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[20]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[19]  ( .D(\regText/n40 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[19]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[18]  ( .D(\regText/n38 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[18]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[17]  ( .D(\regText/n36 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[17]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[2]  ( .D(\regText/n6 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[2]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[1]  ( .D(\regText/n4 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[1]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[9]  ( .D(\regText/n20 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[9]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[8]  ( .D(\regText/n18 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[8]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[7]  ( .D(\regText/n16 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[7]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[6]  ( .D(\regText/n14 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[6]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[5]  ( .D(\regText/n12 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[5]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[4]  ( .D(\regText/n10 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[4]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[3]  ( .D(\regText/n8 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[3]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[62]  ( .D(\regText/n126 ), .CLK(clk), .SETN(n48), .RESETN(n1), .QN(toXor[62]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[61]  ( .D(\regText/n124 ), .CLK(clk), .SETN(n48), .RESETN(n1), .QN(toXor[61]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[60]  ( .D(\regText/n122 ), .CLK(clk), .SETN(n48), .RESETN(n1), .QN(toXor[60]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[59]  ( .D(\regText/n120 ), .CLK(clk), .SETN(n48), .RESETN(n1), .QN(toXor[59]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[58]  ( .D(\regText/n118 ), .CLK(clk), .SETN(n48), .RESETN(n1), .QN(toXor[58]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[57]  ( .D(\regText/n116 ), .CLK(clk), .SETN(n48), .RESETN(n1), .QN(toXor[57]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[56]  ( .D(\regText/n114 ), .CLK(clk), .SETN(n48), .RESETN(n1), .QN(toXor[56]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[55]  ( .D(\regText/n112 ), .CLK(clk), .SETN(n48), .RESETN(n1), .QN(toXor[55]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[54]  ( .D(\regText/n110 ), .CLK(clk), .SETN(n48), .RESETN(n1), .QN(toXor[54]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[53]  ( .D(\regText/n108 ), .CLK(clk), .SETN(n48), .RESETN(n1), .QN(toXor[53]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[52]  ( .D(\regText/n106 ), .CLK(clk), .SETN(n48), .RESETN(n1), .QN(toXor[52]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[51]  ( .D(\regText/n104 ), .CLK(clk), .SETN(n48), .RESETN(n1), .QN(toXor[51]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[50]  ( .D(\regText/n102 ), .CLK(clk), .SETN(n48), .RESETN(n1), .QN(toXor[50]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[49]  ( .D(\regText/n100 ), .CLK(clk), .SETN(n48), .RESETN(n1), .QN(toXor[49]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[48]  ( .D(\regText/n98 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[48]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[47]  ( .D(\regText/n96 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[47]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[46]  ( .D(\regText/n94 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[46]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[45]  ( .D(\regText/n92 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[45]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[44]  ( .D(\regText/n90 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[44]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[43]  ( .D(\regText/n88 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[43]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[42]  ( .D(\regText/n86 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[42]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[41]  ( .D(\regText/n84 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[41]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[40]  ( .D(\regText/n82 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[40]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[39]  ( .D(\regText/n80 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[39]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[38]  ( .D(\regText/n78 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[38]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[37]  ( .D(\regText/n76 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[37]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[36]  ( .D(\regText/n74 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[36]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[35]  ( .D(\regText/n72 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[35]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[34]  ( .D(\regText/n70 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[34]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[33]  ( .D(\regText/n68 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[33]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[32]  ( .D(\regText/n66 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[32]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[31]  ( .D(\regText/n64 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[31]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[30]  ( .D(\regText/n62 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[30]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[29]  ( .D(\regText/n60 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[29]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[28]  ( .D(\regText/n58 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[28]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[27]  ( .D(\regText/n56 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[27]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[26]  ( .D(\regText/n54 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[26]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[25]  ( .D(\regText/n52 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[25]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[23]  ( .D(\regText/n48 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[23]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[38]  ( .D(\regKey/n78 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(keyfout[38]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[37]  ( .D(\regKey/n76 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(keyfout[37]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[36]  ( .D(\regKey/n74 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(keyfout[36]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[35]  ( .D(\regKey/n72 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(keyfout[35]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[33]  ( .D(\regKey/n68 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[14]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[32]  ( .D(\regKey/n66 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[13]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[31]  ( .D(\regKey/n64 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[12]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[30]  ( .D(\regKey/n62 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[11]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[29]  ( .D(\regKey/n60 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[10]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[28]  ( .D(\regKey/n58 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[9]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[27]  ( .D(\regKey/n56 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[8]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[26]  ( .D(\regKey/n54 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[7]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[25]  ( .D(\regKey/n52 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[6]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[24]  ( .D(\regKey/n50 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[5]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[23]  ( .D(\regKey/n48 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[4]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[22]  ( .D(\regKey/n46 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[3]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[21]  ( .D(\regKey/n44 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[2]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[20]  ( .D(\regKey/n42 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[1]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[19]  ( .D(\regKey/n40 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[0]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[18]  ( .D(\regKey/n38 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(keyfout[18]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[17]  ( .D(\regKey/n36 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(keyfout[17]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[16]  ( .D(\regKey/n34 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(keyfout[16]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[15]  ( .D(\regKey/n32 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(keyfout[15]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[14]  ( .D(\regKey/n30 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[75]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[13]  ( .D(\regKey/n28 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[74]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[12]  ( .D(\regKey/n26 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[73]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[11]  ( .D(\regKey/n24 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[72]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[10]  ( .D(\regKey/n22 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[71]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[9]  ( .D(\regKey/n20 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[70]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[8]  ( .D(\regKey/n18 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[69]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[7]  ( .D(\regKey/n16 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[68]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[6]  ( .D(\regKey/n14 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[67]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[5]  ( .D(\regKey/n12 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[66]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[4]  ( .D(\regKey/n10 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[65]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[3]  ( .D(\regKey/n8 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[64]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[2]  ( .D(\regKey/n6 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[63]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[1]  ( .D(\regKey/n4 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[62]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[0]  ( .D(\regKey/n2 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[61]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[16]  ( .D(\regText/n34 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[16]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[15]  ( .D(\regText/n32 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[15]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[14]  ( .D(\regText/n30 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[14]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[13]  ( .D(\regText/n28 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[13]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[12]  ( .D(\regText/n26 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[12]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[11]  ( .D(\regText/n24 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[11]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[10]  ( .D(\regText/n22 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[10]) );
  DFFASRHQNx1_ASAP7_75t_L \regText/reg_reg[0]  ( .D(\regText/n2 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(toXor[0]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[79]  ( .D(\regKey/n161 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[60]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[78]  ( .D(\regKey/n158 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[59]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[77]  ( .D(\regKey/n156 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[58]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[76]  ( .D(\regKey/n154 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[57]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[75]  ( .D(\regKey/n152 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[56]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[74]  ( .D(\regKey/n150 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[55]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[73]  ( .D(\regKey/n148 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[54]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[72]  ( .D(\regKey/n146 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[53]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[71]  ( .D(\regKey/n144 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[52]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[70]  ( .D(\regKey/n142 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[51]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[69]  ( .D(\regKey/n140 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[50]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[68]  ( .D(\regKey/n138 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[49]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[67]  ( .D(\regKey/n136 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[48]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[66]  ( .D(\regKey/n134 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[47]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[65]  ( .D(\regKey/n132 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[46]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[64]  ( .D(\regKey/n130 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[45]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[63]  ( .D(\regKey/n128 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[44]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[62]  ( .D(\regKey/n126 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[43]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[61]  ( .D(\regKey/n124 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[42]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[60]  ( .D(\regKey/n122 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[41]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[59]  ( .D(\regKey/n120 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[40]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[58]  ( .D(\regKey/n118 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[39]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[57]  ( .D(\regKey/n116 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[38]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[56]  ( .D(\regKey/n114 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[37]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[55]  ( .D(\regKey/n112 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[36]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[54]  ( .D(\regKey/n110 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[35]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[53]  ( .D(\regKey/n108 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[34]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[52]  ( .D(\regKey/n106 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[33]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[51]  ( .D(\regKey/n104 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[32]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[50]  ( .D(\regKey/n102 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[31]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[49]  ( .D(\regKey/n100 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[30]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[48]  ( .D(\regKey/n98 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[29]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[47]  ( .D(\regKey/n96 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[28]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[46]  ( .D(\regKey/n94 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[27]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[45]  ( .D(\regKey/n92 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[26]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[44]  ( .D(\regKey/n90 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[25]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[43]  ( .D(\regKey/n88 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[24]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[42]  ( .D(\regKey/n86 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[23]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[41]  ( .D(\regKey/n84 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[22]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[40]  ( .D(\regKey/n82 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[21]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[39]  ( .D(\regKey/n80 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(kupd[20]) );
  DFFASRHQNx1_ASAP7_75t_L \regKey/reg_reg[34]  ( .D(\regKey/n70 ), .CLK(clk), 
        .SETN(n48), .RESETN(n1), .QN(keyfout[34]) );
  TIEHIx1_ASAP7_75t_L U65 ( .H(n1) );
  INVx5_ASAP7_75t_L U66 ( .A(reset), .Y(n48) );
  HB1xp67_ASAP7_75t_L U67 ( .A(n22), .Y(n32) );
  HB1xp67_ASAP7_75t_L U68 ( .A(n22), .Y(n33) );
  HB1xp67_ASAP7_75t_L U69 ( .A(n23), .Y(n34) );
  HB1xp67_ASAP7_75t_L U70 ( .A(n22), .Y(n31) );
  HB1xp67_ASAP7_75t_L U71 ( .A(cnt_res), .Y(n19) );
  HB1xp67_ASAP7_75t_L U72 ( .A(cnt_res), .Y(n16) );
  HB1xp67_ASAP7_75t_L U73 ( .A(cnt_res), .Y(n18) );
  HB1xp67_ASAP7_75t_L U74 ( .A(cnt_res), .Y(n17) );
  HB1xp67_ASAP7_75t_L U75 ( .A(cnt_res), .Y(n15) );
  INVx1_ASAP7_75t_L U76 ( .A(n31), .Y(n30) );
  INVx1_ASAP7_75t_L U77 ( .A(n33), .Y(n27) );
  INVx1_ASAP7_75t_L U78 ( .A(n32), .Y(n28) );
  INVx1_ASAP7_75t_L U79 ( .A(n32), .Y(n29) );
  INVx1_ASAP7_75t_L U80 ( .A(n34), .Y(n24) );
  INVx1_ASAP7_75t_L U81 ( .A(n34), .Y(n25) );
  INVx1_ASAP7_75t_L U82 ( .A(n33), .Y(n26) );
  INVx1_ASAP7_75t_L U83 ( .A(n5), .Y(n3) );
  INVx1_ASAP7_75t_L U84 ( .A(n5), .Y(n4) );
  INVx1_ASAP7_75t_L U85 ( .A(n6), .Y(n2) );
  BUFx2_ASAP7_75t_L U86 ( .A(n23), .Y(n35) );
  BUFx2_ASAP7_75t_L U87 ( .A(n23), .Y(n36) );
  NOR2xp33_ASAP7_75t_L U88 ( .A(n51), .B(n49), .Y(n337) );
  NOR2xp33_ASAP7_75t_L U89 ( .A(n76), .B(n74), .Y(n267) );
  NOR2xp33_ASAP7_75t_L U90 ( .A(n126), .B(n124), .Y(\s_x_15/n10 ) );
  NOR2xp33_ASAP7_75t_L U91 ( .A(n121), .B(n119), .Y(n141) );
  NOR2xp33_ASAP7_75t_L U92 ( .A(n116), .B(n114), .Y(n155) );
  NOR2xp33_ASAP7_75t_L U93 ( .A(n111), .B(n109), .Y(n169) );
  NOR2xp33_ASAP7_75t_L U94 ( .A(n106), .B(n104), .Y(n183) );
  NOR2xp33_ASAP7_75t_L U95 ( .A(n101), .B(n99), .Y(n197) );
  NOR2xp33_ASAP7_75t_L U96 ( .A(n96), .B(n94), .Y(n211) );
  NOR2xp33_ASAP7_75t_L U97 ( .A(n91), .B(n89), .Y(n225) );
  NOR2xp33_ASAP7_75t_L U98 ( .A(n86), .B(n84), .Y(n239) );
  NOR2xp33_ASAP7_75t_L U99 ( .A(n81), .B(n79), .Y(n253) );
  NOR2xp33_ASAP7_75t_L U100 ( .A(n71), .B(n69), .Y(n281) );
  NOR2xp33_ASAP7_75t_L U101 ( .A(n66), .B(n64), .Y(n295) );
  NOR2xp33_ASAP7_75t_L U102 ( .A(n61), .B(n59), .Y(n309) );
  NOR2xp33_ASAP7_75t_L U103 ( .A(n56), .B(n54), .Y(n323) );
  INVx1_ASAP7_75t_L U104 ( .A(n19), .Y(n5) );
  INVx1_ASAP7_75t_L U105 ( .A(n19), .Y(n6) );
  INVx1_ASAP7_75t_L U106 ( .A(n15), .Y(n14) );
  INVx1_ASAP7_75t_L U107 ( .A(n17), .Y(n10) );
  INVx1_ASAP7_75t_L U108 ( .A(n16), .Y(n11) );
  INVx1_ASAP7_75t_L U109 ( .A(n16), .Y(n12) );
  INVx1_ASAP7_75t_L U110 ( .A(n16), .Y(n13) );
  INVx1_ASAP7_75t_L U111 ( .A(n17), .Y(n9) );
  INVx1_ASAP7_75t_L U112 ( .A(n18), .Y(n7) );
  INVx1_ASAP7_75t_L U113 ( .A(n18), .Y(n8) );
  HB1xp67_ASAP7_75t_L U114 ( .A(cnt_res), .Y(n21) );
  HB1xp67_ASAP7_75t_L U115 ( .A(mux_ctrl), .Y(n22) );
  HB1xp67_ASAP7_75t_L U116 ( .A(mux_ctrl), .Y(n23) );
  NOR2xp33_ASAP7_75t_L U117 ( .A(n51), .B(ciphertext[0]), .Y(n341) );
  O2A1O1Ixp33_ASAP7_75t_L U118 ( .A1(n341), .A2(n343), .B(n344), .C(n345), .Y(
        n333) );
  NOR2xp33_ASAP7_75t_L U119 ( .A(n49), .B(ciphertext[1]), .Y(n343) );
  NOR2xp33_ASAP7_75t_L U120 ( .A(n73), .B(ciphertext[18]), .Y(n288) );
  NOR2xp33_ASAP7_75t_L U121 ( .A(ciphertext[3]), .B(ciphertext[2]), .Y(n336)
         );
  NOR2xp33_ASAP7_75t_L U122 ( .A(n53), .B(ciphertext[2]), .Y(n344) );
  NOR2xp33_ASAP7_75t_L U123 ( .A(n78), .B(ciphertext[22]), .Y(n274) );
  NOR2xp33_ASAP7_75t_L U124 ( .A(n128), .B(ciphertext[62]), .Y(\s_x_15/n17 )
         );
  NOR2xp33_ASAP7_75t_L U125 ( .A(n123), .B(ciphertext[58]), .Y(n148) );
  NOR2xp33_ASAP7_75t_L U126 ( .A(n118), .B(ciphertext[54]), .Y(n162) );
  NOR2xp33_ASAP7_75t_L U127 ( .A(n113), .B(ciphertext[50]), .Y(n176) );
  NOR2xp33_ASAP7_75t_L U128 ( .A(n108), .B(ciphertext[46]), .Y(n190) );
  NOR2xp33_ASAP7_75t_L U129 ( .A(n103), .B(ciphertext[42]), .Y(n204) );
  NOR2xp33_ASAP7_75t_L U130 ( .A(n98), .B(ciphertext[38]), .Y(n218) );
  NOR2xp33_ASAP7_75t_L U131 ( .A(n93), .B(ciphertext[34]), .Y(n232) );
  NOR2xp33_ASAP7_75t_L U132 ( .A(n88), .B(ciphertext[30]), .Y(n246) );
  NOR2xp33_ASAP7_75t_L U133 ( .A(n83), .B(ciphertext[26]), .Y(n260) );
  NOR2xp33_ASAP7_75t_L U134 ( .A(n68), .B(ciphertext[14]), .Y(n302) );
  NOR2xp33_ASAP7_75t_L U135 ( .A(n63), .B(ciphertext[10]), .Y(n316) );
  NOR2xp33_ASAP7_75t_L U136 ( .A(n58), .B(ciphertext[6]), .Y(n330) );
  O2A1O1Ixp33_ASAP7_75t_L U137 ( .A1(n271), .A2(n273), .B(n274), .C(n275), .Y(
        n263) );
  NOR2xp33_ASAP7_75t_L U138 ( .A(n74), .B(ciphertext[21]), .Y(n273) );
  O2A1O1Ixp33_ASAP7_75t_L U139 ( .A1(n285), .A2(n287), .B(n288), .C(n289), .Y(
        n277) );
  NOR2xp33_ASAP7_75t_L U140 ( .A(n69), .B(ciphertext[17]), .Y(n287) );
  O2A1O1Ixp33_ASAP7_75t_L U141 ( .A1(\s_x_15/n14 ), .A2(\s_x_15/n16 ), .B(
        \s_x_15/n17 ), .C(\s_x_15/n18 ), .Y(\s_x_15/n6 ) );
  NOR2xp33_ASAP7_75t_L U142 ( .A(n124), .B(ciphertext[61]), .Y(\s_x_15/n16 )
         );
  O2A1O1Ixp33_ASAP7_75t_L U143 ( .A1(n145), .A2(n147), .B(n148), .C(n149), .Y(
        n137) );
  NOR2xp33_ASAP7_75t_L U144 ( .A(n119), .B(ciphertext[57]), .Y(n147) );
  O2A1O1Ixp33_ASAP7_75t_L U145 ( .A1(n159), .A2(n161), .B(n162), .C(n163), .Y(
        n151) );
  NOR2xp33_ASAP7_75t_L U146 ( .A(n114), .B(ciphertext[53]), .Y(n161) );
  O2A1O1Ixp33_ASAP7_75t_L U147 ( .A1(n173), .A2(n175), .B(n176), .C(n177), .Y(
        n165) );
  NOR2xp33_ASAP7_75t_L U148 ( .A(n109), .B(ciphertext[49]), .Y(n175) );
  O2A1O1Ixp33_ASAP7_75t_L U149 ( .A1(n187), .A2(n189), .B(n190), .C(n191), .Y(
        n179) );
  NOR2xp33_ASAP7_75t_L U150 ( .A(n104), .B(ciphertext[45]), .Y(n189) );
  O2A1O1Ixp33_ASAP7_75t_L U151 ( .A1(n201), .A2(n203), .B(n204), .C(n205), .Y(
        n193) );
  NOR2xp33_ASAP7_75t_L U152 ( .A(n99), .B(ciphertext[41]), .Y(n203) );
  O2A1O1Ixp33_ASAP7_75t_L U153 ( .A1(n215), .A2(n217), .B(n218), .C(n219), .Y(
        n207) );
  NOR2xp33_ASAP7_75t_L U154 ( .A(n94), .B(ciphertext[37]), .Y(n217) );
  O2A1O1Ixp33_ASAP7_75t_L U155 ( .A1(n229), .A2(n231), .B(n232), .C(n233), .Y(
        n221) );
  NOR2xp33_ASAP7_75t_L U156 ( .A(n89), .B(ciphertext[33]), .Y(n231) );
  O2A1O1Ixp33_ASAP7_75t_L U157 ( .A1(n243), .A2(n245), .B(n246), .C(n247), .Y(
        n235) );
  NOR2xp33_ASAP7_75t_L U158 ( .A(n84), .B(ciphertext[29]), .Y(n245) );
  O2A1O1Ixp33_ASAP7_75t_L U159 ( .A1(n257), .A2(n259), .B(n260), .C(n261), .Y(
        n249) );
  NOR2xp33_ASAP7_75t_L U160 ( .A(n79), .B(ciphertext[25]), .Y(n259) );
  O2A1O1Ixp33_ASAP7_75t_L U161 ( .A1(n299), .A2(n301), .B(n302), .C(n303), .Y(
        n291) );
  NOR2xp33_ASAP7_75t_L U162 ( .A(n64), .B(ciphertext[13]), .Y(n301) );
  O2A1O1Ixp33_ASAP7_75t_L U163 ( .A1(n313), .A2(n315), .B(n316), .C(n317), .Y(
        n305) );
  NOR2xp33_ASAP7_75t_L U164 ( .A(n59), .B(ciphertext[9]), .Y(n315) );
  O2A1O1Ixp33_ASAP7_75t_L U165 ( .A1(n327), .A2(n329), .B(n330), .C(n331), .Y(
        n319) );
  NOR2xp33_ASAP7_75t_L U166 ( .A(n54), .B(ciphertext[5]), .Y(n329) );
  NOR2xp33_ASAP7_75t_L U167 ( .A(n76), .B(ciphertext[20]), .Y(n271) );
  NOR2xp33_ASAP7_75t_L U168 ( .A(ciphertext[23]), .B(ciphertext[22]), .Y(n266)
         );
  NOR2xp33_ASAP7_75t_L U169 ( .A(ciphertext[19]), .B(ciphertext[18]), .Y(n280)
         );
  NOR2xp33_ASAP7_75t_L U170 ( .A(n91), .B(ciphertext[32]), .Y(n229) );
  NOR2xp33_ASAP7_75t_L U171 ( .A(n81), .B(ciphertext[24]), .Y(n257) );
  NOR2xp33_ASAP7_75t_L U172 ( .A(n71), .B(ciphertext[16]), .Y(n285) );
  NOR2xp33_ASAP7_75t_L U173 ( .A(n66), .B(ciphertext[12]), .Y(n299) );
  NOR2xp33_ASAP7_75t_L U174 ( .A(n61), .B(ciphertext[8]), .Y(n313) );
  NOR2xp33_ASAP7_75t_L U175 ( .A(n56), .B(ciphertext[4]), .Y(n327) );
  NOR2xp33_ASAP7_75t_L U176 ( .A(n126), .B(ciphertext[60]), .Y(\s_x_15/n14 )
         );
  NOR2xp33_ASAP7_75t_L U177 ( .A(n121), .B(ciphertext[56]), .Y(n145) );
  NOR2xp33_ASAP7_75t_L U178 ( .A(n116), .B(ciphertext[52]), .Y(n159) );
  NOR2xp33_ASAP7_75t_L U179 ( .A(n111), .B(ciphertext[48]), .Y(n173) );
  NOR2xp33_ASAP7_75t_L U180 ( .A(n106), .B(ciphertext[44]), .Y(n187) );
  NOR2xp33_ASAP7_75t_L U181 ( .A(n101), .B(ciphertext[40]), .Y(n201) );
  NOR2xp33_ASAP7_75t_L U182 ( .A(n96), .B(ciphertext[36]), .Y(n215) );
  NOR2xp33_ASAP7_75t_L U183 ( .A(n86), .B(ciphertext[28]), .Y(n243) );
  NOR2xp33_ASAP7_75t_L U184 ( .A(ciphertext[63]), .B(ciphertext[62]), .Y(
        \s_x_15/n9 ) );
  NOR2xp33_ASAP7_75t_L U185 ( .A(ciphertext[59]), .B(ciphertext[58]), .Y(n140)
         );
  NOR2xp33_ASAP7_75t_L U186 ( .A(ciphertext[55]), .B(ciphertext[54]), .Y(n154)
         );
  NOR2xp33_ASAP7_75t_L U187 ( .A(ciphertext[51]), .B(ciphertext[50]), .Y(n168)
         );
  NOR2xp33_ASAP7_75t_L U188 ( .A(ciphertext[47]), .B(ciphertext[46]), .Y(n182)
         );
  NOR2xp33_ASAP7_75t_L U189 ( .A(ciphertext[43]), .B(ciphertext[42]), .Y(n196)
         );
  NOR2xp33_ASAP7_75t_L U190 ( .A(ciphertext[39]), .B(ciphertext[38]), .Y(n210)
         );
  NOR2xp33_ASAP7_75t_L U191 ( .A(ciphertext[35]), .B(ciphertext[34]), .Y(n224)
         );
  NOR2xp33_ASAP7_75t_L U192 ( .A(ciphertext[31]), .B(ciphertext[30]), .Y(n238)
         );
  NOR2xp33_ASAP7_75t_L U193 ( .A(ciphertext[27]), .B(ciphertext[26]), .Y(n252)
         );
  NOR2xp33_ASAP7_75t_L U194 ( .A(ciphertext[15]), .B(ciphertext[14]), .Y(n294)
         );
  NOR2xp33_ASAP7_75t_L U195 ( .A(ciphertext[11]), .B(ciphertext[10]), .Y(n308)
         );
  NOR2xp33_ASAP7_75t_L U196 ( .A(ciphertext[7]), .B(ciphertext[6]), .Y(n322)
         );
  NOR2xp33_ASAP7_75t_L U197 ( .A(n131), .B(n129), .Y(n351) );
  BUFx2_ASAP7_75t_L U198 ( .A(cnt_res), .Y(n20) );
  NOR2xp33_ASAP7_75t_L U199 ( .A(n135), .B(\SM/state [0]), .Y(ready) );
  AOI21xp5_ASAP7_75t_L U200 ( .A1(n355), .A2(n350), .B(n356), .Y(n354) );
  NOR4xp25_ASAP7_75t_L U201 ( .A(n360), .B(n352), .C(n356), .D(n359), .Y(
        kupd[77]) );
  NOR4xp25_ASAP7_75t_L U202 ( .A(n234), .B(n226), .C(n230), .D(n233), .Y(
        Pout[24]) );
  NOR4xp25_ASAP7_75t_L U203 ( .A(n262), .B(n254), .C(n258), .D(n261), .Y(
        Pout[22]) );
  NOR4xp25_ASAP7_75t_L U204 ( .A(n276), .B(n268), .C(n272), .D(n275), .Y(
        Pout[21]) );
  NOR4xp25_ASAP7_75t_L U205 ( .A(n290), .B(n282), .C(n286), .D(n289), .Y(
        Pout[20]) );
  NOR4xp25_ASAP7_75t_L U206 ( .A(n304), .B(n296), .C(n300), .D(n303), .Y(
        Pout[19]) );
  NOR4xp25_ASAP7_75t_L U207 ( .A(n318), .B(n310), .C(n314), .D(n317), .Y(
        Pout[18]) );
  NOR4xp25_ASAP7_75t_L U208 ( .A(n332), .B(n324), .C(n328), .D(n331), .Y(
        Pout[17]) );
  NOR4xp25_ASAP7_75t_L U209 ( .A(n346), .B(n338), .C(n342), .D(n345), .Y(
        Pout[16]) );
  AOI21xp5_ASAP7_75t_L U210 ( .A1(\s_x_15/n14 ), .A2(\s_x_15/n9 ), .B(
        \s_x_15/n15 ), .Y(\s_x_15/n13 ) );
  AOI21xp5_ASAP7_75t_L U211 ( .A1(n145), .A2(n140), .B(n146), .Y(n144) );
  AOI21xp5_ASAP7_75t_L U212 ( .A1(n159), .A2(n154), .B(n160), .Y(n158) );
  AOI21xp5_ASAP7_75t_L U213 ( .A1(n173), .A2(n168), .B(n174), .Y(n172) );
  AOI21xp5_ASAP7_75t_L U214 ( .A1(n187), .A2(n182), .B(n188), .Y(n186) );
  AOI21xp5_ASAP7_75t_L U215 ( .A1(n201), .A2(n196), .B(n202), .Y(n200) );
  AOI21xp5_ASAP7_75t_L U216 ( .A1(n215), .A2(n210), .B(n216), .Y(n214) );
  AOI21xp5_ASAP7_75t_L U217 ( .A1(n229), .A2(n224), .B(n230), .Y(n228) );
  AOI21xp5_ASAP7_75t_L U218 ( .A1(n243), .A2(n238), .B(n244), .Y(n242) );
  AOI21xp5_ASAP7_75t_L U219 ( .A1(n257), .A2(n252), .B(n258), .Y(n256) );
  AOI21xp5_ASAP7_75t_L U220 ( .A1(n271), .A2(n266), .B(n272), .Y(n270) );
  AOI21xp5_ASAP7_75t_L U221 ( .A1(n285), .A2(n280), .B(n286), .Y(n284) );
  AOI21xp5_ASAP7_75t_L U222 ( .A1(n299), .A2(n294), .B(n300), .Y(n298) );
  AOI21xp5_ASAP7_75t_L U223 ( .A1(n313), .A2(n308), .B(n314), .Y(n312) );
  AOI21xp5_ASAP7_75t_L U224 ( .A1(n327), .A2(n322), .B(n328), .Y(n326) );
  AOI21xp5_ASAP7_75t_L U225 ( .A1(n341), .A2(n336), .B(n342), .Y(n340) );
  NOR4xp25_ASAP7_75t_L U226 ( .A(\s_x_15/n19 ), .B(\s_x_15/n11 ), .C(
        \s_x_15/n15 ), .D(\s_x_15/n18 ), .Y(Pout[31]) );
  NOR4xp25_ASAP7_75t_L U227 ( .A(n150), .B(n142), .C(n146), .D(n149), .Y(
        Pout[30]) );
  NOR4xp25_ASAP7_75t_L U228 ( .A(n164), .B(n156), .C(n160), .D(n163), .Y(
        Pout[29]) );
  NOR4xp25_ASAP7_75t_L U229 ( .A(n178), .B(n170), .C(n174), .D(n177), .Y(
        Pout[28]) );
  NOR4xp25_ASAP7_75t_L U230 ( .A(n192), .B(n184), .C(n188), .D(n191), .Y(
        Pout[27]) );
  NOR4xp25_ASAP7_75t_L U231 ( .A(n206), .B(n198), .C(n202), .D(n205), .Y(
        Pout[26]) );
  NOR4xp25_ASAP7_75t_L U232 ( .A(n220), .B(n212), .C(n216), .D(n219), .Y(
        Pout[25]) );
  NOR4xp25_ASAP7_75t_L U233 ( .A(n248), .B(n240), .C(n244), .D(n247), .Y(
        Pout[23]) );
  NOR2xp33_ASAP7_75t_L U234 ( .A(n133), .B(keyfout[17]), .Y(n358) );
  O2A1O1Ixp33_ASAP7_75t_L U235 ( .A1(n355), .A2(n357), .B(n358), .C(n359), .Y(
        n347) );
  NOR2xp33_ASAP7_75t_L U236 ( .A(n129), .B(keyfout[16]), .Y(n357) );
  NOR2xp33_ASAP7_75t_L U237 ( .A(n131), .B(keyfout[15]), .Y(n355) );
  NOR2xp33_ASAP7_75t_L U238 ( .A(keyfout[18]), .B(keyfout[17]), .Y(n350) );
  XNOR2xp5_ASAP7_75t_L U239 ( .A(n42), .B(keynum[4]), .Y(\count/N6 ) );
  INVx1_ASAP7_75t_L U240 ( .A(keynum[0]), .Y(\count/N2 ) );
  INVx1_ASAP7_75t_L U241 ( .A(n37), .Y(\count/N3 ) );
  INVx1_ASAP7_75t_L U242 ( .A(n38), .Y(n43) );
  INVx1_ASAP7_75t_L U243 ( .A(n39), .Y(\count/N4 ) );
  INVx1_ASAP7_75t_L U244 ( .A(n40), .Y(n44) );
  INVx1_ASAP7_75t_L U245 ( .A(n41), .Y(\count/N5 ) );
  INVx1_ASAP7_75t_L U246 ( .A(\SM/next_state [0]), .Y(n45) );
  INVx1_ASAP7_75t_L U247 ( .A(\SM/next_state [1]), .Y(n46) );
  INVx1_ASAP7_75t_L U248 ( .A(start), .Y(n47) );
  INVx1_ASAP7_75t_L U249 ( .A(ciphertext[0]), .Y(n49) );
  INVx1_ASAP7_75t_L U250 ( .A(n341), .Y(n50) );
  INVx1_ASAP7_75t_L U251 ( .A(ciphertext[1]), .Y(n51) );
  INVx1_ASAP7_75t_L U252 ( .A(ciphertext[2]), .Y(n52) );
  INVx1_ASAP7_75t_L U253 ( .A(ciphertext[3]), .Y(n53) );
  INVx1_ASAP7_75t_L U254 ( .A(ciphertext[4]), .Y(n54) );
  INVx1_ASAP7_75t_L U255 ( .A(n327), .Y(n55) );
  INVx1_ASAP7_75t_L U256 ( .A(ciphertext[5]), .Y(n56) );
  INVx1_ASAP7_75t_L U257 ( .A(ciphertext[6]), .Y(n57) );
  INVx1_ASAP7_75t_L U258 ( .A(ciphertext[7]), .Y(n58) );
  INVx1_ASAP7_75t_L U259 ( .A(ciphertext[8]), .Y(n59) );
  INVx1_ASAP7_75t_L U260 ( .A(n313), .Y(n60) );
  INVx1_ASAP7_75t_L U261 ( .A(ciphertext[9]), .Y(n61) );
  INVx1_ASAP7_75t_L U262 ( .A(ciphertext[10]), .Y(n62) );
  INVx1_ASAP7_75t_L U263 ( .A(ciphertext[11]), .Y(n63) );
  INVx1_ASAP7_75t_L U264 ( .A(ciphertext[12]), .Y(n64) );
  INVx1_ASAP7_75t_L U265 ( .A(n299), .Y(n65) );
  INVx1_ASAP7_75t_L U266 ( .A(ciphertext[13]), .Y(n66) );
  INVx1_ASAP7_75t_L U267 ( .A(ciphertext[14]), .Y(n67) );
  INVx1_ASAP7_75t_L U268 ( .A(ciphertext[15]), .Y(n68) );
  INVx1_ASAP7_75t_L U269 ( .A(ciphertext[16]), .Y(n69) );
  INVx1_ASAP7_75t_L U270 ( .A(n285), .Y(n70) );
  INVx1_ASAP7_75t_L U271 ( .A(ciphertext[17]), .Y(n71) );
  INVx1_ASAP7_75t_L U272 ( .A(ciphertext[18]), .Y(n72) );
  INVx1_ASAP7_75t_L U273 ( .A(ciphertext[19]), .Y(n73) );
  INVx1_ASAP7_75t_L U274 ( .A(ciphertext[20]), .Y(n74) );
  INVx1_ASAP7_75t_L U275 ( .A(n271), .Y(n75) );
  INVx1_ASAP7_75t_L U276 ( .A(ciphertext[21]), .Y(n76) );
  INVx1_ASAP7_75t_L U277 ( .A(ciphertext[22]), .Y(n77) );
  INVx1_ASAP7_75t_L U278 ( .A(ciphertext[23]), .Y(n78) );
  INVx1_ASAP7_75t_L U279 ( .A(ciphertext[24]), .Y(n79) );
  INVx1_ASAP7_75t_L U280 ( .A(n257), .Y(n80) );
  INVx1_ASAP7_75t_L U281 ( .A(ciphertext[25]), .Y(n81) );
  INVx1_ASAP7_75t_L U282 ( .A(ciphertext[26]), .Y(n82) );
  INVx1_ASAP7_75t_L U283 ( .A(ciphertext[27]), .Y(n83) );
  INVx1_ASAP7_75t_L U284 ( .A(ciphertext[28]), .Y(n84) );
  INVx1_ASAP7_75t_L U285 ( .A(n243), .Y(n85) );
  INVx1_ASAP7_75t_L U286 ( .A(ciphertext[29]), .Y(n86) );
  INVx1_ASAP7_75t_L U287 ( .A(ciphertext[30]), .Y(n87) );
  INVx1_ASAP7_75t_L U288 ( .A(ciphertext[31]), .Y(n88) );
  INVx1_ASAP7_75t_L U289 ( .A(ciphertext[32]), .Y(n89) );
  INVx1_ASAP7_75t_L U290 ( .A(n229), .Y(n90) );
  INVx1_ASAP7_75t_L U291 ( .A(ciphertext[33]), .Y(n91) );
  INVx1_ASAP7_75t_L U292 ( .A(ciphertext[34]), .Y(n92) );
  INVx1_ASAP7_75t_L U293 ( .A(ciphertext[35]), .Y(n93) );
  INVx1_ASAP7_75t_L U294 ( .A(ciphertext[36]), .Y(n94) );
  INVx1_ASAP7_75t_L U295 ( .A(n215), .Y(n95) );
  INVx1_ASAP7_75t_L U296 ( .A(ciphertext[37]), .Y(n96) );
  INVx1_ASAP7_75t_L U297 ( .A(ciphertext[38]), .Y(n97) );
  INVx1_ASAP7_75t_L U298 ( .A(ciphertext[39]), .Y(n98) );
  INVx1_ASAP7_75t_L U299 ( .A(ciphertext[40]), .Y(n99) );
  INVx1_ASAP7_75t_L U300 ( .A(n201), .Y(n100) );
  INVx1_ASAP7_75t_L U301 ( .A(ciphertext[41]), .Y(n101) );
  INVx1_ASAP7_75t_L U302 ( .A(ciphertext[42]), .Y(n102) );
  INVx1_ASAP7_75t_L U303 ( .A(ciphertext[43]), .Y(n103) );
  INVx1_ASAP7_75t_L U304 ( .A(ciphertext[44]), .Y(n104) );
  INVx1_ASAP7_75t_L U305 ( .A(n187), .Y(n105) );
  INVx1_ASAP7_75t_L U306 ( .A(ciphertext[45]), .Y(n106) );
  INVx1_ASAP7_75t_L U307 ( .A(ciphertext[46]), .Y(n107) );
  INVx1_ASAP7_75t_L U308 ( .A(ciphertext[47]), .Y(n108) );
  INVx1_ASAP7_75t_L U309 ( .A(ciphertext[48]), .Y(n109) );
  INVx1_ASAP7_75t_L U310 ( .A(n173), .Y(n110) );
  INVx1_ASAP7_75t_L U311 ( .A(ciphertext[49]), .Y(n111) );
  INVx1_ASAP7_75t_L U312 ( .A(ciphertext[50]), .Y(n112) );
  INVx1_ASAP7_75t_L U313 ( .A(ciphertext[51]), .Y(n113) );
  INVx1_ASAP7_75t_L U314 ( .A(ciphertext[52]), .Y(n114) );
  INVx1_ASAP7_75t_L U315 ( .A(n159), .Y(n115) );
  INVx1_ASAP7_75t_L U316 ( .A(ciphertext[53]), .Y(n116) );
  INVx1_ASAP7_75t_L U317 ( .A(ciphertext[54]), .Y(n117) );
  INVx1_ASAP7_75t_L U318 ( .A(ciphertext[55]), .Y(n118) );
  INVx1_ASAP7_75t_L U319 ( .A(ciphertext[56]), .Y(n119) );
  INVx1_ASAP7_75t_L U320 ( .A(n145), .Y(n120) );
  INVx1_ASAP7_75t_L U321 ( .A(ciphertext[57]), .Y(n121) );
  INVx1_ASAP7_75t_L U322 ( .A(ciphertext[58]), .Y(n122) );
  INVx1_ASAP7_75t_L U323 ( .A(ciphertext[59]), .Y(n123) );
  INVx1_ASAP7_75t_L U324 ( .A(ciphertext[60]), .Y(n124) );
  INVx1_ASAP7_75t_L U325 ( .A(\s_x_15/n14 ), .Y(n125) );
  INVx1_ASAP7_75t_L U326 ( .A(ciphertext[61]), .Y(n126) );
  INVx1_ASAP7_75t_L U327 ( .A(ciphertext[62]), .Y(n127) );
  INVx1_ASAP7_75t_L U328 ( .A(ciphertext[63]), .Y(n128) );
  INVx1_ASAP7_75t_L U329 ( .A(keyfout[15]), .Y(n129) );
  INVx1_ASAP7_75t_L U330 ( .A(n355), .Y(n130) );
  INVx1_ASAP7_75t_L U331 ( .A(keyfout[16]), .Y(n131) );
  INVx1_ASAP7_75t_L U332 ( .A(keyfout[17]), .Y(n132) );
  INVx1_ASAP7_75t_L U333 ( .A(keyfout[18]), .Y(n133) );
  INVx1_ASAP7_75t_L U334 ( .A(ready), .Y(n134) );
  INVx1_ASAP7_75t_L U335 ( .A(\SM/state [1]), .Y(n135) );
  INVx1_ASAP7_75t_L U336 ( .A(\SM/n10 ), .Y(n136) );
endmodule

