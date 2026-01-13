
module ahb2wb ( adr_o, dat_o, dat_i, ack_i, cyc_o, we_o, stb_o, hclk, hresetn, 
        haddr, htrans, hwrite, hsize, hburst, hsel, hwdata, hrdata, hresp, 
        hready, clk_i, rst_i );
  output [15:0] adr_o;
  output [31:0] dat_o;
  input [31:0] dat_i;
  input [15:0] haddr;
  input [1:0] htrans;
  input [2:0] hsize;
  input [2:0] hburst;
  input [31:0] hwdata;
  output [31:0] hrdata;
  output [1:0] hresp;
  input ack_i, hclk, hresetn, hwrite, hsel, clk_i, rst_i;
  output cyc_o, we_o, stb_o, hready;
  wire   N37, N49, N50, N52, n1, n2, n20, n21, n22, n23, n24, n25, n26, n27,
         n28, n29, n30, n31, n49, n50, \hresp[1] , n52, n53, n54, n55, n56,
         n57, n58, n59, n60, n61, n62, n63, n64, n65, n66, n67, n68, n69, n70,
         n71, n72, n73, n74, n75;
  assign hresp[0] = \hresp[1] ;
  assign hresp[1] = \hresp[1] ;

  DHLx1_ASAP7_75t_L hready_reg ( .CLK(N49), .D(N50), .Q(hready) );
  DFFHQNx1_ASAP7_75t_L \addr_temp_reg[0]  ( .D(n68), .CLK(hclk), .QN(adr_o[0])
         );
  DFFHQNx1_ASAP7_75t_L hwrite_temp_reg ( .D(n67), .CLK(hclk), .QN(we_o) );
  DHLx1_ASAP7_75t_L \hrdata_reg[0]  ( .CLK(n73), .D(dat_i[0]), .Q(hrdata[0])
         );
  DHLx1_ASAP7_75t_L \hrdata_reg[1]  ( .CLK(n73), .D(dat_i[1]), .Q(hrdata[1])
         );
  DHLx1_ASAP7_75t_L \hrdata_reg[2]  ( .CLK(n73), .D(dat_i[2]), .Q(hrdata[2])
         );
  DHLx1_ASAP7_75t_L \hrdata_reg[3]  ( .CLK(n73), .D(dat_i[3]), .Q(hrdata[3])
         );
  DHLx1_ASAP7_75t_L \hrdata_reg[4]  ( .CLK(n73), .D(dat_i[4]), .Q(hrdata[4])
         );
  DHLx1_ASAP7_75t_L \hrdata_reg[5]  ( .CLK(n73), .D(dat_i[5]), .Q(hrdata[5])
         );
  DHLx1_ASAP7_75t_L \hrdata_reg[6]  ( .CLK(n73), .D(dat_i[6]), .Q(hrdata[6])
         );
  DHLx1_ASAP7_75t_L \hrdata_reg[7]  ( .CLK(n73), .D(dat_i[7]), .Q(hrdata[7])
         );
  DHLx1_ASAP7_75t_L \hrdata_reg[8]  ( .CLK(n73), .D(dat_i[8]), .Q(hrdata[8])
         );
  DHLx1_ASAP7_75t_L \hrdata_reg[9]  ( .CLK(n73), .D(dat_i[9]), .Q(hrdata[9])
         );
  DHLx1_ASAP7_75t_L \hrdata_reg[10]  ( .CLK(n73), .D(dat_i[10]), .Q(hrdata[10]) );
  DHLx1_ASAP7_75t_L \hrdata_reg[11]  ( .CLK(n73), .D(dat_i[11]), .Q(hrdata[11]) );
  DHLx1_ASAP7_75t_L \hrdata_reg[12]  ( .CLK(n72), .D(dat_i[12]), .Q(hrdata[12]) );
  DHLx1_ASAP7_75t_L \hrdata_reg[13]  ( .CLK(n72), .D(dat_i[13]), .Q(hrdata[13]) );
  DHLx1_ASAP7_75t_L \hrdata_reg[14]  ( .CLK(n72), .D(dat_i[14]), .Q(hrdata[14]) );
  DHLx1_ASAP7_75t_L \hrdata_reg[15]  ( .CLK(n72), .D(dat_i[15]), .Q(hrdata[15]) );
  DHLx1_ASAP7_75t_L \hrdata_reg[16]  ( .CLK(n72), .D(dat_i[16]), .Q(hrdata[16]) );
  DHLx1_ASAP7_75t_L \hrdata_reg[17]  ( .CLK(n72), .D(dat_i[17]), .Q(hrdata[17]) );
  DHLx1_ASAP7_75t_L \hrdata_reg[18]  ( .CLK(n72), .D(dat_i[18]), .Q(hrdata[18]) );
  DHLx1_ASAP7_75t_L \hrdata_reg[19]  ( .CLK(n72), .D(dat_i[19]), .Q(hrdata[19]) );
  DHLx1_ASAP7_75t_L \hrdata_reg[20]  ( .CLK(n72), .D(dat_i[20]), .Q(hrdata[20]) );
  DHLx1_ASAP7_75t_L \hrdata_reg[21]  ( .CLK(n72), .D(dat_i[21]), .Q(hrdata[21]) );
  DHLx1_ASAP7_75t_L \hrdata_reg[22]  ( .CLK(n72), .D(dat_i[22]), .Q(hrdata[22]) );
  DHLx1_ASAP7_75t_L \hrdata_reg[23]  ( .CLK(n72), .D(dat_i[23]), .Q(hrdata[23]) );
  DHLx1_ASAP7_75t_L \hrdata_reg[24]  ( .CLK(n72), .D(dat_i[24]), .Q(hrdata[24]) );
  DHLx1_ASAP7_75t_L \hrdata_reg[25]  ( .CLK(n71), .D(dat_i[25]), .Q(hrdata[25]) );
  DHLx1_ASAP7_75t_L \hrdata_reg[26]  ( .CLK(n71), .D(dat_i[26]), .Q(hrdata[26]) );
  DHLx1_ASAP7_75t_L \hrdata_reg[27]  ( .CLK(n71), .D(dat_i[27]), .Q(hrdata[27]) );
  DHLx1_ASAP7_75t_L \hrdata_reg[28]  ( .CLK(n71), .D(dat_i[28]), .Q(hrdata[28]) );
  DHLx1_ASAP7_75t_L \hrdata_reg[29]  ( .CLK(n71), .D(dat_i[29]), .Q(hrdata[29]) );
  DHLx1_ASAP7_75t_L \hrdata_reg[30]  ( .CLK(n71), .D(dat_i[30]), .Q(hrdata[30]) );
  DHLx1_ASAP7_75t_L \hrdata_reg[31]  ( .CLK(n71), .D(dat_i[31]), .Q(hrdata[31]) );
  DLLx1_ASAP7_75t_L \dat_o_reg[31]  ( .CLK(n71), .D(hwdata[31]), .Q(dat_o[31])
         );
  DLLx1_ASAP7_75t_L \dat_o_reg[30]  ( .CLK(n71), .D(hwdata[30]), .Q(dat_o[30])
         );
  DLLx1_ASAP7_75t_L \dat_o_reg[29]  ( .CLK(n71), .D(hwdata[29]), .Q(dat_o[29])
         );
  DLLx1_ASAP7_75t_L \dat_o_reg[28]  ( .CLK(n71), .D(hwdata[28]), .Q(dat_o[28])
         );
  DLLx1_ASAP7_75t_L \dat_o_reg[27]  ( .CLK(n71), .D(hwdata[27]), .Q(dat_o[27])
         );
  DLLx1_ASAP7_75t_L \dat_o_reg[26]  ( .CLK(n71), .D(hwdata[26]), .Q(dat_o[26])
         );
  DLLx1_ASAP7_75t_L \dat_o_reg[25]  ( .CLK(n70), .D(hwdata[25]), .Q(dat_o[25])
         );
  DLLx1_ASAP7_75t_L \dat_o_reg[24]  ( .CLK(n70), .D(hwdata[24]), .Q(dat_o[24])
         );
  DLLx1_ASAP7_75t_L \dat_o_reg[23]  ( .CLK(n70), .D(hwdata[23]), .Q(dat_o[23])
         );
  DLLx1_ASAP7_75t_L \dat_o_reg[22]  ( .CLK(n70), .D(hwdata[22]), .Q(dat_o[22])
         );
  DLLx1_ASAP7_75t_L \dat_o_reg[21]  ( .CLK(n70), .D(hwdata[21]), .Q(dat_o[21])
         );
  DLLx1_ASAP7_75t_L \dat_o_reg[20]  ( .CLK(n70), .D(hwdata[20]), .Q(dat_o[20])
         );
  DLLx1_ASAP7_75t_L \dat_o_reg[19]  ( .CLK(n70), .D(hwdata[19]), .Q(dat_o[19])
         );
  DLLx1_ASAP7_75t_L \dat_o_reg[18]  ( .CLK(n70), .D(hwdata[18]), .Q(dat_o[18])
         );
  DLLx1_ASAP7_75t_L \dat_o_reg[17]  ( .CLK(n70), .D(hwdata[17]), .Q(dat_o[17])
         );
  DLLx1_ASAP7_75t_L \dat_o_reg[16]  ( .CLK(n70), .D(hwdata[16]), .Q(dat_o[16])
         );
  DLLx1_ASAP7_75t_L \dat_o_reg[15]  ( .CLK(n70), .D(hwdata[15]), .Q(dat_o[15])
         );
  DLLx1_ASAP7_75t_L \dat_o_reg[14]  ( .CLK(n70), .D(hwdata[14]), .Q(dat_o[14])
         );
  DLLx1_ASAP7_75t_L \dat_o_reg[13]  ( .CLK(n70), .D(hwdata[13]), .Q(dat_o[13])
         );
  DLLx1_ASAP7_75t_L \dat_o_reg[12]  ( .CLK(n69), .D(hwdata[12]), .Q(dat_o[12])
         );
  DLLx1_ASAP7_75t_L \dat_o_reg[11]  ( .CLK(n69), .D(hwdata[11]), .Q(dat_o[11])
         );
  DLLx1_ASAP7_75t_L \dat_o_reg[10]  ( .CLK(n69), .D(hwdata[10]), .Q(dat_o[10])
         );
  DLLx1_ASAP7_75t_L \dat_o_reg[9]  ( .CLK(n69), .D(hwdata[9]), .Q(dat_o[9]) );
  DLLx1_ASAP7_75t_L \dat_o_reg[8]  ( .CLK(n69), .D(hwdata[8]), .Q(dat_o[8]) );
  DLLx1_ASAP7_75t_L \dat_o_reg[7]  ( .CLK(n69), .D(hwdata[7]), .Q(dat_o[7]) );
  DLLx1_ASAP7_75t_L \dat_o_reg[6]  ( .CLK(n69), .D(hwdata[6]), .Q(dat_o[6]) );
  DLLx1_ASAP7_75t_L \dat_o_reg[5]  ( .CLK(n69), .D(hwdata[5]), .Q(dat_o[5]) );
  DLLx1_ASAP7_75t_L \dat_o_reg[4]  ( .CLK(n69), .D(hwdata[4]), .Q(dat_o[4]) );
  DLLx1_ASAP7_75t_L \dat_o_reg[3]  ( .CLK(n69), .D(hwdata[3]), .Q(dat_o[3]) );
  DLLx1_ASAP7_75t_L \dat_o_reg[2]  ( .CLK(n69), .D(hwdata[2]), .Q(dat_o[2]) );
  DLLx1_ASAP7_75t_L \dat_o_reg[1]  ( .CLK(n69), .D(hwdata[1]), .Q(dat_o[1]) );
  DLLx1_ASAP7_75t_L \dat_o_reg[0]  ( .CLK(n69), .D(hwdata[0]), .Q(dat_o[0]) );
  DFFHQNx1_ASAP7_75t_L \addr_temp_reg[15]  ( .D(n66), .CLK(hclk), .QN(
        adr_o[15]) );
  DFFHQNx1_ASAP7_75t_L \addr_temp_reg[14]  ( .D(n65), .CLK(hclk), .QN(
        adr_o[14]) );
  DFFHQNx1_ASAP7_75t_L \addr_temp_reg[13]  ( .D(n64), .CLK(hclk), .QN(
        adr_o[13]) );
  DFFHQNx1_ASAP7_75t_L \addr_temp_reg[12]  ( .D(n63), .CLK(hclk), .QN(
        adr_o[12]) );
  DFFHQNx1_ASAP7_75t_L \addr_temp_reg[11]  ( .D(n62), .CLK(hclk), .QN(
        adr_o[11]) );
  DFFHQNx1_ASAP7_75t_L \addr_temp_reg[10]  ( .D(n61), .CLK(hclk), .QN(
        adr_o[10]) );
  DFFHQNx1_ASAP7_75t_L \addr_temp_reg[9]  ( .D(n60), .CLK(hclk), .QN(adr_o[9])
         );
  DFFHQNx1_ASAP7_75t_L \addr_temp_reg[8]  ( .D(n59), .CLK(hclk), .QN(adr_o[8])
         );
  DFFHQNx1_ASAP7_75t_L \addr_temp_reg[7]  ( .D(n58), .CLK(hclk), .QN(adr_o[7])
         );
  DFFHQNx1_ASAP7_75t_L \addr_temp_reg[6]  ( .D(n57), .CLK(hclk), .QN(adr_o[6])
         );
  DFFHQNx1_ASAP7_75t_L \addr_temp_reg[5]  ( .D(n56), .CLK(hclk), .QN(adr_o[5])
         );
  DFFHQNx1_ASAP7_75t_L \addr_temp_reg[4]  ( .D(n55), .CLK(hclk), .QN(adr_o[4])
         );
  DFFHQNx1_ASAP7_75t_L \addr_temp_reg[3]  ( .D(n54), .CLK(hclk), .QN(adr_o[3])
         );
  DFFHQNx1_ASAP7_75t_L \addr_temp_reg[2]  ( .D(n53), .CLK(hclk), .QN(adr_o[2])
         );
  DFFHQNx1_ASAP7_75t_L \addr_temp_reg[1]  ( .D(n52), .CLK(hclk), .QN(adr_o[1])
         );
  DFFHQNx1_ASAP7_75t_L stb_o_reg ( .D(n2), .CLK(hclk), .QN(stb_o) );
  DFFHQNx1_ASAP7_75t_L cyc_o_reg ( .D(n1), .CLK(hclk), .QN(cyc_o) );
  INVx1_ASAP7_75t_L U3 ( .A(n50), .Y(n1) );
  INVx1_ASAP7_75t_L U4 ( .A(n49), .Y(n2) );
  NAND2xp5_ASAP7_75t_L U25 ( .A(htrans[1]), .B(n24), .Y(n27) );
  NAND2xp5_ASAP7_75t_L U27 ( .A(hresetn), .B(n20), .Y(N49) );
  OAI21xp5_ASAP7_75t_L U28 ( .A1(htrans[1]), .A2(n28), .B(hresetn), .Y(N37) );
  INVx1_ASAP7_75t_L U29 ( .A(stb_o), .Y(n20) );
  INVx1_ASAP7_75t_L U31 ( .A(hready), .Y(n22) );
  INVx1_ASAP7_75t_L U32 ( .A(hresetn), .Y(n23) );
  INVx1_ASAP7_75t_L U33 ( .A(htrans[0]), .Y(n24) );
  INVx1_ASAP7_75t_L U34 ( .A(hsel), .Y(n25) );
  OAI32xp33_ASAP7_75t_L U52 ( .A1(n23), .A2(n27), .A3(n28), .B1(N37), .B2(n20), 
        .Y(n49) );
  OAI31xp33_ASAP7_75t_L U53 ( .A1(n23), .A2(n29), .A3(n28), .B(n30), .Y(n50)
         );
  OAI211xp5_ASAP7_75t_L U54 ( .A1(n31), .A2(n22), .B(hresetn), .C(cyc_o), .Y(
        n30) );
  NOR5xp2_ASAP7_75t_L U55 ( .A(n25), .B(n24), .C(hburst[0]), .D(hburst[2]), 
        .E(hburst[1]), .Y(n31) );
  OA21x2_ASAP7_75t_L U56 ( .A1(n24), .A2(htrans[1]), .B(n27), .Y(n29) );
  OR2x2_ASAP7_75t_L U57 ( .A(ack_i), .B(n23), .Y(N50) );
  OR5x1_ASAP7_75t_L U58 ( .A(hburst[1]), .B(hburst[2]), .C(hburst[0]), .D(n25), 
        .E(n22), .Y(n28) );
  TIELOx1_ASAP7_75t_L U59 ( .L(\hresp[1] ) );
  AOI22xp5_ASAP7_75t_L U60 ( .A1(haddr[1]), .A2(n26), .B1(adr_o[1]), .B2(n21), 
        .Y(n52) );
  AOI22xp5_ASAP7_75t_L U61 ( .A1(haddr[2]), .A2(n26), .B1(adr_o[2]), .B2(n21), 
        .Y(n53) );
  AOI22xp5_ASAP7_75t_L U62 ( .A1(haddr[3]), .A2(n26), .B1(adr_o[3]), .B2(n21), 
        .Y(n54) );
  AOI22xp5_ASAP7_75t_L U63 ( .A1(haddr[4]), .A2(n26), .B1(adr_o[4]), .B2(n21), 
        .Y(n55) );
  AOI22xp5_ASAP7_75t_L U64 ( .A1(haddr[5]), .A2(n26), .B1(adr_o[5]), .B2(n21), 
        .Y(n56) );
  AOI22xp5_ASAP7_75t_L U65 ( .A1(haddr[6]), .A2(n26), .B1(adr_o[6]), .B2(n21), 
        .Y(n57) );
  AOI22xp5_ASAP7_75t_L U66 ( .A1(haddr[7]), .A2(n26), .B1(adr_o[7]), .B2(n21), 
        .Y(n58) );
  AOI22xp5_ASAP7_75t_L U67 ( .A1(haddr[8]), .A2(n26), .B1(adr_o[8]), .B2(n21), 
        .Y(n59) );
  AOI22xp5_ASAP7_75t_L U68 ( .A1(haddr[9]), .A2(n26), .B1(adr_o[9]), .B2(n21), 
        .Y(n60) );
  AOI22xp5_ASAP7_75t_L U69 ( .A1(haddr[10]), .A2(n26), .B1(adr_o[10]), .B2(n21), .Y(n61) );
  AOI22xp5_ASAP7_75t_L U70 ( .A1(haddr[11]), .A2(n26), .B1(adr_o[11]), .B2(n21), .Y(n62) );
  AOI22xp5_ASAP7_75t_L U71 ( .A1(haddr[12]), .A2(n26), .B1(adr_o[12]), .B2(n21), .Y(n63) );
  AOI22xp5_ASAP7_75t_L U72 ( .A1(haddr[13]), .A2(n26), .B1(adr_o[13]), .B2(n21), .Y(n64) );
  AOI22xp5_ASAP7_75t_L U73 ( .A1(haddr[14]), .A2(n26), .B1(adr_o[14]), .B2(n21), .Y(n65) );
  AOI22xp5_ASAP7_75t_L U74 ( .A1(haddr[15]), .A2(n26), .B1(adr_o[15]), .B2(n21), .Y(n66) );
  AOI22xp5_ASAP7_75t_L U75 ( .A1(hwrite), .A2(n26), .B1(we_o), .B2(n21), .Y(
        n67) );
  AOI22xp5_ASAP7_75t_L U76 ( .A1(haddr[0]), .A2(n26), .B1(adr_o[0]), .B2(n21), 
        .Y(n68) );
  HB1xp67_ASAP7_75t_L U77 ( .A(n75), .Y(n69) );
  HB1xp67_ASAP7_75t_L U78 ( .A(n75), .Y(n70) );
  HB1xp67_ASAP7_75t_L U79 ( .A(n74), .Y(n71) );
  HB1xp67_ASAP7_75t_L U80 ( .A(n74), .Y(n72) );
  HB1xp67_ASAP7_75t_L U81 ( .A(n74), .Y(n73) );
  INVx1_ASAP7_75t_L U82 ( .A(n26), .Y(n21) );
  HB1xp67_ASAP7_75t_L U83 ( .A(N52), .Y(n74) );
  HB1xp67_ASAP7_75t_L U84 ( .A(N52), .Y(n75) );
  OAI21xp5_ASAP7_75t_L U85 ( .A1(n27), .A2(n28), .B(hresetn), .Y(n26) );
  NOR2xp33_ASAP7_75t_L U86 ( .A(n23), .B(we_o), .Y(N52) );
endmodule

