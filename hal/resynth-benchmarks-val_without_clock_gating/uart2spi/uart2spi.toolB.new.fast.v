
module uart2spi ( line_reset_n, line_clk, cfg_tx_enable, cfg_rx_enable, 
        cfg_stop_bit, cfg_pri_mod, cfg_baud_16x, frm_error, par_error, 
        baud_clk_16x, rxd, txd, sck, so, si, cs_n );
  input [1:0] cfg_pri_mod;
  input [11:0] cfg_baud_16x;
  output [3:0] cs_n;
  input line_reset_n, line_clk, cfg_tx_enable, cfg_rx_enable, cfg_stop_bit,
         rxd, si;
  output frm_error, par_error, baud_clk_16x, txd, sck, so;
  wire   rx_ready, n2, reg_req, reg_wr, reg_ack, tx_data_avail, tx_rd, rx_wr,
         \u_spi/n3 , \u_spi/n2 , \u_spi/n1 , \u_spi/hware_op_done ,
         \u_spi/cfg_op_req , \u_spi/cfg_tgt_sel[0] , \u_spi/shift_in ,
         \u_spi/shift_out , \u_spi/load_byte , \u_spi/cs_int_n ,
         \u_spi/sck_pe , \u_spi/u_spi_if/n12 , \u_spi/u_spi_if/n10 ,
         \u_spi/u_spi_if/n8 , \u_spi/u_spi_if/n7 , \u_spi/u_spi_if/n6 ,
         \u_spi/u_spi_if/n3 , \u_spi/u_spi_if/n2 , \u_spi/u_spi_if/n41 ,
         \u_spi/u_spi_if/n39 , \u_spi/u_spi_if/n37 , \u_spi/u_spi_if/n35 ,
         \u_spi/u_spi_if/n33 , \u_spi/u_spi_if/n31 , \u_spi/u_spi_if/n29 ,
         \u_spi/u_spi_if/n27 , \u_spi/u_spi_if/n25 , \u_spi/u_spi_if/n23 ,
         \u_spi/u_spi_if/n21 , \u_spi/u_spi_if/n19 , \u_spi/u_spi_if/n17 ,
         \u_spi/u_spi_if/n15 , \u_spi/u_spi_if/n13 , \u_spi/u_spi_if/n11 ,
         \u_spi/u_spi_if/n42 , \u_spi/u_spi_if/n9 , \u_spi/u_spi_if/n5 ,
         \u_spi/u_spi_if/n4 , \u_spi/u_spi_if/n1 , \u_spi/u_spi_ctrl/n224 ,
         \u_spi/u_spi_ctrl/n222 , \u_spi/u_spi_ctrl/n220 ,
         \u_spi/u_spi_ctrl/n219 , \u_spi/u_spi_ctrl/n217 ,
         \u_spi/u_spi_ctrl/n215 , \u_spi/u_spi_ctrl/n213 ,
         \u_spi/u_spi_ctrl/n211 , \u_spi/u_spi_ctrl/n209 ,
         \u_spi/u_spi_ctrl/n207 , \u_spi/u_spi_ctrl/n205 ,
         \u_spi/u_spi_ctrl/n203 , \u_spi/u_spi_ctrl/n201 ,
         \u_spi/u_spi_ctrl/n199 , \u_spi/u_spi_ctrl/n197 ,
         \u_spi/u_spi_ctrl/n195 , \u_spi/u_spi_ctrl/n193 ,
         \u_spi/u_spi_ctrl/n191 , \u_spi/u_spi_ctrl/n189 ,
         \u_spi/u_spi_ctrl/n187 , \u_spi/u_spi_ctrl/n185 ,
         \u_spi/u_spi_ctrl/n183 , \u_spi/u_spi_ctrl/n181 ,
         \u_spi/u_spi_ctrl/n179 , \u_spi/u_spi_ctrl/n177 ,
         \u_spi/u_spi_ctrl/n175 , \u_spi/u_spi_ctrl/n173 ,
         \u_spi/u_spi_ctrl/n171 , \u_spi/u_spi_ctrl/n169 ,
         \u_spi/u_spi_ctrl/n167 , \u_spi/u_spi_ctrl/n165 ,
         \u_spi/u_spi_ctrl/n163 , \u_spi/u_spi_ctrl/n161 ,
         \u_spi/u_spi_ctrl/n159 , \u_spi/u_spi_ctrl/n157 ,
         \u_spi/u_spi_ctrl/n155 , \u_spi/u_spi_ctrl/n153 ,
         \u_spi/u_spi_ctrl/n151 , \u_spi/u_spi_ctrl/n149 ,
         \u_spi/u_spi_ctrl/n147 , \u_spi/u_spi_ctrl/n145 ,
         \u_spi/u_spi_ctrl/n143 , \u_spi/u_spi_ctrl/n141 ,
         \u_spi/u_spi_ctrl/n139 , \u_spi/u_spi_ctrl/n137 ,
         \u_spi/u_spi_ctrl/n135 , \u_spi/u_spi_ctrl/n133 ,
         \u_spi/u_spi_ctrl/n131 , \u_spi/u_spi_ctrl/n129 ,
         \u_spi/u_spi_ctrl/n127 , \u_spi/u_spi_ctrl/n125 ,
         \u_spi/u_spi_ctrl/n123 , \u_spi/u_spi_ctrl/n121 ,
         \u_spi/u_spi_ctrl/n118 , \u_spi/u_spi_ctrl/n116 ,
         \u_spi/u_spi_ctrl/n115 , \u_spi/u_spi_ctrl/n114 ,
         \u_spi/u_spi_ctrl/n113 , \u_spi/u_spi_ctrl/n112 ,
         \u_spi/u_spi_ctrl/n111 , \u_spi/u_spi_ctrl/n110 ,
         \u_spi/u_spi_ctrl/n109 , \u_spi/u_spi_ctrl/n108 ,
         \u_spi/u_spi_ctrl/n107 , \u_spi/u_spi_ctrl/n106 ,
         \u_spi/u_spi_ctrl/n105 , \u_spi/u_spi_ctrl/n104 ,
         \u_spi/u_spi_ctrl/n103 , \u_spi/u_spi_ctrl/n102 ,
         \u_spi/u_spi_ctrl/n101 , \u_spi/u_spi_ctrl/n100 ,
         \u_spi/u_spi_ctrl/n99 , \u_spi/u_spi_ctrl/n98 ,
         \u_spi/u_spi_ctrl/n97 , \u_spi/u_spi_ctrl/n96 ,
         \u_spi/u_spi_ctrl/n95 , \u_spi/u_spi_ctrl/n94 ,
         \u_spi/u_spi_ctrl/n93 , \u_spi/u_spi_ctrl/n92 ,
         \u_spi/u_spi_ctrl/n91 , \u_spi/u_spi_ctrl/n90 ,
         \u_spi/u_spi_ctrl/n89 , \u_spi/u_spi_ctrl/n88 ,
         \u_spi/u_spi_ctrl/n87 , \u_spi/u_spi_ctrl/n86 ,
         \u_spi/u_spi_ctrl/n85 , \u_spi/u_spi_ctrl/n84 ,
         \u_spi/u_spi_ctrl/n83 , \u_spi/u_spi_ctrl/n82 ,
         \u_spi/u_spi_ctrl/n81 , \u_spi/u_spi_ctrl/n80 ,
         \u_spi/u_spi_ctrl/n79 , \u_spi/u_spi_ctrl/n78 ,
         \u_spi/u_spi_ctrl/n77 , \u_spi/u_spi_ctrl/n76 ,
         \u_spi/u_spi_ctrl/n75 , \u_spi/u_spi_ctrl/n74 ,
         \u_spi/u_spi_ctrl/n73 , \u_spi/u_spi_ctrl/n72 ,
         \u_spi/u_spi_ctrl/n71 , \u_spi/u_spi_ctrl/n70 ,
         \u_spi/u_spi_ctrl/n69 , \u_spi/u_spi_ctrl/n68 ,
         \u_spi/u_spi_ctrl/n67 , \u_spi/u_spi_ctrl/n66 ,
         \u_spi/u_spi_ctrl/n65 , \u_spi/u_spi_ctrl/n64 ,
         \u_spi/u_spi_ctrl/n63 , \u_spi/u_spi_ctrl/n62 ,
         \u_spi/u_spi_ctrl/n61 , \u_spi/u_spi_ctrl/n60 ,
         \u_spi/u_spi_ctrl/n59 , \u_spi/u_spi_ctrl/n58 ,
         \u_spi/u_spi_ctrl/n57 , \u_spi/u_spi_ctrl/n56 ,
         \u_spi/u_spi_ctrl/n55 , \u_spi/u_spi_ctrl/n54 ,
         \u_spi/u_spi_ctrl/n53 , \u_spi/u_spi_ctrl/n52 ,
         \u_spi/u_spi_ctrl/n51 , \u_spi/u_spi_ctrl/n50 ,
         \u_spi/u_spi_ctrl/n49 , \u_spi/u_spi_ctrl/n48 ,
         \u_spi/u_spi_ctrl/n47 , \u_spi/u_spi_ctrl/n46 ,
         \u_spi/u_spi_ctrl/n45 , \u_spi/u_spi_ctrl/n44 ,
         \u_spi/u_spi_ctrl/n43 , \u_spi/u_spi_ctrl/n42 ,
         \u_spi/u_spi_ctrl/n41 , \u_spi/u_spi_ctrl/n40 ,
         \u_spi/u_spi_ctrl/n39 , \u_spi/u_spi_ctrl/n38 ,
         \u_spi/u_spi_ctrl/n37 , \u_spi/u_spi_ctrl/n36 ,
         \u_spi/u_spi_ctrl/n35 , \u_spi/u_spi_ctrl/n34 ,
         \u_spi/u_spi_ctrl/n33 , \u_spi/u_spi_ctrl/n32 ,
         \u_spi/u_spi_ctrl/n31 , \u_spi/u_spi_ctrl/n30 ,
         \u_spi/u_spi_ctrl/n29 , \u_spi/u_spi_ctrl/n28 ,
         \u_spi/u_spi_ctrl/n27 , \u_spi/u_spi_ctrl/n26 ,
         \u_spi/u_spi_ctrl/n25 , \u_spi/u_spi_ctrl/n24 ,
         \u_spi/u_spi_ctrl/n23 , \u_spi/u_spi_ctrl/n22 ,
         \u_spi/u_spi_ctrl/n21 , \u_spi/u_spi_ctrl/n20 ,
         \u_spi/u_spi_ctrl/n19 , \u_spi/u_spi_ctrl/n18 ,
         \u_spi/u_spi_ctrl/n17 , \u_spi/u_spi_ctrl/n16 ,
         \u_spi/u_spi_ctrl/n15 , \u_spi/u_spi_ctrl/n14 ,
         \u_spi/u_spi_ctrl/n13 , \u_spi/u_spi_ctrl/n12 ,
         \u_spi/u_spi_ctrl/n11 , \u_spi/u_spi_ctrl/n10 , \u_spi/u_spi_ctrl/n9 ,
         \u_spi/u_spi_ctrl/n8 , \u_spi/u_spi_ctrl/n7 , \u_spi/u_spi_ctrl/n6 ,
         \u_spi/u_spi_ctrl/n5 , \u_spi/u_spi_ctrl/n4 , \u_spi/u_spi_ctrl/n3 ,
         \u_spi/u_spi_ctrl/n2 , \u_spi/u_spi_ctrl/n1 , \u_spi/u_spi_ctrl/n235 ,
         \u_spi/u_spi_ctrl/n233 , \u_spi/u_spi_ctrl/n231 ,
         \u_spi/u_spi_ctrl/n229 , \u_spi/u_spi_ctrl/n227 ,
         \u_spi/u_spi_ctrl/n225 , \u_spi/u_spi_ctrl/n223 ,
         \u_spi/u_spi_ctrl/n221 , \u_spi/u_spi_ctrl/n218 ,
         \u_spi/u_spi_ctrl/n216 , \u_spi/u_spi_ctrl/n214 ,
         \u_spi/u_spi_ctrl/n212 , \u_spi/u_spi_ctrl/n210 ,
         \u_spi/u_spi_ctrl/n208 , \u_spi/u_spi_ctrl/n206 ,
         \u_spi/u_spi_ctrl/n204 , \u_spi/u_spi_ctrl/n202 ,
         \u_spi/u_spi_ctrl/n200 , \u_spi/u_spi_ctrl/n198 ,
         \u_spi/u_spi_ctrl/n196 , \u_spi/u_spi_ctrl/n194 ,
         \u_spi/u_spi_ctrl/n192 , \u_spi/u_spi_ctrl/n190 ,
         \u_spi/u_spi_ctrl/n188 , \u_spi/u_spi_ctrl/n186 ,
         \u_spi/u_spi_ctrl/n184 , \u_spi/u_spi_ctrl/n182 ,
         \u_spi/u_spi_ctrl/n180 , \u_spi/u_spi_ctrl/n178 ,
         \u_spi/u_spi_ctrl/n176 , \u_spi/u_spi_ctrl/n174 ,
         \u_spi/u_spi_ctrl/n172 , \u_spi/u_spi_ctrl/n170 ,
         \u_spi/u_spi_ctrl/n168 , \u_spi/u_spi_ctrl/n166 ,
         \u_spi/u_spi_ctrl/n164 , \u_spi/u_spi_ctrl/n162 ,
         \u_spi/u_spi_ctrl/n160 , \u_spi/u_spi_ctrl/n158 ,
         \u_spi/u_spi_ctrl/n156 , \u_spi/u_spi_ctrl/n154 ,
         \u_spi/u_spi_ctrl/n152 , \u_spi/u_spi_ctrl/n150 ,
         \u_spi/u_spi_ctrl/n148 , \u_spi/u_spi_ctrl/n146 ,
         \u_spi/u_spi_ctrl/n144 , \u_spi/u_spi_ctrl/n142 ,
         \u_spi/u_spi_ctrl/n140 , \u_spi/u_spi_ctrl/n138 ,
         \u_spi/u_spi_ctrl/n136 , \u_spi/u_spi_ctrl/n134 ,
         \u_spi/u_spi_ctrl/n132 , \u_spi/u_spi_ctrl/n130 ,
         \u_spi/u_spi_ctrl/n128 , \u_spi/u_spi_ctrl/n126 ,
         \u_spi/u_spi_ctrl/n124 , \u_spi/u_spi_ctrl/n122 ,
         \u_spi/u_spi_ctrl/n120 , \u_spi/u_spi_ctrl/n119 ,
         \u_spi/u_spi_ctrl/n234 , \u_spi/u_spi_ctrl/n117 ,
         \u_spi/u_spi_ctrl/N109 , \u_spi/u_spi_ctrl/N78 ,
         \u_spi/u_spi_ctrl/N77 , \u_spi/u_spi_ctrl/N76 ,
         \u_spi/u_spi_ctrl/N75 , \u_spi/u_spi_ctrl/N74 ,
         \u_spi/u_spi_ctrl/clr_sck_cnt , \u_spi/u_spi_ctrl/shift_enb ,
         \u_spi/u_spi_ctrl/N42 , \u_spi/u_spi_ctrl/N41 ,
         \u_spi/u_spi_ctrl/N40 , \u_spi/u_spi_ctrl/N39 ,
         \u_spi/u_spi_ctrl/N38 , \u_spi/u_spi_ctrl/N37 ,
         \u_spi/u_spi_ctrl/sck_out_en , \u_spi/u_spi_ctrl/sck_ne ,
         \u_spi/u_cfg/n50 , \u_spi/u_cfg/n49 , \u_spi/u_cfg/n48 ,
         \u_spi/u_cfg/n47 , \u_spi/u_cfg/n46 , \u_spi/u_cfg/n45 ,
         \u_spi/u_cfg/n44 , \u_spi/u_cfg/n43 , \u_spi/u_cfg/n42 ,
         \u_spi/u_cfg/n41 , \u_spi/u_cfg/n40 , \u_spi/u_cfg/n39 ,
         \u_spi/u_cfg/n38 , \u_spi/u_cfg/n37 , \u_spi/u_cfg/n36 ,
         \u_spi/u_cfg/n35 , \u_spi/u_cfg/n34 , \u_spi/u_cfg/n33 ,
         \u_spi/u_cfg/n32 , \u_spi/u_cfg/n31 , \u_spi/u_cfg/n30 ,
         \u_spi/u_cfg/n29 , \u_spi/u_cfg/n28 , \u_spi/u_cfg/n27 ,
         \u_spi/u_cfg/n26 , \u_spi/u_cfg/n25 , \u_spi/u_cfg/n24 ,
         \u_spi/u_cfg/n23 , \u_spi/u_cfg/n22 , \u_spi/u_cfg/n21 ,
         \u_spi/u_cfg/n20 , \u_spi/u_cfg/n19 , \u_spi/u_cfg/n18 ,
         \u_spi/u_cfg/n17 , \u_spi/u_cfg/n16 , \u_spi/u_cfg/n15 ,
         \u_spi/u_cfg/n14 , \u_spi/u_cfg/n13 , \u_spi/u_cfg/n12 ,
         \u_spi/u_cfg/n11 , \u_spi/u_cfg/n10 , \u_spi/u_cfg/n9 ,
         \u_spi/u_cfg/n8 , \u_spi/u_cfg/n7 , \u_spi/u_cfg/n6 ,
         \u_spi/u_cfg/n5 , \u_spi/u_cfg/n4 , \u_spi/u_cfg/n3 ,
         \u_spi/u_cfg/n2 , \u_spi/u_cfg/n1 , \u_spi/u_cfg/n130 ,
         \u_spi/u_cfg/n129 , \u_spi/u_cfg/n128 , \u_spi/u_cfg/n127 ,
         \u_spi/u_cfg/n126 , \u_spi/u_cfg/n125 , \u_spi/u_cfg/n124 ,
         \u_spi/u_cfg/n123 , \u_spi/u_cfg/n122 , \u_spi/u_cfg/n121 ,
         \u_spi/u_cfg/n120 , \u_spi/u_cfg/n119 , \u_spi/u_cfg/n118 ,
         \u_spi/u_cfg/n117 , \u_spi/u_cfg/n116 , \u_spi/u_cfg/n115 ,
         \u_spi/u_cfg/n114 , \u_spi/u_cfg/n113 , \u_spi/u_cfg/n112 ,
         \u_spi/u_cfg/n111 , \u_spi/u_cfg/n110 , \u_spi/u_cfg/n109 ,
         \u_spi/u_cfg/n108 , \u_spi/u_cfg/n107 , \u_spi/u_cfg/n106 ,
         \u_spi/u_cfg/n105 , \u_spi/u_cfg/n104 , \u_spi/u_cfg/n103 ,
         \u_spi/u_cfg/n102 , \u_spi/u_cfg/n101 , \u_spi/u_cfg/n100 ,
         \u_spi/u_cfg/n99 , \u_spi/u_cfg/n98 , \u_spi/u_cfg/n97 ,
         \u_spi/u_cfg/n96 , \u_spi/u_cfg/n95 , \u_spi/u_cfg/n94 ,
         \u_spi/u_cfg/n93 , \u_spi/u_cfg/n92 , \u_spi/u_cfg/n91 ,
         \u_spi/u_cfg/n90 , \u_spi/u_cfg/n89 , \u_spi/u_cfg/n88 ,
         \u_spi/u_cfg/n87 , \u_spi/u_cfg/n86 , \u_spi/u_cfg/n85 ,
         \u_spi/u_cfg/n84 , \u_spi/u_cfg/n83 , \u_spi/u_cfg/n82 ,
         \u_spi/u_cfg/n81 , \u_spi/u_cfg/n80 , \u_spi/u_cfg/n79 ,
         \u_spi/u_cfg/n78 , \u_spi/u_cfg/n77 , \u_spi/u_cfg/n76 ,
         \u_spi/u_cfg/n75 , \u_spi/u_cfg/n74 , \u_spi/u_cfg/n73 ,
         \u_spi/u_cfg/n72 , \u_spi/u_cfg/n66 , \u_spi/u_cfg/_7_net_[7] ,
         \u_spi/u_cfg/_6_net_[7] , \u_spi/u_cfg/_5_net_[7] ,
         \u_spi/u_cfg/_4_net_[7] , \u_spi/u_cfg/_3_net_ ,
         \u_spi/u_cfg/_2_net_[7] , \u_spi/u_cfg/_1_net_[7] ,
         \u_spi/u_cfg/_0_net_[7] , \u_spi/u_cfg/*Logic0* ,
         \u_spi/u_cfg/u_spi_ctrl_be0/n1 ,
         \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[0].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[0].u_bit_reg/n3 ,
         \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[0].u_bit_reg/n2 ,
         \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[1].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[1].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[1].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[2].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[2].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[2].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[3].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[3].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[3].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[4].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[4].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[4].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[5].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[5].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[5].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[6].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[6].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[6].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[7].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[7].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[7].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_ctrl_be1/n1 ,
         \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[0].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[0].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[0].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[1].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[1].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[1].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[2].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[2].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[2].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[3].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[3].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[3].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[4].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[4].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[4].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[5].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[5].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[5].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[6].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[6].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[6].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[7].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[7].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[7].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_ctrl_be2/n1 ,
         \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[0].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[0].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[0].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[1].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[1].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[1].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[2].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[2].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[2].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[3].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[3].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[3].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[4].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[4].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[4].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[5].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[5].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[5].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[6].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[6].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[6].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[7].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[7].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[7].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_ctrl_req/n3 , \u_spi/u_cfg/u_spi_ctrl_req/n1 ,
         \u_spi/u_cfg/u_spi_ctrl_req/n2 , \u_spi/u_cfg/u_spi_din_be0/n1 ,
         \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[0].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[0].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[0].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[1].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[1].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[1].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[2].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[2].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[2].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[3].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[3].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[3].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[4].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[4].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[4].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[5].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[5].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[5].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[6].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[6].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[6].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[7].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[7].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[7].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_din_be1/n1 ,
         \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[0].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[0].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[0].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[1].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[1].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[1].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[2].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[2].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[2].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[3].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[3].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[3].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[4].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[4].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[4].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[5].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[5].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[5].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[6].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[6].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[6].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[7].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[7].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[7].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_din_be2/n1 ,
         \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[0].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[0].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[0].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[1].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[1].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[1].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[2].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[2].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[2].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[3].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[3].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[3].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[4].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[4].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[4].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[5].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[5].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[5].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[6].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[6].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[6].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[7].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[7].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[7].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_din_be3/n1 ,
         \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[0].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[0].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[0].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[1].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[1].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[1].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[2].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[2].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[2].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[3].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[3].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[3].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[4].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[4].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[4].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[5].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[5].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[5].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[6].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[6].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[6].u_bit_reg/n1 ,
         \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[7].u_bit_reg/n5 ,
         \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[7].u_bit_reg/n4 ,
         \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[7].u_bit_reg/n1 , \u_core/n4 ,
         \u_core/n3 , \u_core/n2 , \u_core/n5 , \u_core/u_clk_ctl/n90 ,
         \u_core/u_clk_ctl/n89 , \u_core/u_clk_ctl/n88 ,
         \u_core/u_clk_ctl/n87 , \u_core/u_clk_ctl/n86 ,
         \u_core/u_clk_ctl/n85 , \u_core/u_clk_ctl/n84 ,
         \u_core/u_clk_ctl/n83 , \u_core/u_clk_ctl/n82 ,
         \u_core/u_clk_ctl/n81 , \u_core/u_clk_ctl/n80 ,
         \u_core/u_clk_ctl/n60 , \u_core/u_clk_ctl/n59 ,
         \u_core/u_clk_ctl/n58 , \u_core/u_clk_ctl/n57 ,
         \u_core/u_clk_ctl/n56 , \u_core/u_clk_ctl/n55 ,
         \u_core/u_clk_ctl/n54 , \u_core/u_clk_ctl/n53 ,
         \u_core/u_clk_ctl/n52 , \u_core/u_clk_ctl/n51 ,
         \u_core/u_clk_ctl/n50 , \u_core/u_clk_ctl/n49 ,
         \u_core/u_clk_ctl/n48 , \u_core/u_clk_ctl/n47 ,
         \u_core/u_clk_ctl/n46 , \u_core/u_clk_ctl/n45 ,
         \u_core/u_clk_ctl/n44 , \u_core/u_clk_ctl/n43 ,
         \u_core/u_clk_ctl/n42 , \u_core/u_clk_ctl/n41 ,
         \u_core/u_clk_ctl/n40 , \u_core/u_clk_ctl/n39 ,
         \u_core/u_clk_ctl/n38 , \u_core/u_clk_ctl/n37 ,
         \u_core/u_clk_ctl/n36 , \u_core/u_clk_ctl/n35 ,
         \u_core/u_clk_ctl/n34 , \u_core/u_clk_ctl/n33 ,
         \u_core/u_clk_ctl/n32 , \u_core/u_clk_ctl/n31 ,
         \u_core/u_clk_ctl/n30 , \u_core/u_clk_ctl/n29 ,
         \u_core/u_clk_ctl/n28 , \u_core/u_clk_ctl/n27 ,
         \u_core/u_clk_ctl/n26 , \u_core/u_clk_ctl/n25 ,
         \u_core/u_clk_ctl/n24 , \u_core/u_clk_ctl/n23 ,
         \u_core/u_clk_ctl/n22 , \u_core/u_clk_ctl/n21 ,
         \u_core/u_clk_ctl/n20 , \u_core/u_clk_ctl/n19 ,
         \u_core/u_clk_ctl/n18 , \u_core/u_clk_ctl/n17 ,
         \u_core/u_clk_ctl/n16 , \u_core/u_clk_ctl/n15 ,
         \u_core/u_clk_ctl/n14 , \u_core/u_clk_ctl/n13 ,
         \u_core/u_clk_ctl/n12 , \u_core/u_clk_ctl/n11 ,
         \u_core/u_clk_ctl/n10 , \u_core/u_clk_ctl/n9 , \u_core/u_clk_ctl/n8 ,
         \u_core/u_clk_ctl/n7 , \u_core/u_clk_ctl/n6 , \u_core/u_clk_ctl/n5 ,
         \u_core/u_clk_ctl/n4 , \u_core/u_clk_ctl/n3 , \u_core/u_clk_ctl/n2 ,
         \u_core/u_clk_ctl/n1 , \u_core/u_clk_ctl/n79 , \u_core/u_clk_ctl/n78 ,
         \u_core/u_clk_ctl/n77 , \u_core/u_clk_ctl/n76 ,
         \u_core/u_clk_ctl/n75 , \u_core/u_clk_ctl/n74 ,
         \u_core/u_clk_ctl/n73 , \u_core/u_clk_ctl/n72 ,
         \u_core/u_clk_ctl/n71 , \u_core/u_clk_ctl/n70 ,
         \u_core/u_clk_ctl/n69 , \u_core/u_clk_ctl/n68 ,
         \u_core/u_clk_ctl/n67 , \u_core/u_clk_ctl/n66 ,
         \u_core/u_clk_ctl/n65 , \u_core/u_clk_ctl/n64 ,
         \u_core/u_clk_ctl/n63 , \u_core/u_clk_ctl/n62 ,
         \u_core/u_clk_ctl/n61 , \u_core/u_clk_ctl/N48 ,
         \u_core/u_clk_ctl/N47 , \u_core/u_clk_ctl/N46 ,
         \u_core/u_clk_ctl/N45 , \u_core/u_clk_ctl/N44 ,
         \u_core/u_clk_ctl/N43 , \u_core/u_clk_ctl/N42 ,
         \u_core/u_clk_ctl/N41 , \u_core/u_clk_ctl/N40 ,
         \u_core/u_clk_ctl/N39 , \u_core/u_clk_ctl/N38 ,
         \u_core/u_clk_ctl/N37 , \u_core/u_clk_ctl/N36 ,
         \u_core/u_clk_ctl/N35 , \u_core/u_clk_ctl/N34 ,
         \u_core/u_clk_ctl/N33 , \u_core/u_clk_ctl/N32 ,
         \u_core/u_clk_ctl/N31 , \u_core/u_clk_ctl/N30 ,
         \u_core/u_clk_ctl/N29 , \u_core/u_clk_ctl/N28 ,
         \u_core/u_clk_ctl/N27 , \u_core/u_clk_ctl/N26 ,
         \u_core/u_clk_ctl/N25 , \u_core/u_clk_ctl/N24 ,
         \u_core/u_clk_ctl/N23 , \u_core/u_clk_ctl/N22 ,
         \u_core/u_clk_ctl/N21 , \u_core/u_clk_ctl/N20 ,
         \u_core/u_clk_ctl/N19 , \u_core/u_clk_ctl/N18 ,
         \u_core/u_clk_ctl/N17 , \u_core/u_clk_ctl/N16 ,
         \u_core/u_clk_ctl/N14 , \u_core/u_clk_ctl/N13 ,
         \u_core/u_clk_ctl/N12 , \u_core/u_clk_ctl/N11 ,
         \u_core/u_clk_ctl/N10 , \u_core/u_clk_ctl/N9 , \u_core/u_clk_ctl/N8 ,
         \u_core/u_clk_ctl/N7 , \u_core/u_clk_ctl/N6 , \u_core/u_clk_ctl/N5 ,
         \u_core/u_clk_ctl/N4 , \u_core/u_clk_ctl/add_115_round/n39 ,
         \u_core/u_clk_ctl/add_115_round/n38 ,
         \u_core/u_clk_ctl/add_115_round/n37 ,
         \u_core/u_clk_ctl/add_115_round/n36 ,
         \u_core/u_clk_ctl/add_115_round/n35 ,
         \u_core/u_clk_ctl/add_115_round/n34 ,
         \u_core/u_clk_ctl/add_115_round/n33 ,
         \u_core/u_clk_ctl/add_115_round/n32 ,
         \u_core/u_clk_ctl/add_115_round/n31 ,
         \u_core/u_clk_ctl/add_115_round/n30 ,
         \u_core/u_clk_ctl/add_115_round/n29 ,
         \u_core/u_clk_ctl/add_115_round/n28 ,
         \u_core/u_clk_ctl/add_115_round/n27 ,
         \u_core/u_clk_ctl/add_115_round/n26 ,
         \u_core/u_clk_ctl/add_115_round/n25 ,
         \u_core/u_clk_ctl/add_115_round/n24 ,
         \u_core/u_clk_ctl/add_115_round/n23 ,
         \u_core/u_clk_ctl/add_115_round/n22 ,
         \u_core/u_clk_ctl/add_115_round/n21 ,
         \u_core/u_clk_ctl/add_115_round/n20 ,
         \u_core/u_clk_ctl/add_115_round/n18 ,
         \u_core/u_clk_ctl/add_115_round/n16 ,
         \u_core/u_clk_ctl/add_115_round/n14 ,
         \u_core/u_clk_ctl/add_115_round/n12 ,
         \u_core/u_clk_ctl/add_115_round/n10 ,
         \u_core/u_clk_ctl/add_115_round/n8 ,
         \u_core/u_clk_ctl/add_115_round/n6 ,
         \u_core/u_clk_ctl/add_115_round/n4 ,
         \u_core/u_clk_ctl/add_115_round/n2 , \u_core/u_clk_ctl/add_116/n36 ,
         \u_core/u_clk_ctl/add_116/n35 , \u_core/u_clk_ctl/add_116/n34 ,
         \u_core/u_clk_ctl/add_116/n33 , \u_core/u_clk_ctl/add_116/n32 ,
         \u_core/u_clk_ctl/add_116/n31 , \u_core/u_clk_ctl/add_116/n30 ,
         \u_core/u_clk_ctl/add_116/n29 , \u_core/u_clk_ctl/add_116/n28 ,
         \u_core/u_clk_ctl/add_116/n27 , \u_core/u_clk_ctl/add_116/n26 ,
         \u_core/u_clk_ctl/add_116/n25 , \u_core/u_clk_ctl/add_116/n24 ,
         \u_core/u_clk_ctl/add_116/n23 , \u_core/u_clk_ctl/add_116/n22 ,
         \u_core/u_clk_ctl/add_116/n21 , \u_core/u_clk_ctl/add_116/n20 ,
         \u_core/u_clk_ctl/add_116/n19 , \u_core/u_clk_ctl/add_116/n16 ,
         \u_core/u_clk_ctl/add_116/n14 , \u_core/u_clk_ctl/add_116/n12 ,
         \u_core/u_clk_ctl/add_116/n10 , \u_core/u_clk_ctl/add_116/n8 ,
         \u_core/u_clk_ctl/add_116/n6 , \u_core/u_clk_ctl/add_116/n4 ,
         \u_core/u_clk_ctl/add_116/n2 , \u_core/u_txfsm/n53 ,
         \u_core/u_txfsm/n52 , \u_core/u_txfsm/n51 , \u_core/u_txfsm/n50 ,
         \u_core/u_txfsm/n49 , \u_core/u_txfsm/n48 , \u_core/u_txfsm/n47 ,
         \u_core/u_txfsm/n46 , \u_core/u_txfsm/n45 , \u_core/u_txfsm/n44 ,
         \u_core/u_txfsm/n43 , \u_core/u_txfsm/n42 , \u_core/u_txfsm/n41 ,
         \u_core/u_txfsm/n40 , \u_core/u_txfsm/n38 , \u_core/u_txfsm/n37 ,
         \u_core/u_txfsm/n36 , \u_core/u_txfsm/n35 , \u_core/u_txfsm/n34 ,
         \u_core/u_txfsm/n33 , \u_core/u_txfsm/n32 , \u_core/u_txfsm/n31 ,
         \u_core/u_txfsm/n30 , \u_core/u_txfsm/n29 , \u_core/u_txfsm/n28 ,
         \u_core/u_txfsm/n27 , \u_core/u_txfsm/n26 , \u_core/u_txfsm/n25 ,
         \u_core/u_txfsm/n24 , \u_core/u_txfsm/n23 , \u_core/u_txfsm/n22 ,
         \u_core/u_txfsm/n21 , \u_core/u_txfsm/n20 , \u_core/u_txfsm/n19 ,
         \u_core/u_txfsm/n18 , \u_core/u_txfsm/n17 , \u_core/u_txfsm/n16 ,
         \u_core/u_txfsm/n15 , \u_core/u_txfsm/n14 , \u_core/u_txfsm/n13 ,
         \u_core/u_txfsm/n12 , \u_core/u_txfsm/n11 , \u_core/u_txfsm/n10 ,
         \u_core/u_txfsm/n9 , \u_core/u_txfsm/n8 , \u_core/u_txfsm/n7 ,
         \u_core/u_txfsm/n6 , \u_core/u_txfsm/n5 , \u_core/u_txfsm/n4 ,
         \u_core/u_txfsm/n3 , \u_core/u_txfsm/n2 , \u_core/u_txfsm/n1 ,
         \u_core/u_txfsm/n104 , \u_core/u_txfsm/n103 , \u_core/u_txfsm/n102 ,
         \u_core/u_txfsm/n101 , \u_core/u_txfsm/n90 , \u_core/u_txfsm/n89 ,
         \u_core/u_txfsm/n87 , \u_core/u_txfsm/n86 , \u_core/u_txfsm/n85 ,
         \u_core/u_txfsm/n84 , \u_core/u_txfsm/n83 , \u_core/u_txfsm/n82 ,
         \u_core/u_txfsm/n81 , \u_core/u_txfsm/n80 , \u_core/u_txfsm/n79 ,
         \u_core/u_txfsm/n78 , \u_core/u_txfsm/n77 , \u_core/u_txfsm/n76 ,
         \u_core/u_txfsm/n75 , \u_core/u_txfsm/n74 , \u_core/u_txfsm/n73 ,
         \u_core/u_txfsm/n72 , \u_core/u_txfsm/n71 , \u_core/u_txfsm/n70 ,
         \u_core/u_txfsm/n69 , \u_core/u_txfsm/n68 , \u_core/u_txfsm/n67 ,
         \u_core/u_txfsm/n66 , \u_core/u_txfsm/n65 , \u_core/u_txfsm/n64 ,
         \u_core/u_txfsm/n63 , \u_core/u_txfsm/n62 , \u_core/u_txfsm/n61 ,
         \u_core/u_txfsm/n39 , \u_core/u_txfsm/N37 , \u_core/u_txfsm/N11 ,
         \u_core/u_txfsm/N10 , \u_core/u_txfsm/N9 , \u_core/u_rxfsm/n91 ,
         \u_core/u_rxfsm/n88 , \u_core/u_rxfsm/n86 , \u_core/u_rxfsm/n79 ,
         \u_core/u_rxfsm/n77 , \u_core/u_rxfsm/n73 , \u_core/u_rxfsm/n72 ,
         \u_core/u_rxfsm/n70 , \u_core/u_rxfsm/n69 , \u_core/u_rxfsm/n64 ,
         \u_core/u_rxfsm/n61 , \u_core/u_rxfsm/n60 , \u_core/u_rxfsm/n56 ,
         \u_core/u_rxfsm/n53 , \u_core/u_rxfsm/n51 , \u_core/u_rxfsm/n49 ,
         \u_core/u_rxfsm/n46 , \u_core/u_rxfsm/n43 , \u_core/u_rxfsm/n41 ,
         \u_core/u_rxfsm/n37 , \u_core/u_rxfsm/n33 , \u_core/u_rxfsm/n30 ,
         \u_core/u_rxfsm/n28 , \u_core/u_rxfsm/n26 , \u_core/u_rxfsm/n25 ,
         \u_core/u_rxfsm/n23 , \u_core/u_rxfsm/n22 , \u_core/u_rxfsm/n19 ,
         \u_core/u_rxfsm/n18 , \u_core/u_rxfsm/n15 , \u_core/u_rxfsm/n9 ,
         \u_core/u_rxfsm/n8 , \u_core/u_rxfsm/n7 , \u_core/u_rxfsm/n6 ,
         \u_core/u_rxfsm/n5 , \u_core/u_rxfsm/n4 , \u_core/u_rxfsm/n3 ,
         \u_core/u_rxfsm/n2 , \u_core/u_rxfsm/n1 , \u_core/u_rxfsm/n138 ,
         \u_core/u_rxfsm/n136 , \u_core/u_rxfsm/n134 , \u_core/u_rxfsm/n130 ,
         \u_core/u_rxfsm/n128 , \u_core/u_rxfsm/n126 , \u_core/u_rxfsm/n124 ,
         \u_core/u_rxfsm/n122 , \u_core/u_rxfsm/n120 , \u_core/u_rxfsm/n118 ,
         \u_core/u_rxfsm/n116 , \u_core/u_rxfsm/n114 , \u_core/u_rxfsm/n112 ,
         \u_core/u_rxfsm/n110 , \u_core/u_rxfsm/n108 , \u_core/u_rxfsm/n106 ,
         \u_core/u_rxfsm/n104 , \u_core/u_rxfsm/n102 , \u_core/u_rxfsm/n100 ,
         \u_core/u_rxfsm/n98 , \u_core/u_rxfsm/n96 , \u_core/u_rxfsm/n94 ,
         \u_core/u_rxfsm/n92 , \u_core/u_rxfsm/n142 , \u_core/u_rxfsm/n90 ,
         \u_core/u_rxfsm/n89 , \u_core/u_rxfsm/n87 , \u_core/u_rxfsm/n85 ,
         \u_core/u_rxfsm/n84 , \u_core/u_rxfsm/n83 , \u_core/u_rxfsm/n82 ,
         \u_core/u_rxfsm/n81 , \u_core/u_rxfsm/n80 , \u_core/u_rxfsm/n78 ,
         \u_core/u_rxfsm/n76 , \u_core/u_rxfsm/n75 , \u_core/u_rxfsm/n74 ,
         \u_core/u_rxfsm/n71 , \u_core/u_rxfsm/n68 , \u_core/u_rxfsm/n67 ,
         \u_core/u_rxfsm/n66 , \u_core/u_rxfsm/n65 , \u_core/u_rxfsm/n63 ,
         \u_core/u_rxfsm/n62 , \u_core/u_rxfsm/n59 , \u_core/u_rxfsm/n58 ,
         \u_core/u_rxfsm/n57 , \u_core/u_rxfsm/n55 , \u_core/u_rxfsm/n54 ,
         \u_core/u_rxfsm/n52 , \u_core/u_rxfsm/n50 , \u_core/u_rxfsm/n48 ,
         \u_core/u_rxfsm/n47 , \u_core/u_rxfsm/n45 , \u_core/u_rxfsm/n44 ,
         \u_core/u_rxfsm/n42 , \u_core/u_rxfsm/n40 , \u_core/u_rxfsm/n39 ,
         \u_core/u_rxfsm/n38 , \u_core/u_rxfsm/n36 , \u_core/u_rxfsm/n35 ,
         \u_core/u_rxfsm/n34 , \u_core/u_rxfsm/n32 , \u_core/u_rxfsm/n31 ,
         \u_core/u_rxfsm/n29 , \u_core/u_rxfsm/n27 , \u_core/u_rxfsm/n24 ,
         \u_core/u_rxfsm/n21 , \u_core/u_rxfsm/n20 , \u_core/u_rxfsm/n17 ,
         \u_core/u_rxfsm/n16 , \u_core/u_rxfsm/n14 , \u_core/u_rxfsm/n13 ,
         \u_core/u_rxfsm/n12 , \u_core/u_rxfsm/n11 , \u_core/u_rxfsm/n10 ,
         \u_core/u_rxfsm/N57 , \u_core/u_rxfsm/N56 , \u_core/u_rxfsm/N55 ,
         \u_core/u_rxfsm/si_2d , \u_core/u_rxfsm/offset[3] ,
         \u_core/u_rxfsm/si_d , \u_msg/n867 , \u_msg/n866 , \u_msg/n865 ,
         \u_msg/n864 , \u_msg/n863 , \u_msg/n862 , \u_msg/n860 , \u_msg/n858 ,
         \u_msg/n857 , \u_msg/n856 , \u_msg/n855 , \u_msg/n854 , \u_msg/n848 ,
         \u_msg/n847 , \u_msg/n839 , \u_msg/n834 , \u_msg/n833 , \u_msg/n831 ,
         \u_msg/n823 , \u_msg/n821 , \u_msg/n816 , \u_msg/n815 , \u_msg/n814 ,
         \u_msg/n813 , \u_msg/n811 , \u_msg/n810 , \u_msg/n806 , \u_msg/n804 ,
         \u_msg/n803 , \u_msg/n798 , \u_msg/n795 , \u_msg/n787 , \u_msg/n779 ,
         \u_msg/n771 , \u_msg/n756 , \u_msg/n751 , \u_msg/n748 , \u_msg/n746 ,
         \u_msg/n744 , \u_msg/n742 , \u_msg/n740 , \u_msg/n739 , \u_msg/n738 ,
         \u_msg/n736 , \u_msg/n734 , \u_msg/n733 , \u_msg/n732 , \u_msg/n731 ,
         \u_msg/n648 , \u_msg/n475 , \u_msg/n462 , \u_msg/n461 , \u_msg/n460 ,
         \u_msg/n459 , \u_msg/n458 , \u_msg/n457 , \u_msg/n456 , \u_msg/n455 ,
         \u_msg/n454 , \u_msg/n453 , \u_msg/n452 , \u_msg/n451 , \u_msg/n450 ,
         \u_msg/n449 , \u_msg/n448 , \u_msg/n447 , \u_msg/n446 , \u_msg/n445 ,
         \u_msg/n444 , \u_msg/n443 , \u_msg/n442 , \u_msg/n441 , \u_msg/n440 ,
         \u_msg/n439 , \u_msg/n438 , \u_msg/n437 , \u_msg/n436 , \u_msg/n435 ,
         \u_msg/n434 , \u_msg/n433 , \u_msg/n432 , \u_msg/n431 , \u_msg/n430 ,
         \u_msg/n429 , \u_msg/n428 , \u_msg/n427 , \u_msg/n426 , \u_msg/n425 ,
         \u_msg/n424 , \u_msg/n423 , \u_msg/n422 , \u_msg/n421 , \u_msg/n420 ,
         \u_msg/n419 , \u_msg/n418 , \u_msg/n417 , \u_msg/n416 , \u_msg/n415 ,
         \u_msg/n414 , \u_msg/n413 , \u_msg/n412 , \u_msg/n411 , \u_msg/n410 ,
         \u_msg/n409 , \u_msg/n408 , \u_msg/n407 , \u_msg/n406 , \u_msg/n405 ,
         \u_msg/n404 , \u_msg/n403 , \u_msg/n402 , \u_msg/n401 , \u_msg/n400 ,
         \u_msg/n399 , \u_msg/n398 , \u_msg/n397 , \u_msg/n396 , \u_msg/n395 ,
         \u_msg/n394 , \u_msg/n393 , \u_msg/n392 , \u_msg/n391 , \u_msg/n390 ,
         \u_msg/n389 , \u_msg/n388 , \u_msg/n387 , \u_msg/n386 , \u_msg/n385 ,
         \u_msg/n384 , \u_msg/n383 , \u_msg/n382 , \u_msg/n381 , \u_msg/n380 ,
         \u_msg/n379 , \u_msg/n378 , \u_msg/n377 , \u_msg/n376 , \u_msg/n375 ,
         \u_msg/n374 , \u_msg/n373 , \u_msg/n372 , \u_msg/n371 , \u_msg/n370 ,
         \u_msg/n369 , \u_msg/n368 , \u_msg/n367 , \u_msg/n366 , \u_msg/n365 ,
         \u_msg/n364 , \u_msg/n363 , \u_msg/n362 , \u_msg/n361 , \u_msg/n360 ,
         \u_msg/n359 , \u_msg/n358 , \u_msg/n357 , \u_msg/n356 , \u_msg/n355 ,
         \u_msg/n354 , \u_msg/n353 , \u_msg/n352 , \u_msg/n351 , \u_msg/n350 ,
         \u_msg/n349 , \u_msg/n348 , \u_msg/n347 , \u_msg/n346 , \u_msg/n345 ,
         \u_msg/n344 , \u_msg/n343 , \u_msg/n342 , \u_msg/n341 , \u_msg/n340 ,
         \u_msg/n339 , \u_msg/n338 , \u_msg/n337 , \u_msg/n336 , \u_msg/n335 ,
         \u_msg/n334 , \u_msg/n333 , \u_msg/n332 , \u_msg/n331 , \u_msg/n330 ,
         \u_msg/n329 , \u_msg/n328 , \u_msg/n327 , \u_msg/n326 , \u_msg/n325 ,
         \u_msg/n324 , \u_msg/n323 , \u_msg/n322 , \u_msg/n321 , \u_msg/n320 ,
         \u_msg/n319 , \u_msg/n318 , \u_msg/n317 , \u_msg/n316 , \u_msg/n315 ,
         \u_msg/n314 , \u_msg/n313 , \u_msg/n312 , \u_msg/n311 , \u_msg/n310 ,
         \u_msg/n309 , \u_msg/n308 , \u_msg/n307 , \u_msg/n306 , \u_msg/n305 ,
         \u_msg/n304 , \u_msg/n303 , \u_msg/n302 , \u_msg/n301 , \u_msg/n300 ,
         \u_msg/n299 , \u_msg/n298 , \u_msg/n297 , \u_msg/n296 , \u_msg/n295 ,
         \u_msg/n294 , \u_msg/n293 , \u_msg/n292 , \u_msg/n291 , \u_msg/n290 ,
         \u_msg/n289 , \u_msg/n288 , \u_msg/n287 , \u_msg/n286 , \u_msg/n285 ,
         \u_msg/n284 , \u_msg/n283 , \u_msg/n282 , \u_msg/n281 , \u_msg/n280 ,
         \u_msg/n279 , \u_msg/n278 , \u_msg/n277 , \u_msg/n276 , \u_msg/n275 ,
         \u_msg/n274 , \u_msg/n273 , \u_msg/n272 , \u_msg/n271 , \u_msg/n270 ,
         \u_msg/n269 , \u_msg/n268 , \u_msg/n267 , \u_msg/n266 , \u_msg/n265 ,
         \u_msg/n264 , \u_msg/n263 , \u_msg/n262 , \u_msg/n261 , \u_msg/n260 ,
         \u_msg/n259 , \u_msg/n258 , \u_msg/n257 , \u_msg/n256 , \u_msg/n255 ,
         \u_msg/n254 , \u_msg/n253 , \u_msg/n252 , \u_msg/n251 , \u_msg/n250 ,
         \u_msg/n249 , \u_msg/n248 , \u_msg/n247 , \u_msg/n246 , \u_msg/n245 ,
         \u_msg/n244 , \u_msg/n243 , \u_msg/n242 , \u_msg/n241 , \u_msg/n240 ,
         \u_msg/n239 , \u_msg/n238 , \u_msg/n237 , \u_msg/n236 , \u_msg/n235 ,
         \u_msg/n234 , \u_msg/n233 , \u_msg/n232 , \u_msg/n231 , \u_msg/n230 ,
         \u_msg/n229 , \u_msg/n228 , \u_msg/n226 , \u_msg/n225 , \u_msg/n224 ,
         \u_msg/n223 , \u_msg/n222 , \u_msg/n221 , \u_msg/n220 , \u_msg/n219 ,
         \u_msg/n218 , \u_msg/n217 , \u_msg/n216 , \u_msg/n215 , \u_msg/n214 ,
         \u_msg/n213 , \u_msg/n212 , \u_msg/n211 , \u_msg/n210 , \u_msg/n209 ,
         \u_msg/n208 , \u_msg/n207 , \u_msg/n206 , \u_msg/n205 , \u_msg/n204 ,
         \u_msg/n203 , \u_msg/n202 , \u_msg/n201 , \u_msg/n200 , \u_msg/n199 ,
         \u_msg/n198 , \u_msg/n197 , \u_msg/n196 , \u_msg/n195 , \u_msg/n194 ,
         \u_msg/n193 , \u_msg/n192 , \u_msg/n191 , \u_msg/n190 , \u_msg/n189 ,
         \u_msg/n188 , \u_msg/n187 , \u_msg/n186 , \u_msg/n185 , \u_msg/n184 ,
         \u_msg/n183 , \u_msg/n182 , \u_msg/n181 , \u_msg/n180 , \u_msg/n179 ,
         \u_msg/n178 , \u_msg/n177 , \u_msg/n176 , \u_msg/n175 , \u_msg/n174 ,
         \u_msg/n173 , \u_msg/n172 , \u_msg/n171 , \u_msg/n170 , \u_msg/n169 ,
         \u_msg/n168 , \u_msg/n167 , \u_msg/n166 , \u_msg/n165 , \u_msg/n164 ,
         \u_msg/n163 , \u_msg/n162 , \u_msg/n161 , \u_msg/n160 , \u_msg/n159 ,
         \u_msg/n158 , \u_msg/n157 , \u_msg/n156 , \u_msg/n155 , \u_msg/n154 ,
         \u_msg/n153 , \u_msg/n152 , \u_msg/n151 , \u_msg/n150 , \u_msg/n149 ,
         \u_msg/n148 , \u_msg/n147 , \u_msg/n146 , \u_msg/n145 , \u_msg/n144 ,
         \u_msg/n143 , \u_msg/n142 , \u_msg/n141 , \u_msg/n140 , \u_msg/n139 ,
         \u_msg/n138 , \u_msg/n137 , \u_msg/n136 , \u_msg/n135 , \u_msg/n134 ,
         \u_msg/n133 , \u_msg/n132 , \u_msg/n131 , \u_msg/n130 , \u_msg/n129 ,
         \u_msg/n128 , \u_msg/n127 , \u_msg/n126 , \u_msg/n125 , \u_msg/n124 ,
         \u_msg/n123 , \u_msg/n122 , \u_msg/n121 , \u_msg/n120 , \u_msg/n119 ,
         \u_msg/n118 , \u_msg/n117 , \u_msg/n116 , \u_msg/n115 , \u_msg/n114 ,
         \u_msg/n113 , \u_msg/n112 , \u_msg/n111 , \u_msg/n110 , \u_msg/n109 ,
         \u_msg/n108 , \u_msg/n107 , \u_msg/n106 , \u_msg/n105 , \u_msg/n104 ,
         \u_msg/n103 , \u_msg/n102 , \u_msg/n101 , \u_msg/n100 , \u_msg/n99 ,
         \u_msg/n98 , \u_msg/n97 , \u_msg/n96 , \u_msg/n95 , \u_msg/n94 ,
         \u_msg/n93 , \u_msg/n92 , \u_msg/n91 , \u_msg/n90 , \u_msg/n89 ,
         \u_msg/n88 , \u_msg/n87 , \u_msg/n86 , \u_msg/n85 , \u_msg/n84 ,
         \u_msg/n83 , \u_msg/n82 , \u_msg/n81 , \u_msg/n80 , \u_msg/n79 ,
         \u_msg/n78 , \u_msg/n77 , \u_msg/n76 , \u_msg/n75 , \u_msg/n74 ,
         \u_msg/n73 , \u_msg/n72 , \u_msg/n71 , \u_msg/n70 , \u_msg/n69 ,
         \u_msg/n68 , \u_msg/n67 , \u_msg/n66 , \u_msg/n65 , \u_msg/n64 ,
         \u_msg/n63 , \u_msg/n62 , \u_msg/n61 , \u_msg/n60 , \u_msg/n59 ,
         \u_msg/n58 , \u_msg/n57 , \u_msg/n56 , \u_msg/n55 , \u_msg/n54 ,
         \u_msg/n53 , \u_msg/n52 , \u_msg/n51 , \u_msg/n50 , \u_msg/n49 ,
         \u_msg/n48 , \u_msg/n47 , \u_msg/n46 , \u_msg/n45 , \u_msg/n44 ,
         \u_msg/n43 , \u_msg/n42 , \u_msg/n41 , \u_msg/n40 , \u_msg/n39 ,
         \u_msg/n38 , \u_msg/n37 , \u_msg/n36 , \u_msg/n35 , \u_msg/n34 ,
         \u_msg/n33 , \u_msg/n32 , \u_msg/n31 , \u_msg/n30 , \u_msg/n29 ,
         \u_msg/n28 , \u_msg/n27 , \u_msg/n26 , \u_msg/n25 , \u_msg/n24 ,
         \u_msg/n23 , \u_msg/n22 , \u_msg/n21 , \u_msg/n20 , \u_msg/n19 ,
         \u_msg/n18 , \u_msg/n17 , \u_msg/n16 , \u_msg/n15 , \u_msg/n14 ,
         \u_msg/n13 , \u_msg/n12 , \u_msg/n11 , \u_msg/n10 , \u_msg/n9 ,
         \u_msg/n8 , \u_msg/n7 , \u_msg/n6 , \u_msg/n5 , \u_msg/n4 ,
         \u_msg/n3 , \u_msg/n2 , \u_msg/n1 , \u_msg/n945 , \u_msg/n943 ,
         \u_msg/n942 , \u_msg/n940 , \u_msg/n939 , \u_msg/n937 , \u_msg/n934 ,
         \u_msg/n932 , \u_msg/n931 , \u_msg/n929 , \u_msg/n926 , \u_msg/n925 ,
         \u_msg/n924 , \u_msg/n923 , \u_msg/n922 , \u_msg/n921 , \u_msg/n915 ,
         \u_msg/n914 , \u_msg/n913 , \u_msg/n912 , \u_msg/n883 , \u_msg/n882 ,
         \u_msg/n881 , \u_msg/n880 , \u_msg/n879 , \u_msg/n878 , \u_msg/n877 ,
         \u_msg/n876 , \u_msg/n875 , \u_msg/n874 , \u_msg/n873 , \u_msg/n872 ,
         \u_msg/n871 , \u_msg/n870 , \u_msg/n869 , \u_msg/n868 , \u_msg/n861 ,
         \u_msg/n859 , \u_msg/n853 , \u_msg/n852 , \u_msg/n851 , \u_msg/n850 ,
         \u_msg/n849 , \u_msg/n846 , \u_msg/n845 , \u_msg/n844 , \u_msg/n843 ,
         \u_msg/n842 , \u_msg/n841 , \u_msg/n840 , \u_msg/n838 , \u_msg/n837 ,
         \u_msg/n836 , \u_msg/n835 , \u_msg/n832 , \u_msg/n830 , \u_msg/n829 ,
         \u_msg/n828 , \u_msg/n827 , \u_msg/n826 , \u_msg/n825 , \u_msg/n824 ,
         \u_msg/n822 , \u_msg/n820 , \u_msg/n819 , \u_msg/n818 , \u_msg/n817 ,
         \u_msg/n812 , \u_msg/n809 , \u_msg/n808 , \u_msg/n807 , \u_msg/n805 ,
         \u_msg/n802 , \u_msg/n801 , \u_msg/n800 , \u_msg/n799 , \u_msg/n797 ,
         \u_msg/n796 , \u_msg/n794 , \u_msg/n793 , \u_msg/n792 , \u_msg/n791 ,
         \u_msg/n790 , \u_msg/n789 , \u_msg/n788 , \u_msg/n786 , \u_msg/n785 ,
         \u_msg/n784 , \u_msg/n783 , \u_msg/n782 , \u_msg/n781 , \u_msg/n780 ,
         \u_msg/n778 , \u_msg/n777 , \u_msg/n776 , \u_msg/n775 , \u_msg/n774 ,
         \u_msg/n773 , \u_msg/n772 , \u_msg/n770 , \u_msg/n769 , \u_msg/n768 ,
         \u_msg/n767 , \u_msg/n766 , \u_msg/n765 , \u_msg/n764 , \u_msg/n763 ,
         \u_msg/n762 , \u_msg/n761 , \u_msg/n760 , \u_msg/n759 , \u_msg/n758 ,
         \u_msg/n757 , \u_msg/n755 , \u_msg/n754 , \u_msg/n753 , \u_msg/n752 ,
         \u_msg/n750 , \u_msg/n749 , \u_msg/n747 , \u_msg/n745 , \u_msg/n743 ,
         \u_msg/n741 , \u_msg/n737 , \u_msg/n735 , \u_msg/n730 , \u_msg/n729 ,
         \u_msg/n728 , \u_msg/n727 , \u_msg/n726 , \u_msg/n725 , \u_msg/n724 ,
         \u_msg/n723 , \u_msg/n722 , \u_msg/n721 , \u_msg/n720 , \u_msg/n719 ,
         \u_msg/n718 , \u_msg/n717 , \u_msg/n716 , \u_msg/n715 , \u_msg/n714 ,
         \u_msg/n713 , \u_msg/n712 , \u_msg/n711 , \u_msg/n710 , \u_msg/n709 ,
         \u_msg/n708 , \u_msg/n707 , \u_msg/n706 , \u_msg/n705 , \u_msg/n704 ,
         \u_msg/n703 , \u_msg/n702 , \u_msg/n701 , \u_msg/n700 , \u_msg/n699 ,
         \u_msg/n698 , \u_msg/n697 , \u_msg/n696 , \u_msg/n695 , \u_msg/n694 ,
         \u_msg/n693 , \u_msg/n692 , \u_msg/n691 , \u_msg/n690 , \u_msg/n689 ,
         \u_msg/n688 , \u_msg/n687 , \u_msg/n686 , \u_msg/n685 , \u_msg/n684 ,
         \u_msg/n683 , \u_msg/n682 , \u_msg/n681 , \u_msg/n680 , \u_msg/n679 ,
         \u_msg/n678 , \u_msg/n677 , \u_msg/n676 , \u_msg/n675 , \u_msg/n674 ,
         \u_msg/n673 , \u_msg/n672 , \u_msg/n671 , \u_msg/n670 , \u_msg/n669 ,
         \u_msg/n668 , \u_msg/n667 , \u_msg/n666 , \u_msg/n665 , \u_msg/n664 ,
         \u_msg/n663 , \u_msg/n662 , \u_msg/n661 , \u_msg/n660 , \u_msg/n659 ,
         \u_msg/n658 , \u_msg/n657 , \u_msg/n656 , \u_msg/n655 , \u_msg/n654 ,
         \u_msg/n653 , \u_msg/n652 , \u_msg/n651 , \u_msg/n650 , \u_msg/n649 ,
         \u_msg/n647 , \u_msg/n646 , \u_msg/n645 , \u_msg/n644 , \u_msg/n643 ,
         \u_msg/n642 , \u_msg/n641 , \u_msg/n640 , \u_msg/n639 , \u_msg/n638 ,
         \u_msg/n637 , \u_msg/n636 , \u_msg/n635 , \u_msg/n634 , \u_msg/n633 ,
         \u_msg/n632 , \u_msg/n631 , \u_msg/n630 , \u_msg/n629 , \u_msg/n628 ,
         \u_msg/n627 , \u_msg/n626 , \u_msg/n625 , \u_msg/n624 , \u_msg/n623 ,
         \u_msg/n622 , \u_msg/n621 , \u_msg/n620 , \u_msg/n619 , \u_msg/n618 ,
         \u_msg/n617 , \u_msg/n616 , \u_msg/n615 , \u_msg/n614 , \u_msg/n613 ,
         \u_msg/n612 , \u_msg/n611 , \u_msg/n610 , \u_msg/n609 , \u_msg/n608 ,
         \u_msg/n607 , \u_msg/n606 , \u_msg/n605 , \u_msg/n604 , \u_msg/n603 ,
         \u_msg/n602 , \u_msg/n601 , \u_msg/n600 , \u_msg/n599 , \u_msg/n598 ,
         \u_msg/n597 , \u_msg/n596 , \u_msg/n595 , \u_msg/n594 , \u_msg/n593 ,
         \u_msg/n592 , \u_msg/n591 , \u_msg/n590 , \u_msg/n589 , \u_msg/n588 ,
         \u_msg/n587 , \u_msg/n586 , \u_msg/n585 , \u_msg/n584 , \u_msg/n583 ,
         \u_msg/n582 , \u_msg/n581 , \u_msg/n580 , \u_msg/n579 , \u_msg/n578 ,
         \u_msg/n577 , \u_msg/n576 , \u_msg/n575 , \u_msg/n574 , \u_msg/n573 ,
         \u_msg/n572 , \u_msg/n571 , \u_msg/n570 , \u_msg/n569 , \u_msg/n568 ,
         \u_msg/n567 , \u_msg/n566 , \u_msg/n565 , \u_msg/n564 , \u_msg/n563 ,
         \u_msg/n562 , \u_msg/n561 , \u_msg/n560 , \u_msg/n559 , \u_msg/n558 ,
         \u_msg/n557 , \u_msg/n556 , \u_msg/n555 , \u_msg/n554 , \u_msg/n553 ,
         \u_msg/n552 , \u_msg/n551 , \u_msg/n550 , \u_msg/n549 , \u_msg/n548 ,
         \u_msg/n547 , \u_msg/n546 , \u_msg/n545 , \u_msg/n544 , \u_msg/n543 ,
         \u_msg/n542 , \u_msg/n541 , \u_msg/n540 , \u_msg/n539 , \u_msg/n538 ,
         \u_msg/n537 , \u_msg/n536 , \u_msg/n535 , \u_msg/n534 , \u_msg/n533 ,
         \u_msg/n532 , \u_msg/n531 , \u_msg/n530 , \u_msg/n529 , \u_msg/n528 ,
         \u_msg/n527 , \u_msg/n526 , \u_msg/n525 , \u_msg/n524 , \u_msg/n523 ,
         \u_msg/n522 , \u_msg/n521 , \u_msg/n520 , \u_msg/n519 , \u_msg/n518 ,
         \u_msg/n517 , \u_msg/n516 , \u_msg/n515 , \u_msg/n514 , \u_msg/n513 ,
         \u_msg/n512 , \u_msg/n511 , \u_msg/n510 , \u_msg/n509 , \u_msg/n508 ,
         \u_msg/n507 , \u_msg/n506 , \u_msg/n505 , \u_msg/n504 , \u_msg/n503 ,
         \u_msg/n502 , \u_msg/n501 , \u_msg/n500 , \u_msg/n499 , \u_msg/n498 ,
         \u_msg/n497 , \u_msg/n496 , \u_msg/n495 , \u_msg/n494 , \u_msg/n493 ,
         \u_msg/n492 , \u_msg/n491 , \u_msg/n490 , \u_msg/n489 , \u_msg/n488 ,
         \u_msg/n487 , \u_msg/n486 , \u_msg/n485 , \u_msg/n484 , \u_msg/n483 ,
         \u_msg/n482 , \u_msg/n481 , \u_msg/n480 , \u_msg/n479 , \u_msg/n478 ,
         \u_msg/n477 , \u_msg/n476 , \u_msg/n474 , \u_msg/n473 , \u_msg/n472 ,
         \u_msg/n471 , \u_msg/n470 , \u_msg/n469 , \u_msg/n468 , \u_msg/n467 ,
         \u_msg/n466 , \u_msg/n465 , \u_msg/n464 , \u_msg/n463 , \u_msg/N967 ,
         \u_msg/N813 , \u_msg/N812 , \u_msg/N811 , \u_msg/N810 , \u_msg/N809 ,
         \u_msg/N240 , \u_msg/N239 , \u_msg/N238 , \u_msg/N237 , \u_msg/N236 ,
         \u_msg/N226 , \u_msg/reg_addr[0] , \u_msg/reg_addr[1] ,
         \u_msg/reg_addr[6] , \u_msg/reg_addr[7] , \u_msg/reg_addr[8] ,
         \u_msg/reg_addr[9] , \u_msg/reg_addr[10] , \u_msg/reg_addr[11] ,
         \u_msg/reg_addr[12] , \u_msg/reg_addr[13] , \u_msg/reg_addr[14] ,
         \u_msg/reg_addr[15] , \u_msg/n227 ;
  wire   [15:0] reg_addr;
  wire   [31:0] reg_wdata;
  wire   [31:0] reg_rdata;
  wire   [7:0] tx_data;
  wire   [7:0] rx_data;
  wire   [31:0] \u_spi/cfg_dataout ;
  wire   [31:0] \u_spi/cfg_datain ;
  wire   [7:0] \u_spi/cfg_cs_byte ;
  wire   [4:0] \u_spi/cfg_sck_cs_period ;
  wire   [5:0] \u_spi/cfg_sck_period ;
  wire   [1:0] \u_spi/cfg_transfer_size ;
  wire   [1:0] \u_spi/cfg_op_type ;
  wire   [7:0] \u_spi/byte_out ;
  wire   [7:0] \u_spi/byte_in ;
  wire   [7:0] \u_spi/u_spi_if/so_reg ;
  wire   [3:0] \u_spi/u_spi_ctrl/spiif_cs ;
  wire   [5:0] \u_spi/u_spi_ctrl/sck_cnt ;
  wire   [2:0] \u_spi/u_spi_ctrl/byte_cnt ;
  wire   [5:0] \u_spi/u_spi_ctrl/clk_cnt ;
  wire   [1:0] \u_core/error_ind ;
  wire   [10:0] \u_core/u_clk_ctl/low_count ;
  wire   [10:0] \u_core/u_clk_ctl/high_count ;
  wire   [7:0] \u_core/u_txfsm/txdata ;
  wire   [2:0] \u_core/u_txfsm/txstate ;
  wire   [3:0] \u_core/u_txfsm/divcnt ;
  wire   [3:0] \u_core/u_rxfsm/rxpos ;
  wire   [2:0] \u_core/u_rxfsm/cnt ;
  wire   [2:0] \u_core/u_rxfsm/rxstate ;
  wire   [3:0] \u_msg/NextState ;
  wire   [4:0] \u_msg/TxMsgSize ;
  wire   [127:0] \u_msg/TxMsgBuf ;
  wire   [15:0] \u_msg/cmd ;
  wire   [4:0] \u_msg/RxMsgCnt ;
  wire   [3:0] \u_msg/State ;

  HB1xp67_ASAP7_75t_L U2 ( .A(n2), .Y(baud_clk_16x) );
  TIEHIx1_ASAP7_75t_L U3 ( .H(rx_ready) );
  HB1xp67_ASAP7_75t_L \u_spi/U3  ( .A(line_reset_n), .Y(\u_spi/n3 ) );
  HB1xp67_ASAP7_75t_L \u_spi/U2  ( .A(baud_clk_16x), .Y(\u_spi/n2 ) );
  TIELOx1_ASAP7_75t_L \u_spi/U1  ( .L(\u_spi/n1 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_if/U34  ( .A(\u_spi/cs_int_n ), .Y(
        \u_spi/u_spi_if/n12 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_if/U33  ( .A(\u_spi/shift_out ), .Y(
        \u_spi/u_spi_if/n10 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_if/U32  ( .A(\u_spi/u_spi_if/n1 ), .Y(
        \u_spi/u_spi_if/n8 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_if/U31  ( .A(\u_spi/n1 ), .Y(
        \u_spi/u_spi_if/n7 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_if/U30  ( .A(\u_spi/cfg_tgt_sel[0] ), .Y(
        \u_spi/u_spi_if/n6 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_spi_if/U29  ( .H(\u_spi/u_spi_if/n42 ) );
  NAND2xp5_ASAP7_75t_L \u_spi/u_spi_if/U24  ( .A(\u_spi/shift_in ), .B(
        \u_spi/sck_pe ), .Y(\u_spi/u_spi_if/n1 ) );
  NOR2xp33_ASAP7_75t_L \u_spi/u_spi_if/U22  ( .A(\u_spi/load_byte ), .B(
        \u_spi/shift_out ), .Y(\u_spi/u_spi_if/n5 ) );
  NOR2xp33_ASAP7_75t_L \u_spi/u_spi_if/U14  ( .A(\u_spi/u_spi_if/n5 ), .B(
        \u_spi/load_byte ), .Y(\u_spi/u_spi_if/n4 ) );
  HB1xp67_ASAP7_75t_L \u_spi/u_spi_if/U12  ( .A(\u_spi/n3 ), .Y(
        \u_spi/u_spi_if/n3 ) );
  HB1xp67_ASAP7_75t_L \u_spi/u_spi_if/U11  ( .A(\u_spi/n3 ), .Y(
        \u_spi/u_spi_if/n2 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_spi_if/U23  ( .A1(\u_spi/byte_out [0]), .A2(
        \u_spi/load_byte ), .B1(\u_spi/u_spi_if/so_reg [0]), .B2(
        \u_spi/u_spi_if/n5 ), .Y(\u_spi/u_spi_if/n41 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_spi_if/U13  ( .A1(\u_spi/u_spi_if/so_reg [7]), 
        .A2(\u_spi/u_spi_if/n10 ), .B1(so), .B2(\u_spi/shift_out ), .Y(
        \u_spi/u_spi_if/n25 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_spi_if/U10  ( .A1(si), .A2(\u_spi/u_spi_if/n1 ), .B1(\u_spi/byte_in [0]), .B2(\u_spi/u_spi_if/n8 ), .Y(\u_spi/u_spi_if/n23 )
         );
  OAI22xp5_ASAP7_75t_L \u_spi/u_spi_if/U9  ( .A1(\u_spi/byte_in [0]), .A2(
        \u_spi/u_spi_if/n1 ), .B1(\u_spi/byte_in [1]), .B2(\u_spi/u_spi_if/n8 ), .Y(\u_spi/u_spi_if/n21 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_spi_if/U8  ( .A1(\u_spi/byte_in [1]), .A2(
        \u_spi/u_spi_if/n1 ), .B1(\u_spi/byte_in [2]), .B2(\u_spi/u_spi_if/n8 ), .Y(\u_spi/u_spi_if/n19 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_spi_if/U7  ( .A1(\u_spi/byte_in [2]), .A2(
        \u_spi/u_spi_if/n1 ), .B1(\u_spi/byte_in [3]), .B2(\u_spi/u_spi_if/n8 ), .Y(\u_spi/u_spi_if/n17 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_spi_if/U6  ( .A1(\u_spi/byte_in [3]), .A2(
        \u_spi/u_spi_if/n1 ), .B1(\u_spi/byte_in [4]), .B2(\u_spi/u_spi_if/n8 ), .Y(\u_spi/u_spi_if/n15 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_spi_if/U5  ( .A1(\u_spi/byte_in [4]), .A2(
        \u_spi/u_spi_if/n1 ), .B1(\u_spi/byte_in [5]), .B2(\u_spi/u_spi_if/n8 ), .Y(\u_spi/u_spi_if/n13 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_spi_if/U4  ( .A1(\u_spi/byte_in [5]), .A2(
        \u_spi/u_spi_if/n1 ), .B1(\u_spi/byte_in [6]), .B2(\u_spi/u_spi_if/n8 ), .Y(\u_spi/u_spi_if/n11 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_spi_if/U3  ( .A1(\u_spi/byte_in [6]), .A2(
        \u_spi/u_spi_if/n1 ), .B1(\u_spi/byte_in [7]), .B2(\u_spi/u_spi_if/n8 ), .Y(\u_spi/u_spi_if/n9 ) );
  NAND3xp33_ASAP7_75t_L \u_spi/u_spi_if/U28  ( .A(\u_spi/u_spi_if/n7 ), .B(
        \u_spi/u_spi_if/n12 ), .C(\u_spi/u_spi_if/n6 ), .Y(cs_n[0]) );
  NAND3xp33_ASAP7_75t_L \u_spi/u_spi_if/U27  ( .A(\u_spi/u_spi_if/n7 ), .B(
        \u_spi/u_spi_if/n12 ), .C(\u_spi/cfg_tgt_sel[0] ), .Y(cs_n[1]) );
  NAND3xp33_ASAP7_75t_L \u_spi/u_spi_if/U26  ( .A(\u_spi/u_spi_if/n6 ), .B(
        \u_spi/u_spi_if/n12 ), .C(\u_spi/n1 ), .Y(cs_n[2]) );
  NAND3xp33_ASAP7_75t_L \u_spi/u_spi_if/U25  ( .A(\u_spi/cfg_tgt_sel[0] ), .B(
        \u_spi/u_spi_if/n12 ), .C(\u_spi/n1 ), .Y(cs_n[3]) );
  AOI222xp33_ASAP7_75t_L \u_spi/u_spi_if/U21  ( .A1(\u_spi/byte_out [1]), .A2(
        \u_spi/load_byte ), .B1(\u_spi/u_spi_if/so_reg [0]), .B2(
        \u_spi/u_spi_if/n4 ), .C1(\u_spi/u_spi_if/so_reg [1]), .C2(
        \u_spi/u_spi_if/n5 ), .Y(\u_spi/u_spi_if/n39 ) );
  AOI222xp33_ASAP7_75t_L \u_spi/u_spi_if/U20  ( .A1(\u_spi/byte_out [2]), .A2(
        \u_spi/load_byte ), .B1(\u_spi/u_spi_if/so_reg [1]), .B2(
        \u_spi/u_spi_if/n4 ), .C1(\u_spi/u_spi_if/so_reg [2]), .C2(
        \u_spi/u_spi_if/n5 ), .Y(\u_spi/u_spi_if/n37 ) );
  AOI222xp33_ASAP7_75t_L \u_spi/u_spi_if/U19  ( .A1(\u_spi/byte_out [3]), .A2(
        \u_spi/load_byte ), .B1(\u_spi/u_spi_if/so_reg [2]), .B2(
        \u_spi/u_spi_if/n4 ), .C1(\u_spi/u_spi_if/so_reg [3]), .C2(
        \u_spi/u_spi_if/n5 ), .Y(\u_spi/u_spi_if/n35 ) );
  AOI222xp33_ASAP7_75t_L \u_spi/u_spi_if/U18  ( .A1(\u_spi/byte_out [4]), .A2(
        \u_spi/load_byte ), .B1(\u_spi/u_spi_if/so_reg [3]), .B2(
        \u_spi/u_spi_if/n4 ), .C1(\u_spi/u_spi_if/so_reg [4]), .C2(
        \u_spi/u_spi_if/n5 ), .Y(\u_spi/u_spi_if/n33 ) );
  AOI222xp33_ASAP7_75t_L \u_spi/u_spi_if/U17  ( .A1(\u_spi/byte_out [5]), .A2(
        \u_spi/load_byte ), .B1(\u_spi/u_spi_if/so_reg [4]), .B2(
        \u_spi/u_spi_if/n4 ), .C1(\u_spi/u_spi_if/so_reg [5]), .C2(
        \u_spi/u_spi_if/n5 ), .Y(\u_spi/u_spi_if/n31 ) );
  AOI222xp33_ASAP7_75t_L \u_spi/u_spi_if/U16  ( .A1(\u_spi/byte_out [6]), .A2(
        \u_spi/load_byte ), .B1(\u_spi/u_spi_if/so_reg [5]), .B2(
        \u_spi/u_spi_if/n4 ), .C1(\u_spi/u_spi_if/n5 ), .C2(
        \u_spi/u_spi_if/so_reg [6]), .Y(\u_spi/u_spi_if/n29 ) );
  AOI222xp33_ASAP7_75t_L \u_spi/u_spi_if/U15  ( .A1(\u_spi/load_byte ), .A2(
        \u_spi/byte_out [7]), .B1(\u_spi/u_spi_if/so_reg [6]), .B2(
        \u_spi/u_spi_if/n4 ), .C1(\u_spi/u_spi_if/so_reg [7]), .C2(
        \u_spi/u_spi_if/n5 ), .Y(\u_spi/u_spi_if/n27 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_if/si_reg_reg[7]  ( .D(
        \u_spi/u_spi_if/n9 ), .CLK(\u_spi/n2 ), .SETN(\u_spi/u_spi_if/n3 ), 
        .RESETN(\u_spi/u_spi_if/n42 ), .QN(\u_spi/byte_in [7]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_if/si_reg_reg[6]  ( .D(
        \u_spi/u_spi_if/n11 ), .CLK(\u_spi/n2 ), .SETN(\u_spi/u_spi_if/n3 ), 
        .RESETN(\u_spi/u_spi_if/n42 ), .QN(\u_spi/byte_in [6]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_if/si_reg_reg[5]  ( .D(
        \u_spi/u_spi_if/n13 ), .CLK(\u_spi/n2 ), .SETN(\u_spi/u_spi_if/n3 ), 
        .RESETN(\u_spi/u_spi_if/n42 ), .QN(\u_spi/byte_in [5]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_if/si_reg_reg[4]  ( .D(
        \u_spi/u_spi_if/n15 ), .CLK(\u_spi/n2 ), .SETN(\u_spi/u_spi_if/n3 ), 
        .RESETN(\u_spi/u_spi_if/n42 ), .QN(\u_spi/byte_in [4]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_if/si_reg_reg[3]  ( .D(
        \u_spi/u_spi_if/n17 ), .CLK(\u_spi/n2 ), .SETN(\u_spi/u_spi_if/n3 ), 
        .RESETN(\u_spi/u_spi_if/n42 ), .QN(\u_spi/byte_in [3]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_if/si_reg_reg[2]  ( .D(
        \u_spi/u_spi_if/n19 ), .CLK(\u_spi/n2 ), .SETN(\u_spi/u_spi_if/n2 ), 
        .RESETN(\u_spi/u_spi_if/n42 ), .QN(\u_spi/byte_in [2]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_if/si_reg_reg[1]  ( .D(
        \u_spi/u_spi_if/n21 ), .CLK(\u_spi/n2 ), .SETN(\u_spi/u_spi_if/n2 ), 
        .RESETN(\u_spi/u_spi_if/n42 ), .QN(\u_spi/byte_in [1]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_if/si_reg_reg[0]  ( .D(
        \u_spi/u_spi_if/n23 ), .CLK(\u_spi/n2 ), .SETN(\u_spi/u_spi_if/n2 ), 
        .RESETN(\u_spi/u_spi_if/n42 ), .QN(\u_spi/byte_in [0]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_if/so_reg_inst  ( .D(
        \u_spi/u_spi_if/n25 ), .CLK(\u_spi/n2 ), .SETN(\u_spi/u_spi_if/n2 ), 
        .RESETN(\u_spi/u_spi_if/n42 ), .QN(so) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_if/so_reg_reg[7]  ( .D(
        \u_spi/u_spi_if/n27 ), .CLK(\u_spi/n2 ), .SETN(\u_spi/u_spi_if/n2 ), 
        .RESETN(\u_spi/u_spi_if/n42 ), .QN(\u_spi/u_spi_if/so_reg [7]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_if/so_reg_reg[6]  ( .D(
        \u_spi/u_spi_if/n29 ), .CLK(\u_spi/n2 ), .SETN(\u_spi/u_spi_if/n2 ), 
        .RESETN(\u_spi/u_spi_if/n42 ), .QN(\u_spi/u_spi_if/so_reg [6]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_if/so_reg_reg[5]  ( .D(
        \u_spi/u_spi_if/n31 ), .CLK(\u_spi/n2 ), .SETN(\u_spi/u_spi_if/n2 ), 
        .RESETN(\u_spi/u_spi_if/n42 ), .QN(\u_spi/u_spi_if/so_reg [5]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_if/so_reg_reg[4]  ( .D(
        \u_spi/u_spi_if/n33 ), .CLK(\u_spi/n2 ), .SETN(\u_spi/u_spi_if/n2 ), 
        .RESETN(\u_spi/u_spi_if/n42 ), .QN(\u_spi/u_spi_if/so_reg [4]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_if/so_reg_reg[3]  ( .D(
        \u_spi/u_spi_if/n35 ), .CLK(\u_spi/n2 ), .SETN(\u_spi/u_spi_if/n2 ), 
        .RESETN(\u_spi/u_spi_if/n42 ), .QN(\u_spi/u_spi_if/so_reg [3]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_if/so_reg_reg[2]  ( .D(
        \u_spi/u_spi_if/n37 ), .CLK(\u_spi/n2 ), .SETN(\u_spi/u_spi_if/n2 ), 
        .RESETN(\u_spi/u_spi_if/n42 ), .QN(\u_spi/u_spi_if/so_reg [2]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_if/so_reg_reg[1]  ( .D(
        \u_spi/u_spi_if/n39 ), .CLK(\u_spi/n2 ), .SETN(\u_spi/u_spi_if/n2 ), 
        .RESETN(\u_spi/u_spi_if/n42 ), .QN(\u_spi/u_spi_if/so_reg [1]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_if/so_reg_reg[0]  ( .D(
        \u_spi/u_spi_if/n41 ), .CLK(\u_spi/n2 ), .SETN(\u_spi/u_spi_if/n2 ), 
        .RESETN(\u_spi/u_spi_if/n42 ), .QN(\u_spi/u_spi_if/so_reg [0]) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U238  ( .A(
        \u_spi/u_spi_ctrl/byte_cnt [1]), .Y(\u_spi/u_spi_ctrl/n183 ) );
  NAND2xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U237  ( .A(
        \u_spi/u_spi_ctrl/byte_cnt [0]), .B(\u_spi/u_spi_ctrl/n183 ), .Y(
        \u_spi/u_spi_ctrl/n94 ) );
  NOR2xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U236  ( .A(
        \u_spi/u_spi_ctrl/byte_cnt [1]), .B(\u_spi/u_spi_ctrl/byte_cnt [0]), 
        .Y(\u_spi/u_spi_ctrl/n118 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U235  ( .A(
        \u_spi/u_spi_ctrl/byte_cnt [2]), .Y(\u_spi/u_spi_ctrl/n179 ) );
  AND2x2_ASAP7_75t_L \u_spi/u_spi_ctrl/U234  ( .A(\u_spi/u_spi_ctrl/n118 ), 
        .B(\u_spi/u_spi_ctrl/n179 ), .Y(\u_spi/u_spi_ctrl/n105 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U233  ( .A1(\u_spi/cfg_datain [16]), 
        .A2(\u_spi/u_spi_ctrl/n104 ), .B1(\u_spi/cfg_datain [24]), .B2(
        \u_spi/u_spi_ctrl/n105 ), .Y(\u_spi/u_spi_ctrl/n222 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U232  ( .A(
        \u_spi/u_spi_ctrl/byte_cnt [0]), .Y(\u_spi/u_spi_ctrl/n90 ) );
  NAND2xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U231  ( .A(
        \u_spi/u_spi_ctrl/byte_cnt [1]), .B(\u_spi/u_spi_ctrl/n90 ), .Y(
        \u_spi/u_spi_ctrl/n93 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U230  ( .A1(\u_spi/cfg_datain [0]), 
        .A2(\u_spi/u_spi_ctrl/n97 ), .B1(\u_spi/cfg_datain [8]), .B2(
        \u_spi/u_spi_ctrl/n103 ), .Y(\u_spi/u_spi_ctrl/n224 ) );
  NAND2xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U229  ( .A(\u_spi/u_spi_ctrl/n222 ), 
        .B(\u_spi/u_spi_ctrl/n224 ), .Y(\u_spi/byte_out [0]) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U228  ( .A1(\u_spi/cfg_datain [17]), 
        .A2(\u_spi/u_spi_ctrl/n104 ), .B1(\u_spi/cfg_datain [25]), .B2(
        \u_spi/u_spi_ctrl/n105 ), .Y(\u_spi/u_spi_ctrl/n219 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U227  ( .A1(\u_spi/cfg_datain [1]), 
        .A2(\u_spi/u_spi_ctrl/n97 ), .B1(\u_spi/cfg_datain [9]), .B2(
        \u_spi/u_spi_ctrl/n103 ), .Y(\u_spi/u_spi_ctrl/n220 ) );
  NAND2xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U226  ( .A(\u_spi/u_spi_ctrl/n219 ), 
        .B(\u_spi/u_spi_ctrl/n220 ), .Y(\u_spi/byte_out [1]) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U225  ( .A1(\u_spi/cfg_datain [18]), 
        .A2(\u_spi/u_spi_ctrl/n104 ), .B1(\u_spi/cfg_datain [26]), .B2(
        \u_spi/u_spi_ctrl/n105 ), .Y(\u_spi/u_spi_ctrl/n215 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U224  ( .A1(\u_spi/cfg_datain [2]), 
        .A2(\u_spi/u_spi_ctrl/n97 ), .B1(\u_spi/cfg_datain [10]), .B2(
        \u_spi/u_spi_ctrl/n103 ), .Y(\u_spi/u_spi_ctrl/n217 ) );
  NAND2xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U223  ( .A(\u_spi/u_spi_ctrl/n215 ), 
        .B(\u_spi/u_spi_ctrl/n217 ), .Y(\u_spi/byte_out [2]) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U222  ( .A1(\u_spi/cfg_datain [19]), 
        .A2(\u_spi/u_spi_ctrl/n104 ), .B1(\u_spi/cfg_datain [27]), .B2(
        \u_spi/u_spi_ctrl/n105 ), .Y(\u_spi/u_spi_ctrl/n211 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U221  ( .A1(\u_spi/cfg_datain [3]), 
        .A2(\u_spi/u_spi_ctrl/n97 ), .B1(\u_spi/cfg_datain [11]), .B2(
        \u_spi/u_spi_ctrl/n103 ), .Y(\u_spi/u_spi_ctrl/n213 ) );
  NAND2xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U220  ( .A(\u_spi/u_spi_ctrl/n211 ), 
        .B(\u_spi/u_spi_ctrl/n213 ), .Y(\u_spi/byte_out [3]) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U219  ( .A1(\u_spi/cfg_datain [20]), 
        .A2(\u_spi/u_spi_ctrl/n104 ), .B1(\u_spi/cfg_datain [28]), .B2(
        \u_spi/u_spi_ctrl/n105 ), .Y(\u_spi/u_spi_ctrl/n207 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U218  ( .A1(\u_spi/cfg_datain [4]), 
        .A2(\u_spi/u_spi_ctrl/n97 ), .B1(\u_spi/cfg_datain [12]), .B2(
        \u_spi/u_spi_ctrl/n103 ), .Y(\u_spi/u_spi_ctrl/n209 ) );
  NAND2xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U217  ( .A(\u_spi/u_spi_ctrl/n207 ), 
        .B(\u_spi/u_spi_ctrl/n209 ), .Y(\u_spi/byte_out [4]) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U216  ( .A1(\u_spi/cfg_datain [21]), 
        .A2(\u_spi/u_spi_ctrl/n104 ), .B1(\u_spi/cfg_datain [29]), .B2(
        \u_spi/u_spi_ctrl/n105 ), .Y(\u_spi/u_spi_ctrl/n203 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U215  ( .A1(\u_spi/cfg_datain [5]), 
        .A2(\u_spi/u_spi_ctrl/n97 ), .B1(\u_spi/cfg_datain [13]), .B2(
        \u_spi/u_spi_ctrl/n103 ), .Y(\u_spi/u_spi_ctrl/n205 ) );
  NAND2xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U214  ( .A(\u_spi/u_spi_ctrl/n203 ), 
        .B(\u_spi/u_spi_ctrl/n205 ), .Y(\u_spi/byte_out [5]) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U213  ( .A1(\u_spi/cfg_datain [22]), 
        .A2(\u_spi/u_spi_ctrl/n104 ), .B1(\u_spi/cfg_datain [30]), .B2(
        \u_spi/u_spi_ctrl/n105 ), .Y(\u_spi/u_spi_ctrl/n199 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U212  ( .A1(\u_spi/cfg_datain [6]), 
        .A2(\u_spi/u_spi_ctrl/n97 ), .B1(\u_spi/cfg_datain [14]), .B2(
        \u_spi/u_spi_ctrl/n103 ), .Y(\u_spi/u_spi_ctrl/n201 ) );
  NAND2xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U211  ( .A(\u_spi/u_spi_ctrl/n199 ), 
        .B(\u_spi/u_spi_ctrl/n201 ), .Y(\u_spi/byte_out [6]) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U210  ( .A1(\u_spi/cfg_datain [23]), 
        .A2(\u_spi/u_spi_ctrl/n104 ), .B1(\u_spi/cfg_datain [31]), .B2(
        \u_spi/u_spi_ctrl/n105 ), .Y(\u_spi/u_spi_ctrl/n195 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U209  ( .A1(\u_spi/cfg_datain [7]), 
        .A2(\u_spi/u_spi_ctrl/n97 ), .B1(\u_spi/cfg_datain [15]), .B2(
        \u_spi/u_spi_ctrl/n103 ), .Y(\u_spi/u_spi_ctrl/n197 ) );
  NAND2xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U208  ( .A(\u_spi/u_spi_ctrl/n195 ), 
        .B(\u_spi/u_spi_ctrl/n197 ), .Y(\u_spi/byte_out [7]) );
  NOR3xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U207  ( .A(
        \u_spi/u_spi_ctrl/sck_cnt [3]), .B(\u_spi/u_spi_ctrl/sck_cnt [5]), .C(
        \u_spi/u_spi_ctrl/sck_cnt [4]), .Y(\u_spi/u_spi_ctrl/n193 ) );
  AND4x1_ASAP7_75t_L \u_spi/u_spi_ctrl/U206  ( .A(
        \u_spi/u_spi_ctrl/sck_cnt [1]), .B(\u_spi/u_spi_ctrl/sck_cnt [0]), .C(
        \u_spi/u_spi_ctrl/sck_cnt [2]), .D(\u_spi/u_spi_ctrl/n193 ), .Y(
        \u_spi/u_spi_ctrl/n82 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U205  ( .A(
        \u_spi/u_spi_ctrl/spiif_cs [2]), .Y(\u_spi/u_spi_ctrl/n80 ) );
  NAND2xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U204  ( .A(
        \u_spi/u_spi_ctrl/spiif_cs [1]), .B(\u_spi/u_spi_ctrl/n80 ), .Y(
        \u_spi/u_spi_ctrl/n69 ) );
  AOI21xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U203  ( .A1(\u_spi/u_spi_ctrl/n82 ), 
        .A2(\u_spi/u_spi_ctrl/sck_ne ), .B(\u_spi/u_spi_ctrl/n69 ), .Y(
        \u_spi/u_spi_ctrl/n185 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U202  ( .A(
        \u_spi/u_spi_ctrl/spiif_cs [0]), .Y(\u_spi/u_spi_ctrl/n79 ) );
  NOR3xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U201  ( .A(
        \u_spi/u_spi_ctrl/spiif_cs [1]), .B(\u_spi/u_spi_ctrl/spiif_cs [2]), 
        .C(\u_spi/u_spi_ctrl/n79 ), .Y(\u_spi/u_spi_ctrl/n74 ) );
  NAND3xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U200  ( .A(\u_spi/u_spi_ctrl/n74 ), 
        .B(\u_spi/u_spi_ctrl/sck_ne ), .C(\u_spi/u_spi_ctrl/N109 ), .Y(
        \u_spi/u_spi_ctrl/n87 ) );
  NOR2xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U199  ( .A(\u_spi/cfg_op_type [0]), 
        .B(\u_spi/cfg_op_type [1]), .Y(\u_spi/u_spi_ctrl/n71 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U198  ( .A(\u_spi/u_spi_ctrl/n71 ), .Y(
        \u_spi/u_spi_ctrl/n191 ) );
  OAI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U197  ( .A1(
        \u_spi/u_spi_ctrl/spiif_cs [0]), .A2(\u_spi/u_spi_ctrl/n69 ), .B1(
        \u_spi/u_spi_ctrl/n87 ), .B2(\u_spi/u_spi_ctrl/n191 ), .Y(
        \u_spi/u_spi_ctrl/n84 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U196  ( .A(\u_spi/u_spi_ctrl/n84 ), .Y(
        \u_spi/u_spi_ctrl/n83 ) );
  NOR3xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U195  ( .A(
        \u_spi/u_spi_ctrl/spiif_cs [1]), .B(\u_spi/u_spi_ctrl/spiif_cs [2]), 
        .C(\u_spi/u_spi_ctrl/spiif_cs [0]), .Y(\u_spi/u_spi_ctrl/n58 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U194  ( .A(\u_spi/u_spi_ctrl/n58 ), .Y(
        \u_spi/u_spi_ctrl/n76 ) );
  NAND2xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U193  ( .A(\u_spi/u_spi_ctrl/n83 ), 
        .B(\u_spi/u_spi_ctrl/n76 ), .Y(\u_spi/u_spi_ctrl/n189 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U192  ( .A(\u_spi/u_spi_ctrl/n189 ), .Y(
        \u_spi/u_spi_ctrl/n187 ) );
  OAI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U191  ( .A1(\u_spi/u_spi_ctrl/n185 ), 
        .A2(\u_spi/u_spi_ctrl/n187 ), .B1(\u_spi/u_spi_ctrl/shift_enb ), .B2(
        \u_spi/u_spi_ctrl/n189 ), .Y(\u_spi/u_spi_ctrl/n117 ) );
  NOR3xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U190  ( .A(
        \u_spi/u_spi_ctrl/spiif_cs [0]), .B(\u_spi/u_spi_ctrl/spiif_cs [1]), 
        .C(\u_spi/u_spi_ctrl/n80 ), .Y(\u_spi/u_spi_ctrl/n108 ) );
  AND2x2_ASAP7_75t_L \u_spi/u_spi_ctrl/U189  ( .A(\u_spi/u_spi_ctrl/n108 ), 
        .B(\u_spi/u_spi_ctrl/N109 ), .Y(\u_spi/u_spi_ctrl/n57 ) );
  NAND2xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U188  ( .A(\u_spi/u_spi_ctrl/n57 ), 
        .B(\u_spi/u_spi_ctrl/sck_ne ), .Y(\u_spi/u_spi_ctrl/n75 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U187  ( .A(\u_spi/u_spi_ctrl/n75 ), .Y(
        \u_spi/u_spi_ctrl/n92 ) );
  XOR2xp5_ASAP7_75t_L \u_spi/u_spi_ctrl/U186  ( .A(\u_spi/u_spi_ctrl/n183 ), 
        .B(\u_spi/cfg_transfer_size [1]), .Y(\u_spi/u_spi_ctrl/n177 ) );
  XOR2xp5_ASAP7_75t_L \u_spi/u_spi_ctrl/U185  ( .A(\u_spi/u_spi_ctrl/n90 ), 
        .B(\u_spi/cfg_transfer_size [0]), .Y(\u_spi/u_spi_ctrl/n181 ) );
  NAND3xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U184  ( .A(\u_spi/u_spi_ctrl/n177 ), 
        .B(\u_spi/u_spi_ctrl/n179 ), .C(\u_spi/u_spi_ctrl/n181 ), .Y(
        \u_spi/u_spi_ctrl/n68 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U183  ( .A(\u_spi/u_spi_ctrl/n68 ), .Y(
        \u_spi/u_spi_ctrl/n95 ) );
  A2O1A1Ixp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U182  ( .A1(\u_spi/u_spi_ctrl/n92 ), .A2(\u_spi/u_spi_ctrl/n95 ), .B(\u_spi/u_spi_ctrl/n58 ), .C(
        \u_spi/u_spi_ctrl/n14 ), .Y(\u_spi/u_spi_ctrl/n175 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U181  ( .A(\u_spi/u_spi_ctrl/n175 ), .Y(
        \u_spi/u_spi_ctrl/n173 ) );
  OAI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U180  ( .A1(\u_spi/hware_op_done ), 
        .A2(\u_spi/u_spi_ctrl/n173 ), .B1(\u_spi/u_spi_ctrl/n108 ), .B2(
        \u_spi/u_spi_ctrl/n175 ), .Y(\u_spi/u_spi_ctrl/n119 ) );
  XNOR2xp5_ASAP7_75t_L \u_spi/u_spi_ctrl/U179  ( .A(\u_spi/cfg_sck_period [5]), 
        .B(\u_spi/u_spi_ctrl/clk_cnt [5]), .Y(\u_spi/u_spi_ctrl/n159 ) );
  XNOR2xp5_ASAP7_75t_L \u_spi/u_spi_ctrl/U178  ( .A(\u_spi/cfg_sck_period [3]), 
        .B(\u_spi/u_spi_ctrl/clk_cnt [3]), .Y(\u_spi/u_spi_ctrl/n161 ) );
  XNOR2xp5_ASAP7_75t_L \u_spi/u_spi_ctrl/U177  ( .A(\u_spi/cfg_sck_period [2]), 
        .B(\u_spi/u_spi_ctrl/clk_cnt [2]), .Y(\u_spi/u_spi_ctrl/n163 ) );
  XOR2xp5_ASAP7_75t_L \u_spi/u_spi_ctrl/U176  ( .A(
        \u_spi/u_spi_ctrl/clk_cnt [0]), .B(\u_spi/cfg_sck_period [0]), .Y(
        \u_spi/u_spi_ctrl/n167 ) );
  XOR2xp5_ASAP7_75t_L \u_spi/u_spi_ctrl/U175  ( .A(
        \u_spi/u_spi_ctrl/clk_cnt [1]), .B(\u_spi/cfg_sck_period [1]), .Y(
        \u_spi/u_spi_ctrl/n169 ) );
  XOR2xp5_ASAP7_75t_L \u_spi/u_spi_ctrl/U174  ( .A(
        \u_spi/u_spi_ctrl/clk_cnt [4]), .B(\u_spi/cfg_sck_period [4]), .Y(
        \u_spi/u_spi_ctrl/n171 ) );
  NOR3xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U173  ( .A(\u_spi/u_spi_ctrl/n167 ), 
        .B(\u_spi/u_spi_ctrl/n169 ), .C(\u_spi/u_spi_ctrl/n171 ), .Y(
        \u_spi/u_spi_ctrl/n165 ) );
  AND4x1_ASAP7_75t_L \u_spi/u_spi_ctrl/U172  ( .A(\u_spi/u_spi_ctrl/n159 ), 
        .B(\u_spi/u_spi_ctrl/n161 ), .C(\u_spi/u_spi_ctrl/n163 ), .D(
        \u_spi/u_spi_ctrl/n165 ), .Y(\u_spi/u_spi_ctrl/n50 ) );
  XNOR2xp5_ASAP7_75t_L \u_spi/u_spi_ctrl/U171  ( .A(\u_spi/cfg_sck_period [4]), 
        .B(\u_spi/u_spi_ctrl/clk_cnt [3]), .Y(\u_spi/u_spi_ctrl/n147 ) );
  XNOR2xp5_ASAP7_75t_L \u_spi/u_spi_ctrl/U170  ( .A(\u_spi/cfg_sck_period [1]), 
        .B(\u_spi/u_spi_ctrl/clk_cnt [0]), .Y(\u_spi/u_spi_ctrl/n149 ) );
  XNOR2xp5_ASAP7_75t_L \u_spi/u_spi_ctrl/U169  ( .A(\u_spi/cfg_sck_period [2]), 
        .B(\u_spi/u_spi_ctrl/clk_cnt [1]), .Y(\u_spi/u_spi_ctrl/n151 ) );
  XOR2xp5_ASAP7_75t_L \u_spi/u_spi_ctrl/U168  ( .A(
        \u_spi/u_spi_ctrl/clk_cnt [2]), .B(\u_spi/cfg_sck_period [3]), .Y(
        \u_spi/u_spi_ctrl/n155 ) );
  XOR2xp5_ASAP7_75t_L \u_spi/u_spi_ctrl/U167  ( .A(
        \u_spi/u_spi_ctrl/clk_cnt [4]), .B(\u_spi/cfg_sck_period [5]), .Y(
        \u_spi/u_spi_ctrl/n157 ) );
  NOR3xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U166  ( .A(\u_spi/u_spi_ctrl/n155 ), 
        .B(\u_spi/u_spi_ctrl/clk_cnt [5]), .C(\u_spi/u_spi_ctrl/n157 ), .Y(
        \u_spi/u_spi_ctrl/n153 ) );
  NAND4xp25_ASAP7_75t_L \u_spi/u_spi_ctrl/U165  ( .A(\u_spi/u_spi_ctrl/n147 ), 
        .B(\u_spi/u_spi_ctrl/n149 ), .C(\u_spi/u_spi_ctrl/n151 ), .D(
        \u_spi/u_spi_ctrl/n153 ), .Y(\u_spi/u_spi_ctrl/n145 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U164  ( .A(\u_spi/u_spi_ctrl/n145 ), .Y(
        \u_spi/u_spi_ctrl/n52 ) );
  OAI211xp5_ASAP7_75t_L \u_spi/u_spi_ctrl/U163  ( .A1(\u_spi/u_spi_ctrl/n50 ), 
        .A2(\u_spi/u_spi_ctrl/n52 ), .B(\u_spi/cfg_op_req ), .C(
        \u_spi/u_spi_ctrl/sck_out_en ), .Y(\u_spi/u_spi_ctrl/n143 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U162  ( .A(\u_spi/u_spi_ctrl/n143 ), .Y(
        \u_spi/u_spi_ctrl/n141 ) );
  AND2x2_ASAP7_75t_L \u_spi/u_spi_ctrl/U161  ( .A(\u_spi/u_spi_ctrl/n50 ), .B(
        \u_spi/u_spi_ctrl/n145 ), .Y(\u_spi/u_spi_ctrl/n53 ) );
  OAI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U160  ( .A1(sck), .A2(
        \u_spi/u_spi_ctrl/n141 ), .B1(\u_spi/u_spi_ctrl/n53 ), .B2(
        \u_spi/u_spi_ctrl/n143 ), .Y(\u_spi/u_spi_ctrl/n120 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U159  ( .A(\u_spi/u_spi_ctrl/sck_ne ), 
        .Y(\u_spi/u_spi_ctrl/n62 ) );
  OAI21xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U158  ( .A1(\u_spi/u_spi_ctrl/n62 ), 
        .A2(\u_spi/u_spi_ctrl/n69 ), .B(\u_spi/u_spi_ctrl/n76 ), .Y(
        \u_spi/u_spi_ctrl/n60 ) );
  OAI21xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U157  ( .A1(\u_spi/u_spi_ctrl/n82 ), 
        .A2(\u_spi/u_spi_ctrl/n69 ), .B(\u_spi/u_spi_ctrl/n60 ), .Y(
        \u_spi/u_spi_ctrl/n139 ) );
  OAI21xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U156  ( .A1(
        \u_spi/u_spi_ctrl/sck_out_en ), .A2(\u_spi/u_spi_ctrl/n60 ), .B(
        \u_spi/u_spi_ctrl/n139 ), .Y(\u_spi/u_spi_ctrl/n122 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U155  ( .A(\u_spi/u_spi_ctrl/n93 ), .Y(
        \u_spi/u_spi_ctrl/n113 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U154  ( .A(\u_spi/u_spi_ctrl/n94 ), .Y(
        \u_spi/u_spi_ctrl/n115 ) );
  NOR3xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U153  ( .A(\u_spi/u_spi_ctrl/n113 ), 
        .B(\u_spi/u_spi_ctrl/n115 ), .C(\u_spi/u_spi_ctrl/n118 ), .Y(
        \u_spi/u_spi_ctrl/n114 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U152  ( .A(\u_spi/u_spi_ctrl/n108 ), .Y(
        \u_spi/u_spi_ctrl/n67 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U151  ( .A(\u_spi/cfg_op_type [0]), .Y(
        \u_spi/u_spi_ctrl/n137 ) );
  NAND2xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U150  ( .A(\u_spi/u_spi_ctrl/n58 ), 
        .B(\u_spi/cfg_op_req ), .Y(\u_spi/u_spi_ctrl/n73 ) );
  OAI31xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U149  ( .A1(\u_spi/u_spi_ctrl/n137 ), 
        .A2(\u_spi/cfg_op_type [1]), .A3(\u_spi/u_spi_ctrl/n75 ), .B(
        \u_spi/u_spi_ctrl/n73 ), .Y(\u_spi/u_spi_ctrl/n112 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U148  ( .A(\u_spi/u_spi_ctrl/n112 ), .Y(
        \u_spi/u_spi_ctrl/n131 ) );
  NOR2xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U147  ( .A(\u_spi/u_spi_ctrl/n67 ), 
        .B(\u_spi/u_spi_ctrl/n131 ), .Y(\u_spi/u_spi_ctrl/n116 ) );
  AND2x2_ASAP7_75t_L \u_spi/u_spi_ctrl/U146  ( .A(\u_spi/u_spi_ctrl/n114 ), 
        .B(\u_spi/u_spi_ctrl/n116 ), .Y(\u_spi/u_spi_ctrl/n133 ) );
  OAI21xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U145  ( .A1(\u_spi/u_spi_ctrl/n114 ), 
        .A2(\u_spi/u_spi_ctrl/n67 ), .B(\u_spi/u_spi_ctrl/n112 ), .Y(
        \u_spi/u_spi_ctrl/n135 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U144  ( .A1(\u_spi/u_spi_ctrl/n133 ), 
        .A2(\u_spi/byte_in [1]), .B1(\u_spi/cfg_dataout [1]), .B2(
        \u_spi/u_spi_ctrl/n135 ), .Y(\u_spi/u_spi_ctrl/n124 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U143  ( .A1(\u_spi/u_spi_ctrl/n133 ), 
        .A2(\u_spi/byte_in [0]), .B1(\u_spi/cfg_dataout [0]), .B2(
        \u_spi/u_spi_ctrl/n135 ), .Y(\u_spi/u_spi_ctrl/n126 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U142  ( .A1(\u_spi/u_spi_ctrl/n133 ), 
        .A2(\u_spi/byte_in [2]), .B1(\u_spi/cfg_dataout [2]), .B2(
        \u_spi/u_spi_ctrl/n135 ), .Y(\u_spi/u_spi_ctrl/n128 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U141  ( .A1(\u_spi/u_spi_ctrl/n133 ), 
        .A2(\u_spi/byte_in [3]), .B1(\u_spi/cfg_dataout [3]), .B2(
        \u_spi/u_spi_ctrl/n135 ), .Y(\u_spi/u_spi_ctrl/n130 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U140  ( .A1(\u_spi/u_spi_ctrl/n133 ), 
        .A2(\u_spi/byte_in [4]), .B1(\u_spi/cfg_dataout [4]), .B2(
        \u_spi/u_spi_ctrl/n135 ), .Y(\u_spi/u_spi_ctrl/n132 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U139  ( .A1(\u_spi/u_spi_ctrl/n133 ), 
        .A2(\u_spi/byte_in [5]), .B1(\u_spi/cfg_dataout [5]), .B2(
        \u_spi/u_spi_ctrl/n135 ), .Y(\u_spi/u_spi_ctrl/n134 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U138  ( .A1(\u_spi/u_spi_ctrl/n133 ), 
        .A2(\u_spi/byte_in [6]), .B1(\u_spi/cfg_dataout [6]), .B2(
        \u_spi/u_spi_ctrl/n135 ), .Y(\u_spi/u_spi_ctrl/n136 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U137  ( .A1(\u_spi/u_spi_ctrl/n133 ), 
        .A2(\u_spi/byte_in [7]), .B1(\u_spi/cfg_dataout [7]), .B2(
        \u_spi/u_spi_ctrl/n135 ), .Y(\u_spi/u_spi_ctrl/n138 ) );
  AND2x2_ASAP7_75t_L \u_spi/u_spi_ctrl/U136  ( .A(\u_spi/u_spi_ctrl/n116 ), 
        .B(\u_spi/u_spi_ctrl/n113 ), .Y(\u_spi/u_spi_ctrl/n127 ) );
  O2A1O1Ixp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U135  ( .A1(
        \u_spi/u_spi_ctrl/n118 ), .A2(\u_spi/u_spi_ctrl/n114 ), .B(
        \u_spi/u_spi_ctrl/n108 ), .C(\u_spi/u_spi_ctrl/n131 ), .Y(
        \u_spi/u_spi_ctrl/n125 ) );
  OAI21xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U134  ( .A1(\u_spi/u_spi_ctrl/n67 ), 
        .A2(\u_spi/u_spi_ctrl/n94 ), .B(\u_spi/u_spi_ctrl/n125 ), .Y(
        \u_spi/u_spi_ctrl/n129 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U133  ( .A1(\u_spi/u_spi_ctrl/n127 ), 
        .A2(\u_spi/byte_in [0]), .B1(\u_spi/cfg_dataout [8]), .B2(
        \u_spi/u_spi_ctrl/n129 ), .Y(\u_spi/u_spi_ctrl/n140 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U132  ( .A1(\u_spi/u_spi_ctrl/n127 ), 
        .A2(\u_spi/byte_in [1]), .B1(\u_spi/cfg_dataout [9]), .B2(
        \u_spi/u_spi_ctrl/n129 ), .Y(\u_spi/u_spi_ctrl/n142 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U131  ( .A1(\u_spi/u_spi_ctrl/n127 ), 
        .A2(\u_spi/byte_in [2]), .B1(\u_spi/cfg_dataout [10]), .B2(
        \u_spi/u_spi_ctrl/n129 ), .Y(\u_spi/u_spi_ctrl/n144 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U130  ( .A1(\u_spi/u_spi_ctrl/n127 ), 
        .A2(\u_spi/byte_in [3]), .B1(\u_spi/cfg_dataout [11]), .B2(
        \u_spi/u_spi_ctrl/n129 ), .Y(\u_spi/u_spi_ctrl/n146 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U129  ( .A1(\u_spi/u_spi_ctrl/n127 ), 
        .A2(\u_spi/byte_in [4]), .B1(\u_spi/cfg_dataout [12]), .B2(
        \u_spi/u_spi_ctrl/n129 ), .Y(\u_spi/u_spi_ctrl/n148 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U128  ( .A1(\u_spi/u_spi_ctrl/n127 ), 
        .A2(\u_spi/byte_in [5]), .B1(\u_spi/cfg_dataout [13]), .B2(
        \u_spi/u_spi_ctrl/n129 ), .Y(\u_spi/u_spi_ctrl/n150 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U127  ( .A1(\u_spi/u_spi_ctrl/n127 ), 
        .A2(\u_spi/byte_in [6]), .B1(\u_spi/cfg_dataout [14]), .B2(
        \u_spi/u_spi_ctrl/n129 ), .Y(\u_spi/u_spi_ctrl/n152 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U126  ( .A1(\u_spi/u_spi_ctrl/n127 ), 
        .A2(\u_spi/byte_in [7]), .B1(\u_spi/cfg_dataout [15]), .B2(
        \u_spi/u_spi_ctrl/n129 ), .Y(\u_spi/u_spi_ctrl/n154 ) );
  AND2x2_ASAP7_75t_L \u_spi/u_spi_ctrl/U125  ( .A(\u_spi/u_spi_ctrl/n116 ), 
        .B(\u_spi/u_spi_ctrl/n115 ), .Y(\u_spi/u_spi_ctrl/n121 ) );
  OAI21xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U124  ( .A1(\u_spi/u_spi_ctrl/n67 ), 
        .A2(\u_spi/u_spi_ctrl/n93 ), .B(\u_spi/u_spi_ctrl/n125 ), .Y(
        \u_spi/u_spi_ctrl/n123 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U123  ( .A1(\u_spi/u_spi_ctrl/n121 ), 
        .A2(\u_spi/byte_in [0]), .B1(\u_spi/cfg_dataout [16]), .B2(
        \u_spi/u_spi_ctrl/n123 ), .Y(\u_spi/u_spi_ctrl/n156 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U122  ( .A1(\u_spi/u_spi_ctrl/n121 ), 
        .A2(\u_spi/byte_in [1]), .B1(\u_spi/cfg_dataout [17]), .B2(
        \u_spi/u_spi_ctrl/n123 ), .Y(\u_spi/u_spi_ctrl/n158 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U121  ( .A1(\u_spi/u_spi_ctrl/n121 ), 
        .A2(\u_spi/byte_in [2]), .B1(\u_spi/cfg_dataout [18]), .B2(
        \u_spi/u_spi_ctrl/n123 ), .Y(\u_spi/u_spi_ctrl/n160 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U120  ( .A1(\u_spi/u_spi_ctrl/n121 ), 
        .A2(\u_spi/byte_in [3]), .B1(\u_spi/cfg_dataout [19]), .B2(
        \u_spi/u_spi_ctrl/n123 ), .Y(\u_spi/u_spi_ctrl/n162 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U119  ( .A1(\u_spi/u_spi_ctrl/n121 ), 
        .A2(\u_spi/byte_in [4]), .B1(\u_spi/cfg_dataout [20]), .B2(
        \u_spi/u_spi_ctrl/n123 ), .Y(\u_spi/u_spi_ctrl/n164 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U118  ( .A1(\u_spi/u_spi_ctrl/n121 ), 
        .A2(\u_spi/byte_in [5]), .B1(\u_spi/cfg_dataout [21]), .B2(
        \u_spi/u_spi_ctrl/n123 ), .Y(\u_spi/u_spi_ctrl/n166 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U117  ( .A1(\u_spi/u_spi_ctrl/n121 ), 
        .A2(\u_spi/byte_in [6]), .B1(\u_spi/cfg_dataout [22]), .B2(
        \u_spi/u_spi_ctrl/n123 ), .Y(\u_spi/u_spi_ctrl/n168 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U116  ( .A1(\u_spi/u_spi_ctrl/n121 ), 
        .A2(\u_spi/byte_in [7]), .B1(\u_spi/cfg_dataout [23]), .B2(
        \u_spi/u_spi_ctrl/n123 ), .Y(\u_spi/u_spi_ctrl/n170 ) );
  AND2x2_ASAP7_75t_L \u_spi/u_spi_ctrl/U115  ( .A(\u_spi/u_spi_ctrl/n116 ), 
        .B(\u_spi/u_spi_ctrl/n118 ), .Y(\u_spi/u_spi_ctrl/n109 ) );
  NOR3xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U114  ( .A(\u_spi/u_spi_ctrl/n113 ), 
        .B(\u_spi/u_spi_ctrl/n114 ), .C(\u_spi/u_spi_ctrl/n115 ), .Y(
        \u_spi/u_spi_ctrl/n111 ) );
  OAI21xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U113  ( .A1(\u_spi/u_spi_ctrl/n111 ), 
        .A2(\u_spi/u_spi_ctrl/n67 ), .B(\u_spi/u_spi_ctrl/n112 ), .Y(
        \u_spi/u_spi_ctrl/n110 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U112  ( .A1(\u_spi/byte_in [0]), 
        .A2(\u_spi/u_spi_ctrl/n109 ), .B1(\u_spi/cfg_dataout [24]), .B2(
        \u_spi/u_spi_ctrl/n110 ), .Y(\u_spi/u_spi_ctrl/n172 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U111  ( .A1(\u_spi/byte_in [1]), 
        .A2(\u_spi/u_spi_ctrl/n109 ), .B1(\u_spi/cfg_dataout [25]), .B2(
        \u_spi/u_spi_ctrl/n110 ), .Y(\u_spi/u_spi_ctrl/n174 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U110  ( .A1(\u_spi/byte_in [2]), 
        .A2(\u_spi/u_spi_ctrl/n109 ), .B1(\u_spi/cfg_dataout [26]), .B2(
        \u_spi/u_spi_ctrl/n110 ), .Y(\u_spi/u_spi_ctrl/n176 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U109  ( .A1(\u_spi/byte_in [3]), 
        .A2(\u_spi/u_spi_ctrl/n109 ), .B1(\u_spi/cfg_dataout [27]), .B2(
        \u_spi/u_spi_ctrl/n110 ), .Y(\u_spi/u_spi_ctrl/n178 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U108  ( .A1(\u_spi/byte_in [4]), 
        .A2(\u_spi/u_spi_ctrl/n109 ), .B1(\u_spi/cfg_dataout [28]), .B2(
        \u_spi/u_spi_ctrl/n110 ), .Y(\u_spi/u_spi_ctrl/n180 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U107  ( .A1(\u_spi/byte_in [5]), 
        .A2(\u_spi/u_spi_ctrl/n109 ), .B1(\u_spi/cfg_dataout [29]), .B2(
        \u_spi/u_spi_ctrl/n110 ), .Y(\u_spi/u_spi_ctrl/n182 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U106  ( .A1(\u_spi/byte_in [6]), 
        .A2(\u_spi/u_spi_ctrl/n109 ), .B1(\u_spi/cfg_dataout [30]), .B2(
        \u_spi/u_spi_ctrl/n110 ), .Y(\u_spi/u_spi_ctrl/n184 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U105  ( .A1(\u_spi/byte_in [7]), 
        .A2(\u_spi/u_spi_ctrl/n109 ), .B1(\u_spi/cfg_dataout [31]), .B2(
        \u_spi/u_spi_ctrl/n110 ), .Y(\u_spi/u_spi_ctrl/n186 ) );
  OAI21xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U104  ( .A1(\u_spi/u_spi_ctrl/n74 ), 
        .A2(\u_spi/u_spi_ctrl/n108 ), .B(\u_spi/u_spi_ctrl/sck_ne ), .Y(
        \u_spi/u_spi_ctrl/n98 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U103  ( .A1(\u_spi/cfg_cs_byte [4]), 
        .A2(\u_spi/u_spi_ctrl/n104 ), .B1(\u_spi/cfg_cs_byte [6]), .B2(
        \u_spi/u_spi_ctrl/n105 ), .Y(\u_spi/u_spi_ctrl/n106 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U102  ( .A1(\u_spi/cfg_cs_byte [0]), 
        .A2(\u_spi/u_spi_ctrl/n97 ), .B1(\u_spi/cfg_cs_byte [2]), .B2(
        \u_spi/u_spi_ctrl/n103 ), .Y(\u_spi/u_spi_ctrl/n107 ) );
  AOI21xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U101  ( .A1(\u_spi/u_spi_ctrl/n106 ), 
        .A2(\u_spi/u_spi_ctrl/n107 ), .B(\u_spi/u_spi_ctrl/n67 ), .Y(
        \u_spi/u_spi_ctrl/n99 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U100  ( .A1(\u_spi/cfg_cs_byte [5]), 
        .A2(\u_spi/u_spi_ctrl/n104 ), .B1(\u_spi/cfg_cs_byte [7]), .B2(
        \u_spi/u_spi_ctrl/n105 ), .Y(\u_spi/u_spi_ctrl/n101 ) );
  AOI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U99  ( .A1(\u_spi/cfg_cs_byte [1]), 
        .A2(\u_spi/u_spi_ctrl/n97 ), .B1(\u_spi/cfg_cs_byte [3]), .B2(
        \u_spi/u_spi_ctrl/n103 ), .Y(\u_spi/u_spi_ctrl/n102 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U98  ( .A(\u_spi/u_spi_ctrl/n74 ), .Y(
        \u_spi/u_spi_ctrl/n72 ) );
  AOI21xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U97  ( .A1(\u_spi/u_spi_ctrl/n101 ), 
        .A2(\u_spi/u_spi_ctrl/n102 ), .B(\u_spi/u_spi_ctrl/n72 ), .Y(
        \u_spi/u_spi_ctrl/n100 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U96  ( .A(\u_spi/u_spi_ctrl/n98 ), .Y(
        \u_spi/u_spi_ctrl/n61 ) );
  OAI32xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U95  ( .A1(\u_spi/u_spi_ctrl/n98 ), 
        .A2(\u_spi/u_spi_ctrl/n99 ), .A3(\u_spi/u_spi_ctrl/n100 ), .B1(
        \u_spi/cs_int_n ), .B2(\u_spi/u_spi_ctrl/n61 ), .Y(
        \u_spi/u_spi_ctrl/n188 ) );
  NOR2xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U94  ( .A(\u_spi/u_spi_ctrl/n75 ), 
        .B(\u_spi/u_spi_ctrl/n95 ), .Y(\u_spi/u_spi_ctrl/n89 ) );
  NAND4xp25_ASAP7_75t_L \u_spi/u_spi_ctrl/U93  ( .A(
        \u_spi/u_spi_ctrl/byte_cnt [0]), .B(\u_spi/u_spi_ctrl/byte_cnt [1]), 
        .C(\u_spi/u_spi_ctrl/n92 ), .D(\u_spi/u_spi_ctrl/byte_cnt [2]), .Y(
        \u_spi/u_spi_ctrl/n96 ) );
  OAI211xp5_ASAP7_75t_L \u_spi/u_spi_ctrl/U92  ( .A1(
        \u_spi/u_spi_ctrl/byte_cnt [2]), .A2(\u_spi/u_spi_ctrl/n89 ), .B(
        \u_spi/u_spi_ctrl/n96 ), .C(\u_spi/u_spi_ctrl/n97 ), .Y(
        \u_spi/u_spi_ctrl/n190 ) );
  AOI21xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U91  ( .A1(\u_spi/u_spi_ctrl/n93 ), 
        .A2(\u_spi/u_spi_ctrl/n94 ), .B(\u_spi/u_spi_ctrl/n95 ), .Y(
        \u_spi/u_spi_ctrl/n91 ) );
  OAI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U90  ( .A1(\u_spi/u_spi_ctrl/n91 ), 
        .A2(\u_spi/u_spi_ctrl/n75 ), .B1(\u_spi/u_spi_ctrl/byte_cnt [1]), .B2(
        \u_spi/u_spi_ctrl/n92 ), .Y(\u_spi/u_spi_ctrl/n192 ) );
  OAI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U89  ( .A1(
        \u_spi/u_spi_ctrl/byte_cnt [0]), .A2(\u_spi/u_spi_ctrl/n89 ), .B1(
        \u_spi/u_spi_ctrl/n90 ), .B2(\u_spi/u_spi_ctrl/n75 ), .Y(
        \u_spi/u_spi_ctrl/n194 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U88  ( .A(\u_spi/u_spi_ctrl/n69 ), .Y(
        \u_spi/u_spi_ctrl/n81 ) );
  NAND4xp25_ASAP7_75t_L \u_spi/u_spi_ctrl/U87  ( .A(\u_spi/u_spi_ctrl/n82 ), 
        .B(\u_spi/u_spi_ctrl/spiif_cs [0]), .C(\u_spi/u_spi_ctrl/n81 ), .D(
        \u_spi/u_spi_ctrl/sck_ne ), .Y(\u_spi/u_spi_ctrl/n88 ) );
  OAI21xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U86  ( .A1(\u_spi/u_spi_ctrl/n71 ), 
        .A2(\u_spi/u_spi_ctrl/n87 ), .B(\u_spi/u_spi_ctrl/n88 ), .Y(
        \u_spi/u_spi_ctrl/n86 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U85  ( .A(\u_spi/u_spi_ctrl/n86 ), .Y(
        \u_spi/u_spi_ctrl/n85 ) );
  OAI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U84  ( .A1(\u_spi/u_spi_ctrl/n74 ), 
        .A2(\u_spi/u_spi_ctrl/n85 ), .B1(\u_spi/shift_in ), .B2(
        \u_spi/u_spi_ctrl/n86 ), .Y(\u_spi/u_spi_ctrl/n196 ) );
  OAI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U83  ( .A1(\u_spi/u_spi_ctrl/n74 ), 
        .A2(\u_spi/u_spi_ctrl/n83 ), .B1(\u_spi/load_byte ), .B2(
        \u_spi/u_spi_ctrl/n84 ), .Y(\u_spi/u_spi_ctrl/n198 ) );
  AO22x1_ASAP7_75t_L \u_spi/u_spi_ctrl/U82  ( .A1(\u_spi/u_spi_ctrl/n81 ), 
        .A2(\u_spi/u_spi_ctrl/n82 ), .B1(\u_spi/u_spi_ctrl/n74 ), .B2(
        \u_spi/u_spi_ctrl/N109 ), .Y(\u_spi/u_spi_ctrl/n59 ) );
  NOR4xp25_ASAP7_75t_L \u_spi/u_spi_ctrl/U81  ( .A(
        \u_spi/u_spi_ctrl/spiif_cs [1]), .B(\u_spi/cfg_op_req ), .C(
        \u_spi/u_spi_ctrl/n79 ), .D(\u_spi/u_spi_ctrl/n80 ), .Y(
        \u_spi/u_spi_ctrl/n78 ) );
  AOI21xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U80  ( .A1(\u_spi/u_spi_ctrl/sck_ne ), .A2(\u_spi/u_spi_ctrl/n59 ), .B(\u_spi/u_spi_ctrl/n78 ), .Y(
        \u_spi/u_spi_ctrl/n77 ) );
  NAND3xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U79  ( .A(\u_spi/u_spi_ctrl/n75 ), 
        .B(\u_spi/u_spi_ctrl/n76 ), .C(\u_spi/u_spi_ctrl/n77 ), .Y(
        \u_spi/u_spi_ctrl/n66 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U78  ( .A(\u_spi/u_spi_ctrl/n66 ), .Y(
        \u_spi/u_spi_ctrl/n64 ) );
  OAI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U77  ( .A1(\u_spi/u_spi_ctrl/n74 ), 
        .A2(\u_spi/u_spi_ctrl/n64 ), .B1(\u_spi/u_spi_ctrl/spiif_cs [1]), .B2(
        \u_spi/u_spi_ctrl/n66 ), .Y(\u_spi/u_spi_ctrl/n200 ) );
  OAI211xp5_ASAP7_75t_L \u_spi/u_spi_ctrl/U76  ( .A1(\u_spi/u_spi_ctrl/n71 ), 
        .A2(\u_spi/u_spi_ctrl/n72 ), .B(\u_spi/u_spi_ctrl/n73 ), .C(
        \u_spi/u_spi_ctrl/n67 ), .Y(\u_spi/u_spi_ctrl/n70 ) );
  OAI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U75  ( .A1(\u_spi/u_spi_ctrl/n64 ), 
        .A2(\u_spi/u_spi_ctrl/n70 ), .B1(\u_spi/u_spi_ctrl/spiif_cs [0]), .B2(
        \u_spi/u_spi_ctrl/n66 ), .Y(\u_spi/u_spi_ctrl/n202 ) );
  OAI21xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U74  ( .A1(\u_spi/u_spi_ctrl/n67 ), 
        .A2(\u_spi/u_spi_ctrl/n68 ), .B(\u_spi/u_spi_ctrl/n69 ), .Y(
        \u_spi/u_spi_ctrl/n65 ) );
  OAI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U73  ( .A1(\u_spi/u_spi_ctrl/n64 ), 
        .A2(\u_spi/u_spi_ctrl/n65 ), .B1(\u_spi/u_spi_ctrl/spiif_cs [2]), .B2(
        \u_spi/u_spi_ctrl/n66 ), .Y(\u_spi/u_spi_ctrl/n204 ) );
  NAND2xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U72  ( .A(
        \u_spi/u_spi_ctrl/clr_sck_cnt ), .B(\u_spi/u_spi_ctrl/sck_ne ), .Y(
        \u_spi/u_spi_ctrl/n63 ) );
  OAI221xp5_ASAP7_75t_L \u_spi/u_spi_ctrl/U71  ( .A1(\u_spi/u_spi_ctrl/sck_ne ), .A2(\u_spi/u_spi_ctrl/sck_cnt [4]), .B1(\u_spi/u_spi_ctrl/N77 ), .B2(
        \u_spi/u_spi_ctrl/n62 ), .C(\u_spi/u_spi_ctrl/n63 ), .Y(
        \u_spi/u_spi_ctrl/n206 ) );
  OAI221xp5_ASAP7_75t_L \u_spi/u_spi_ctrl/U70  ( .A1(\u_spi/u_spi_ctrl/sck_ne ), .A2(\u_spi/u_spi_ctrl/sck_cnt [3]), .B1(\u_spi/u_spi_ctrl/N76 ), .B2(
        \u_spi/u_spi_ctrl/n62 ), .C(\u_spi/u_spi_ctrl/n63 ), .Y(
        \u_spi/u_spi_ctrl/n208 ) );
  OAI221xp5_ASAP7_75t_L \u_spi/u_spi_ctrl/U69  ( .A1(\u_spi/u_spi_ctrl/sck_ne ), .A2(\u_spi/u_spi_ctrl/sck_cnt [2]), .B1(\u_spi/u_spi_ctrl/N75 ), .B2(
        \u_spi/u_spi_ctrl/n62 ), .C(\u_spi/u_spi_ctrl/n63 ), .Y(
        \u_spi/u_spi_ctrl/n210 ) );
  OAI221xp5_ASAP7_75t_L \u_spi/u_spi_ctrl/U68  ( .A1(\u_spi/u_spi_ctrl/sck_ne ), .A2(\u_spi/u_spi_ctrl/sck_cnt [1]), .B1(\u_spi/u_spi_ctrl/N74 ), .B2(
        \u_spi/u_spi_ctrl/n62 ), .C(\u_spi/u_spi_ctrl/n63 ), .Y(
        \u_spi/u_spi_ctrl/n212 ) );
  OAI221xp5_ASAP7_75t_L \u_spi/u_spi_ctrl/U67  ( .A1(\u_spi/u_spi_ctrl/sck_ne ), .A2(\u_spi/u_spi_ctrl/sck_cnt [0]), .B1(\u_spi/u_spi_ctrl/n46 ), .B2(
        \u_spi/u_spi_ctrl/n62 ), .C(\u_spi/u_spi_ctrl/n63 ), .Y(
        \u_spi/u_spi_ctrl/n214 ) );
  OAI221xp5_ASAP7_75t_L \u_spi/u_spi_ctrl/U66  ( .A1(\u_spi/u_spi_ctrl/sck_ne ), .A2(\u_spi/u_spi_ctrl/sck_cnt [5]), .B1(\u_spi/u_spi_ctrl/N78 ), .B2(
        \u_spi/u_spi_ctrl/n62 ), .C(\u_spi/u_spi_ctrl/n63 ), .Y(
        \u_spi/u_spi_ctrl/n216 ) );
  NOR2xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U65  ( .A(\u_spi/u_spi_ctrl/n60 ), 
        .B(\u_spi/u_spi_ctrl/n61 ), .Y(\u_spi/u_spi_ctrl/n54 ) );
  OR3x1_ASAP7_75t_L \u_spi/u_spi_ctrl/U64  ( .A(\u_spi/u_spi_ctrl/n57 ), .B(
        \u_spi/u_spi_ctrl/n58 ), .C(\u_spi/u_spi_ctrl/n59 ), .Y(
        \u_spi/u_spi_ctrl/n55 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U63  ( .A(\u_spi/u_spi_ctrl/n54 ), .Y(
        \u_spi/u_spi_ctrl/n56 ) );
  OAI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U62  ( .A1(\u_spi/u_spi_ctrl/n54 ), 
        .A2(\u_spi/u_spi_ctrl/n55 ), .B1(\u_spi/u_spi_ctrl/clr_sck_cnt ), .B2(
        \u_spi/u_spi_ctrl/n56 ), .Y(\u_spi/u_spi_ctrl/n218 ) );
  NAND2xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U61  ( .A(\u_spi/u_spi_ctrl/n53 ), 
        .B(\u_spi/cfg_op_req ), .Y(\u_spi/u_spi_ctrl/n221 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U60  ( .A(\u_spi/cfg_op_req ), .Y(
        \u_spi/u_spi_ctrl/n51 ) );
  NAND2xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U59  ( .A(\u_spi/cfg_op_req ), .B(
        \u_spi/u_spi_ctrl/n52 ), .Y(\u_spi/u_spi_ctrl/n235 ) );
  OAI21xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U58  ( .A1(\u_spi/u_spi_ctrl/n50 ), 
        .A2(\u_spi/u_spi_ctrl/n51 ), .B(\u_spi/u_spi_ctrl/n235 ), .Y(
        \u_spi/u_spi_ctrl/n49 ) );
  NAND2xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U57  ( .A(\u_spi/u_spi_ctrl/N38 ), 
        .B(\u_spi/u_spi_ctrl/n49 ), .Y(\u_spi/u_spi_ctrl/n223 ) );
  NAND2xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U56  ( .A(\u_spi/u_spi_ctrl/N39 ), 
        .B(\u_spi/u_spi_ctrl/n49 ), .Y(\u_spi/u_spi_ctrl/n225 ) );
  NAND2xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U55  ( .A(\u_spi/u_spi_ctrl/N40 ), 
        .B(\u_spi/u_spi_ctrl/n49 ), .Y(\u_spi/u_spi_ctrl/n227 ) );
  NAND2xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U54  ( .A(\u_spi/u_spi_ctrl/N41 ), 
        .B(\u_spi/u_spi_ctrl/n49 ), .Y(\u_spi/u_spi_ctrl/n229 ) );
  NAND2xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U53  ( .A(\u_spi/u_spi_ctrl/N42 ), 
        .B(\u_spi/u_spi_ctrl/n49 ), .Y(\u_spi/u_spi_ctrl/n231 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U52  ( .A(\u_spi/u_spi_ctrl/n49 ), .Y(
        \u_spi/u_spi_ctrl/n48 ) );
  NOR2xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U51  ( .A(\u_spi/u_spi_ctrl/N37 ), 
        .B(\u_spi/u_spi_ctrl/n48 ), .Y(\u_spi/u_spi_ctrl/n233 ) );
  AND2x2_ASAP7_75t_L \u_spi/u_spi_ctrl/U50  ( .A(\u_spi/u_spi_ctrl/sck_ne ), 
        .B(\u_spi/u_spi_ctrl/shift_enb ), .Y(\u_spi/shift_out ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U49  ( .A(\u_spi/cfg_sck_cs_period [1]), 
        .Y(\u_spi/u_spi_ctrl/n47 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U48  ( .A(\u_spi/u_spi_ctrl/sck_cnt [0]), 
        .Y(\u_spi/u_spi_ctrl/n46 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U47  ( .A(\u_spi/u_spi_ctrl/sck_cnt [1]), 
        .Y(\u_spi/u_spi_ctrl/n45 ) );
  AND5x1_ASAP7_75t_L \u_spi/u_spi_ctrl/U46  ( .A(\u_spi/u_spi_ctrl/n44 ), .B(
        \u_spi/u_spi_ctrl/n43 ), .C(\u_spi/u_spi_ctrl/n42 ), .D(
        \u_spi/u_spi_ctrl/n41 ), .E(\u_spi/u_spi_ctrl/n40 ), .Y(
        \u_spi/u_spi_ctrl/N109 ) );
  OAI22xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U45  ( .A1(\u_spi/u_spi_ctrl/n39 ), 
        .A2(\u_spi/u_spi_ctrl/n45 ), .B1(\u_spi/cfg_sck_cs_period [1]), .B2(
        \u_spi/u_spi_ctrl/n39 ), .Y(\u_spi/u_spi_ctrl/n40 ) );
  AND2x2_ASAP7_75t_L \u_spi/u_spi_ctrl/U44  ( .A(\u_spi/cfg_sck_cs_period [0]), 
        .B(\u_spi/u_spi_ctrl/n46 ), .Y(\u_spi/u_spi_ctrl/n39 ) );
  O2A1O1Ixp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U43  ( .A1(\u_spi/u_spi_ctrl/n38 ), 
        .A2(\u_spi/u_spi_ctrl/n47 ), .B(\u_spi/u_spi_ctrl/n37 ), .C(
        \u_spi/u_spi_ctrl/sck_cnt [5]), .Y(\u_spi/u_spi_ctrl/n41 ) );
  OR2x2_ASAP7_75t_L \u_spi/u_spi_ctrl/U42  ( .A(\u_spi/u_spi_ctrl/n38 ), .B(
        \u_spi/u_spi_ctrl/sck_cnt [1]), .Y(\u_spi/u_spi_ctrl/n37 ) );
  NOR2xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U41  ( .A(\u_spi/u_spi_ctrl/n46 ), 
        .B(\u_spi/cfg_sck_cs_period [0]), .Y(\u_spi/u_spi_ctrl/n38 ) );
  XNOR2xp5_ASAP7_75t_L \u_spi/u_spi_ctrl/U40  ( .A(
        \u_spi/cfg_sck_cs_period [4]), .B(\u_spi/u_spi_ctrl/sck_cnt [4]), .Y(
        \u_spi/u_spi_ctrl/n42 ) );
  XNOR2xp5_ASAP7_75t_L \u_spi/u_spi_ctrl/U39  ( .A(
        \u_spi/cfg_sck_cs_period [2]), .B(\u_spi/u_spi_ctrl/sck_cnt [2]), .Y(
        \u_spi/u_spi_ctrl/n43 ) );
  XNOR2xp5_ASAP7_75t_L \u_spi/u_spi_ctrl/U38  ( .A(
        \u_spi/cfg_sck_cs_period [3]), .B(\u_spi/u_spi_ctrl/sck_cnt [3]), .Y(
        \u_spi/u_spi_ctrl/n44 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U37  ( .A(\u_spi/u_spi_ctrl/n32 ), .Y(
        \u_spi/u_spi_ctrl/N77 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U36  ( .A(\u_spi/u_spi_ctrl/n31 ), .Y(
        \u_spi/u_spi_ctrl/n36 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U35  ( .A(\u_spi/u_spi_ctrl/n30 ), .Y(
        \u_spi/u_spi_ctrl/N76 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U34  ( .A(\u_spi/u_spi_ctrl/n29 ), .Y(
        \u_spi/u_spi_ctrl/n35 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U33  ( .A(\u_spi/u_spi_ctrl/n28 ), .Y(
        \u_spi/u_spi_ctrl/N75 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U32  ( .A(\u_spi/u_spi_ctrl/n27 ), .Y(
        \u_spi/u_spi_ctrl/n34 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U31  ( .A(\u_spi/u_spi_ctrl/n26 ), .Y(
        \u_spi/u_spi_ctrl/N74 ) );
  XNOR2xp5_ASAP7_75t_L \u_spi/u_spi_ctrl/U30  ( .A(\u_spi/u_spi_ctrl/n33 ), 
        .B(\u_spi/u_spi_ctrl/sck_cnt [5]), .Y(\u_spi/u_spi_ctrl/N78 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U29  ( .A(\u_spi/u_spi_ctrl/clk_cnt [0]), 
        .Y(\u_spi/u_spi_ctrl/N37 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U28  ( .A(\u_spi/u_spi_ctrl/n21 ), .Y(
        \u_spi/u_spi_ctrl/N41 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U27  ( .A(\u_spi/u_spi_ctrl/n20 ), .Y(
        \u_spi/u_spi_ctrl/n25 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U26  ( .A(\u_spi/u_spi_ctrl/n19 ), .Y(
        \u_spi/u_spi_ctrl/N40 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U25  ( .A(\u_spi/u_spi_ctrl/n18 ), .Y(
        \u_spi/u_spi_ctrl/n24 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U24  ( .A(\u_spi/u_spi_ctrl/n17 ), .Y(
        \u_spi/u_spi_ctrl/N39 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U23  ( .A(\u_spi/u_spi_ctrl/n16 ), .Y(
        \u_spi/u_spi_ctrl/n23 ) );
  INVx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U22  ( .A(\u_spi/u_spi_ctrl/n15 ), .Y(
        \u_spi/u_spi_ctrl/N38 ) );
  XNOR2xp5_ASAP7_75t_L \u_spi/u_spi_ctrl/U21  ( .A(\u_spi/u_spi_ctrl/n22 ), 
        .B(\u_spi/u_spi_ctrl/clk_cnt [5]), .Y(\u_spi/u_spi_ctrl/N42 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_spi_ctrl/U20  ( .H(\u_spi/u_spi_ctrl/n234 ) );
  NOR2xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U19  ( .A(\u_spi/u_spi_ctrl/n94 ), 
        .B(\u_spi/u_spi_ctrl/byte_cnt [2]), .Y(\u_spi/u_spi_ctrl/n104 ) );
  NOR2xp33_ASAP7_75t_L \u_spi/u_spi_ctrl/U18  ( .A(\u_spi/u_spi_ctrl/n93 ), 
        .B(\u_spi/u_spi_ctrl/byte_cnt [2]), .Y(\u_spi/u_spi_ctrl/n103 ) );
  HB1xp67_ASAP7_75t_L \u_spi/u_spi_ctrl/U17  ( .A(\u_spi/n3 ), .Y(
        \u_spi/u_spi_ctrl/n9 ) );
  HB1xp67_ASAP7_75t_L \u_spi/u_spi_ctrl/U16  ( .A(\u_spi/n3 ), .Y(
        \u_spi/u_spi_ctrl/n8 ) );
  OAI21xp5_ASAP7_75t_L \u_spi/u_spi_ctrl/U15  ( .A1(\u_spi/u_spi_ctrl/n183 ), 
        .A2(\u_spi/u_spi_ctrl/n90 ), .B(\u_spi/u_spi_ctrl/n179 ), .Y(
        \u_spi/u_spi_ctrl/n97 ) );
  HB1xp67_ASAP7_75t_L \u_spi/u_spi_ctrl/U14  ( .A(\u_spi/u_spi_ctrl/n9 ), .Y(
        \u_spi/u_spi_ctrl/n14 ) );
  HB1xp67_ASAP7_75t_L \u_spi/u_spi_ctrl/U13  ( .A(\u_spi/u_spi_ctrl/n9 ), .Y(
        \u_spi/u_spi_ctrl/n13 ) );
  HB1xp67_ASAP7_75t_L \u_spi/u_spi_ctrl/U12  ( .A(\u_spi/u_spi_ctrl/n8 ), .Y(
        \u_spi/u_spi_ctrl/n10 ) );
  HB1xp67_ASAP7_75t_L \u_spi/u_spi_ctrl/U11  ( .A(\u_spi/u_spi_ctrl/n8 ), .Y(
        \u_spi/u_spi_ctrl/n12 ) );
  HB1xp67_ASAP7_75t_L \u_spi/u_spi_ctrl/U10  ( .A(\u_spi/u_spi_ctrl/n8 ), .Y(
        \u_spi/u_spi_ctrl/n11 ) );
  HB1xp67_ASAP7_75t_L \u_spi/u_spi_ctrl/U9  ( .A(\u_spi/n2 ), .Y(
        \u_spi/u_spi_ctrl/n2 ) );
  HB1xp67_ASAP7_75t_L \u_spi/u_spi_ctrl/U8  ( .A(\u_spi/n2 ), .Y(
        \u_spi/u_spi_ctrl/n1 ) );
  HB1xp67_ASAP7_75t_L \u_spi/u_spi_ctrl/U7  ( .A(\u_spi/u_spi_ctrl/n2 ), .Y(
        \u_spi/u_spi_ctrl/n7 ) );
  HB1xp67_ASAP7_75t_L \u_spi/u_spi_ctrl/U6  ( .A(\u_spi/u_spi_ctrl/n2 ), .Y(
        \u_spi/u_spi_ctrl/n6 ) );
  HB1xp67_ASAP7_75t_L \u_spi/u_spi_ctrl/U5  ( .A(\u_spi/u_spi_ctrl/n1 ), .Y(
        \u_spi/u_spi_ctrl/n5 ) );
  HB1xp67_ASAP7_75t_L \u_spi/u_spi_ctrl/U4  ( .A(\u_spi/u_spi_ctrl/n1 ), .Y(
        \u_spi/u_spi_ctrl/n4 ) );
  HB1xp67_ASAP7_75t_L \u_spi/u_spi_ctrl/U3  ( .A(\u_spi/u_spi_ctrl/n1 ), .Y(
        \u_spi/u_spi_ctrl/n3 ) );
  HAxp5_ASAP7_75t_L \u_spi/u_spi_ctrl/r121/U1_1_4  ( .A(
        \u_spi/u_spi_ctrl/clk_cnt [4]), .B(\u_spi/u_spi_ctrl/n25 ), .CON(
        \u_spi/u_spi_ctrl/n22 ), .SN(\u_spi/u_spi_ctrl/n21 ) );
  HAxp5_ASAP7_75t_L \u_spi/u_spi_ctrl/r121/U1_1_3  ( .A(
        \u_spi/u_spi_ctrl/clk_cnt [3]), .B(\u_spi/u_spi_ctrl/n24 ), .CON(
        \u_spi/u_spi_ctrl/n20 ), .SN(\u_spi/u_spi_ctrl/n19 ) );
  HAxp5_ASAP7_75t_L \u_spi/u_spi_ctrl/r121/U1_1_2  ( .A(
        \u_spi/u_spi_ctrl/clk_cnt [2]), .B(\u_spi/u_spi_ctrl/n23 ), .CON(
        \u_spi/u_spi_ctrl/n18 ), .SN(\u_spi/u_spi_ctrl/n17 ) );
  HAxp5_ASAP7_75t_L \u_spi/u_spi_ctrl/r121/U1_1_1  ( .A(
        \u_spi/u_spi_ctrl/clk_cnt [1]), .B(\u_spi/u_spi_ctrl/clk_cnt [0]), 
        .CON(\u_spi/u_spi_ctrl/n16 ), .SN(\u_spi/u_spi_ctrl/n15 ) );
  HAxp5_ASAP7_75t_L \u_spi/u_spi_ctrl/add_198/U1_1_4  ( .A(
        \u_spi/u_spi_ctrl/sck_cnt [4]), .B(\u_spi/u_spi_ctrl/n36 ), .CON(
        \u_spi/u_spi_ctrl/n33 ), .SN(\u_spi/u_spi_ctrl/n32 ) );
  HAxp5_ASAP7_75t_L \u_spi/u_spi_ctrl/add_198/U1_1_3  ( .A(
        \u_spi/u_spi_ctrl/sck_cnt [3]), .B(\u_spi/u_spi_ctrl/n35 ), .CON(
        \u_spi/u_spi_ctrl/n31 ), .SN(\u_spi/u_spi_ctrl/n30 ) );
  HAxp5_ASAP7_75t_L \u_spi/u_spi_ctrl/add_198/U1_1_2  ( .A(
        \u_spi/u_spi_ctrl/sck_cnt [2]), .B(\u_spi/u_spi_ctrl/n34 ), .CON(
        \u_spi/u_spi_ctrl/n29 ), .SN(\u_spi/u_spi_ctrl/n28 ) );
  HAxp5_ASAP7_75t_L \u_spi/u_spi_ctrl/add_198/U1_1_1  ( .A(
        \u_spi/u_spi_ctrl/sck_cnt [1]), .B(\u_spi/u_spi_ctrl/sck_cnt [0]), 
        .CON(\u_spi/u_spi_ctrl/n27 ), .SN(\u_spi/u_spi_ctrl/n26 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/shift_enb_reg  ( .D(
        \u_spi/u_spi_ctrl/n117 ), .CLK(\u_spi/u_spi_ctrl/n3 ), .SETN(
        \u_spi/u_spi_ctrl/n14 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/u_spi_ctrl/shift_enb ) );
  DFFHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/op_done_reg  ( .D(
        \u_spi/u_spi_ctrl/n119 ), .CLK(\u_spi/u_spi_ctrl/n3 ), .QN(
        \u_spi/hware_op_done ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/sck_int_reg  ( .D(
        \u_spi/u_spi_ctrl/n120 ), .CLK(\u_spi/u_spi_ctrl/n7 ), .SETN(
        \u_spi/u_spi_ctrl/n14 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(sck) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/sck_out_en_reg  ( .D(
        \u_spi/u_spi_ctrl/n122 ), .CLK(\u_spi/u_spi_ctrl/n7 ), .SETN(
        \u_spi/u_spi_ctrl/n14 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/u_spi_ctrl/sck_out_en ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/cfg_dataout_reg[1]  ( .D(
        \u_spi/u_spi_ctrl/n124 ), .CLK(\u_spi/u_spi_ctrl/n7 ), .SETN(
        \u_spi/u_spi_ctrl/n14 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/cfg_dataout [1]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/cfg_dataout_reg[0]  ( .D(
        \u_spi/u_spi_ctrl/n126 ), .CLK(\u_spi/u_spi_ctrl/n7 ), .SETN(
        \u_spi/u_spi_ctrl/n14 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/cfg_dataout [0]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/cfg_dataout_reg[2]  ( .D(
        \u_spi/u_spi_ctrl/n128 ), .CLK(\u_spi/u_spi_ctrl/n7 ), .SETN(
        \u_spi/u_spi_ctrl/n14 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/cfg_dataout [2]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/cfg_dataout_reg[3]  ( .D(
        \u_spi/u_spi_ctrl/n130 ), .CLK(\u_spi/u_spi_ctrl/n7 ), .SETN(
        \u_spi/u_spi_ctrl/n14 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/cfg_dataout [3]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/cfg_dataout_reg[4]  ( .D(
        \u_spi/u_spi_ctrl/n132 ), .CLK(\u_spi/u_spi_ctrl/n7 ), .SETN(
        \u_spi/u_spi_ctrl/n14 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/cfg_dataout [4]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/cfg_dataout_reg[5]  ( .D(
        \u_spi/u_spi_ctrl/n134 ), .CLK(\u_spi/u_spi_ctrl/n7 ), .SETN(
        \u_spi/u_spi_ctrl/n13 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/cfg_dataout [5]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/cfg_dataout_reg[6]  ( .D(
        \u_spi/u_spi_ctrl/n136 ), .CLK(\u_spi/u_spi_ctrl/n6 ), .SETN(
        \u_spi/u_spi_ctrl/n13 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/cfg_dataout [6]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/cfg_dataout_reg[7]  ( .D(
        \u_spi/u_spi_ctrl/n138 ), .CLK(\u_spi/u_spi_ctrl/n6 ), .SETN(
        \u_spi/u_spi_ctrl/n13 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/cfg_dataout [7]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/cfg_dataout_reg[8]  ( .D(
        \u_spi/u_spi_ctrl/n140 ), .CLK(\u_spi/u_spi_ctrl/n6 ), .SETN(
        \u_spi/u_spi_ctrl/n13 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/cfg_dataout [8]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/cfg_dataout_reg[9]  ( .D(
        \u_spi/u_spi_ctrl/n142 ), .CLK(\u_spi/u_spi_ctrl/n6 ), .SETN(
        \u_spi/u_spi_ctrl/n13 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/cfg_dataout [9]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/cfg_dataout_reg[10]  ( .D(
        \u_spi/u_spi_ctrl/n144 ), .CLK(\u_spi/u_spi_ctrl/n6 ), .SETN(
        \u_spi/u_spi_ctrl/n13 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/cfg_dataout [10]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/cfg_dataout_reg[11]  ( .D(
        \u_spi/u_spi_ctrl/n146 ), .CLK(\u_spi/u_spi_ctrl/n6 ), .SETN(
        \u_spi/u_spi_ctrl/n13 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/cfg_dataout [11]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/cfg_dataout_reg[12]  ( .D(
        \u_spi/u_spi_ctrl/n148 ), .CLK(\u_spi/u_spi_ctrl/n6 ), .SETN(
        \u_spi/u_spi_ctrl/n13 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/cfg_dataout [12]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/cfg_dataout_reg[13]  ( .D(
        \u_spi/u_spi_ctrl/n150 ), .CLK(\u_spi/u_spi_ctrl/n6 ), .SETN(
        \u_spi/u_spi_ctrl/n13 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/cfg_dataout [13]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/cfg_dataout_reg[14]  ( .D(
        \u_spi/u_spi_ctrl/n152 ), .CLK(\u_spi/u_spi_ctrl/n6 ), .SETN(
        \u_spi/u_spi_ctrl/n13 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/cfg_dataout [14]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/cfg_dataout_reg[15]  ( .D(
        \u_spi/u_spi_ctrl/n154 ), .CLK(\u_spi/u_spi_ctrl/n6 ), .SETN(
        \u_spi/u_spi_ctrl/n13 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/cfg_dataout [15]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/cfg_dataout_reg[16]  ( .D(
        \u_spi/u_spi_ctrl/n156 ), .CLK(\u_spi/u_spi_ctrl/n6 ), .SETN(
        \u_spi/u_spi_ctrl/n13 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/cfg_dataout [16]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/cfg_dataout_reg[17]  ( .D(
        \u_spi/u_spi_ctrl/n158 ), .CLK(\u_spi/u_spi_ctrl/n6 ), .SETN(
        \u_spi/u_spi_ctrl/n12 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/cfg_dataout [17]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/cfg_dataout_reg[18]  ( .D(
        \u_spi/u_spi_ctrl/n160 ), .CLK(\u_spi/u_spi_ctrl/n6 ), .SETN(
        \u_spi/u_spi_ctrl/n12 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/cfg_dataout [18]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/cfg_dataout_reg[19]  ( .D(
        \u_spi/u_spi_ctrl/n162 ), .CLK(\u_spi/u_spi_ctrl/n5 ), .SETN(
        \u_spi/u_spi_ctrl/n12 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/cfg_dataout [19]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/cfg_dataout_reg[20]  ( .D(
        \u_spi/u_spi_ctrl/n164 ), .CLK(\u_spi/u_spi_ctrl/n5 ), .SETN(
        \u_spi/u_spi_ctrl/n12 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/cfg_dataout [20]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/cfg_dataout_reg[21]  ( .D(
        \u_spi/u_spi_ctrl/n166 ), .CLK(\u_spi/u_spi_ctrl/n5 ), .SETN(
        \u_spi/u_spi_ctrl/n12 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/cfg_dataout [21]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/cfg_dataout_reg[22]  ( .D(
        \u_spi/u_spi_ctrl/n168 ), .CLK(\u_spi/u_spi_ctrl/n5 ), .SETN(
        \u_spi/u_spi_ctrl/n12 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/cfg_dataout [22]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/cfg_dataout_reg[23]  ( .D(
        \u_spi/u_spi_ctrl/n170 ), .CLK(\u_spi/u_spi_ctrl/n5 ), .SETN(
        \u_spi/u_spi_ctrl/n12 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/cfg_dataout [23]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/cfg_dataout_reg[24]  ( .D(
        \u_spi/u_spi_ctrl/n172 ), .CLK(\u_spi/u_spi_ctrl/n5 ), .SETN(
        \u_spi/u_spi_ctrl/n12 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/cfg_dataout [24]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/cfg_dataout_reg[25]  ( .D(
        \u_spi/u_spi_ctrl/n174 ), .CLK(\u_spi/u_spi_ctrl/n5 ), .SETN(
        \u_spi/u_spi_ctrl/n12 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/cfg_dataout [25]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/cfg_dataout_reg[26]  ( .D(
        \u_spi/u_spi_ctrl/n176 ), .CLK(\u_spi/u_spi_ctrl/n5 ), .SETN(
        \u_spi/u_spi_ctrl/n12 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/cfg_dataout [26]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/cfg_dataout_reg[27]  ( .D(
        \u_spi/u_spi_ctrl/n178 ), .CLK(\u_spi/u_spi_ctrl/n5 ), .SETN(
        \u_spi/u_spi_ctrl/n12 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/cfg_dataout [27]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/cfg_dataout_reg[28]  ( .D(
        \u_spi/u_spi_ctrl/n180 ), .CLK(\u_spi/u_spi_ctrl/n5 ), .SETN(
        \u_spi/u_spi_ctrl/n11 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/cfg_dataout [28]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/cfg_dataout_reg[29]  ( .D(
        \u_spi/u_spi_ctrl/n182 ), .CLK(\u_spi/u_spi_ctrl/n5 ), .SETN(
        \u_spi/u_spi_ctrl/n11 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/cfg_dataout [29]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/cfg_dataout_reg[30]  ( .D(
        \u_spi/u_spi_ctrl/n184 ), .CLK(\u_spi/u_spi_ctrl/n5 ), .SETN(
        \u_spi/u_spi_ctrl/n11 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/cfg_dataout [30]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/cfg_dataout_reg[31]  ( .D(
        \u_spi/u_spi_ctrl/n186 ), .CLK(\u_spi/u_spi_ctrl/n4 ), .SETN(
        \u_spi/u_spi_ctrl/n11 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/cfg_dataout [31]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/cs_int_n_reg  ( .D(
        \u_spi/u_spi_ctrl/n188 ), .CLK(\u_spi/u_spi_ctrl/n4 ), .SETN(
        \u_spi/u_spi_ctrl/n234 ), .RESETN(\u_spi/u_spi_ctrl/n14 ), .QN(
        \u_spi/cs_int_n ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/byte_cnt_reg[2]  ( .D(
        \u_spi/u_spi_ctrl/n190 ), .CLK(\u_spi/u_spi_ctrl/n4 ), .SETN(
        \u_spi/u_spi_ctrl/n11 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/u_spi_ctrl/byte_cnt [2]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/byte_cnt_reg[1]  ( .D(
        \u_spi/u_spi_ctrl/n192 ), .CLK(\u_spi/u_spi_ctrl/n4 ), .SETN(
        \u_spi/u_spi_ctrl/n11 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/u_spi_ctrl/byte_cnt [1]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/byte_cnt_reg[0]  ( .D(
        \u_spi/u_spi_ctrl/n194 ), .CLK(\u_spi/u_spi_ctrl/n4 ), .SETN(
        \u_spi/u_spi_ctrl/n11 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/u_spi_ctrl/byte_cnt [0]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/shift_in_reg  ( .D(
        \u_spi/u_spi_ctrl/n196 ), .CLK(\u_spi/u_spi_ctrl/n4 ), .SETN(
        \u_spi/u_spi_ctrl/n11 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/shift_in ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/load_byte_reg  ( .D(
        \u_spi/u_spi_ctrl/n198 ), .CLK(\u_spi/u_spi_ctrl/n4 ), .SETN(
        \u_spi/u_spi_ctrl/n11 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/load_byte ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/spiif_cs_reg[1]  ( .D(
        \u_spi/u_spi_ctrl/n200 ), .CLK(\u_spi/u_spi_ctrl/n4 ), .SETN(
        \u_spi/u_spi_ctrl/n11 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/u_spi_ctrl/spiif_cs [1]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/spiif_cs_reg[0]  ( .D(
        \u_spi/u_spi_ctrl/n202 ), .CLK(\u_spi/u_spi_ctrl/n4 ), .SETN(
        \u_spi/u_spi_ctrl/n11 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/u_spi_ctrl/spiif_cs [0]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/spiif_cs_reg[2]  ( .D(
        \u_spi/u_spi_ctrl/n204 ), .CLK(\u_spi/u_spi_ctrl/n4 ), .SETN(
        \u_spi/u_spi_ctrl/n11 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/u_spi_ctrl/spiif_cs [2]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/sck_cnt_reg[4]  ( .D(
        \u_spi/u_spi_ctrl/n206 ), .CLK(\u_spi/u_spi_ctrl/n4 ), .SETN(
        \u_spi/u_spi_ctrl/n12 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/u_spi_ctrl/sck_cnt [4]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/sck_cnt_reg[3]  ( .D(
        \u_spi/u_spi_ctrl/n208 ), .CLK(\u_spi/u_spi_ctrl/n4 ), .SETN(
        \u_spi/u_spi_ctrl/n10 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/u_spi_ctrl/sck_cnt [3]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/sck_cnt_reg[2]  ( .D(
        \u_spi/u_spi_ctrl/n210 ), .CLK(\u_spi/u_spi_ctrl/n4 ), .SETN(
        \u_spi/u_spi_ctrl/n10 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/u_spi_ctrl/sck_cnt [2]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/sck_cnt_reg[1]  ( .D(
        \u_spi/u_spi_ctrl/n212 ), .CLK(\u_spi/u_spi_ctrl/n3 ), .SETN(
        \u_spi/u_spi_ctrl/n10 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/u_spi_ctrl/sck_cnt [1]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/sck_cnt_reg[0]  ( .D(
        \u_spi/u_spi_ctrl/n214 ), .CLK(\u_spi/u_spi_ctrl/n3 ), .SETN(
        \u_spi/u_spi_ctrl/n10 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/u_spi_ctrl/sck_cnt [0]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/sck_cnt_reg[5]  ( .D(
        \u_spi/u_spi_ctrl/n216 ), .CLK(\u_spi/u_spi_ctrl/n3 ), .SETN(
        \u_spi/u_spi_ctrl/n10 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/u_spi_ctrl/sck_cnt [5]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/clr_sck_cnt_reg  ( .D(
        \u_spi/u_spi_ctrl/n218 ), .CLK(\u_spi/u_spi_ctrl/n3 ), .SETN(
        \u_spi/u_spi_ctrl/n234 ), .RESETN(\u_spi/u_spi_ctrl/n14 ), .QN(
        \u_spi/u_spi_ctrl/clr_sck_cnt ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/sck_ne_reg  ( .D(
        \u_spi/u_spi_ctrl/n235 ), .CLK(\u_spi/u_spi_ctrl/n3 ), .SETN(
        \u_spi/u_spi_ctrl/n10 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/u_spi_ctrl/sck_ne ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/sck_pe_reg  ( .D(
        \u_spi/u_spi_ctrl/n221 ), .CLK(\u_spi/u_spi_ctrl/n3 ), .SETN(
        \u_spi/u_spi_ctrl/n10 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/sck_pe ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/clk_cnt_reg[1]  ( .D(
        \u_spi/u_spi_ctrl/n223 ), .CLK(\u_spi/u_spi_ctrl/n3 ), .SETN(
        \u_spi/u_spi_ctrl/n10 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/u_spi_ctrl/clk_cnt [1]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/clk_cnt_reg[2]  ( .D(
        \u_spi/u_spi_ctrl/n225 ), .CLK(\u_spi/u_spi_ctrl/n3 ), .SETN(
        \u_spi/u_spi_ctrl/n10 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/u_spi_ctrl/clk_cnt [2]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/clk_cnt_reg[3]  ( .D(
        \u_spi/u_spi_ctrl/n227 ), .CLK(\u_spi/u_spi_ctrl/n3 ), .SETN(
        \u_spi/u_spi_ctrl/n10 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/u_spi_ctrl/clk_cnt [3]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/clk_cnt_reg[4]  ( .D(
        \u_spi/u_spi_ctrl/n229 ), .CLK(\u_spi/u_spi_ctrl/n3 ), .SETN(
        \u_spi/u_spi_ctrl/n10 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/u_spi_ctrl/clk_cnt [4]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/clk_cnt_reg[5]  ( .D(
        \u_spi/u_spi_ctrl/n231 ), .CLK(\u_spi/u_spi_ctrl/n3 ), .SETN(
        \u_spi/u_spi_ctrl/n10 ), .RESETN(\u_spi/u_spi_ctrl/n234 ), .QN(
        \u_spi/u_spi_ctrl/clk_cnt [5]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_spi_ctrl/clk_cnt_reg[0]  ( .D(
        \u_spi/u_spi_ctrl/n233 ), .CLK(\u_spi/u_spi_ctrl/n5 ), .SETN(
        \u_spi/u_spi_ctrl/n234 ), .RESETN(\u_spi/u_spi_ctrl/n14 ), .QN(
        \u_spi/u_spi_ctrl/clk_cnt [0]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/U59  ( .A(reg_req), .Y(\u_spi/u_cfg/n50 ) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/U58  ( .A(reg_addr[2]), .Y(\u_spi/u_cfg/n49 )
         );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/U57  ( .A(reg_addr[3]), .Y(\u_spi/u_cfg/n48 )
         );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/U56  ( .A(\u_spi/u_cfg/n130 ), .Y(
        \u_spi/u_cfg/n47 ) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/U55  ( .A(\u_spi/u_cfg/n125 ), .Y(
        \u_spi/u_cfg/n46 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/U54  ( .H(\u_spi/u_cfg/n66 ) );
  TIELOx1_ASAP7_75t_L \u_spi/u_cfg/U53  ( .L(\u_spi/u_cfg/*Logic0* ) );
  HB1xp67_ASAP7_75t_L \u_spi/u_cfg/U52  ( .A(\u_spi/u_cfg/n75 ), .Y(
        \u_spi/u_cfg/n40 ) );
  NOR4xp25_ASAP7_75t_L \u_spi/u_cfg/U51  ( .A(reg_addr[2]), .B(reg_addr[3]), 
        .C(reg_addr[4]), .D(reg_addr[5]), .Y(\u_spi/u_cfg/n126 ) );
  NOR3xp33_ASAP7_75t_L \u_spi/u_cfg/U50  ( .A(reg_ack), .B(reg_wr), .C(
        \u_spi/u_cfg/n50 ), .Y(\u_spi/u_cfg/n125 ) );
  NOR4xp25_ASAP7_75t_L \u_spi/u_cfg/U49  ( .A(\u_spi/u_cfg/n49 ), .B(
        reg_addr[3]), .C(reg_addr[4]), .D(reg_addr[5]), .Y(\u_spi/u_cfg/n127 )
         );
  HB1xp67_ASAP7_75t_L \u_spi/u_cfg/U48  ( .A(\u_spi/u_cfg/n40 ), .Y(
        \u_spi/u_cfg/n43 ) );
  HB1xp67_ASAP7_75t_L \u_spi/u_cfg/U47  ( .A(\u_spi/u_cfg/n40 ), .Y(
        \u_spi/u_cfg/n42 ) );
  HB1xp67_ASAP7_75t_L \u_spi/u_cfg/U46  ( .A(\u_spi/u_cfg/n40 ), .Y(
        \u_spi/u_cfg/n41 ) );
  AND2x2_ASAP7_75t_L \u_spi/u_cfg/U45  ( .A(\u_spi/u_cfg/n127 ), .B(
        \u_spi/u_cfg/n125 ), .Y(\u_spi/u_cfg/n35 ) );
  AND2x2_ASAP7_75t_L \u_spi/u_cfg/U44  ( .A(\u_spi/u_cfg/n127 ), .B(
        \u_spi/u_cfg/n125 ), .Y(\u_spi/u_cfg/n76 ) );
  AND2x2_ASAP7_75t_L \u_spi/u_cfg/U43  ( .A(\u_spi/u_cfg/n127 ), .B(
        \u_spi/u_cfg/n125 ), .Y(\u_spi/u_cfg/n34 ) );
  AND2x2_ASAP7_75t_L \u_spi/u_cfg/U42  ( .A(\u_spi/u_cfg/n125 ), .B(
        \u_spi/u_cfg/n126 ), .Y(\u_spi/u_cfg/n74 ) );
  AND2x2_ASAP7_75t_L \u_spi/u_cfg/U41  ( .A(\u_spi/u_cfg/n125 ), .B(
        \u_spi/u_cfg/n126 ), .Y(\u_spi/u_cfg/n36 ) );
  BUFx2_ASAP7_75t_L \u_spi/u_cfg/U40  ( .A(\u_spi/n3 ), .Y(\u_spi/u_cfg/n45 )
         );
  HB1xp67_ASAP7_75t_L \u_spi/u_cfg/U39  ( .A(\u_spi/u_cfg/n46 ), .Y(
        \u_spi/u_cfg/n39 ) );
  HB1xp67_ASAP7_75t_L \u_spi/u_cfg/U38  ( .A(\u_spi/u_cfg/n46 ), .Y(
        \u_spi/u_cfg/n38 ) );
  HB1xp67_ASAP7_75t_L \u_spi/u_cfg/U37  ( .A(\u_spi/u_cfg/n46 ), .Y(
        \u_spi/u_cfg/n37 ) );
  BUFx2_ASAP7_75t_L \u_spi/u_cfg/U36  ( .A(\u_spi/n2 ), .Y(\u_spi/u_cfg/n44 )
         );
  AOI222xp33_ASAP7_75t_L \u_spi/u_cfg/U35  ( .A1(\u_spi/cfg_datain [29]), .A2(
        \u_spi/u_cfg/n76 ), .B1(\u_spi/cfg_dataout [29]), .B2(
        \u_spi/u_cfg/n43 ), .C1(reg_rdata[29]), .C2(\u_spi/u_cfg/n39 ), .Y(
        \u_spi/u_cfg/n33 ) );
  AOI222xp33_ASAP7_75t_L \u_spi/u_cfg/U34  ( .A1(\u_spi/cfg_datain [28]), .A2(
        \u_spi/u_cfg/n76 ), .B1(\u_spi/cfg_dataout [28]), .B2(
        \u_spi/u_cfg/n43 ), .C1(reg_rdata[28]), .C2(\u_spi/u_cfg/n39 ), .Y(
        \u_spi/u_cfg/n32 ) );
  AOI222xp33_ASAP7_75t_L \u_spi/u_cfg/U33  ( .A1(\u_spi/cfg_datain [27]), .A2(
        \u_spi/u_cfg/n34 ), .B1(\u_spi/cfg_dataout [27]), .B2(
        \u_spi/u_cfg/n43 ), .C1(reg_rdata[27]), .C2(\u_spi/u_cfg/n39 ), .Y(
        \u_spi/u_cfg/n31 ) );
  AOI222xp33_ASAP7_75t_L \u_spi/u_cfg/U32  ( .A1(\u_spi/cfg_datain [26]), .A2(
        \u_spi/u_cfg/n35 ), .B1(\u_spi/cfg_dataout [26]), .B2(
        \u_spi/u_cfg/n43 ), .C1(reg_rdata[26]), .C2(\u_spi/u_cfg/n39 ), .Y(
        \u_spi/u_cfg/n30 ) );
  AOI222xp33_ASAP7_75t_L \u_spi/u_cfg/U31  ( .A1(\u_spi/cfg_datain [25]), .A2(
        \u_spi/u_cfg/n76 ), .B1(\u_spi/cfg_dataout [25]), .B2(
        \u_spi/u_cfg/n43 ), .C1(reg_rdata[25]), .C2(\u_spi/u_cfg/n39 ), .Y(
        \u_spi/u_cfg/n29 ) );
  AOI222xp33_ASAP7_75t_L \u_spi/u_cfg/U30  ( .A1(\u_spi/cfg_datain [24]), .A2(
        \u_spi/u_cfg/n34 ), .B1(\u_spi/cfg_dataout [24]), .B2(
        \u_spi/u_cfg/n43 ), .C1(reg_rdata[24]), .C2(\u_spi/u_cfg/n39 ), .Y(
        \u_spi/u_cfg/n28 ) );
  AOI222xp33_ASAP7_75t_L \u_spi/u_cfg/U29  ( .A1(\u_spi/cfg_datain [30]), .A2(
        \u_spi/u_cfg/n34 ), .B1(\u_spi/cfg_dataout [30]), .B2(
        \u_spi/u_cfg/n42 ), .C1(reg_rdata[30]), .C2(\u_spi/u_cfg/n39 ), .Y(
        \u_spi/u_cfg/n27 ) );
  AND2x2_ASAP7_75t_L \u_spi/u_cfg/U28  ( .A(\u_spi/u_cfg/n123 ), .B(
        \u_spi/u_cfg/n124 ), .Y(\u_spi/u_cfg/n26 ) );
  AND2x2_ASAP7_75t_L \u_spi/u_cfg/U27  ( .A(\u_spi/u_cfg/n121 ), .B(
        \u_spi/u_cfg/n122 ), .Y(\u_spi/u_cfg/n25 ) );
  AND2x2_ASAP7_75t_L \u_spi/u_cfg/U26  ( .A(\u_spi/u_cfg/n119 ), .B(
        \u_spi/u_cfg/n120 ), .Y(\u_spi/u_cfg/n24 ) );
  AND2x2_ASAP7_75t_L \u_spi/u_cfg/U25  ( .A(\u_spi/u_cfg/n117 ), .B(
        \u_spi/u_cfg/n118 ), .Y(\u_spi/u_cfg/n23 ) );
  AND2x2_ASAP7_75t_L \u_spi/u_cfg/U24  ( .A(\u_spi/u_cfg/n115 ), .B(
        \u_spi/u_cfg/n116 ), .Y(\u_spi/u_cfg/n22 ) );
  AND2x2_ASAP7_75t_L \u_spi/u_cfg/U23  ( .A(\u_spi/u_cfg/n113 ), .B(
        \u_spi/u_cfg/n114 ), .Y(\u_spi/u_cfg/n21 ) );
  AND2x2_ASAP7_75t_L \u_spi/u_cfg/U22  ( .A(\u_spi/u_cfg/n111 ), .B(
        \u_spi/u_cfg/n112 ), .Y(\u_spi/u_cfg/n20 ) );
  AND2x2_ASAP7_75t_L \u_spi/u_cfg/U21  ( .A(\u_spi/u_cfg/n109 ), .B(
        \u_spi/u_cfg/n110 ), .Y(\u_spi/u_cfg/n19 ) );
  AND2x2_ASAP7_75t_L \u_spi/u_cfg/U20  ( .A(\u_spi/u_cfg/n107 ), .B(
        \u_spi/u_cfg/n108 ), .Y(\u_spi/u_cfg/n18 ) );
  AND2x2_ASAP7_75t_L \u_spi/u_cfg/U19  ( .A(\u_spi/u_cfg/n105 ), .B(
        \u_spi/u_cfg/n106 ), .Y(\u_spi/u_cfg/n17 ) );
  AND2x2_ASAP7_75t_L \u_spi/u_cfg/U18  ( .A(\u_spi/u_cfg/n103 ), .B(
        \u_spi/u_cfg/n104 ), .Y(\u_spi/u_cfg/n16 ) );
  AND2x2_ASAP7_75t_L \u_spi/u_cfg/U17  ( .A(\u_spi/u_cfg/n101 ), .B(
        \u_spi/u_cfg/n102 ), .Y(\u_spi/u_cfg/n15 ) );
  AND2x2_ASAP7_75t_L \u_spi/u_cfg/U16  ( .A(\u_spi/u_cfg/n99 ), .B(
        \u_spi/u_cfg/n100 ), .Y(\u_spi/u_cfg/n14 ) );
  AND2x2_ASAP7_75t_L \u_spi/u_cfg/U15  ( .A(\u_spi/u_cfg/n97 ), .B(
        \u_spi/u_cfg/n98 ), .Y(\u_spi/u_cfg/n13 ) );
  AND2x2_ASAP7_75t_L \u_spi/u_cfg/U14  ( .A(\u_spi/u_cfg/n95 ), .B(
        \u_spi/u_cfg/n96 ), .Y(\u_spi/u_cfg/n12 ) );
  AND2x2_ASAP7_75t_L \u_spi/u_cfg/U13  ( .A(\u_spi/u_cfg/n93 ), .B(
        \u_spi/u_cfg/n94 ), .Y(\u_spi/u_cfg/n11 ) );
  AND2x2_ASAP7_75t_L \u_spi/u_cfg/U12  ( .A(\u_spi/u_cfg/n91 ), .B(
        \u_spi/u_cfg/n92 ), .Y(\u_spi/u_cfg/n10 ) );
  AND2x2_ASAP7_75t_L \u_spi/u_cfg/U11  ( .A(\u_spi/u_cfg/n89 ), .B(
        \u_spi/u_cfg/n90 ), .Y(\u_spi/u_cfg/n9 ) );
  AND2x2_ASAP7_75t_L \u_spi/u_cfg/U10  ( .A(\u_spi/u_cfg/n87 ), .B(
        \u_spi/u_cfg/n88 ), .Y(\u_spi/u_cfg/n8 ) );
  AND2x2_ASAP7_75t_L \u_spi/u_cfg/U9  ( .A(\u_spi/u_cfg/n85 ), .B(
        \u_spi/u_cfg/n86 ), .Y(\u_spi/u_cfg/n7 ) );
  AND2x2_ASAP7_75t_L \u_spi/u_cfg/U8  ( .A(\u_spi/u_cfg/n83 ), .B(
        \u_spi/u_cfg/n84 ), .Y(\u_spi/u_cfg/n6 ) );
  AND2x2_ASAP7_75t_L \u_spi/u_cfg/U7  ( .A(\u_spi/u_cfg/n81 ), .B(
        \u_spi/u_cfg/n82 ), .Y(\u_spi/u_cfg/n5 ) );
  AND2x2_ASAP7_75t_L \u_spi/u_cfg/U6  ( .A(\u_spi/u_cfg/n79 ), .B(
        \u_spi/u_cfg/n80 ), .Y(\u_spi/u_cfg/n4 ) );
  AND2x2_ASAP7_75t_L \u_spi/u_cfg/U5  ( .A(\u_spi/u_cfg/n77 ), .B(
        \u_spi/u_cfg/n78 ), .Y(\u_spi/u_cfg/n3 ) );
  AND2x2_ASAP7_75t_L \u_spi/u_cfg/U4  ( .A(\u_spi/u_cfg/n72 ), .B(
        \u_spi/u_cfg/n73 ), .Y(\u_spi/u_cfg/n2 ) );
  OA21x2_ASAP7_75t_L \u_spi/u_cfg/U3  ( .A1(reg_ack), .A2(\u_spi/u_cfg/n130 ), 
        .B(\u_spi/u_cfg/n38 ), .Y(\u_spi/u_cfg/n1 ) );
  AND2x2_ASAP7_75t_L \u_spi/u_cfg/U173  ( .A(\u_spi/u_cfg/n47 ), .B(
        \u_spi/u_cfg/n126 ), .Y(\u_spi/u_cfg/n129 ) );
  AND2x2_ASAP7_75t_L \u_spi/u_cfg/U172  ( .A(\u_spi/u_cfg/n129 ), .B(rx_ready), 
        .Y(\u_spi/u_cfg/_0_net_[7] ) );
  AND2x2_ASAP7_75t_L \u_spi/u_cfg/U171  ( .A(\u_spi/u_cfg/n129 ), .B(rx_ready), 
        .Y(\u_spi/u_cfg/_1_net_[7] ) );
  AND2x2_ASAP7_75t_L \u_spi/u_cfg/U170  ( .A(\u_spi/u_cfg/n129 ), .B(rx_ready), 
        .Y(\u_spi/u_cfg/_2_net_[7] ) );
  AND2x2_ASAP7_75t_L \u_spi/u_cfg/U169  ( .A(rx_ready), .B(\u_spi/u_cfg/n129 ), 
        .Y(\u_spi/u_cfg/_3_net_ ) );
  AND2x2_ASAP7_75t_L \u_spi/u_cfg/U168  ( .A(\u_spi/u_cfg/n47 ), .B(
        \u_spi/u_cfg/n127 ), .Y(\u_spi/u_cfg/n128 ) );
  AND2x2_ASAP7_75t_L \u_spi/u_cfg/U167  ( .A(rx_ready), .B(\u_spi/u_cfg/n128 ), 
        .Y(\u_spi/u_cfg/_4_net_[7] ) );
  AND2x2_ASAP7_75t_L \u_spi/u_cfg/U166  ( .A(rx_ready), .B(\u_spi/u_cfg/n128 ), 
        .Y(\u_spi/u_cfg/_5_net_[7] ) );
  AND2x2_ASAP7_75t_L \u_spi/u_cfg/U165  ( .A(rx_ready), .B(\u_spi/u_cfg/n128 ), 
        .Y(\u_spi/u_cfg/_6_net_[7] ) );
  AND2x2_ASAP7_75t_L \u_spi/u_cfg/U164  ( .A(rx_ready), .B(\u_spi/u_cfg/n128 ), 
        .Y(\u_spi/u_cfg/_7_net_[7] ) );
  NOR5xp2_ASAP7_75t_L \u_spi/u_cfg/U161  ( .A(reg_addr[4]), .B(reg_addr[5]), 
        .C(reg_addr[2]), .D(\u_spi/u_cfg/n48 ), .E(\u_spi/u_cfg/n39 ), .Y(
        \u_spi/u_cfg/n75 ) );
  NAND2xp5_ASAP7_75t_L \u_spi/u_cfg/U148  ( .A(reg_wr), .B(reg_req), .Y(
        \u_spi/u_cfg/n130 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U143  ( .A1(\u_spi/cfg_datain [31]), .A2(
        \u_spi/u_cfg/n35 ), .B1(reg_rdata[31]), .B2(\u_spi/u_cfg/n37 ), .Y(
        \u_spi/u_cfg/n123 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U142  ( .A1(\u_spi/cfg_op_req ), .A2(
        \u_spi/u_cfg/n36 ), .B1(\u_spi/cfg_dataout [31]), .B2(
        \u_spi/u_cfg/n41 ), .Y(\u_spi/u_cfg/n124 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U140  ( .A1(\u_spi/cfg_datain [23]), .A2(
        \u_spi/u_cfg/n76 ), .B1(reg_rdata[23]), .B2(\u_spi/u_cfg/n37 ), .Y(
        \u_spi/u_cfg/n121 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U139  ( .A1(\u_spi/cfg_tgt_sel[0] ), .A2(
        \u_spi/u_cfg/n74 ), .B1(\u_spi/cfg_dataout [23]), .B2(
        \u_spi/u_cfg/n41 ), .Y(\u_spi/u_cfg/n122 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U137  ( .A1(\u_spi/cfg_datain [22]), .A2(
        \u_spi/u_cfg/n34 ), .B1(reg_rdata[22]), .B2(\u_spi/u_cfg/n37 ), .Y(
        \u_spi/u_cfg/n119 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U136  ( .A1(\u_spi/cfg_op_type [1]), .A2(
        \u_spi/u_cfg/n36 ), .B1(\u_spi/cfg_dataout [22]), .B2(
        \u_spi/u_cfg/n41 ), .Y(\u_spi/u_cfg/n120 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U134  ( .A1(\u_spi/cfg_datain [21]), .A2(
        \u_spi/u_cfg/n35 ), .B1(reg_rdata[21]), .B2(\u_spi/u_cfg/n37 ), .Y(
        \u_spi/u_cfg/n117 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U133  ( .A1(\u_spi/cfg_op_type [0]), .A2(
        \u_spi/u_cfg/n74 ), .B1(\u_spi/cfg_dataout [21]), .B2(
        \u_spi/u_cfg/n41 ), .Y(\u_spi/u_cfg/n118 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U131  ( .A1(\u_spi/cfg_datain [20]), .A2(
        \u_spi/u_cfg/n76 ), .B1(reg_rdata[20]), .B2(\u_spi/u_cfg/n37 ), .Y(
        \u_spi/u_cfg/n115 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U130  ( .A1(\u_spi/cfg_transfer_size [1]), 
        .A2(\u_spi/u_cfg/n36 ), .B1(\u_spi/cfg_dataout [20]), .B2(
        \u_spi/u_cfg/n41 ), .Y(\u_spi/u_cfg/n116 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U128  ( .A1(\u_spi/cfg_datain [19]), .A2(
        \u_spi/u_cfg/n34 ), .B1(reg_rdata[19]), .B2(\u_spi/u_cfg/n37 ), .Y(
        \u_spi/u_cfg/n113 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U127  ( .A1(\u_spi/cfg_transfer_size [0]), 
        .A2(\u_spi/u_cfg/n74 ), .B1(\u_spi/cfg_dataout [19]), .B2(
        \u_spi/u_cfg/n41 ), .Y(\u_spi/u_cfg/n114 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U125  ( .A1(\u_spi/cfg_datain [18]), .A2(
        \u_spi/u_cfg/n35 ), .B1(reg_rdata[18]), .B2(\u_spi/u_cfg/n37 ), .Y(
        \u_spi/u_cfg/n111 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U124  ( .A1(\u_spi/cfg_sck_period [5]), 
        .A2(\u_spi/u_cfg/n36 ), .B1(\u_spi/cfg_dataout [18]), .B2(
        \u_spi/u_cfg/n41 ), .Y(\u_spi/u_cfg/n112 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U122  ( .A1(\u_spi/cfg_datain [17]), .A2(
        \u_spi/u_cfg/n76 ), .B1(reg_rdata[17]), .B2(\u_spi/u_cfg/n37 ), .Y(
        \u_spi/u_cfg/n109 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U121  ( .A1(\u_spi/cfg_sck_period [4]), 
        .A2(\u_spi/u_cfg/n74 ), .B1(\u_spi/cfg_dataout [17]), .B2(
        \u_spi/u_cfg/n41 ), .Y(\u_spi/u_cfg/n110 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U119  ( .A1(\u_spi/cfg_datain [16]), .A2(
        \u_spi/u_cfg/n34 ), .B1(reg_rdata[16]), .B2(\u_spi/u_cfg/n37 ), .Y(
        \u_spi/u_cfg/n107 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U118  ( .A1(\u_spi/cfg_sck_period [3]), 
        .A2(\u_spi/u_cfg/n36 ), .B1(\u_spi/cfg_dataout [16]), .B2(
        \u_spi/u_cfg/n41 ), .Y(\u_spi/u_cfg/n108 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U116  ( .A1(\u_spi/cfg_datain [15]), .A2(
        \u_spi/u_cfg/n35 ), .B1(reg_rdata[15]), .B2(\u_spi/u_cfg/n37 ), .Y(
        \u_spi/u_cfg/n105 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U115  ( .A1(\u_spi/cfg_sck_period [2]), 
        .A2(\u_spi/u_cfg/n74 ), .B1(\u_spi/cfg_dataout [15]), .B2(
        \u_spi/u_cfg/n41 ), .Y(\u_spi/u_cfg/n106 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U113  ( .A1(\u_spi/cfg_datain [14]), .A2(
        \u_spi/u_cfg/n76 ), .B1(reg_rdata[14]), .B2(\u_spi/u_cfg/n37 ), .Y(
        \u_spi/u_cfg/n103 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U112  ( .A1(\u_spi/cfg_sck_period [1]), 
        .A2(\u_spi/u_cfg/n36 ), .B1(\u_spi/cfg_dataout [14]), .B2(
        \u_spi/u_cfg/n41 ), .Y(\u_spi/u_cfg/n104 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U110  ( .A1(\u_spi/cfg_datain [13]), .A2(
        \u_spi/u_cfg/n34 ), .B1(reg_rdata[13]), .B2(\u_spi/u_cfg/n37 ), .Y(
        \u_spi/u_cfg/n101 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U109  ( .A1(\u_spi/cfg_sck_period [0]), 
        .A2(\u_spi/u_cfg/n74 ), .B1(\u_spi/cfg_dataout [13]), .B2(
        \u_spi/u_cfg/n41 ), .Y(\u_spi/u_cfg/n102 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U107  ( .A1(\u_spi/cfg_datain [12]), .A2(
        \u_spi/u_cfg/n35 ), .B1(reg_rdata[12]), .B2(\u_spi/u_cfg/n37 ), .Y(
        \u_spi/u_cfg/n99 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U106  ( .A1(\u_spi/cfg_sck_cs_period [4]), 
        .A2(\u_spi/u_cfg/n36 ), .B1(\u_spi/cfg_dataout [12]), .B2(
        \u_spi/u_cfg/n41 ), .Y(\u_spi/u_cfg/n100 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U104  ( .A1(\u_spi/cfg_datain [11]), .A2(
        \u_spi/u_cfg/n76 ), .B1(reg_rdata[11]), .B2(\u_spi/u_cfg/n38 ), .Y(
        \u_spi/u_cfg/n97 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U103  ( .A1(\u_spi/cfg_sck_cs_period [3]), 
        .A2(\u_spi/u_cfg/n74 ), .B1(\u_spi/cfg_dataout [11]), .B2(
        \u_spi/u_cfg/n42 ), .Y(\u_spi/u_cfg/n98 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U101  ( .A1(\u_spi/cfg_datain [10]), .A2(
        \u_spi/u_cfg/n34 ), .B1(reg_rdata[10]), .B2(\u_spi/u_cfg/n38 ), .Y(
        \u_spi/u_cfg/n95 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U100  ( .A1(\u_spi/cfg_sck_cs_period [2]), 
        .A2(\u_spi/u_cfg/n36 ), .B1(\u_spi/cfg_dataout [10]), .B2(
        \u_spi/u_cfg/n42 ), .Y(\u_spi/u_cfg/n96 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U98  ( .A1(\u_spi/cfg_datain [9]), .A2(
        \u_spi/u_cfg/n35 ), .B1(reg_rdata[9]), .B2(\u_spi/u_cfg/n38 ), .Y(
        \u_spi/u_cfg/n93 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U97  ( .A1(\u_spi/cfg_sck_cs_period [1]), 
        .A2(\u_spi/u_cfg/n74 ), .B1(\u_spi/cfg_dataout [9]), .B2(
        \u_spi/u_cfg/n42 ), .Y(\u_spi/u_cfg/n94 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U95  ( .A1(\u_spi/cfg_datain [8]), .A2(
        \u_spi/u_cfg/n76 ), .B1(reg_rdata[8]), .B2(\u_spi/u_cfg/n38 ), .Y(
        \u_spi/u_cfg/n91 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U94  ( .A1(\u_spi/cfg_sck_cs_period [0]), 
        .A2(\u_spi/u_cfg/n36 ), .B1(\u_spi/cfg_dataout [8]), .B2(
        \u_spi/u_cfg/n42 ), .Y(\u_spi/u_cfg/n92 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U92  ( .A1(\u_spi/cfg_datain [7]), .A2(
        \u_spi/u_cfg/n34 ), .B1(reg_rdata[7]), .B2(\u_spi/u_cfg/n38 ), .Y(
        \u_spi/u_cfg/n89 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U91  ( .A1(\u_spi/cfg_cs_byte [7]), .A2(
        \u_spi/u_cfg/n74 ), .B1(\u_spi/cfg_dataout [7]), .B2(\u_spi/u_cfg/n42 ), .Y(\u_spi/u_cfg/n90 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U89  ( .A1(\u_spi/cfg_datain [6]), .A2(
        \u_spi/u_cfg/n35 ), .B1(reg_rdata[6]), .B2(\u_spi/u_cfg/n38 ), .Y(
        \u_spi/u_cfg/n87 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U88  ( .A1(\u_spi/cfg_cs_byte [6]), .A2(
        \u_spi/u_cfg/n36 ), .B1(\u_spi/cfg_dataout [6]), .B2(\u_spi/u_cfg/n42 ), .Y(\u_spi/u_cfg/n88 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U86  ( .A1(\u_spi/cfg_datain [5]), .A2(
        \u_spi/u_cfg/n76 ), .B1(reg_rdata[5]), .B2(\u_spi/u_cfg/n38 ), .Y(
        \u_spi/u_cfg/n85 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U85  ( .A1(\u_spi/cfg_cs_byte [5]), .A2(
        \u_spi/u_cfg/n74 ), .B1(\u_spi/cfg_dataout [5]), .B2(\u_spi/u_cfg/n42 ), .Y(\u_spi/u_cfg/n86 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U83  ( .A1(\u_spi/cfg_datain [4]), .A2(
        \u_spi/u_cfg/n34 ), .B1(reg_rdata[4]), .B2(\u_spi/u_cfg/n38 ), .Y(
        \u_spi/u_cfg/n83 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U82  ( .A1(\u_spi/cfg_cs_byte [4]), .A2(
        \u_spi/u_cfg/n36 ), .B1(\u_spi/cfg_dataout [4]), .B2(\u_spi/u_cfg/n42 ), .Y(\u_spi/u_cfg/n84 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U80  ( .A1(\u_spi/cfg_datain [3]), .A2(
        \u_spi/u_cfg/n35 ), .B1(reg_rdata[3]), .B2(\u_spi/u_cfg/n38 ), .Y(
        \u_spi/u_cfg/n81 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U79  ( .A1(\u_spi/cfg_cs_byte [3]), .A2(
        \u_spi/u_cfg/n74 ), .B1(\u_spi/cfg_dataout [3]), .B2(\u_spi/u_cfg/n42 ), .Y(\u_spi/u_cfg/n82 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U77  ( .A1(\u_spi/cfg_datain [2]), .A2(
        \u_spi/u_cfg/n76 ), .B1(reg_rdata[2]), .B2(\u_spi/u_cfg/n38 ), .Y(
        \u_spi/u_cfg/n79 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U76  ( .A1(\u_spi/cfg_cs_byte [2]), .A2(
        \u_spi/u_cfg/n36 ), .B1(\u_spi/cfg_dataout [2]), .B2(\u_spi/u_cfg/n42 ), .Y(\u_spi/u_cfg/n80 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U74  ( .A1(\u_spi/cfg_datain [1]), .A2(
        \u_spi/u_cfg/n34 ), .B1(reg_rdata[1]), .B2(\u_spi/u_cfg/n38 ), .Y(
        \u_spi/u_cfg/n77 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U73  ( .A1(\u_spi/cfg_cs_byte [1]), .A2(
        \u_spi/u_cfg/n74 ), .B1(\u_spi/cfg_dataout [1]), .B2(\u_spi/u_cfg/n42 ), .Y(\u_spi/u_cfg/n78 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U71  ( .A1(\u_spi/cfg_datain [0]), .A2(
        \u_spi/u_cfg/n35 ), .B1(reg_rdata[0]), .B2(\u_spi/u_cfg/n38 ), .Y(
        \u_spi/u_cfg/n72 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/U70  ( .A1(\u_spi/cfg_cs_byte [0]), .A2(
        \u_spi/u_cfg/n36 ), .B1(\u_spi/cfg_dataout [0]), .B2(\u_spi/u_cfg/n42 ), .Y(\u_spi/u_cfg/n73 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/reg_rdata_reg[0]  ( .D(\u_spi/u_cfg/n2 ), .CLK(\u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/n45 ), .RESETN(\u_spi/u_cfg/n66 ), .QN(reg_rdata[0]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/reg_rdata_reg[1]  ( .D(\u_spi/u_cfg/n3 ), .CLK(\u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/n45 ), .RESETN(\u_spi/u_cfg/n66 ), .QN(reg_rdata[1]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/reg_rdata_reg[2]  ( .D(\u_spi/u_cfg/n4 ), .CLK(\u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/n45 ), .RESETN(\u_spi/u_cfg/n66 ), .QN(reg_rdata[2]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/reg_rdata_reg[3]  ( .D(\u_spi/u_cfg/n5 ), .CLK(\u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/n45 ), .RESETN(\u_spi/u_cfg/n66 ), .QN(reg_rdata[3]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/reg_rdata_reg[4]  ( .D(\u_spi/u_cfg/n6 ), .CLK(\u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/n45 ), .RESETN(\u_spi/u_cfg/n66 ), .QN(reg_rdata[4]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/reg_rdata_reg[5]  ( .D(\u_spi/u_cfg/n7 ), .CLK(\u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/n45 ), .RESETN(\u_spi/u_cfg/n66 ), .QN(reg_rdata[5]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/reg_rdata_reg[6]  ( .D(\u_spi/u_cfg/n8 ), .CLK(\u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/n45 ), .RESETN(\u_spi/u_cfg/n66 ), .QN(reg_rdata[6]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/reg_rdata_reg[7]  ( .D(\u_spi/u_cfg/n9 ), .CLK(\u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/n45 ), .RESETN(\u_spi/u_cfg/n66 ), .QN(reg_rdata[7]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/reg_rdata_reg[8]  ( .D(
        \u_spi/u_cfg/n10 ), .CLK(\u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/n45 ), 
        .RESETN(\u_spi/u_cfg/n66 ), .QN(reg_rdata[8]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/reg_rdata_reg[9]  ( .D(
        \u_spi/u_cfg/n11 ), .CLK(\u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/n45 ), 
        .RESETN(\u_spi/u_cfg/n66 ), .QN(reg_rdata[9]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/reg_rdata_reg[10]  ( .D(
        \u_spi/u_cfg/n12 ), .CLK(\u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/n45 ), 
        .RESETN(\u_spi/u_cfg/n66 ), .QN(reg_rdata[10]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/reg_rdata_reg[11]  ( .D(
        \u_spi/u_cfg/n13 ), .CLK(\u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/n45 ), 
        .RESETN(\u_spi/u_cfg/n66 ), .QN(reg_rdata[11]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/reg_rdata_reg[12]  ( .D(
        \u_spi/u_cfg/n14 ), .CLK(\u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/n45 ), 
        .RESETN(\u_spi/u_cfg/n66 ), .QN(reg_rdata[12]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/reg_rdata_reg[13]  ( .D(
        \u_spi/u_cfg/n15 ), .CLK(\u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/n45 ), 
        .RESETN(\u_spi/u_cfg/n66 ), .QN(reg_rdata[13]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/reg_rdata_reg[14]  ( .D(
        \u_spi/u_cfg/n16 ), .CLK(\u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/n45 ), 
        .RESETN(\u_spi/u_cfg/n66 ), .QN(reg_rdata[14]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/reg_rdata_reg[15]  ( .D(
        \u_spi/u_cfg/n17 ), .CLK(\u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/n45 ), 
        .RESETN(\u_spi/u_cfg/n66 ), .QN(reg_rdata[15]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/reg_rdata_reg[16]  ( .D(
        \u_spi/u_cfg/n18 ), .CLK(\u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/n45 ), 
        .RESETN(\u_spi/u_cfg/n66 ), .QN(reg_rdata[16]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/reg_rdata_reg[17]  ( .D(
        \u_spi/u_cfg/n19 ), .CLK(\u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/n45 ), 
        .RESETN(\u_spi/u_cfg/n66 ), .QN(reg_rdata[17]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/reg_rdata_reg[18]  ( .D(
        \u_spi/u_cfg/n20 ), .CLK(\u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/n45 ), 
        .RESETN(\u_spi/u_cfg/n66 ), .QN(reg_rdata[18]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/reg_rdata_reg[19]  ( .D(
        \u_spi/u_cfg/n21 ), .CLK(\u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/n45 ), 
        .RESETN(\u_spi/u_cfg/n66 ), .QN(reg_rdata[19]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/reg_rdata_reg[20]  ( .D(
        \u_spi/u_cfg/n22 ), .CLK(\u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/n45 ), 
        .RESETN(\u_spi/u_cfg/n66 ), .QN(reg_rdata[20]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/reg_rdata_reg[21]  ( .D(
        \u_spi/u_cfg/n23 ), .CLK(\u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/n45 ), 
        .RESETN(\u_spi/u_cfg/n66 ), .QN(reg_rdata[21]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/reg_rdata_reg[22]  ( .D(
        \u_spi/u_cfg/n24 ), .CLK(\u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/n45 ), 
        .RESETN(\u_spi/u_cfg/n66 ), .QN(reg_rdata[22]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/reg_rdata_reg[23]  ( .D(
        \u_spi/u_cfg/n25 ), .CLK(\u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/n45 ), 
        .RESETN(\u_spi/u_cfg/n66 ), .QN(reg_rdata[23]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/reg_rdata_reg[24]  ( .D(
        \u_spi/u_cfg/n28 ), .CLK(\u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/n45 ), 
        .RESETN(\u_spi/u_cfg/n66 ), .QN(reg_rdata[24]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/reg_rdata_reg[25]  ( .D(
        \u_spi/u_cfg/n29 ), .CLK(\u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/n45 ), 
        .RESETN(\u_spi/u_cfg/n66 ), .QN(reg_rdata[25]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/reg_rdata_reg[26]  ( .D(
        \u_spi/u_cfg/n30 ), .CLK(\u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/n45 ), 
        .RESETN(\u_spi/u_cfg/n66 ), .QN(reg_rdata[26]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/reg_rdata_reg[27]  ( .D(
        \u_spi/u_cfg/n31 ), .CLK(\u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/n45 ), 
        .RESETN(\u_spi/u_cfg/n66 ), .QN(reg_rdata[27]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/reg_rdata_reg[28]  ( .D(
        \u_spi/u_cfg/n32 ), .CLK(\u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/n45 ), 
        .RESETN(\u_spi/u_cfg/n66 ), .QN(reg_rdata[28]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/reg_rdata_reg[29]  ( .D(
        \u_spi/u_cfg/n33 ), .CLK(\u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/n45 ), 
        .RESETN(\u_spi/u_cfg/n66 ), .QN(reg_rdata[29]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/reg_rdata_reg[30]  ( .D(
        \u_spi/u_cfg/n27 ), .CLK(\u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/n45 ), 
        .RESETN(\u_spi/u_cfg/n66 ), .QN(reg_rdata[30]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/reg_rdata_reg[31]  ( .D(
        \u_spi/u_cfg/n26 ), .CLK(\u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/n45 ), 
        .RESETN(\u_spi/u_cfg/n66 ), .QN(reg_rdata[31]) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/reg_ack_reg  ( .D(\u_spi/u_cfg/n1 ), 
        .CLK(\u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/n45 ), .RESETN(
        \u_spi/u_cfg/n66 ), .QN(reg_ack) );
  HB1xp67_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be0/U1  ( .A(\u_spi/u_cfg/n45 ), 
        .Y(\u_spi/u_cfg/u_spi_ctrl_be0/n1 ) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[0].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_0_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[0].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[0].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[0].u_bit_reg/n3 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[0].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_0_net_[7] ), .A2(\u_spi/cfg_cs_byte [0]), .B1(
        reg_wdata[0]), .B2(
        \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[0].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[0].u_bit_reg/n2 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[0].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[0].u_bit_reg/n2 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_ctrl_be0/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[0].u_bit_reg/n3 ), .QN(
        \u_spi/cfg_cs_byte [0]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[1].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_0_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[1].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[1].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[1].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[1].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_0_net_[7] ), .A2(\u_spi/cfg_cs_byte [1]), .B1(
        reg_wdata[1]), .B2(
        \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[1].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[1].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[1].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[1].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_ctrl_be0/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[1].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_cs_byte [1]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[2].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_0_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[2].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[2].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[2].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[2].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_0_net_[7] ), .A2(\u_spi/cfg_cs_byte [2]), .B1(
        reg_wdata[2]), .B2(
        \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[2].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[2].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[2].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[2].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_ctrl_be0/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[2].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_cs_byte [2]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[3].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_0_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[3].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[3].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[3].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[3].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_0_net_[7] ), .A2(\u_spi/cfg_cs_byte [3]), .B1(
        reg_wdata[3]), .B2(
        \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[3].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[3].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[3].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[3].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_ctrl_be0/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[3].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_cs_byte [3]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[4].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_0_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[4].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[4].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[4].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[4].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_0_net_[7] ), .A2(\u_spi/cfg_cs_byte [4]), .B1(
        reg_wdata[4]), .B2(
        \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[4].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[4].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[4].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[4].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_ctrl_be0/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[4].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_cs_byte [4]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[5].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_0_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[5].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[5].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[5].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[5].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_0_net_[7] ), .A2(\u_spi/cfg_cs_byte [5]), .B1(
        reg_wdata[5]), .B2(
        \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[5].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[5].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[5].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[5].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_ctrl_be0/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[5].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_cs_byte [5]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[6].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_0_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[6].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[6].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[6].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[6].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_0_net_[7] ), .A2(\u_spi/cfg_cs_byte [6]), .B1(
        reg_wdata[6]), .B2(
        \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[6].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[6].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[6].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[6].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_ctrl_be0/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[6].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_cs_byte [6]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[7].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_0_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[7].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[7].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[7].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[7].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_0_net_[7] ), .A2(\u_spi/cfg_cs_byte [7]), .B1(
        reg_wdata[7]), .B2(
        \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[7].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[7].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[7].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[7].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_ctrl_be0/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_ctrl_be0/gen_bit_reg[7].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_cs_byte [7]) );
  HB1xp67_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be1/U1  ( .A(\u_spi/u_cfg/n45 ), 
        .Y(\u_spi/u_cfg/u_spi_ctrl_be1/n1 ) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[0].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_1_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[0].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[0].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[0].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[0].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_1_net_[7] ), .A2(\u_spi/cfg_sck_cs_period [0]), .B1(
        reg_wdata[8]), .B2(
        \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[0].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[0].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[0].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[0].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_ctrl_be1/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[0].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_sck_cs_period [0]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[1].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_1_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[1].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[1].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[1].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[1].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_1_net_[7] ), .A2(\u_spi/cfg_sck_cs_period [1]), .B1(
        reg_wdata[9]), .B2(
        \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[1].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[1].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[1].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[1].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_ctrl_be1/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[1].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_sck_cs_period [1]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[2].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_1_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[2].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[2].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[2].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[2].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_1_net_[7] ), .A2(\u_spi/cfg_sck_cs_period [2]), .B1(
        reg_wdata[10]), .B2(
        \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[2].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[2].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[2].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[2].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_ctrl_be1/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[2].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_sck_cs_period [2]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[3].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_1_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[3].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[3].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[3].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[3].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_1_net_[7] ), .A2(\u_spi/cfg_sck_cs_period [3]), .B1(
        reg_wdata[11]), .B2(
        \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[3].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[3].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[3].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[3].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_ctrl_be1/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[3].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_sck_cs_period [3]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[4].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_1_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[4].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[4].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[4].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[4].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_1_net_[7] ), .A2(\u_spi/cfg_sck_cs_period [4]), .B1(
        reg_wdata[12]), .B2(
        \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[4].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[4].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[4].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[4].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_ctrl_be1/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[4].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_sck_cs_period [4]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[5].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_1_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[5].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[5].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[5].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[5].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_1_net_[7] ), .A2(\u_spi/cfg_sck_period [0]), .B1(
        reg_wdata[13]), .B2(
        \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[5].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[5].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[5].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[5].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_ctrl_be1/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[5].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_sck_period [0]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[6].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_1_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[6].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[6].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[6].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[6].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_1_net_[7] ), .A2(\u_spi/cfg_sck_period [1]), .B1(
        reg_wdata[14]), .B2(
        \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[6].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[6].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[6].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[6].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_ctrl_be1/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[6].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_sck_period [1]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[7].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_1_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[7].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[7].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[7].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[7].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_1_net_[7] ), .A2(\u_spi/cfg_sck_period [2]), .B1(
        reg_wdata[15]), .B2(
        \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[7].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[7].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[7].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[7].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_ctrl_be1/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_ctrl_be1/gen_bit_reg[7].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_sck_period [2]) );
  HB1xp67_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be2/U1  ( .A(\u_spi/u_cfg/n45 ), 
        .Y(\u_spi/u_cfg/u_spi_ctrl_be2/n1 ) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[0].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_2_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[0].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[0].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[0].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[0].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_2_net_[7] ), .A2(\u_spi/cfg_sck_period [3]), .B1(
        reg_wdata[16]), .B2(
        \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[0].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[0].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[0].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[0].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_ctrl_be2/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[0].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_sck_period [3]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[1].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_2_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[1].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[1].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[1].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[1].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_2_net_[7] ), .A2(\u_spi/cfg_sck_period [4]), .B1(
        reg_wdata[17]), .B2(
        \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[1].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[1].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[1].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[1].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_ctrl_be2/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[1].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_sck_period [4]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[2].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_2_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[2].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[2].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[2].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[2].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_2_net_[7] ), .A2(\u_spi/cfg_sck_period [5]), .B1(
        reg_wdata[18]), .B2(
        \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[2].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[2].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[2].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[2].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_ctrl_be2/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[2].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_sck_period [5]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[3].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_2_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[3].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[3].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[3].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[3].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_2_net_[7] ), .A2(\u_spi/cfg_transfer_size [0]), .B1(
        reg_wdata[19]), .B2(
        \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[3].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[3].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[3].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[3].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_ctrl_be2/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[3].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_transfer_size [0]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[4].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_2_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[4].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[4].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[4].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[4].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_2_net_[7] ), .A2(\u_spi/cfg_transfer_size [1]), .B1(
        reg_wdata[20]), .B2(
        \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[4].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[4].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[4].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[4].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_ctrl_be2/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[4].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_transfer_size [1]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[5].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_2_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[5].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[5].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[5].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[5].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_2_net_[7] ), .A2(\u_spi/cfg_op_type [0]), .B1(
        reg_wdata[21]), .B2(
        \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[5].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[5].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[5].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[5].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_ctrl_be2/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[5].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_op_type [0]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[6].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_2_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[6].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[6].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[6].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[6].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_2_net_[7] ), .A2(\u_spi/cfg_op_type [1]), .B1(
        reg_wdata[22]), .B2(
        \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[6].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[6].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[6].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[6].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_ctrl_be2/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[6].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_op_type [1]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[7].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_2_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[7].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[7].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[7].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[7].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_2_net_[7] ), .A2(\u_spi/cfg_tgt_sel[0] ), .B1(
        reg_wdata[23]), .B2(
        \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[7].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[7].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[7].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[7].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_ctrl_be2/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_ctrl_be2/gen_bit_reg[7].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_tgt_sel[0] ) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_req/U5  ( .A(\u_spi/hware_op_done ), .Y(\u_spi/u_cfg/u_spi_ctrl_req/n3 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_req/U4  ( .H(
        \u_spi/u_cfg/u_spi_ctrl_req/n2 ) );
  AOI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_req/U3  ( .A1(
        \u_spi/cfg_op_req ), .A2(\u_spi/u_cfg/u_spi_ctrl_req/n3 ), .B1(
        \u_spi/u_cfg/_3_net_ ), .B2(reg_wdata[31]), .Y(
        \u_spi/u_cfg/u_spi_ctrl_req/n1 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_ctrl_req/data_out_reg  ( .D(
        \u_spi/u_cfg/u_spi_ctrl_req/n1 ), .CLK(\u_spi/u_cfg/n44 ), .SETN(
        \u_spi/u_cfg/n45 ), .RESETN(\u_spi/u_cfg/u_spi_ctrl_req/n2 ), .QN(
        \u_spi/cfg_op_req ) );
  HB1xp67_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be0/U1  ( .A(\u_spi/u_cfg/n45 ), 
        .Y(\u_spi/u_cfg/u_spi_din_be0/n1 ) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[0].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_4_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[0].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[0].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[0].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[0].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_4_net_[7] ), .A2(\u_spi/cfg_datain [0]), .B1(
        reg_wdata[0]), .B2(
        \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[0].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[0].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[0].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[0].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_din_be0/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[0].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_datain [0]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[1].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_4_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[1].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[1].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[1].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[1].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_4_net_[7] ), .A2(\u_spi/cfg_datain [1]), .B1(
        reg_wdata[1]), .B2(
        \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[1].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[1].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[1].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[1].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_din_be0/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[1].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_datain [1]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[2].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_4_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[2].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[2].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[2].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[2].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_4_net_[7] ), .A2(\u_spi/cfg_datain [2]), .B1(
        reg_wdata[2]), .B2(
        \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[2].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[2].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[2].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[2].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_din_be0/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[2].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_datain [2]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[3].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_4_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[3].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[3].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[3].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[3].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_4_net_[7] ), .A2(\u_spi/cfg_datain [3]), .B1(
        reg_wdata[3]), .B2(
        \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[3].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[3].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[3].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[3].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_din_be0/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[3].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_datain [3]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[4].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_4_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[4].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[4].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[4].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[4].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_4_net_[7] ), .A2(\u_spi/cfg_datain [4]), .B1(
        reg_wdata[4]), .B2(
        \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[4].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[4].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[4].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[4].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_din_be0/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[4].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_datain [4]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[5].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_4_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[5].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[5].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[5].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[5].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_4_net_[7] ), .A2(\u_spi/cfg_datain [5]), .B1(
        reg_wdata[5]), .B2(
        \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[5].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[5].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[5].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[5].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_din_be0/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[5].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_datain [5]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[6].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_4_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[6].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[6].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[6].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[6].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_4_net_[7] ), .A2(\u_spi/cfg_datain [6]), .B1(
        reg_wdata[6]), .B2(
        \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[6].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[6].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[6].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[6].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_din_be0/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[6].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_datain [6]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[7].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_4_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[7].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[7].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[7].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[7].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_4_net_[7] ), .A2(\u_spi/cfg_datain [7]), .B1(
        reg_wdata[7]), .B2(
        \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[7].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[7].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[7].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[7].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_din_be0/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_din_be0/gen_bit_reg[7].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_datain [7]) );
  HB1xp67_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be1/U1  ( .A(\u_spi/u_cfg/n45 ), 
        .Y(\u_spi/u_cfg/u_spi_din_be1/n1 ) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[0].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_5_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[0].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[0].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[0].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[0].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_5_net_[7] ), .A2(\u_spi/cfg_datain [8]), .B1(
        reg_wdata[8]), .B2(
        \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[0].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[0].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[0].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[0].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_din_be1/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[0].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_datain [8]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[1].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_5_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[1].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[1].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[1].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[1].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_5_net_[7] ), .A2(\u_spi/cfg_datain [9]), .B1(
        reg_wdata[9]), .B2(
        \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[1].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[1].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[1].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[1].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_din_be1/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[1].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_datain [9]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[2].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_5_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[2].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[2].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[2].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[2].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_5_net_[7] ), .A2(\u_spi/cfg_datain [10]), .B1(
        reg_wdata[10]), .B2(
        \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[2].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[2].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[2].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[2].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_din_be1/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[2].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_datain [10]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[3].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_5_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[3].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[3].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[3].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[3].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_5_net_[7] ), .A2(\u_spi/cfg_datain [11]), .B1(
        reg_wdata[11]), .B2(
        \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[3].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[3].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[3].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[3].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_din_be1/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[3].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_datain [11]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[4].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_5_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[4].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[4].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[4].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[4].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_5_net_[7] ), .A2(\u_spi/cfg_datain [12]), .B1(
        reg_wdata[12]), .B2(
        \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[4].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[4].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[4].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[4].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_din_be1/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[4].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_datain [12]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[5].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_5_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[5].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[5].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[5].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[5].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_5_net_[7] ), .A2(\u_spi/cfg_datain [13]), .B1(
        reg_wdata[13]), .B2(
        \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[5].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[5].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[5].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[5].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_din_be1/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[5].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_datain [13]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[6].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_5_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[6].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[6].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[6].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[6].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_5_net_[7] ), .A2(\u_spi/cfg_datain [14]), .B1(
        reg_wdata[14]), .B2(
        \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[6].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[6].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[6].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[6].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_din_be1/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[6].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_datain [14]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[7].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_5_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[7].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[7].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[7].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[7].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_5_net_[7] ), .A2(\u_spi/cfg_datain [15]), .B1(
        reg_wdata[15]), .B2(
        \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[7].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[7].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[7].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[7].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_din_be1/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_din_be1/gen_bit_reg[7].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_datain [15]) );
  HB1xp67_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be2/U1  ( .A(\u_spi/u_cfg/n45 ), 
        .Y(\u_spi/u_cfg/u_spi_din_be2/n1 ) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[0].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_6_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[0].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[0].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[0].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[0].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_6_net_[7] ), .A2(\u_spi/cfg_datain [16]), .B1(
        reg_wdata[16]), .B2(
        \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[0].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[0].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[0].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[0].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_din_be2/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[0].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_datain [16]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[1].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_6_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[1].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[1].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[1].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[1].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_6_net_[7] ), .A2(\u_spi/cfg_datain [17]), .B1(
        reg_wdata[17]), .B2(
        \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[1].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[1].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[1].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[1].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_din_be2/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[1].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_datain [17]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[2].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_6_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[2].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[2].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[2].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[2].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_6_net_[7] ), .A2(\u_spi/cfg_datain [18]), .B1(
        reg_wdata[18]), .B2(
        \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[2].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[2].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[2].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[2].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_din_be2/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[2].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_datain [18]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[3].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_6_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[3].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[3].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[3].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[3].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_6_net_[7] ), .A2(\u_spi/cfg_datain [19]), .B1(
        reg_wdata[19]), .B2(
        \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[3].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[3].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[3].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[3].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_din_be2/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[3].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_datain [19]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[4].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_6_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[4].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[4].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[4].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[4].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_6_net_[7] ), .A2(\u_spi/cfg_datain [20]), .B1(
        reg_wdata[20]), .B2(
        \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[4].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[4].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[4].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[4].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_din_be2/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[4].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_datain [20]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[5].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_6_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[5].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[5].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[5].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[5].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_6_net_[7] ), .A2(\u_spi/cfg_datain [21]), .B1(
        reg_wdata[21]), .B2(
        \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[5].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[5].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[5].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[5].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_din_be2/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[5].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_datain [21]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[6].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_6_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[6].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[6].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[6].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[6].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_6_net_[7] ), .A2(\u_spi/cfg_datain [22]), .B1(
        reg_wdata[22]), .B2(
        \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[6].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[6].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[6].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[6].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_din_be2/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[6].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_datain [22]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[7].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_6_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[7].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[7].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[7].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[7].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_6_net_[7] ), .A2(\u_spi/cfg_datain [23]), .B1(
        reg_wdata[23]), .B2(
        \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[7].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[7].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[7].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[7].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_din_be2/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_din_be2/gen_bit_reg[7].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_datain [23]) );
  HB1xp67_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be3/U1  ( .A(\u_spi/u_cfg/n45 ), 
        .Y(\u_spi/u_cfg/u_spi_din_be3/n1 ) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[0].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_7_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[0].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[0].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[0].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[0].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_7_net_[7] ), .A2(\u_spi/cfg_datain [24]), .B1(
        reg_wdata[24]), .B2(
        \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[0].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[0].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[0].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[0].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_din_be3/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[0].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_datain [24]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[1].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_7_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[1].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[1].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[1].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[1].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_7_net_[7] ), .A2(\u_spi/cfg_datain [25]), .B1(
        reg_wdata[25]), .B2(
        \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[1].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[1].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[1].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[1].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_din_be3/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[1].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_datain [25]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[2].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_7_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[2].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[2].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[2].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[2].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_7_net_[7] ), .A2(\u_spi/cfg_datain [26]), .B1(
        reg_wdata[26]), .B2(
        \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[2].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[2].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[2].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[2].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_din_be3/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[2].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_datain [26]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[3].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_7_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[3].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[3].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[3].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[3].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_7_net_[7] ), .A2(\u_spi/cfg_datain [27]), .B1(
        reg_wdata[27]), .B2(
        \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[3].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[3].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[3].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[3].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_din_be3/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[3].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_datain [27]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[4].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_7_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[4].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[4].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[4].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[4].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_7_net_[7] ), .A2(\u_spi/cfg_datain [28]), .B1(
        reg_wdata[28]), .B2(
        \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[4].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[4].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[4].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[4].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_din_be3/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[4].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_datain [28]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[5].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_7_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[5].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[5].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[5].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[5].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_7_net_[7] ), .A2(\u_spi/cfg_datain [29]), .B1(
        reg_wdata[29]), .B2(
        \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[5].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[5].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[5].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[5].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_din_be3/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[5].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_datain [29]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[6].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_7_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[6].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[6].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[6].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[6].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_7_net_[7] ), .A2(\u_spi/cfg_datain [30]), .B1(
        reg_wdata[30]), .B2(
        \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[6].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[6].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[6].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[6].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_din_be3/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[6].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_datain [30]) );
  INVx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[7].u_bit_reg/U4  ( 
        .A(\u_spi/u_cfg/_7_net_[7] ), .Y(
        \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[7].u_bit_reg/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[7].u_bit_reg/U3  ( 
        .H(\u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[7].u_bit_reg/n4 ) );
  OAI22xp5_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[7].u_bit_reg/U2  ( 
        .A1(\u_spi/u_cfg/_7_net_[7] ), .A2(\u_spi/cfg_datain [31]), .B1(
        reg_wdata[31]), .B2(
        \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[7].u_bit_reg/n1 ), .Y(
        \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[7].u_bit_reg/n5 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[7].u_bit_reg/data_out_reg  ( 
        .D(\u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[7].u_bit_reg/n5 ), .CLK(
        \u_spi/u_cfg/n44 ), .SETN(\u_spi/u_cfg/u_spi_din_be3/n1 ), .RESETN(
        \u_spi/u_cfg/u_spi_din_be3/gen_bit_reg[7].u_bit_reg/n4 ), .QN(
        \u_spi/cfg_datain [31]) );
  INVx1_ASAP7_75t_L \u_core/U6  ( .A(tx_data_avail), .Y(\u_core/n4 ) );
  INVx1_ASAP7_75t_L \u_core/U5  ( .A(\u_core/error_ind [0]), .Y(\u_core/n3 )
         );
  NOR2xp33_ASAP7_75t_L \u_core/U3  ( .A(\u_core/error_ind [1]), .B(\u_core/n3 ), .Y(frm_error) );
  HB1xp67_ASAP7_75t_L \u_core/U2  ( .A(line_reset_n), .Y(\u_core/n2 ) );
  HB1xp67_ASAP7_75t_L \u_core/U1  ( .A(\u_core/n5 ), .Y(n2) );
  AND2x2_ASAP7_75t_L \u_core/U4  ( .A(\u_core/n3 ), .B(\u_core/error_ind [1]), 
        .Y(par_error) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/U114  ( .A(
        \u_core/u_clk_ctl/low_count [10]), .Y(\u_core/u_clk_ctl/n90 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/U113  ( .A(
        \u_core/u_clk_ctl/low_count [9]), .Y(\u_core/u_clk_ctl/n89 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/U112  ( .A(
        \u_core/u_clk_ctl/low_count [7]), .Y(\u_core/u_clk_ctl/n88 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/U111  ( .A(
        \u_core/u_clk_ctl/low_count [6]), .Y(\u_core/u_clk_ctl/n87 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/U110  ( .A(
        \u_core/u_clk_ctl/low_count [5]), .Y(\u_core/u_clk_ctl/n86 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/U109  ( .A(
        \u_core/u_clk_ctl/low_count [4]), .Y(\u_core/u_clk_ctl/n85 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/U108  ( .A(
        \u_core/u_clk_ctl/low_count [3]), .Y(\u_core/u_clk_ctl/n84 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/U107  ( .A(
        \u_core/u_clk_ctl/low_count [2]), .Y(\u_core/u_clk_ctl/n83 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/U106  ( .A(
        \u_core/u_clk_ctl/low_count [1]), .Y(\u_core/u_clk_ctl/n82 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/U105  ( .A(\u_core/u_clk_ctl/n26 ), .Y(
        \u_core/u_clk_ctl/n80 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/U104  ( .A(\u_core/u_clk_ctl/n51 ), .Y(
        \u_core/u_clk_ctl/n60 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/U98  ( .A(\u_core/u_clk_ctl/n50 ), .Y(
        \u_core/u_clk_ctl/n59 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/U97  ( .A(\u_core/u_clk_ctl/n49 ), .Y(
        \u_core/u_clk_ctl/n58 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/U95  ( .A(\u_core/u_clk_ctl/n48 ), .Y(
        \u_core/u_clk_ctl/n57 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/U94  ( .A(\u_core/u_clk_ctl/n47 ), .Y(
        \u_core/u_clk_ctl/n56 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/U93  ( .A(\u_core/u_clk_ctl/n46 ), .Y(
        \u_core/u_clk_ctl/n55 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/U92  ( .A(
        \u_core/u_clk_ctl/low_count [0]), .Y(\u_core/u_clk_ctl/N16 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/U91  ( .A(
        \u_core/u_clk_ctl/low_count [8]), .Y(\u_core/u_clk_ctl/n54 ) );
  XNOR2xp5_ASAP7_75t_L \u_core/u_clk_ctl/U90  ( .A(
        \u_core/u_clk_ctl/low_count [9]), .B(\u_core/u_clk_ctl/n53 ), .Y(
        \u_core/u_clk_ctl/N25 ) );
  OAI21xp33_ASAP7_75t_L \u_core/u_clk_ctl/U89  ( .A1(\u_core/u_clk_ctl/n52 ), 
        .A2(\u_core/u_clk_ctl/n54 ), .B(\u_core/u_clk_ctl/n53 ), .Y(
        \u_core/u_clk_ctl/N24 ) );
  AO21x1_ASAP7_75t_L \u_core/u_clk_ctl/U88  ( .A1(\u_core/u_clk_ctl/n60 ), 
        .A2(\u_core/u_clk_ctl/low_count [7]), .B(\u_core/u_clk_ctl/n52 ), .Y(
        \u_core/u_clk_ctl/N23 ) );
  AO21x1_ASAP7_75t_L \u_core/u_clk_ctl/U87  ( .A1(\u_core/u_clk_ctl/n59 ), 
        .A2(\u_core/u_clk_ctl/low_count [6]), .B(\u_core/u_clk_ctl/n51 ), .Y(
        \u_core/u_clk_ctl/N22 ) );
  AO21x1_ASAP7_75t_L \u_core/u_clk_ctl/U86  ( .A1(\u_core/u_clk_ctl/n58 ), 
        .A2(\u_core/u_clk_ctl/low_count [5]), .B(\u_core/u_clk_ctl/n50 ), .Y(
        \u_core/u_clk_ctl/N21 ) );
  AO21x1_ASAP7_75t_L \u_core/u_clk_ctl/U85  ( .A1(\u_core/u_clk_ctl/n57 ), 
        .A2(\u_core/u_clk_ctl/low_count [4]), .B(\u_core/u_clk_ctl/n49 ), .Y(
        \u_core/u_clk_ctl/N20 ) );
  AO21x1_ASAP7_75t_L \u_core/u_clk_ctl/U84  ( .A1(\u_core/u_clk_ctl/n56 ), 
        .A2(\u_core/u_clk_ctl/low_count [3]), .B(\u_core/u_clk_ctl/n48 ), .Y(
        \u_core/u_clk_ctl/N19 ) );
  AO21x1_ASAP7_75t_L \u_core/u_clk_ctl/U83  ( .A1(\u_core/u_clk_ctl/n55 ), 
        .A2(\u_core/u_clk_ctl/low_count [2]), .B(\u_core/u_clk_ctl/n47 ), .Y(
        \u_core/u_clk_ctl/N18 ) );
  AO21x1_ASAP7_75t_L \u_core/u_clk_ctl/U82  ( .A1(
        \u_core/u_clk_ctl/low_count [0]), .A2(\u_core/u_clk_ctl/low_count [1]), 
        .B(\u_core/u_clk_ctl/n46 ), .Y(\u_core/u_clk_ctl/N17 ) );
  XOR2xp5_ASAP7_75t_L \u_core/u_clk_ctl/U81  ( .A(
        \u_core/u_clk_ctl/low_count [10]), .B(\u_core/u_clk_ctl/n45 ), .Y(
        \u_core/u_clk_ctl/N26 ) );
  NOR2xp33_ASAP7_75t_L \u_core/u_clk_ctl/U80  ( .A(
        \u_core/u_clk_ctl/low_count [9]), .B(\u_core/u_clk_ctl/n53 ), .Y(
        \u_core/u_clk_ctl/n45 ) );
  NAND2xp33_ASAP7_75t_L \u_core/u_clk_ctl/U79  ( .A(\u_core/u_clk_ctl/n52 ), 
        .B(\u_core/u_clk_ctl/n54 ), .Y(\u_core/u_clk_ctl/n53 ) );
  NOR2xp33_ASAP7_75t_L \u_core/u_clk_ctl/U78  ( .A(\u_core/u_clk_ctl/n60 ), 
        .B(\u_core/u_clk_ctl/low_count [7]), .Y(\u_core/u_clk_ctl/n52 ) );
  NOR2xp33_ASAP7_75t_L \u_core/u_clk_ctl/U77  ( .A(\u_core/u_clk_ctl/n59 ), 
        .B(\u_core/u_clk_ctl/low_count [6]), .Y(\u_core/u_clk_ctl/n51 ) );
  NOR2xp33_ASAP7_75t_L \u_core/u_clk_ctl/U76  ( .A(\u_core/u_clk_ctl/n58 ), 
        .B(\u_core/u_clk_ctl/low_count [5]), .Y(\u_core/u_clk_ctl/n50 ) );
  NOR2xp33_ASAP7_75t_L \u_core/u_clk_ctl/U75  ( .A(\u_core/u_clk_ctl/n57 ), 
        .B(\u_core/u_clk_ctl/low_count [4]), .Y(\u_core/u_clk_ctl/n49 ) );
  NOR2xp33_ASAP7_75t_L \u_core/u_clk_ctl/U74  ( .A(\u_core/u_clk_ctl/n56 ), 
        .B(\u_core/u_clk_ctl/low_count [3]), .Y(\u_core/u_clk_ctl/n48 ) );
  NOR2xp33_ASAP7_75t_L \u_core/u_clk_ctl/U73  ( .A(\u_core/u_clk_ctl/n55 ), 
        .B(\u_core/u_clk_ctl/low_count [2]), .Y(\u_core/u_clk_ctl/n47 ) );
  NOR2xp33_ASAP7_75t_L \u_core/u_clk_ctl/U72  ( .A(
        \u_core/u_clk_ctl/low_count [1]), .B(\u_core/u_clk_ctl/low_count [0]), 
        .Y(\u_core/u_clk_ctl/n46 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/U71  ( .A(\u_core/u_clk_ctl/n35 ), .Y(
        \u_core/u_clk_ctl/n44 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/U69  ( .A(\u_core/u_clk_ctl/n34 ), .Y(
        \u_core/u_clk_ctl/n43 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/U67  ( .A(\u_core/u_clk_ctl/n33 ), .Y(
        \u_core/u_clk_ctl/n42 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/U65  ( .A(\u_core/u_clk_ctl/n32 ), .Y(
        \u_core/u_clk_ctl/n41 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/U63  ( .A(\u_core/u_clk_ctl/n31 ), .Y(
        \u_core/u_clk_ctl/n40 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/U61  ( .A(\u_core/u_clk_ctl/n30 ), .Y(
        \u_core/u_clk_ctl/n39 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/U59  ( .A(
        \u_core/u_clk_ctl/high_count [0]), .Y(\u_core/u_clk_ctl/N4 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/U57  ( .A(
        \u_core/u_clk_ctl/high_count [8]), .Y(\u_core/u_clk_ctl/n38 ) );
  XNOR2xp5_ASAP7_75t_L \u_core/u_clk_ctl/U55  ( .A(
        \u_core/u_clk_ctl/high_count [9]), .B(\u_core/u_clk_ctl/n37 ), .Y(
        \u_core/u_clk_ctl/N13 ) );
  OAI21xp33_ASAP7_75t_L \u_core/u_clk_ctl/U53  ( .A1(\u_core/u_clk_ctl/n36 ), 
        .A2(\u_core/u_clk_ctl/n38 ), .B(\u_core/u_clk_ctl/n37 ), .Y(
        \u_core/u_clk_ctl/N12 ) );
  AO21x1_ASAP7_75t_L \u_core/u_clk_ctl/U51  ( .A1(\u_core/u_clk_ctl/n44 ), 
        .A2(\u_core/u_clk_ctl/high_count [7]), .B(\u_core/u_clk_ctl/n36 ), .Y(
        \u_core/u_clk_ctl/N11 ) );
  AO21x1_ASAP7_75t_L \u_core/u_clk_ctl/U49  ( .A1(\u_core/u_clk_ctl/n43 ), 
        .A2(\u_core/u_clk_ctl/high_count [6]), .B(\u_core/u_clk_ctl/n35 ), .Y(
        \u_core/u_clk_ctl/N10 ) );
  AO21x1_ASAP7_75t_L \u_core/u_clk_ctl/U48  ( .A1(\u_core/u_clk_ctl/n42 ), 
        .A2(\u_core/u_clk_ctl/high_count [5]), .B(\u_core/u_clk_ctl/n34 ), .Y(
        \u_core/u_clk_ctl/N9 ) );
  AO21x1_ASAP7_75t_L \u_core/u_clk_ctl/U47  ( .A1(\u_core/u_clk_ctl/n41 ), 
        .A2(\u_core/u_clk_ctl/high_count [4]), .B(\u_core/u_clk_ctl/n33 ), .Y(
        \u_core/u_clk_ctl/N8 ) );
  AO21x1_ASAP7_75t_L \u_core/u_clk_ctl/U46  ( .A1(\u_core/u_clk_ctl/n40 ), 
        .A2(\u_core/u_clk_ctl/high_count [3]), .B(\u_core/u_clk_ctl/n32 ), .Y(
        \u_core/u_clk_ctl/N7 ) );
  AO21x1_ASAP7_75t_L \u_core/u_clk_ctl/U45  ( .A1(\u_core/u_clk_ctl/n39 ), 
        .A2(\u_core/u_clk_ctl/high_count [2]), .B(\u_core/u_clk_ctl/n31 ), .Y(
        \u_core/u_clk_ctl/N6 ) );
  AO21x1_ASAP7_75t_L \u_core/u_clk_ctl/U44  ( .A1(
        \u_core/u_clk_ctl/high_count [0]), .A2(
        \u_core/u_clk_ctl/high_count [1]), .B(\u_core/u_clk_ctl/n30 ), .Y(
        \u_core/u_clk_ctl/N5 ) );
  XOR2xp5_ASAP7_75t_L \u_core/u_clk_ctl/U43  ( .A(
        \u_core/u_clk_ctl/high_count [10]), .B(\u_core/u_clk_ctl/n29 ), .Y(
        \u_core/u_clk_ctl/N14 ) );
  NOR2xp33_ASAP7_75t_L \u_core/u_clk_ctl/U42  ( .A(
        \u_core/u_clk_ctl/high_count [9]), .B(\u_core/u_clk_ctl/n37 ), .Y(
        \u_core/u_clk_ctl/n29 ) );
  NAND2xp33_ASAP7_75t_L \u_core/u_clk_ctl/U41  ( .A(\u_core/u_clk_ctl/n36 ), 
        .B(\u_core/u_clk_ctl/n38 ), .Y(\u_core/u_clk_ctl/n37 ) );
  NOR2xp33_ASAP7_75t_L \u_core/u_clk_ctl/U40  ( .A(\u_core/u_clk_ctl/n44 ), 
        .B(\u_core/u_clk_ctl/high_count [7]), .Y(\u_core/u_clk_ctl/n36 ) );
  NOR2xp33_ASAP7_75t_L \u_core/u_clk_ctl/U39  ( .A(\u_core/u_clk_ctl/n43 ), 
        .B(\u_core/u_clk_ctl/high_count [6]), .Y(\u_core/u_clk_ctl/n35 ) );
  NOR2xp33_ASAP7_75t_L \u_core/u_clk_ctl/U38  ( .A(\u_core/u_clk_ctl/n42 ), 
        .B(\u_core/u_clk_ctl/high_count [5]), .Y(\u_core/u_clk_ctl/n34 ) );
  NOR2xp33_ASAP7_75t_L \u_core/u_clk_ctl/U37  ( .A(\u_core/u_clk_ctl/n41 ), 
        .B(\u_core/u_clk_ctl/high_count [4]), .Y(\u_core/u_clk_ctl/n33 ) );
  NOR2xp33_ASAP7_75t_L \u_core/u_clk_ctl/U36  ( .A(\u_core/u_clk_ctl/n40 ), 
        .B(\u_core/u_clk_ctl/high_count [3]), .Y(\u_core/u_clk_ctl/n32 ) );
  NOR2xp33_ASAP7_75t_L \u_core/u_clk_ctl/U35  ( .A(\u_core/u_clk_ctl/n39 ), 
        .B(\u_core/u_clk_ctl/high_count [2]), .Y(\u_core/u_clk_ctl/n31 ) );
  NOR2xp33_ASAP7_75t_L \u_core/u_clk_ctl/U34  ( .A(
        \u_core/u_clk_ctl/high_count [1]), .B(\u_core/u_clk_ctl/high_count [0]), .Y(\u_core/u_clk_ctl/n30 ) );
  AND2x2_ASAP7_75t_L \u_core/u_clk_ctl/U33  ( .A(\u_core/u_clk_ctl/n74 ), .B(
        \u_core/u_clk_ctl/n75 ), .Y(\u_core/u_clk_ctl/n25 ) );
  NOR3xp33_ASAP7_75t_L \u_core/u_clk_ctl/U32  ( .A(
        \u_core/u_clk_ctl/low_count [7]), .B(\u_core/u_clk_ctl/low_count [9]), 
        .C(\u_core/u_clk_ctl/low_count [8]), .Y(\u_core/u_clk_ctl/n76 ) );
  HB1xp67_ASAP7_75t_L \u_core/u_clk_ctl/U31  ( .A(\u_core/n2 ), .Y(
        \u_core/u_clk_ctl/n28 ) );
  HB1xp67_ASAP7_75t_L \u_core/u_clk_ctl/U30  ( .A(\u_core/n2 ), .Y(
        \u_core/u_clk_ctl/n27 ) );
  NOR2xp33_ASAP7_75t_L \u_core/u_clk_ctl/U29  ( .A(\u_core/u_clk_ctl/n81 ), 
        .B(\u_core/u_clk_ctl/n75 ), .Y(\u_core/u_clk_ctl/n61 ) );
  HB1xp67_ASAP7_75t_L \u_core/u_clk_ctl/U28  ( .A(\u_core/u_clk_ctl/n61 ), .Y(
        \u_core/u_clk_ctl/n26 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/U27  ( .A(\u_core/u_clk_ctl/n74 ), .Y(
        \u_core/u_clk_ctl/n81 ) );
  OA21x2_ASAP7_75t_L \u_core/u_clk_ctl/U26  ( .A1(\u_core/n5 ), .A2(
        \u_core/u_clk_ctl/n80 ), .B(\u_core/u_clk_ctl/n74 ), .Y(
        \u_core/u_clk_ctl/n23 ) );
  AOI22xp5_ASAP7_75t_L \u_core/u_clk_ctl/U25  ( .A1(\u_core/u_clk_ctl/N10 ), 
        .A2(\u_core/u_clk_ctl/n81 ), .B1(\u_core/u_clk_ctl/N33 ), .B2(
        \u_core/u_clk_ctl/n26 ), .Y(\u_core/u_clk_ctl/n22 ) );
  AOI22xp5_ASAP7_75t_L \u_core/u_clk_ctl/U24  ( .A1(\u_core/u_clk_ctl/N9 ), 
        .A2(\u_core/u_clk_ctl/n81 ), .B1(\u_core/u_clk_ctl/N32 ), .B2(
        \u_core/u_clk_ctl/n26 ), .Y(\u_core/u_clk_ctl/n21 ) );
  AOI22xp5_ASAP7_75t_L \u_core/u_clk_ctl/U23  ( .A1(\u_core/u_clk_ctl/N8 ), 
        .A2(\u_core/u_clk_ctl/n81 ), .B1(\u_core/u_clk_ctl/N31 ), .B2(
        \u_core/u_clk_ctl/n26 ), .Y(\u_core/u_clk_ctl/n20 ) );
  AOI22xp5_ASAP7_75t_L \u_core/u_clk_ctl/U22  ( .A1(\u_core/u_clk_ctl/N7 ), 
        .A2(\u_core/u_clk_ctl/n81 ), .B1(\u_core/u_clk_ctl/N30 ), .B2(
        \u_core/u_clk_ctl/n26 ), .Y(\u_core/u_clk_ctl/n19 ) );
  AOI22xp5_ASAP7_75t_L \u_core/u_clk_ctl/U21  ( .A1(\u_core/u_clk_ctl/N6 ), 
        .A2(\u_core/u_clk_ctl/n81 ), .B1(\u_core/u_clk_ctl/N29 ), .B2(
        \u_core/u_clk_ctl/n26 ), .Y(\u_core/u_clk_ctl/n18 ) );
  AOI22xp5_ASAP7_75t_L \u_core/u_clk_ctl/U20  ( .A1(\u_core/u_clk_ctl/N5 ), 
        .A2(\u_core/u_clk_ctl/n81 ), .B1(\u_core/u_clk_ctl/N28 ), .B2(
        \u_core/u_clk_ctl/n26 ), .Y(\u_core/u_clk_ctl/n17 ) );
  AOI22xp5_ASAP7_75t_L \u_core/u_clk_ctl/U19  ( .A1(\u_core/u_clk_ctl/N4 ), 
        .A2(\u_core/u_clk_ctl/n81 ), .B1(\u_core/u_clk_ctl/N27 ), .B2(
        \u_core/u_clk_ctl/n26 ), .Y(\u_core/u_clk_ctl/n16 ) );
  OA21x2_ASAP7_75t_L \u_core/u_clk_ctl/U18  ( .A1(\u_core/u_clk_ctl/n25 ), 
        .A2(\u_core/u_clk_ctl/n87 ), .B(\u_core/u_clk_ctl/n67 ), .Y(
        \u_core/u_clk_ctl/n15 ) );
  OA21x2_ASAP7_75t_L \u_core/u_clk_ctl/U17  ( .A1(\u_core/u_clk_ctl/n25 ), 
        .A2(\u_core/u_clk_ctl/n85 ), .B(\u_core/u_clk_ctl/n69 ), .Y(
        \u_core/u_clk_ctl/n14 ) );
  OA21x2_ASAP7_75t_L \u_core/u_clk_ctl/U16  ( .A1(\u_core/u_clk_ctl/n25 ), 
        .A2(\u_core/u_clk_ctl/n83 ), .B(\u_core/u_clk_ctl/n71 ), .Y(
        \u_core/u_clk_ctl/n13 ) );
  OA21x2_ASAP7_75t_L \u_core/u_clk_ctl/U15  ( .A1(\u_core/u_clk_ctl/n25 ), 
        .A2(\u_core/u_clk_ctl/n82 ), .B(\u_core/u_clk_ctl/n73 ), .Y(
        \u_core/u_clk_ctl/n12 ) );
  OA21x2_ASAP7_75t_L \u_core/u_clk_ctl/U14  ( .A1(\u_core/u_clk_ctl/n62 ), 
        .A2(\u_core/u_clk_ctl/n86 ), .B(\u_core/u_clk_ctl/n68 ), .Y(
        \u_core/u_clk_ctl/n11 ) );
  OA21x2_ASAP7_75t_L \u_core/u_clk_ctl/U13  ( .A1(\u_core/u_clk_ctl/n62 ), 
        .A2(\u_core/u_clk_ctl/n84 ), .B(\u_core/u_clk_ctl/n70 ), .Y(
        \u_core/u_clk_ctl/n10 ) );
  AOI22xp5_ASAP7_75t_L \u_core/u_clk_ctl/U12  ( .A1(\u_core/u_clk_ctl/N11 ), 
        .A2(\u_core/u_clk_ctl/n81 ), .B1(\u_core/u_clk_ctl/N34 ), .B2(
        \u_core/u_clk_ctl/n26 ), .Y(\u_core/u_clk_ctl/n9 ) );
  OA21x2_ASAP7_75t_L \u_core/u_clk_ctl/U11  ( .A1(\u_core/u_clk_ctl/n62 ), 
        .A2(\u_core/u_clk_ctl/n88 ), .B(\u_core/u_clk_ctl/n66 ), .Y(
        \u_core/u_clk_ctl/n8 ) );
  AOI22xp5_ASAP7_75t_L \u_core/u_clk_ctl/U10  ( .A1(\u_core/u_clk_ctl/N13 ), 
        .A2(\u_core/u_clk_ctl/n81 ), .B1(\u_core/u_clk_ctl/N36 ), .B2(
        \u_core/u_clk_ctl/n26 ), .Y(\u_core/u_clk_ctl/n7 ) );
  AOI22xp5_ASAP7_75t_L \u_core/u_clk_ctl/U9  ( .A1(\u_core/u_clk_ctl/N12 ), 
        .A2(\u_core/u_clk_ctl/n81 ), .B1(\u_core/u_clk_ctl/N35 ), .B2(
        \u_core/u_clk_ctl/n26 ), .Y(\u_core/u_clk_ctl/n6 ) );
  OA21x2_ASAP7_75t_L \u_core/u_clk_ctl/U8  ( .A1(\u_core/u_clk_ctl/n62 ), .A2(
        \u_core/u_clk_ctl/n89 ), .B(\u_core/u_clk_ctl/n64 ), .Y(
        \u_core/u_clk_ctl/n5 ) );
  AOI22xp5_ASAP7_75t_L \u_core/u_clk_ctl/U7  ( .A1(\u_core/u_clk_ctl/N14 ), 
        .A2(\u_core/u_clk_ctl/n81 ), .B1(\u_core/u_clk_ctl/N37 ), .B2(
        \u_core/u_clk_ctl/n26 ), .Y(\u_core/u_clk_ctl/n4 ) );
  OA21x2_ASAP7_75t_L \u_core/u_clk_ctl/U6  ( .A1(\u_core/u_clk_ctl/n25 ), .A2(
        \u_core/u_clk_ctl/n90 ), .B(\u_core/u_clk_ctl/n63 ), .Y(
        \u_core/u_clk_ctl/n3 ) );
  OA21x2_ASAP7_75t_L \u_core/u_clk_ctl/U5  ( .A1(\u_core/u_clk_ctl/n62 ), .A2(
        \u_core/u_clk_ctl/N16 ), .B(\u_core/u_clk_ctl/n72 ), .Y(
        \u_core/u_clk_ctl/n2 ) );
  OA21x2_ASAP7_75t_L \u_core/u_clk_ctl/U4  ( .A1(\u_core/u_clk_ctl/n25 ), .A2(
        \u_core/u_clk_ctl/n54 ), .B(\u_core/u_clk_ctl/n65 ), .Y(
        \u_core/u_clk_ctl/n1 ) );
  TIEHIx1_ASAP7_75t_L \u_core/u_clk_ctl/U3  ( .H(\u_core/u_clk_ctl/n24 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_clk_ctl/low_count_reg[10]  ( .D(
        \u_core/u_clk_ctl/n3 ), .CLK(line_clk), .SETN(\u_core/u_clk_ctl/n27 ), 
        .RESETN(\u_core/u_clk_ctl/n24 ), .QN(\u_core/u_clk_ctl/low_count [10])
         );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_clk_ctl/high_count_reg[10]  ( .D(
        \u_core/u_clk_ctl/n4 ), .CLK(line_clk), .SETN(\u_core/u_clk_ctl/n28 ), 
        .RESETN(\u_core/u_clk_ctl/n24 ), .QN(\u_core/u_clk_ctl/high_count [10]) );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_clk_ctl/low_count_reg[8]  ( .D(
        \u_core/u_clk_ctl/n1 ), .CLK(line_clk), .SETN(\u_core/u_clk_ctl/n27 ), 
        .RESETN(\u_core/u_clk_ctl/n24 ), .QN(\u_core/u_clk_ctl/low_count [8])
         );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_clk_ctl/low_count_reg[9]  ( .D(
        \u_core/u_clk_ctl/n5 ), .CLK(line_clk), .SETN(\u_core/u_clk_ctl/n27 ), 
        .RESETN(\u_core/u_clk_ctl/n24 ), .QN(\u_core/u_clk_ctl/low_count [9])
         );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_clk_ctl/high_count_reg[8]  ( .D(
        \u_core/u_clk_ctl/n6 ), .CLK(line_clk), .SETN(\u_core/u_clk_ctl/n28 ), 
        .RESETN(\u_core/u_clk_ctl/n24 ), .QN(\u_core/u_clk_ctl/high_count [8])
         );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_clk_ctl/high_count_reg[9]  ( .D(
        \u_core/u_clk_ctl/n7 ), .CLK(line_clk), .SETN(\u_core/u_clk_ctl/n28 ), 
        .RESETN(\u_core/u_clk_ctl/n24 ), .QN(\u_core/u_clk_ctl/high_count [9])
         );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_clk_ctl/low_count_reg[7]  ( .D(
        \u_core/u_clk_ctl/n8 ), .CLK(line_clk), .SETN(\u_core/u_clk_ctl/n27 ), 
        .RESETN(\u_core/u_clk_ctl/n24 ), .QN(\u_core/u_clk_ctl/low_count [7])
         );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_clk_ctl/high_count_reg[7]  ( .D(
        \u_core/u_clk_ctl/n9 ), .CLK(line_clk), .SETN(\u_core/u_clk_ctl/n28 ), 
        .RESETN(\u_core/u_clk_ctl/n24 ), .QN(\u_core/u_clk_ctl/high_count [7])
         );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_clk_ctl/low_count_reg[0]  ( .D(
        \u_core/u_clk_ctl/n2 ), .CLK(line_clk), .SETN(\u_core/u_clk_ctl/n27 ), 
        .RESETN(\u_core/u_clk_ctl/n24 ), .QN(\u_core/u_clk_ctl/low_count [0])
         );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_clk_ctl/low_count_reg[1]  ( .D(
        \u_core/u_clk_ctl/n12 ), .CLK(line_clk), .SETN(\u_core/u_clk_ctl/n27 ), 
        .RESETN(\u_core/u_clk_ctl/n24 ), .QN(\u_core/u_clk_ctl/low_count [1])
         );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_clk_ctl/low_count_reg[2]  ( .D(
        \u_core/u_clk_ctl/n13 ), .CLK(line_clk), .SETN(\u_core/u_clk_ctl/n27 ), 
        .RESETN(\u_core/u_clk_ctl/n24 ), .QN(\u_core/u_clk_ctl/low_count [2])
         );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_clk_ctl/low_count_reg[3]  ( .D(
        \u_core/u_clk_ctl/n10 ), .CLK(line_clk), .SETN(\u_core/u_clk_ctl/n27 ), 
        .RESETN(\u_core/u_clk_ctl/n24 ), .QN(\u_core/u_clk_ctl/low_count [3])
         );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_clk_ctl/low_count_reg[4]  ( .D(
        \u_core/u_clk_ctl/n14 ), .CLK(line_clk), .SETN(\u_core/u_clk_ctl/n27 ), 
        .RESETN(\u_core/u_clk_ctl/n24 ), .QN(\u_core/u_clk_ctl/low_count [4])
         );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_clk_ctl/low_count_reg[5]  ( .D(
        \u_core/u_clk_ctl/n11 ), .CLK(line_clk), .SETN(\u_core/u_clk_ctl/n27 ), 
        .RESETN(\u_core/u_clk_ctl/n24 ), .QN(\u_core/u_clk_ctl/low_count [5])
         );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_clk_ctl/low_count_reg[6]  ( .D(
        \u_core/u_clk_ctl/n15 ), .CLK(line_clk), .SETN(\u_core/u_clk_ctl/n27 ), 
        .RESETN(\u_core/u_clk_ctl/n24 ), .QN(\u_core/u_clk_ctl/low_count [6])
         );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_clk_ctl/high_count_reg[0]  ( .D(
        \u_core/u_clk_ctl/n16 ), .CLK(line_clk), .SETN(\u_core/u_clk_ctl/n28 ), 
        .RESETN(\u_core/u_clk_ctl/n24 ), .QN(\u_core/u_clk_ctl/high_count [0])
         );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_clk_ctl/high_count_reg[1]  ( .D(
        \u_core/u_clk_ctl/n17 ), .CLK(line_clk), .SETN(\u_core/u_clk_ctl/n28 ), 
        .RESETN(\u_core/u_clk_ctl/n24 ), .QN(\u_core/u_clk_ctl/high_count [1])
         );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_clk_ctl/high_count_reg[2]  ( .D(
        \u_core/u_clk_ctl/n18 ), .CLK(line_clk), .SETN(\u_core/u_clk_ctl/n28 ), 
        .RESETN(\u_core/u_clk_ctl/n24 ), .QN(\u_core/u_clk_ctl/high_count [2])
         );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_clk_ctl/high_count_reg[3]  ( .D(
        \u_core/u_clk_ctl/n19 ), .CLK(line_clk), .SETN(\u_core/u_clk_ctl/n28 ), 
        .RESETN(\u_core/u_clk_ctl/n24 ), .QN(\u_core/u_clk_ctl/high_count [3])
         );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_clk_ctl/high_count_reg[4]  ( .D(
        \u_core/u_clk_ctl/n20 ), .CLK(line_clk), .SETN(\u_core/u_clk_ctl/n28 ), 
        .RESETN(\u_core/u_clk_ctl/n24 ), .QN(\u_core/u_clk_ctl/high_count [4])
         );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_clk_ctl/high_count_reg[5]  ( .D(
        \u_core/u_clk_ctl/n21 ), .CLK(line_clk), .SETN(\u_core/u_clk_ctl/n28 ), 
        .RESETN(\u_core/u_clk_ctl/n24 ), .QN(\u_core/u_clk_ctl/high_count [5])
         );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_clk_ctl/high_count_reg[6]  ( .D(
        \u_core/u_clk_ctl/n22 ), .CLK(line_clk), .SETN(\u_core/u_clk_ctl/n28 ), 
        .RESETN(\u_core/u_clk_ctl/n24 ), .QN(\u_core/u_clk_ctl/high_count [6])
         );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_clk_ctl/mclk_div_reg  ( .D(
        \u_core/u_clk_ctl/n23 ), .CLK(line_clk), .SETN(\u_core/n2 ), .RESETN(
        \u_core/u_clk_ctl/n24 ), .QN(\u_core/n5 ) );
  OR3x1_ASAP7_75t_L \u_core/u_clk_ctl/U103  ( .A(
        \u_core/u_clk_ctl/high_count [9]), .B(\u_core/u_clk_ctl/high_count [8]), .C(\u_core/u_clk_ctl/high_count [7]), .Y(\u_core/u_clk_ctl/n78 ) );
  OR5x1_ASAP7_75t_L \u_core/u_clk_ctl/U102  ( .A(
        \u_core/u_clk_ctl/high_count [3]), .B(\u_core/u_clk_ctl/high_count [2]), .C(\u_core/u_clk_ctl/high_count [1]), .D(\u_core/u_clk_ctl/high_count [10]), 
        .E(\u_core/u_clk_ctl/high_count [0]), .Y(\u_core/u_clk_ctl/n79 ) );
  NOR5xp2_ASAP7_75t_L \u_core/u_clk_ctl/U101  ( .A(
        \u_core/u_clk_ctl/high_count [6]), .B(\u_core/u_clk_ctl/high_count [5]), .C(\u_core/u_clk_ctl/high_count [4]), .D(\u_core/u_clk_ctl/n78 ), .E(
        \u_core/u_clk_ctl/n79 ), .Y(\u_core/u_clk_ctl/n74 ) );
  NOR5xp2_ASAP7_75t_L \u_core/u_clk_ctl/U100  ( .A(
        \u_core/u_clk_ctl/low_count [10]), .B(\u_core/u_clk_ctl/low_count [0]), 
        .C(\u_core/u_clk_ctl/low_count [1]), .D(
        \u_core/u_clk_ctl/low_count [3]), .E(\u_core/u_clk_ctl/low_count [2]), 
        .Y(\u_core/u_clk_ctl/n77 ) );
  NAND5xp2_ASAP7_75t_L \u_core/u_clk_ctl/U99  ( .A(\u_core/u_clk_ctl/n86 ), 
        .B(\u_core/u_clk_ctl/n87 ), .C(\u_core/u_clk_ctl/n85 ), .D(
        \u_core/u_clk_ctl/n76 ), .E(\u_core/u_clk_ctl/n77 ), .Y(
        \u_core/u_clk_ctl/n75 ) );
  AND2x2_ASAP7_75t_L \u_core/u_clk_ctl/U96  ( .A(\u_core/u_clk_ctl/n74 ), .B(
        \u_core/u_clk_ctl/n75 ), .Y(\u_core/u_clk_ctl/n62 ) );
  AOI22xp5_ASAP7_75t_L \u_core/u_clk_ctl/U70  ( .A1(\u_core/u_clk_ctl/N39 ), 
        .A2(\u_core/u_clk_ctl/n26 ), .B1(\u_core/u_clk_ctl/N17 ), .B2(
        \u_core/u_clk_ctl/n62 ), .Y(\u_core/u_clk_ctl/n73 ) );
  AOI22xp5_ASAP7_75t_L \u_core/u_clk_ctl/U68  ( .A1(\u_core/u_clk_ctl/N38 ), 
        .A2(\u_core/u_clk_ctl/n26 ), .B1(\u_core/u_clk_ctl/N16 ), .B2(
        \u_core/u_clk_ctl/n25 ), .Y(\u_core/u_clk_ctl/n72 ) );
  AOI22xp5_ASAP7_75t_L \u_core/u_clk_ctl/U66  ( .A1(\u_core/u_clk_ctl/N40 ), 
        .A2(\u_core/u_clk_ctl/n26 ), .B1(\u_core/u_clk_ctl/N18 ), .B2(
        \u_core/u_clk_ctl/n62 ), .Y(\u_core/u_clk_ctl/n71 ) );
  AOI22xp5_ASAP7_75t_L \u_core/u_clk_ctl/U64  ( .A1(\u_core/u_clk_ctl/N41 ), 
        .A2(\u_core/u_clk_ctl/n26 ), .B1(\u_core/u_clk_ctl/N19 ), .B2(
        \u_core/u_clk_ctl/n25 ), .Y(\u_core/u_clk_ctl/n70 ) );
  AOI22xp5_ASAP7_75t_L \u_core/u_clk_ctl/U62  ( .A1(\u_core/u_clk_ctl/N42 ), 
        .A2(\u_core/u_clk_ctl/n26 ), .B1(\u_core/u_clk_ctl/N20 ), .B2(
        \u_core/u_clk_ctl/n62 ), .Y(\u_core/u_clk_ctl/n69 ) );
  AOI22xp5_ASAP7_75t_L \u_core/u_clk_ctl/U60  ( .A1(\u_core/u_clk_ctl/N43 ), 
        .A2(\u_core/u_clk_ctl/n26 ), .B1(\u_core/u_clk_ctl/N21 ), .B2(
        \u_core/u_clk_ctl/n25 ), .Y(\u_core/u_clk_ctl/n68 ) );
  AOI22xp5_ASAP7_75t_L \u_core/u_clk_ctl/U58  ( .A1(\u_core/u_clk_ctl/N44 ), 
        .A2(\u_core/u_clk_ctl/n26 ), .B1(\u_core/u_clk_ctl/N22 ), .B2(
        \u_core/u_clk_ctl/n62 ), .Y(\u_core/u_clk_ctl/n67 ) );
  AOI22xp5_ASAP7_75t_L \u_core/u_clk_ctl/U56  ( .A1(\u_core/u_clk_ctl/N45 ), 
        .A2(\u_core/u_clk_ctl/n26 ), .B1(\u_core/u_clk_ctl/N23 ), .B2(
        \u_core/u_clk_ctl/n25 ), .Y(\u_core/u_clk_ctl/n66 ) );
  AOI22xp5_ASAP7_75t_L \u_core/u_clk_ctl/U54  ( .A1(\u_core/u_clk_ctl/N46 ), 
        .A2(\u_core/u_clk_ctl/n26 ), .B1(\u_core/u_clk_ctl/N24 ), .B2(
        \u_core/u_clk_ctl/n62 ), .Y(\u_core/u_clk_ctl/n65 ) );
  AOI22xp5_ASAP7_75t_L \u_core/u_clk_ctl/U52  ( .A1(\u_core/u_clk_ctl/N47 ), 
        .A2(\u_core/u_clk_ctl/n26 ), .B1(\u_core/u_clk_ctl/N25 ), .B2(
        \u_core/u_clk_ctl/n25 ), .Y(\u_core/u_clk_ctl/n64 ) );
  AOI22xp5_ASAP7_75t_L \u_core/u_clk_ctl/U50  ( .A1(\u_core/u_clk_ctl/N48 ), 
        .A2(\u_core/u_clk_ctl/n26 ), .B1(\u_core/u_clk_ctl/N26 ), .B2(
        \u_core/u_clk_ctl/n62 ), .Y(\u_core/u_clk_ctl/n63 ) );
  XNOR2xp5_ASAP7_75t_L \u_core/u_clk_ctl/add_115_round/U20  ( .A(
        \u_core/u_clk_ctl/add_115_round/n20 ), .B(cfg_baud_16x[11]), .Y(
        \u_core/u_clk_ctl/N37 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/add_115_round/U19  ( .A(
        \u_core/u_clk_ctl/add_115_round/n39 ), .Y(\u_core/u_clk_ctl/N27 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/add_115_round/U18  ( .A(
        \u_core/u_clk_ctl/add_115_round/n38 ), .Y(
        \u_core/u_clk_ctl/add_115_round/n18 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/add_115_round/U17  ( .A(
        \u_core/u_clk_ctl/add_115_round/n37 ), .Y(\u_core/u_clk_ctl/N28 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/add_115_round/U16  ( .A(
        \u_core/u_clk_ctl/add_115_round/n36 ), .Y(
        \u_core/u_clk_ctl/add_115_round/n16 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/add_115_round/U15  ( .A(
        \u_core/u_clk_ctl/add_115_round/n35 ), .Y(\u_core/u_clk_ctl/N29 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/add_115_round/U14  ( .A(
        \u_core/u_clk_ctl/add_115_round/n34 ), .Y(
        \u_core/u_clk_ctl/add_115_round/n14 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/add_115_round/U13  ( .A(
        \u_core/u_clk_ctl/add_115_round/n33 ), .Y(\u_core/u_clk_ctl/N30 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/add_115_round/U12  ( .A(
        \u_core/u_clk_ctl/add_115_round/n32 ), .Y(
        \u_core/u_clk_ctl/add_115_round/n12 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/add_115_round/U11  ( .A(
        \u_core/u_clk_ctl/add_115_round/n31 ), .Y(\u_core/u_clk_ctl/N31 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/add_115_round/U10  ( .A(
        \u_core/u_clk_ctl/add_115_round/n30 ), .Y(
        \u_core/u_clk_ctl/add_115_round/n10 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/add_115_round/U9  ( .A(
        \u_core/u_clk_ctl/add_115_round/n29 ), .Y(\u_core/u_clk_ctl/N32 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/add_115_round/U8  ( .A(
        \u_core/u_clk_ctl/add_115_round/n28 ), .Y(
        \u_core/u_clk_ctl/add_115_round/n8 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/add_115_round/U7  ( .A(
        \u_core/u_clk_ctl/add_115_round/n27 ), .Y(\u_core/u_clk_ctl/N33 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/add_115_round/U6  ( .A(
        \u_core/u_clk_ctl/add_115_round/n26 ), .Y(
        \u_core/u_clk_ctl/add_115_round/n6 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/add_115_round/U5  ( .A(
        \u_core/u_clk_ctl/add_115_round/n25 ), .Y(\u_core/u_clk_ctl/N34 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/add_115_round/U4  ( .A(
        \u_core/u_clk_ctl/add_115_round/n24 ), .Y(
        \u_core/u_clk_ctl/add_115_round/n4 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/add_115_round/U3  ( .A(
        \u_core/u_clk_ctl/add_115_round/n23 ), .Y(\u_core/u_clk_ctl/N35 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/add_115_round/U2  ( .A(
        \u_core/u_clk_ctl/add_115_round/n22 ), .Y(
        \u_core/u_clk_ctl/add_115_round/n2 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/add_115_round/U1  ( .A(
        \u_core/u_clk_ctl/add_115_round/n21 ), .Y(\u_core/u_clk_ctl/N36 ) );
  HAxp5_ASAP7_75t_L \u_core/u_clk_ctl/add_115_round/U1_1_1  ( .A(
        cfg_baud_16x[1]), .B(cfg_baud_16x[0]), .CON(
        \u_core/u_clk_ctl/add_115_round/n38 ), .SN(
        \u_core/u_clk_ctl/add_115_round/n39 ) );
  HAxp5_ASAP7_75t_L \u_core/u_clk_ctl/add_115_round/U1_1_2  ( .A(
        cfg_baud_16x[2]), .B(\u_core/u_clk_ctl/add_115_round/n18 ), .CON(
        \u_core/u_clk_ctl/add_115_round/n36 ), .SN(
        \u_core/u_clk_ctl/add_115_round/n37 ) );
  HAxp5_ASAP7_75t_L \u_core/u_clk_ctl/add_115_round/U1_1_3  ( .A(
        cfg_baud_16x[3]), .B(\u_core/u_clk_ctl/add_115_round/n16 ), .CON(
        \u_core/u_clk_ctl/add_115_round/n34 ), .SN(
        \u_core/u_clk_ctl/add_115_round/n35 ) );
  HAxp5_ASAP7_75t_L \u_core/u_clk_ctl/add_115_round/U1_1_4  ( .A(
        cfg_baud_16x[4]), .B(\u_core/u_clk_ctl/add_115_round/n14 ), .CON(
        \u_core/u_clk_ctl/add_115_round/n32 ), .SN(
        \u_core/u_clk_ctl/add_115_round/n33 ) );
  HAxp5_ASAP7_75t_L \u_core/u_clk_ctl/add_115_round/U1_1_5  ( .A(
        cfg_baud_16x[5]), .B(\u_core/u_clk_ctl/add_115_round/n12 ), .CON(
        \u_core/u_clk_ctl/add_115_round/n30 ), .SN(
        \u_core/u_clk_ctl/add_115_round/n31 ) );
  HAxp5_ASAP7_75t_L \u_core/u_clk_ctl/add_115_round/U1_1_6  ( .A(
        cfg_baud_16x[6]), .B(\u_core/u_clk_ctl/add_115_round/n10 ), .CON(
        \u_core/u_clk_ctl/add_115_round/n28 ), .SN(
        \u_core/u_clk_ctl/add_115_round/n29 ) );
  HAxp5_ASAP7_75t_L \u_core/u_clk_ctl/add_115_round/U1_1_7  ( .A(
        cfg_baud_16x[7]), .B(\u_core/u_clk_ctl/add_115_round/n8 ), .CON(
        \u_core/u_clk_ctl/add_115_round/n26 ), .SN(
        \u_core/u_clk_ctl/add_115_round/n27 ) );
  HAxp5_ASAP7_75t_L \u_core/u_clk_ctl/add_115_round/U1_1_8  ( .A(
        cfg_baud_16x[8]), .B(\u_core/u_clk_ctl/add_115_round/n6 ), .CON(
        \u_core/u_clk_ctl/add_115_round/n24 ), .SN(
        \u_core/u_clk_ctl/add_115_round/n25 ) );
  HAxp5_ASAP7_75t_L \u_core/u_clk_ctl/add_115_round/U1_1_9  ( .A(
        cfg_baud_16x[9]), .B(\u_core/u_clk_ctl/add_115_round/n4 ), .CON(
        \u_core/u_clk_ctl/add_115_round/n22 ), .SN(
        \u_core/u_clk_ctl/add_115_round/n23 ) );
  HAxp5_ASAP7_75t_L \u_core/u_clk_ctl/add_115_round/U1_1_10  ( .A(
        cfg_baud_16x[10]), .B(\u_core/u_clk_ctl/add_115_round/n2 ), .CON(
        \u_core/u_clk_ctl/add_115_round/n20 ), .SN(
        \u_core/u_clk_ctl/add_115_round/n21 ) );
  XNOR2xp5_ASAP7_75t_L \u_core/u_clk_ctl/add_116/U19  ( .A(
        \u_core/u_clk_ctl/add_116/n19 ), .B(cfg_baud_16x[11]), .Y(
        \u_core/u_clk_ctl/N48 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/add_116/U18  ( .A(cfg_baud_16x[1]), .Y(
        \u_core/u_clk_ctl/N38 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/add_116/U17  ( .A(
        \u_core/u_clk_ctl/add_116/n36 ), .Y(\u_core/u_clk_ctl/N39 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/add_116/U16  ( .A(
        \u_core/u_clk_ctl/add_116/n35 ), .Y(\u_core/u_clk_ctl/add_116/n16 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/add_116/U15  ( .A(
        \u_core/u_clk_ctl/add_116/n34 ), .Y(\u_core/u_clk_ctl/N40 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/add_116/U14  ( .A(
        \u_core/u_clk_ctl/add_116/n33 ), .Y(\u_core/u_clk_ctl/add_116/n14 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/add_116/U13  ( .A(
        \u_core/u_clk_ctl/add_116/n32 ), .Y(\u_core/u_clk_ctl/N41 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/add_116/U12  ( .A(
        \u_core/u_clk_ctl/add_116/n31 ), .Y(\u_core/u_clk_ctl/add_116/n12 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/add_116/U11  ( .A(
        \u_core/u_clk_ctl/add_116/n30 ), .Y(\u_core/u_clk_ctl/N42 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/add_116/U10  ( .A(
        \u_core/u_clk_ctl/add_116/n29 ), .Y(\u_core/u_clk_ctl/add_116/n10 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/add_116/U9  ( .A(
        \u_core/u_clk_ctl/add_116/n28 ), .Y(\u_core/u_clk_ctl/N43 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/add_116/U8  ( .A(
        \u_core/u_clk_ctl/add_116/n27 ), .Y(\u_core/u_clk_ctl/add_116/n8 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/add_116/U7  ( .A(
        \u_core/u_clk_ctl/add_116/n26 ), .Y(\u_core/u_clk_ctl/N44 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/add_116/U6  ( .A(
        \u_core/u_clk_ctl/add_116/n25 ), .Y(\u_core/u_clk_ctl/add_116/n6 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/add_116/U5  ( .A(
        \u_core/u_clk_ctl/add_116/n24 ), .Y(\u_core/u_clk_ctl/N45 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/add_116/U4  ( .A(
        \u_core/u_clk_ctl/add_116/n23 ), .Y(\u_core/u_clk_ctl/add_116/n4 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/add_116/U3  ( .A(
        \u_core/u_clk_ctl/add_116/n22 ), .Y(\u_core/u_clk_ctl/N46 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/add_116/U2  ( .A(
        \u_core/u_clk_ctl/add_116/n21 ), .Y(\u_core/u_clk_ctl/add_116/n2 ) );
  INVx1_ASAP7_75t_L \u_core/u_clk_ctl/add_116/U1  ( .A(
        \u_core/u_clk_ctl/add_116/n20 ), .Y(\u_core/u_clk_ctl/N47 ) );
  HAxp5_ASAP7_75t_L \u_core/u_clk_ctl/add_116/U1_1_1  ( .A(cfg_baud_16x[2]), 
        .B(cfg_baud_16x[1]), .CON(\u_core/u_clk_ctl/add_116/n35 ), .SN(
        \u_core/u_clk_ctl/add_116/n36 ) );
  HAxp5_ASAP7_75t_L \u_core/u_clk_ctl/add_116/U1_1_2  ( .A(cfg_baud_16x[3]), 
        .B(\u_core/u_clk_ctl/add_116/n16 ), .CON(
        \u_core/u_clk_ctl/add_116/n33 ), .SN(\u_core/u_clk_ctl/add_116/n34 )
         );
  HAxp5_ASAP7_75t_L \u_core/u_clk_ctl/add_116/U1_1_3  ( .A(cfg_baud_16x[4]), 
        .B(\u_core/u_clk_ctl/add_116/n14 ), .CON(
        \u_core/u_clk_ctl/add_116/n31 ), .SN(\u_core/u_clk_ctl/add_116/n32 )
         );
  HAxp5_ASAP7_75t_L \u_core/u_clk_ctl/add_116/U1_1_4  ( .A(cfg_baud_16x[5]), 
        .B(\u_core/u_clk_ctl/add_116/n12 ), .CON(
        \u_core/u_clk_ctl/add_116/n29 ), .SN(\u_core/u_clk_ctl/add_116/n30 )
         );
  HAxp5_ASAP7_75t_L \u_core/u_clk_ctl/add_116/U1_1_5  ( .A(cfg_baud_16x[6]), 
        .B(\u_core/u_clk_ctl/add_116/n10 ), .CON(
        \u_core/u_clk_ctl/add_116/n27 ), .SN(\u_core/u_clk_ctl/add_116/n28 )
         );
  HAxp5_ASAP7_75t_L \u_core/u_clk_ctl/add_116/U1_1_6  ( .A(cfg_baud_16x[7]), 
        .B(\u_core/u_clk_ctl/add_116/n8 ), .CON(\u_core/u_clk_ctl/add_116/n25 ), .SN(\u_core/u_clk_ctl/add_116/n26 ) );
  HAxp5_ASAP7_75t_L \u_core/u_clk_ctl/add_116/U1_1_7  ( .A(cfg_baud_16x[8]), 
        .B(\u_core/u_clk_ctl/add_116/n6 ), .CON(\u_core/u_clk_ctl/add_116/n23 ), .SN(\u_core/u_clk_ctl/add_116/n24 ) );
  HAxp5_ASAP7_75t_L \u_core/u_clk_ctl/add_116/U1_1_8  ( .A(cfg_baud_16x[9]), 
        .B(\u_core/u_clk_ctl/add_116/n4 ), .CON(\u_core/u_clk_ctl/add_116/n21 ), .SN(\u_core/u_clk_ctl/add_116/n22 ) );
  HAxp5_ASAP7_75t_L \u_core/u_clk_ctl/add_116/U1_1_9  ( .A(cfg_baud_16x[10]), 
        .B(\u_core/u_clk_ctl/add_116/n2 ), .CON(\u_core/u_clk_ctl/add_116/n19 ), .SN(\u_core/u_clk_ctl/add_116/n20 ) );
  INVx1_ASAP7_75t_L \u_core/u_txfsm/U77  ( .A(cfg_pri_mod[0]), .Y(
        \u_core/u_txfsm/n53 ) );
  INVx1_ASAP7_75t_L \u_core/u_txfsm/U76  ( .A(cfg_pri_mod[1]), .Y(
        \u_core/u_txfsm/n52 ) );
  INVx1_ASAP7_75t_L \u_core/u_txfsm/U75  ( .A(\u_core/n4 ), .Y(
        \u_core/u_txfsm/n51 ) );
  INVx1_ASAP7_75t_L \u_core/u_txfsm/U74  ( .A(txd), .Y(\u_core/u_txfsm/n50 )
         );
  INVx1_ASAP7_75t_L \u_core/u_txfsm/U73  ( .A(\u_core/u_txfsm/n65 ), .Y(
        \u_core/u_txfsm/n49 ) );
  INVx1_ASAP7_75t_L \u_core/u_txfsm/U72  ( .A(\u_core/u_txfsm/txstate [0]), 
        .Y(\u_core/u_txfsm/n48 ) );
  INVx1_ASAP7_75t_L \u_core/u_txfsm/U71  ( .A(\u_core/u_txfsm/n64 ), .Y(
        \u_core/u_txfsm/n47 ) );
  INVx1_ASAP7_75t_L \u_core/u_txfsm/U70  ( .A(\u_core/u_txfsm/txstate [1]), 
        .Y(\u_core/u_txfsm/n46 ) );
  INVx1_ASAP7_75t_L \u_core/u_txfsm/U69  ( .A(\u_core/u_txfsm/n83 ), .Y(
        \u_core/u_txfsm/n45 ) );
  INVx1_ASAP7_75t_L \u_core/u_txfsm/U68  ( .A(\u_core/u_txfsm/N10 ), .Y(
        \u_core/u_txfsm/n44 ) );
  INVx1_ASAP7_75t_L \u_core/u_txfsm/U67  ( .A(\u_core/u_txfsm/n82 ), .Y(
        \u_core/u_txfsm/n43 ) );
  INVx1_ASAP7_75t_L \u_core/u_txfsm/U66  ( .A(\u_core/u_txfsm/divcnt [2]), .Y(
        \u_core/u_txfsm/n42 ) );
  INVx1_ASAP7_75t_L \u_core/u_txfsm/U65  ( .A(\u_core/u_txfsm/n73 ), .Y(
        \u_core/u_txfsm/n41 ) );
  INVx1_ASAP7_75t_L \u_core/u_txfsm/U63  ( .A(\u_core/u_txfsm/n72 ), .Y(
        \u_core/u_txfsm/n40 ) );
  INVx1_ASAP7_75t_L \u_core/u_txfsm/U62  ( .A(\u_core/u_txfsm/n86 ), .Y(
        \u_core/u_txfsm/n38 ) );
  INVx1_ASAP7_75t_L \u_core/u_txfsm/U61  ( .A(\u_core/u_txfsm/n103 ), .Y(
        \u_core/u_txfsm/n37 ) );
  INVx1_ASAP7_75t_L \u_core/u_txfsm/U60  ( .A(\u_core/u_txfsm/n84 ), .Y(
        \u_core/u_txfsm/n36 ) );
  INVx1_ASAP7_75t_L \u_core/u_txfsm/U59  ( .A(\u_core/u_txfsm/n61 ), .Y(
        \u_core/u_txfsm/n35 ) );
  INVx1_ASAP7_75t_L \u_core/u_txfsm/U58  ( .A(\u_core/u_txfsm/n90 ), .Y(
        \u_core/u_txfsm/n34 ) );
  INVx1_ASAP7_75t_L \u_core/u_txfsm/U57  ( .A(\u_core/u_txfsm/n104 ), .Y(
        \u_core/u_txfsm/n33 ) );
  INVx1_ASAP7_75t_L \u_core/u_txfsm/U56  ( .A(\u_core/u_txfsm/n78 ), .Y(
        \u_core/u_txfsm/n31 ) );
  INVx1_ASAP7_75t_L \u_core/u_txfsm/U55  ( .A(\u_core/u_txfsm/n102 ), .Y(
        \u_core/u_txfsm/n30 ) );
  INVx1_ASAP7_75t_L \u_core/u_txfsm/U54  ( .A(\u_core/u_txfsm/n101 ), .Y(
        \u_core/u_txfsm/n29 ) );
  INVx1_ASAP7_75t_L \u_core/u_txfsm/U53  ( .A(\u_core/u_txfsm/divcnt [0]), .Y(
        \u_core/u_txfsm/n28 ) );
  INVx1_ASAP7_75t_L \u_core/u_txfsm/U52  ( .A(\u_core/u_txfsm/N11 ), .Y(
        \u_core/u_txfsm/n27 ) );
  INVx1_ASAP7_75t_L \u_core/u_txfsm/U51  ( .A(\u_core/u_txfsm/N9 ), .Y(
        \u_core/u_txfsm/n26 ) );
  AO22x1_ASAP7_75t_L \u_core/u_txfsm/U50  ( .A1(\u_core/u_txfsm/N11 ), .A2(
        \u_core/u_txfsm/n25 ), .B1(\u_core/u_txfsm/n24 ), .B2(
        \u_core/u_txfsm/n27 ), .Y(\u_core/u_txfsm/N37 ) );
  OAI22xp33_ASAP7_75t_L \u_core/u_txfsm/U48  ( .A1(\u_core/u_txfsm/n44 ), .A2(
        \u_core/u_txfsm/n23 ), .B1(\u_core/u_txfsm/N10 ), .B2(
        \u_core/u_txfsm/n22 ), .Y(\u_core/u_txfsm/n24 ) );
  AOI22xp33_ASAP7_75t_L \u_core/u_txfsm/U45  ( .A1(\u_core/u_txfsm/txdata [0]), 
        .A2(\u_core/u_txfsm/n26 ), .B1(\u_core/u_txfsm/txdata [1]), .B2(
        \u_core/u_txfsm/N9 ), .Y(\u_core/u_txfsm/n22 ) );
  AOI22xp33_ASAP7_75t_L \u_core/u_txfsm/U43  ( .A1(\u_core/u_txfsm/txdata [2]), 
        .A2(\u_core/u_txfsm/n26 ), .B1(\u_core/u_txfsm/txdata [3]), .B2(
        \u_core/u_txfsm/N9 ), .Y(\u_core/u_txfsm/n23 ) );
  OAI22xp33_ASAP7_75t_L \u_core/u_txfsm/U41  ( .A1(\u_core/u_txfsm/n21 ), .A2(
        \u_core/u_txfsm/n44 ), .B1(\u_core/u_txfsm/N10 ), .B2(
        \u_core/u_txfsm/n20 ), .Y(\u_core/u_txfsm/n25 ) );
  AOI22xp33_ASAP7_75t_L \u_core/u_txfsm/U40  ( .A1(\u_core/u_txfsm/txdata [4]), 
        .A2(\u_core/u_txfsm/n26 ), .B1(\u_core/u_txfsm/txdata [5]), .B2(
        \u_core/u_txfsm/N9 ), .Y(\u_core/u_txfsm/n20 ) );
  AOI22xp33_ASAP7_75t_L \u_core/u_txfsm/U39  ( .A1(\u_core/u_txfsm/txdata [6]), 
        .A2(\u_core/u_txfsm/n26 ), .B1(\u_core/u_txfsm/txdata [7]), .B2(
        \u_core/u_txfsm/N9 ), .Y(\u_core/u_txfsm/n21 ) );
  TIEHIx1_ASAP7_75t_L \u_core/u_txfsm/U38  ( .H(\u_core/u_txfsm/n39 ) );
  OR2x2_ASAP7_75t_L \u_core/u_txfsm/U37  ( .A(\u_core/u_txfsm/n89 ), .B(
        \u_core/u_txfsm/n42 ), .Y(\u_core/u_txfsm/n15 ) );
  XOR2xp5_ASAP7_75t_L \u_core/u_txfsm/U36  ( .A(\u_core/u_txfsm/divcnt [3]), 
        .B(\u_core/u_txfsm/n15 ), .Y(\u_core/u_txfsm/n14 ) );
  NAND4xp25_ASAP7_75t_L \u_core/u_txfsm/U35  ( .A(\u_core/u_txfsm/N9 ), .B(
        \u_core/u_txfsm/n64 ), .C(\u_core/u_txfsm/n36 ), .D(
        \u_core/u_txfsm/n44 ), .Y(\u_core/u_txfsm/n87 ) );
  AOI31xp33_ASAP7_75t_L \u_core/u_txfsm/U34  ( .A1(\u_core/u_txfsm/txstate [2]), .A2(\u_core/u_txfsm/n46 ), .A3(\u_core/u_txfsm/n48 ), .B(
        \u_core/u_txfsm/n77 ), .Y(\u_core/u_txfsm/n83 ) );
  AOI221xp5_ASAP7_75t_L \u_core/u_txfsm/U33  ( .A1(\u_core/u_txfsm/n49 ), .A2(
        \u_core/u_txfsm/n63 ), .B1(\u_core/u_txfsm/N37 ), .B2(
        \u_core/u_txfsm/n64 ), .C(\u_core/u_txfsm/n45 ), .Y(
        \u_core/u_txfsm/n62 ) );
  NOR3xp33_ASAP7_75t_L \u_core/u_txfsm/U32  ( .A(\u_core/u_txfsm/n48 ), .B(
        \u_core/u_txfsm/txstate [2]), .C(\u_core/u_txfsm/n46 ), .Y(
        \u_core/u_txfsm/n77 ) );
  NOR3xp33_ASAP7_75t_L \u_core/u_txfsm/U31  ( .A(\u_core/u_txfsm/txstate [1]), 
        .B(\u_core/u_txfsm/txstate [2]), .C(\u_core/u_txfsm/txstate [0]), .Y(
        \u_core/u_txfsm/n74 ) );
  NOR3xp33_ASAP7_75t_L \u_core/u_txfsm/U30  ( .A(\u_core/u_txfsm/txstate [0]), 
        .B(\u_core/u_txfsm/txstate [2]), .C(\u_core/u_txfsm/n46 ), .Y(
        \u_core/u_txfsm/n63 ) );
  AOI21xp5_ASAP7_75t_L \u_core/u_txfsm/U29  ( .A1(\u_core/u_txfsm/N11 ), .A2(
        \u_core/u_txfsm/n82 ), .B(\u_core/u_txfsm/n71 ), .Y(
        \u_core/u_txfsm/n81 ) );
  NOR4xp25_ASAP7_75t_L \u_core/u_txfsm/U28  ( .A(\u_core/u_txfsm/divcnt [0]), 
        .B(\u_core/u_txfsm/divcnt [1]), .C(\u_core/u_txfsm/divcnt [2]), .D(
        \u_core/u_txfsm/divcnt [3]), .Y(\u_core/u_txfsm/n72 ) );
  NOR3xp33_ASAP7_75t_L \u_core/u_txfsm/U27  ( .A(\u_core/u_txfsm/txstate [1]), 
        .B(\u_core/u_txfsm/txstate [2]), .C(\u_core/u_txfsm/n48 ), .Y(
        \u_core/u_txfsm/n64 ) );
  HB1xp67_ASAP7_75t_L \u_core/u_txfsm/U26  ( .A(n2), .Y(\u_core/u_txfsm/n17 )
         );
  HB1xp67_ASAP7_75t_L \u_core/u_txfsm/U25  ( .A(n2), .Y(\u_core/u_txfsm/n16 )
         );
  NOR2xp33_ASAP7_75t_L \u_core/u_txfsm/U24  ( .A(\u_core/u_txfsm/n63 ), .B(
        \u_core/u_txfsm/n64 ), .Y(\u_core/u_txfsm/n80 ) );
  HB1xp67_ASAP7_75t_L \u_core/u_txfsm/U23  ( .A(\u_core/n2 ), .Y(
        \u_core/u_txfsm/n19 ) );
  HB1xp67_ASAP7_75t_L \u_core/u_txfsm/U22  ( .A(\u_core/n2 ), .Y(
        \u_core/u_txfsm/n18 ) );
  AOI21xp5_ASAP7_75t_L \u_core/u_txfsm/U21  ( .A1(\u_core/u_txfsm/n71 ), .A2(
        \u_core/u_txfsm/n72 ), .B(\u_core/u_txfsm/n36 ), .Y(
        \u_core/u_txfsm/n61 ) );
  AOI21xp5_ASAP7_75t_L \u_core/u_txfsm/U20  ( .A1(\u_core/u_txfsm/n26 ), .A2(
        \u_core/u_txfsm/n64 ), .B(\u_core/u_txfsm/n84 ), .Y(
        \u_core/u_txfsm/n86 ) );
  NOR3xp33_ASAP7_75t_L \u_core/u_txfsm/U19  ( .A(\u_core/u_txfsm/n26 ), .B(
        \u_core/u_txfsm/n47 ), .C(\u_core/u_txfsm/n44 ), .Y(
        \u_core/u_txfsm/n82 ) );
  AOI21xp5_ASAP7_75t_L \u_core/u_txfsm/U18  ( .A1(\u_core/u_txfsm/n64 ), .A2(
        \u_core/u_txfsm/n72 ), .B(\u_core/u_txfsm/n76 ), .Y(
        \u_core/u_txfsm/n84 ) );
  NOR2xp33_ASAP7_75t_L \u_core/u_txfsm/U17  ( .A(\u_core/u_txfsm/n75 ), .B(
        \u_core/u_txfsm/n40 ), .Y(\u_core/u_txfsm/n76 ) );
  INVx1_ASAP7_75t_L \u_core/u_txfsm/U16  ( .A(\u_core/u_txfsm/n76 ), .Y(
        \u_core/u_txfsm/n32 ) );
  AOI32xp33_ASAP7_75t_L \u_core/u_txfsm/U15  ( .A1(\u_core/u_txfsm/n72 ), .A2(
        \u_core/u_txfsm/n73 ), .A3(\u_core/u_txfsm/n74 ), .B1(tx_rd), .B2(
        \u_core/u_txfsm/n41 ), .Y(\u_core/u_txfsm/n13 ) );
  AOI32xp33_ASAP7_75t_L \u_core/u_txfsm/U14  ( .A1(\u_core/u_txfsm/n77 ), .A2(
        \u_core/u_txfsm/n78 ), .A3(cfg_stop_bit), .B1(\u_core/u_txfsm/n31 ), 
        .B2(\u_core/u_txfsm/txstate [2]), .Y(\u_core/u_txfsm/n12 ) );
  AOI22xp5_ASAP7_75t_L \u_core/u_txfsm/U13  ( .A1(tx_data[0]), .A2(
        \u_core/u_txfsm/n76 ), .B1(\u_core/u_txfsm/txdata [0]), .B2(
        \u_core/u_txfsm/n32 ), .Y(\u_core/u_txfsm/n11 ) );
  AOI22xp5_ASAP7_75t_L \u_core/u_txfsm/U12  ( .A1(tx_data[7]), .A2(
        \u_core/u_txfsm/n76 ), .B1(\u_core/u_txfsm/txdata [7]), .B2(
        \u_core/u_txfsm/n32 ), .Y(\u_core/u_txfsm/n10 ) );
  AOI22xp5_ASAP7_75t_L \u_core/u_txfsm/U11  ( .A1(tx_data[6]), .A2(
        \u_core/u_txfsm/n76 ), .B1(\u_core/u_txfsm/txdata [6]), .B2(
        \u_core/u_txfsm/n32 ), .Y(\u_core/u_txfsm/n9 ) );
  AOI22xp5_ASAP7_75t_L \u_core/u_txfsm/U10  ( .A1(tx_data[5]), .A2(
        \u_core/u_txfsm/n76 ), .B1(\u_core/u_txfsm/txdata [5]), .B2(
        \u_core/u_txfsm/n32 ), .Y(\u_core/u_txfsm/n8 ) );
  AOI22xp5_ASAP7_75t_L \u_core/u_txfsm/U9  ( .A1(tx_data[4]), .A2(
        \u_core/u_txfsm/n76 ), .B1(\u_core/u_txfsm/txdata [4]), .B2(
        \u_core/u_txfsm/n32 ), .Y(\u_core/u_txfsm/n7 ) );
  AOI22xp5_ASAP7_75t_L \u_core/u_txfsm/U8  ( .A1(tx_data[3]), .A2(
        \u_core/u_txfsm/n76 ), .B1(\u_core/u_txfsm/txdata [3]), .B2(
        \u_core/u_txfsm/n32 ), .Y(\u_core/u_txfsm/n6 ) );
  AOI22xp5_ASAP7_75t_L \u_core/u_txfsm/U7  ( .A1(tx_data[2]), .A2(
        \u_core/u_txfsm/n76 ), .B1(\u_core/u_txfsm/txdata [2]), .B2(
        \u_core/u_txfsm/n32 ), .Y(\u_core/u_txfsm/n5 ) );
  AOI22xp5_ASAP7_75t_L \u_core/u_txfsm/U6  ( .A1(tx_data[1]), .A2(
        \u_core/u_txfsm/n76 ), .B1(\u_core/u_txfsm/txdata [1]), .B2(
        \u_core/u_txfsm/n32 ), .Y(\u_core/u_txfsm/n4 ) );
  XOR2xp5_ASAP7_75t_L \u_core/u_txfsm/U5  ( .A(\u_core/u_txfsm/divcnt [1]), 
        .B(\u_core/u_txfsm/n28 ), .Y(\u_core/u_txfsm/n3 ) );
  XOR2xp5_ASAP7_75t_L \u_core/u_txfsm/U4  ( .A(\u_core/u_txfsm/divcnt [2]), 
        .B(\u_core/u_txfsm/n89 ), .Y(\u_core/u_txfsm/n2 ) );
  OA21x2_ASAP7_75t_L \u_core/u_txfsm/U3  ( .A1(\u_core/u_txfsm/n86 ), .A2(
        \u_core/u_txfsm/n44 ), .B(\u_core/u_txfsm/n87 ), .Y(
        \u_core/u_txfsm/n1 ) );
  NAND3xp33_ASAP7_75t_L \u_core/u_txfsm/U107  ( .A(\u_core/u_txfsm/n74 ), .B(
        \u_core/u_txfsm/n51 ), .C(cfg_tx_enable), .Y(\u_core/u_txfsm/n75 ) );
  OAI32xp33_ASAP7_75t_L \u_core/u_txfsm/U106  ( .A1(\u_core/u_txfsm/n47 ), 
        .A2(\u_core/u_txfsm/N9 ), .A3(\u_core/u_txfsm/n84 ), .B1(
        \u_core/u_txfsm/n36 ), .B2(\u_core/u_txfsm/n26 ), .Y(
        \u_core/u_txfsm/n104 ) );
  A2O1A1Ixp33_ASAP7_75t_L \u_core/u_txfsm/U105  ( .A1(\u_core/u_txfsm/n64 ), 
        .A2(\u_core/u_txfsm/n44 ), .B(\u_core/u_txfsm/n38 ), .C(
        \u_core/u_txfsm/N11 ), .Y(\u_core/u_txfsm/n85 ) );
  OAI31xp33_ASAP7_75t_L \u_core/u_txfsm/U104  ( .A1(\u_core/u_txfsm/n43 ), 
        .A2(\u_core/u_txfsm/N11 ), .A3(\u_core/u_txfsm/n84 ), .B(
        \u_core/u_txfsm/n85 ), .Y(\u_core/u_txfsm/n103 ) );
  OR2x2_ASAP7_75t_L \u_core/u_txfsm/U103  ( .A(\u_core/u_txfsm/n45 ), .B(
        \u_core/u_txfsm/n63 ), .Y(\u_core/u_txfsm/n71 ) );
  AOI311xp33_ASAP7_75t_L \u_core/u_txfsm/U102  ( .A1(\u_core/u_txfsm/n53 ), 
        .A2(\u_core/u_txfsm/n52 ), .A3(\u_core/u_txfsm/n64 ), .B(
        \u_core/u_txfsm/n74 ), .C(\u_core/u_txfsm/n63 ), .Y(
        \u_core/u_txfsm/n79 ) );
  NAND3xp33_ASAP7_75t_L \u_core/u_txfsm/U92  ( .A(\u_core/u_txfsm/n47 ), .B(
        \u_core/u_txfsm/n75 ), .C(\u_core/u_txfsm/n72 ), .Y(
        \u_core/u_txfsm/n73 ) );
  XOR2xp5_ASAP7_75t_L \u_core/u_txfsm/U90  ( .A(\u_core/u_txfsm/txdata [7]), 
        .B(\u_core/u_txfsm/txdata [6]), .Y(\u_core/u_txfsm/n70 ) );
  FAx1_ASAP7_75t_L \u_core/u_txfsm/U89  ( .A(\u_core/u_txfsm/txdata [5]), .B(
        \u_core/u_txfsm/n70 ), .CI(\u_core/u_txfsm/txdata [4]), .SN(
        \u_core/u_txfsm/n66 ) );
  XOR2xp5_ASAP7_75t_L \u_core/u_txfsm/U88  ( .A(\u_core/u_txfsm/txdata [3]), 
        .B(\u_core/u_txfsm/txdata [2]), .Y(\u_core/u_txfsm/n69 ) );
  FAx1_ASAP7_75t_L \u_core/u_txfsm/U87  ( .A(\u_core/u_txfsm/n69 ), .B(
        \u_core/u_txfsm/txdata [1]), .CI(\u_core/u_txfsm/txdata [0]), .SN(
        \u_core/u_txfsm/n67 ) );
  FAx1_ASAP7_75t_L \u_core/u_txfsm/U86  ( .A(\u_core/u_txfsm/n66 ), .B(
        \u_core/u_txfsm/n67 ), .CI(\u_core/u_txfsm/n68 ), .SN(
        \u_core/u_txfsm/n65 ) );
  NAND2xp5_ASAP7_75t_L \u_core/u_txfsm/U64  ( .A(\u_core/u_txfsm/divcnt [1]), 
        .B(\u_core/u_txfsm/divcnt [0]), .Y(\u_core/u_txfsm/n89 ) );
  OAI21xp5_ASAP7_75t_L \u_core/u_txfsm/U49  ( .A1(\u_core/u_txfsm/n81 ), .A2(
        \u_core/u_txfsm/n40 ), .B(\u_core/u_txfsm/n32 ), .Y(
        \u_core/u_txfsm/n78 ) );
  OAI22xp5_ASAP7_75t_L \u_core/u_txfsm/U47  ( .A1(\u_core/u_txfsm/n46 ), .A2(
        \u_core/u_txfsm/n78 ), .B1(\u_core/u_txfsm/n31 ), .B2(
        \u_core/u_txfsm/n80 ), .Y(\u_core/u_txfsm/n102 ) );
  OAI22xp5_ASAP7_75t_L \u_core/u_txfsm/U46  ( .A1(\u_core/u_txfsm/n48 ), .A2(
        \u_core/u_txfsm/n78 ), .B1(\u_core/u_txfsm/n31 ), .B2(
        \u_core/u_txfsm/n79 ), .Y(\u_core/u_txfsm/n101 ) );
  NAND2xp5_ASAP7_75t_L \u_core/u_txfsm/U44  ( .A(cfg_pri_mod[1]), .B(
        \u_core/u_txfsm/n53 ), .Y(\u_core/u_txfsm/n68 ) );
  OAI22xp5_ASAP7_75t_L \u_core/u_txfsm/U42  ( .A1(\u_core/u_txfsm/n35 ), .A2(
        \u_core/u_txfsm/n50 ), .B1(\u_core/u_txfsm/n61 ), .B2(
        \u_core/u_txfsm/n62 ), .Y(\u_core/u_txfsm/n90 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_txfsm/so_reg  ( .D(\u_core/u_txfsm/n34 ), 
        .CLK(\u_core/u_txfsm/n17 ), .SETN(\u_core/u_txfsm/n39 ), .RESETN(
        \u_core/u_txfsm/n19 ), .QN(txd) );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_txfsm/fifo_rd_reg  ( .D(
        \u_core/u_txfsm/n13 ), .CLK(\u_core/u_txfsm/n17 ), .SETN(
        \u_core/u_txfsm/n19 ), .RESETN(\u_core/u_txfsm/n39 ), .QN(tx_rd) );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_txfsm/cnt_reg[0]  ( .D(
        \u_core/u_txfsm/n33 ), .CLK(\u_core/u_txfsm/n17 ), .SETN(
        \u_core/u_txfsm/n19 ), .RESETN(\u_core/u_txfsm/n39 ), .QN(
        \u_core/u_txfsm/N9 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_txfsm/cnt_reg[2]  ( .D(
        \u_core/u_txfsm/n37 ), .CLK(\u_core/u_txfsm/n17 ), .SETN(
        \u_core/u_txfsm/n19 ), .RESETN(\u_core/u_txfsm/n39 ), .QN(
        \u_core/u_txfsm/N11 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_txfsm/txdata_reg[1]  ( .D(
        \u_core/u_txfsm/n4 ), .CLK(\u_core/u_txfsm/n17 ), .SETN(
        \u_core/u_txfsm/n19 ), .RESETN(\u_core/u_txfsm/n39 ), .QN(
        \u_core/u_txfsm/txdata [1]) );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_txfsm/txdata_reg[2]  ( .D(
        \u_core/u_txfsm/n5 ), .CLK(\u_core/u_txfsm/n17 ), .SETN(
        \u_core/u_txfsm/n19 ), .RESETN(\u_core/u_txfsm/n39 ), .QN(
        \u_core/u_txfsm/txdata [2]) );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_txfsm/txdata_reg[3]  ( .D(
        \u_core/u_txfsm/n6 ), .CLK(\u_core/u_txfsm/n17 ), .SETN(
        \u_core/u_txfsm/n19 ), .RESETN(\u_core/u_txfsm/n39 ), .QN(
        \u_core/u_txfsm/txdata [3]) );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_txfsm/txdata_reg[4]  ( .D(
        \u_core/u_txfsm/n7 ), .CLK(\u_core/u_txfsm/n17 ), .SETN(
        \u_core/u_txfsm/n19 ), .RESETN(\u_core/u_txfsm/n39 ), .QN(
        \u_core/u_txfsm/txdata [4]) );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_txfsm/txdata_reg[5]  ( .D(
        \u_core/u_txfsm/n8 ), .CLK(\u_core/u_txfsm/n16 ), .SETN(
        \u_core/u_txfsm/n18 ), .RESETN(\u_core/u_txfsm/n39 ), .QN(
        \u_core/u_txfsm/txdata [5]) );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_txfsm/txdata_reg[6]  ( .D(
        \u_core/u_txfsm/n9 ), .CLK(\u_core/u_txfsm/n16 ), .SETN(
        \u_core/u_txfsm/n18 ), .RESETN(\u_core/u_txfsm/n39 ), .QN(
        \u_core/u_txfsm/txdata [6]) );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_txfsm/txdata_reg[7]  ( .D(
        \u_core/u_txfsm/n10 ), .CLK(\u_core/u_txfsm/n16 ), .SETN(
        \u_core/u_txfsm/n18 ), .RESETN(\u_core/u_txfsm/n39 ), .QN(
        \u_core/u_txfsm/txdata [7]) );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_txfsm/txdata_reg[0]  ( .D(
        \u_core/u_txfsm/n11 ), .CLK(\u_core/u_txfsm/n16 ), .SETN(
        \u_core/u_txfsm/n18 ), .RESETN(\u_core/u_txfsm/n39 ), .QN(
        \u_core/u_txfsm/txdata [0]) );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_txfsm/txstate_reg[2]  ( .D(
        \u_core/u_txfsm/n12 ), .CLK(\u_core/u_txfsm/n16 ), .SETN(
        \u_core/u_txfsm/n18 ), .RESETN(\u_core/u_txfsm/n39 ), .QN(
        \u_core/u_txfsm/txstate [2]) );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_txfsm/txstate_reg[0]  ( .D(
        \u_core/u_txfsm/n29 ), .CLK(\u_core/u_txfsm/n16 ), .SETN(
        \u_core/u_txfsm/n18 ), .RESETN(\u_core/u_txfsm/n39 ), .QN(
        \u_core/u_txfsm/txstate [0]) );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_txfsm/txstate_reg[1]  ( .D(
        \u_core/u_txfsm/n30 ), .CLK(\u_core/u_txfsm/n16 ), .SETN(
        \u_core/u_txfsm/n18 ), .RESETN(\u_core/u_txfsm/n39 ), .QN(
        \u_core/u_txfsm/txstate [1]) );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_txfsm/cnt_reg[1]  ( .D(\u_core/u_txfsm/n1 ), .CLK(\u_core/u_txfsm/n16 ), .SETN(\u_core/u_txfsm/n18 ), .RESETN(
        \u_core/u_txfsm/n39 ), .QN(\u_core/u_txfsm/N10 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_txfsm/divcnt_reg[3]  ( .D(
        \u_core/u_txfsm/n14 ), .CLK(\u_core/u_txfsm/n16 ), .SETN(
        \u_core/u_txfsm/n18 ), .RESETN(\u_core/u_txfsm/n39 ), .QN(
        \u_core/u_txfsm/divcnt [3]) );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_txfsm/divcnt_reg[2]  ( .D(
        \u_core/u_txfsm/n2 ), .CLK(\u_core/u_txfsm/n16 ), .SETN(
        \u_core/u_txfsm/n18 ), .RESETN(\u_core/u_txfsm/n39 ), .QN(
        \u_core/u_txfsm/divcnt [2]) );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_txfsm/divcnt_reg[1]  ( .D(
        \u_core/u_txfsm/n3 ), .CLK(\u_core/u_txfsm/n16 ), .SETN(
        \u_core/u_txfsm/n18 ), .RESETN(\u_core/u_txfsm/n39 ), .QN(
        \u_core/u_txfsm/divcnt [1]) );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_txfsm/divcnt_reg[0]  ( .D(
        \u_core/u_txfsm/divcnt [0]), .CLK(\u_core/u_txfsm/n16 ), .SETN(
        \u_core/u_txfsm/n18 ), .RESETN(\u_core/u_txfsm/n39 ), .QN(
        \u_core/u_txfsm/divcnt [0]) );
  INVx1_ASAP7_75t_L \u_core/u_rxfsm/U117  ( .A(rxd), .Y(\u_core/u_rxfsm/n91 )
         );
  INVx1_ASAP7_75t_L \u_core/u_rxfsm/U116  ( .A(cfg_pri_mod[1]), .Y(
        \u_core/u_rxfsm/n88 ) );
  INVx1_ASAP7_75t_L \u_core/u_rxfsm/U115  ( .A(\u_core/u_rxfsm/n17 ), .Y(
        \u_core/u_rxfsm/n86 ) );
  INVx1_ASAP7_75t_L \u_core/u_rxfsm/U114  ( .A(\u_core/u_rxfsm/cnt [1]), .Y(
        \u_core/u_rxfsm/n79 ) );
  INVx1_ASAP7_75t_L \u_core/u_rxfsm/U113  ( .A(\u_core/u_rxfsm/cnt [2]), .Y(
        \u_core/u_rxfsm/n77 ) );
  INVx1_ASAP7_75t_L \u_core/u_rxfsm/U112  ( .A(\u_core/u_rxfsm/rxstate [0]), 
        .Y(\u_core/u_rxfsm/n73 ) );
  INVx1_ASAP7_75t_L \u_core/u_rxfsm/U111  ( .A(\u_core/u_rxfsm/rxstate [1]), 
        .Y(\u_core/u_rxfsm/n72 ) );
  INVx1_ASAP7_75t_L \u_core/u_rxfsm/U110  ( .A(\u_core/u_rxfsm/n35 ), .Y(
        \u_core/u_rxfsm/n70 ) );
  INVx1_ASAP7_75t_L \u_core/u_rxfsm/U109  ( .A(\u_core/u_rxfsm/n38 ), .Y(
        \u_core/u_rxfsm/n69 ) );
  INVx1_ASAP7_75t_L \u_core/u_rxfsm/U108  ( .A(\u_core/u_rxfsm/n32 ), .Y(
        \u_core/u_rxfsm/n64 ) );
  INVx1_ASAP7_75t_L \u_core/u_rxfsm/U105  ( .A(\u_core/u_rxfsm/cnt [0]), .Y(
        \u_core/u_rxfsm/n61 ) );
  INVx1_ASAP7_75t_L \u_core/u_rxfsm/U103  ( .A(\u_core/u_rxfsm/n42 ), .Y(
        \u_core/u_rxfsm/n60 ) );
  INVx1_ASAP7_75t_L \u_core/u_rxfsm/U101  ( .A(\u_core/u_rxfsm/n85 ), .Y(
        \u_core/u_rxfsm/n56 ) );
  INVx1_ASAP7_75t_L \u_core/u_rxfsm/U98  ( .A(\u_core/u_rxfsm/n21 ), .Y(
        \u_core/u_rxfsm/n53 ) );
  INVx1_ASAP7_75t_L \u_core/u_rxfsm/U97  ( .A(\u_core/u_rxfsm/si_2d ), .Y(
        \u_core/u_rxfsm/n51 ) );
  INVx1_ASAP7_75t_L \u_core/u_rxfsm/U93  ( .A(\u_core/u_rxfsm/n74 ), .Y(
        \u_core/u_rxfsm/n49 ) );
  INVx1_ASAP7_75t_L \u_core/u_rxfsm/U91  ( .A(\u_core/u_rxfsm/offset[3] ), .Y(
        \u_core/u_rxfsm/n46 ) );
  INVx1_ASAP7_75t_L \u_core/u_rxfsm/U90  ( .A(\u_core/u_rxfsm/N57 ), .Y(
        \u_core/u_rxfsm/n43 ) );
  INVx1_ASAP7_75t_L \u_core/u_rxfsm/U85  ( .A(\u_core/u_rxfsm/n20 ), .Y(
        \u_core/u_rxfsm/n41 ) );
  INVx1_ASAP7_75t_L \u_core/u_rxfsm/U84  ( .A(\u_core/u_rxfsm/n24 ), .Y(
        \u_core/u_rxfsm/n37 ) );
  INVx1_ASAP7_75t_L \u_core/u_rxfsm/U82  ( .A(\u_core/u_rxfsm/n29 ), .Y(
        \u_core/u_rxfsm/n33 ) );
  INVx1_ASAP7_75t_L \u_core/u_rxfsm/U81  ( .A(\u_core/u_rxfsm/n31 ), .Y(
        \u_core/u_rxfsm/n30 ) );
  INVx1_ASAP7_75t_L \u_core/u_rxfsm/U80  ( .A(\u_core/u_rxfsm/n36 ), .Y(
        \u_core/u_rxfsm/n28 ) );
  INVx1_ASAP7_75t_L \u_core/u_rxfsm/U78  ( .A(\u_core/u_rxfsm/n40 ), .Y(
        \u_core/u_rxfsm/n26 ) );
  INVx1_ASAP7_75t_L \u_core/u_rxfsm/U77  ( .A(\u_core/u_rxfsm/n44 ), .Y(
        \u_core/u_rxfsm/n25 ) );
  INVx1_ASAP7_75t_L \u_core/u_rxfsm/U76  ( .A(\u_core/u_rxfsm/n47 ), .Y(
        \u_core/u_rxfsm/n23 ) );
  INVx1_ASAP7_75t_L \u_core/u_rxfsm/U75  ( .A(\u_core/u_rxfsm/n50 ), .Y(
        \u_core/u_rxfsm/n22 ) );
  INVx1_ASAP7_75t_L \u_core/u_rxfsm/U69  ( .A(\u_core/u_rxfsm/n57 ), .Y(
        \u_core/u_rxfsm/n19 ) );
  INVx1_ASAP7_75t_L \u_core/u_rxfsm/U68  ( .A(\u_core/u_rxfsm/n54 ), .Y(
        \u_core/u_rxfsm/n18 ) );
  INVx1_ASAP7_75t_L \u_core/u_rxfsm/U67  ( .A(\u_core/u_rxfsm/n68 ), .Y(
        \u_core/u_rxfsm/n15 ) );
  INVx1_ASAP7_75t_L \u_core/u_rxfsm/U62  ( .A(\u_core/u_rxfsm/si_d ), .Y(
        \u_core/u_rxfsm/n9 ) );
  TIEHIx1_ASAP7_75t_L \u_core/u_rxfsm/U58  ( .H(\u_core/u_rxfsm/n142 ) );
  NOR2xp33_ASAP7_75t_L \u_core/u_rxfsm/U56  ( .A(\u_core/u_rxfsm/n43 ), .B(
        \u_core/u_rxfsm/n89 ), .Y(\u_core/u_rxfsm/n87 ) );
  NOR3xp33_ASAP7_75t_L \u_core/u_rxfsm/U54  ( .A(\u_core/u_rxfsm/n38 ), .B(
        \u_core/u_rxfsm/n39 ), .C(\u_core/u_rxfsm/n40 ), .Y(
        \u_core/u_rxfsm/n36 ) );
  O2A1O1Ixp33_ASAP7_75t_L \u_core/u_rxfsm/U53  ( .A1(\u_core/error_ind [1]), 
        .A2(\u_core/u_rxfsm/n10 ), .B(\u_core/u_rxfsm/n14 ), .C(
        \u_core/u_rxfsm/n12 ), .Y(\u_core/u_rxfsm/n92 ) );
  O2A1O1Ixp33_ASAP7_75t_L \u_core/u_rxfsm/U52  ( .A1(\u_core/error_ind [0]), 
        .A2(\u_core/u_rxfsm/n10 ), .B(\u_core/u_rxfsm/n11 ), .C(
        \u_core/u_rxfsm/n12 ), .Y(\u_core/u_rxfsm/n90 ) );
  NOR2xp33_ASAP7_75t_L \u_core/u_rxfsm/U51  ( .A(\u_core/u_rxfsm/n34 ), .B(
        \u_core/u_rxfsm/cnt [2]), .Y(\u_core/u_rxfsm/n45 ) );
  NOR2xp33_ASAP7_75t_L \u_core/u_rxfsm/U50  ( .A(\u_core/u_rxfsm/n79 ), .B(
        \u_core/u_rxfsm/cnt [0]), .Y(\u_core/u_rxfsm/n32 ) );
  NOR2xp33_ASAP7_75t_L \u_core/u_rxfsm/U47  ( .A(\u_core/u_rxfsm/n77 ), .B(
        \u_core/u_rxfsm/n34 ), .Y(\u_core/u_rxfsm/n27 ) );
  NOR2xp33_ASAP7_75t_L \u_core/u_rxfsm/U45  ( .A(\u_core/u_rxfsm/n13 ), .B(
        \u_core/u_rxfsm/rxstate [0]), .Y(\u_core/u_rxfsm/n39 ) );
  NAND4xp25_ASAP7_75t_L \u_core/u_rxfsm/U43  ( .A(\u_core/u_rxfsm/n81 ), .B(
        \u_core/u_rxfsm/n82 ), .C(\u_core/u_rxfsm/n83 ), .D(
        \u_core/u_rxfsm/n84 ), .Y(\u_core/u_rxfsm/n20 ) );
  NOR3xp33_ASAP7_75t_L \u_core/u_rxfsm/U42  ( .A(\u_core/u_rxfsm/n86 ), .B(
        \u_core/u_rxfsm/si_2d ), .C(\u_core/u_rxfsm/n16 ), .Y(
        \u_core/u_rxfsm/n12 ) );
  O2A1O1Ixp33_ASAP7_75t_L \u_core/u_rxfsm/U37  ( .A1(\u_core/u_rxfsm/n70 ), 
        .A2(\u_core/u_rxfsm/n65 ), .B(\u_core/u_rxfsm/n69 ), .C(
        \u_core/u_rxfsm/n15 ), .Y(\u_core/u_rxfsm/n63 ) );
  AOI211xp5_ASAP7_75t_L \u_core/u_rxfsm/U34  ( .A1(\u_core/u_rxfsm/n15 ), .A2(
        \u_core/u_rxfsm/rxstate [2]), .B(\u_core/u_rxfsm/n62 ), .C(
        \u_core/u_rxfsm/n63 ), .Y(\u_core/u_rxfsm/n116 ) );
  NOR3xp33_ASAP7_75t_L \u_core/u_rxfsm/U31  ( .A(\u_core/u_rxfsm/n73 ), .B(
        \u_core/u_rxfsm/rxstate [2]), .C(\u_core/u_rxfsm/n72 ), .Y(
        \u_core/u_rxfsm/n38 ) );
  NOR3xp33_ASAP7_75t_L \u_core/u_rxfsm/U29  ( .A(\u_core/u_rxfsm/rxstate [1]), 
        .B(\u_core/u_rxfsm/rxstate [2]), .C(\u_core/u_rxfsm/n73 ), .Y(
        \u_core/u_rxfsm/n76 ) );
  NOR3xp33_ASAP7_75t_L \u_core/u_rxfsm/U28  ( .A(\u_core/u_rxfsm/rxstate [0]), 
        .B(\u_core/u_rxfsm/rxstate [2]), .C(\u_core/u_rxfsm/n72 ), .Y(
        \u_core/u_rxfsm/n35 ) );
  NOR3xp33_ASAP7_75t_L \u_core/u_rxfsm/U26  ( .A(\u_core/u_rxfsm/n16 ), .B(
        \u_core/u_rxfsm/si_2d ), .C(\u_core/u_rxfsm/n17 ), .Y(
        \u_core/u_rxfsm/n85 ) );
  HB1xp67_ASAP7_75t_L \u_core/u_rxfsm/U25  ( .A(n2), .Y(\u_core/u_rxfsm/n4 )
         );
  HB1xp67_ASAP7_75t_L \u_core/u_rxfsm/U23  ( .A(\u_core/n2 ), .Y(
        \u_core/u_rxfsm/n5 ) );
  NOR3xp33_ASAP7_75t_L \u_core/u_rxfsm/U22  ( .A(\u_core/u_rxfsm/n66 ), .B(
        \u_core/u_rxfsm/n62 ), .C(\u_core/u_rxfsm/n67 ), .Y(
        \u_core/u_rxfsm/n118 ) );
  NOR2xp33_ASAP7_75t_L \u_core/u_rxfsm/U20  ( .A(\u_core/u_rxfsm/n79 ), .B(
        \u_core/u_rxfsm/n61 ), .Y(\u_core/u_rxfsm/n58 ) );
  O2A1O1Ixp33_ASAP7_75t_L \u_core/u_rxfsm/U17  ( .A1(\u_core/u_rxfsm/n49 ), 
        .A2(\u_core/u_rxfsm/n15 ), .B(\u_core/u_rxfsm/n71 ), .C(
        \u_core/u_rxfsm/n67 ), .Y(\u_core/u_rxfsm/n120 ) );
  NOR2xp33_ASAP7_75t_L \u_core/u_rxfsm/U14  ( .A(\u_core/u_rxfsm/n42 ), .B(
        \u_core/u_rxfsm/n34 ), .Y(\u_core/u_rxfsm/n40 ) );
  HB1xp67_ASAP7_75t_L \u_core/u_rxfsm/U12  ( .A(\u_core/u_rxfsm/n4 ), .Y(
        \u_core/u_rxfsm/n3 ) );
  HB1xp67_ASAP7_75t_L \u_core/u_rxfsm/U10  ( .A(\u_core/u_rxfsm/n5 ), .Y(
        \u_core/u_rxfsm/n8 ) );
  HB1xp67_ASAP7_75t_L \u_core/u_rxfsm/U7  ( .A(\u_core/u_rxfsm/n4 ), .Y(
        \u_core/u_rxfsm/n1 ) );
  HB1xp67_ASAP7_75t_L \u_core/u_rxfsm/U6  ( .A(\u_core/u_rxfsm/n4 ), .Y(
        \u_core/u_rxfsm/n2 ) );
  HB1xp67_ASAP7_75t_L \u_core/u_rxfsm/U5  ( .A(\u_core/u_rxfsm/n5 ), .Y(
        \u_core/u_rxfsm/n6 ) );
  HB1xp67_ASAP7_75t_L \u_core/u_rxfsm/U3  ( .A(\u_core/u_rxfsm/n5 ), .Y(
        \u_core/u_rxfsm/n7 ) );
  NAND2xp5_ASAP7_75t_L \u_core/u_rxfsm/U107  ( .A(\u_core/u_rxfsm/N56 ), .B(
        \u_core/u_rxfsm/N55 ), .Y(\u_core/u_rxfsm/n89 ) );
  OAI21xp5_ASAP7_75t_L \u_core/u_rxfsm/U106  ( .A1(\u_core/u_rxfsm/N56 ), .A2(
        \u_core/u_rxfsm/N55 ), .B(\u_core/u_rxfsm/n89 ), .Y(
        \u_core/u_rxfsm/n138 ) );
  NAND2xp5_ASAP7_75t_L \u_core/u_rxfsm/U99  ( .A(rx_ready), .B(cfg_rx_enable), 
        .Y(\u_core/u_rxfsm/n17 ) );
  OAI22xp5_ASAP7_75t_L \u_core/u_rxfsm/U96  ( .A1(\u_core/u_rxfsm/rxpos [0]), 
        .A2(\u_core/u_rxfsm/n85 ), .B1(\u_core/u_rxfsm/N55 ), .B2(
        \u_core/u_rxfsm/n56 ), .Y(\u_core/u_rxfsm/n130 ) );
  OAI22xp5_ASAP7_75t_L \u_core/u_rxfsm/U95  ( .A1(\u_core/u_rxfsm/rxpos [2]), 
        .A2(\u_core/u_rxfsm/n85 ), .B1(\u_core/u_rxfsm/N57 ), .B2(
        \u_core/u_rxfsm/n56 ), .Y(\u_core/u_rxfsm/n128 ) );
  OAI22xp5_ASAP7_75t_L \u_core/u_rxfsm/U94  ( .A1(\u_core/u_rxfsm/rxpos [1]), 
        .A2(\u_core/u_rxfsm/n85 ), .B1(\u_core/u_rxfsm/N56 ), .B2(
        \u_core/u_rxfsm/n56 ), .Y(\u_core/u_rxfsm/n126 ) );
  OAI22xp5_ASAP7_75t_L \u_core/u_rxfsm/U92  ( .A1(\u_core/u_rxfsm/rxpos [3]), 
        .A2(\u_core/u_rxfsm/n85 ), .B1(\u_core/u_rxfsm/n46 ), .B2(
        \u_core/u_rxfsm/n56 ), .Y(\u_core/u_rxfsm/n124 ) );
  NAND2xp5_ASAP7_75t_L \u_core/u_rxfsm/U83  ( .A(\u_core/u_rxfsm/n35 ), .B(
        \u_core/u_rxfsm/n41 ), .Y(\u_core/u_rxfsm/n34 ) );
  NAND2xp5_ASAP7_75t_L \u_core/u_rxfsm/U79  ( .A(\u_core/u_rxfsm/n58 ), .B(
        \u_core/u_rxfsm/cnt [2]), .Y(\u_core/u_rxfsm/n42 ) );
  OAI21xp5_ASAP7_75t_L \u_core/u_rxfsm/U74  ( .A1(\u_core/u_rxfsm/n60 ), .A2(
        \u_core/u_rxfsm/n51 ), .B(\u_core/u_rxfsm/n76 ), .Y(
        \u_core/u_rxfsm/n80 ) );
  OAI21xp5_ASAP7_75t_L \u_core/u_rxfsm/U72  ( .A1(\u_core/u_rxfsm/n35 ), .A2(
        \u_core/u_rxfsm/n76 ), .B(\u_core/u_rxfsm/n55 ), .Y(
        \u_core/u_rxfsm/n54 ) );
  NAND2xp5_ASAP7_75t_L \u_core/u_rxfsm/U66  ( .A(\u_core/u_rxfsm/rxstate [2]), 
        .B(\u_core/u_rxfsm/n72 ), .Y(\u_core/u_rxfsm/n13 ) );
  NAND2xp5_ASAP7_75t_L \u_core/u_rxfsm/U61  ( .A(\u_core/u_rxfsm/n15 ), .B(
        \u_core/u_rxfsm/n72 ), .Y(\u_core/u_rxfsm/n71 ) );
  OAI22xp5_ASAP7_75t_L \u_core/u_rxfsm/U57  ( .A1(\u_core/u_rxfsm/n15 ), .A2(
        \u_core/u_rxfsm/n16 ), .B1(\u_core/u_rxfsm/n73 ), .B2(
        \u_core/u_rxfsm/n68 ), .Y(\u_core/u_rxfsm/n66 ) );
  OAI21xp5_ASAP7_75t_L \u_core/u_rxfsm/U49  ( .A1(\u_core/u_rxfsm/n60 ), .A2(
        \u_core/u_rxfsm/n54 ), .B(\u_core/u_rxfsm/n55 ), .Y(
        \u_core/u_rxfsm/n59 ) );
  NAND2xp5_ASAP7_75t_L \u_core/u_rxfsm/U46  ( .A(\u_core/u_rxfsm/n45 ), .B(
        \u_core/u_rxfsm/n58 ), .Y(\u_core/u_rxfsm/n57 ) );
  OAI22xp5_ASAP7_75t_L \u_core/u_rxfsm/U44  ( .A1(rx_data[3]), .A2(
        \u_core/u_rxfsm/n19 ), .B1(\u_core/u_rxfsm/si_2d ), .B2(
        \u_core/u_rxfsm/n57 ), .Y(\u_core/u_rxfsm/n112 ) );
  NAND2xp5_ASAP7_75t_L \u_core/u_rxfsm/U38  ( .A(\u_core/u_rxfsm/n48 ), .B(
        \u_core/u_rxfsm/cnt [0]), .Y(\u_core/u_rxfsm/n50 ) );
  OAI22xp5_ASAP7_75t_L \u_core/u_rxfsm/U36  ( .A1(rx_data[1]), .A2(
        \u_core/u_rxfsm/n22 ), .B1(\u_core/u_rxfsm/si_2d ), .B2(
        \u_core/u_rxfsm/n50 ), .Y(\u_core/u_rxfsm/n108 ) );
  NAND2xp5_ASAP7_75t_L \u_core/u_rxfsm/U35  ( .A(\u_core/u_rxfsm/n48 ), .B(
        \u_core/u_rxfsm/n61 ), .Y(\u_core/u_rxfsm/n47 ) );
  OAI22xp5_ASAP7_75t_L \u_core/u_rxfsm/U33  ( .A1(rx_data[0]), .A2(
        \u_core/u_rxfsm/n23 ), .B1(\u_core/u_rxfsm/si_2d ), .B2(
        \u_core/u_rxfsm/n47 ), .Y(\u_core/u_rxfsm/n106 ) );
  NAND2xp5_ASAP7_75t_L \u_core/u_rxfsm/U32  ( .A(\u_core/u_rxfsm/n45 ), .B(
        \u_core/u_rxfsm/n32 ), .Y(\u_core/u_rxfsm/n44 ) );
  OAI22xp5_ASAP7_75t_L \u_core/u_rxfsm/U30  ( .A1(rx_data[2]), .A2(
        \u_core/u_rxfsm/n25 ), .B1(\u_core/u_rxfsm/si_2d ), .B2(
        \u_core/u_rxfsm/n44 ), .Y(\u_core/u_rxfsm/n104 ) );
  OAI22xp5_ASAP7_75t_L \u_core/u_rxfsm/U27  ( .A1(rx_data[7]), .A2(
        \u_core/u_rxfsm/n40 ), .B1(\u_core/u_rxfsm/si_2d ), .B2(
        \u_core/u_rxfsm/n26 ), .Y(\u_core/u_rxfsm/n102 ) );
  OAI22xp5_ASAP7_75t_L \u_core/u_rxfsm/U24  ( .A1(\u_core/u_rxfsm/n35 ), .A2(
        \u_core/u_rxfsm/n36 ), .B1(rx_wr), .B2(\u_core/u_rxfsm/n28 ), .Y(
        \u_core/u_rxfsm/n100 ) );
  NAND2xp5_ASAP7_75t_L \u_core/u_rxfsm/U21  ( .A(\u_core/u_rxfsm/n32 ), .B(
        \u_core/u_rxfsm/n27 ), .Y(\u_core/u_rxfsm/n31 ) );
  OAI22xp5_ASAP7_75t_L \u_core/u_rxfsm/U19  ( .A1(rx_data[6]), .A2(
        \u_core/u_rxfsm/n30 ), .B1(\u_core/u_rxfsm/si_2d ), .B2(
        \u_core/u_rxfsm/n31 ), .Y(\u_core/u_rxfsm/n98 ) );
  OAI22xp5_ASAP7_75t_L \u_core/u_rxfsm/U16  ( .A1(rx_data[5]), .A2(
        \u_core/u_rxfsm/n33 ), .B1(\u_core/u_rxfsm/si_2d ), .B2(
        \u_core/u_rxfsm/n29 ), .Y(\u_core/u_rxfsm/n96 ) );
  OAI22xp5_ASAP7_75t_L \u_core/u_rxfsm/U13  ( .A1(rx_data[4]), .A2(
        \u_core/u_rxfsm/n37 ), .B1(\u_core/u_rxfsm/si_2d ), .B2(
        \u_core/u_rxfsm/n24 ), .Y(\u_core/u_rxfsm/n94 ) );
  OAI21xp5_ASAP7_75t_L \u_core/u_rxfsm/U9  ( .A1(\u_core/u_rxfsm/n53 ), .A2(
        \u_core/u_rxfsm/n20 ), .B(\u_core/u_rxfsm/n16 ), .Y(
        \u_core/u_rxfsm/n10 ) );
  NAND2xp5_ASAP7_75t_L \u_core/u_rxfsm/U8  ( .A(\u_core/u_rxfsm/n10 ), .B(
        \u_core/u_rxfsm/n69 ), .Y(\u_core/u_rxfsm/n14 ) );
  NAND2xp5_ASAP7_75t_L \u_core/u_rxfsm/U4  ( .A(\u_core/u_rxfsm/n10 ), .B(
        \u_core/u_rxfsm/n13 ), .Y(\u_core/u_rxfsm/n11 ) );
  XNOR2xp5_ASAP7_75t_L \u_core/u_rxfsm/U104  ( .A(\u_core/u_rxfsm/n89 ), .B(
        \u_core/u_rxfsm/n43 ), .Y(\u_core/u_rxfsm/n136 ) );
  XNOR2xp5_ASAP7_75t_L \u_core/u_rxfsm/U102  ( .A(\u_core/u_rxfsm/offset[3] ), 
        .B(\u_core/u_rxfsm/n87 ), .Y(\u_core/u_rxfsm/n134 ) );
  OR3x1_ASAP7_75t_L \u_core/u_rxfsm/U100  ( .A(\u_core/u_rxfsm/rxstate [1]), 
        .B(\u_core/u_rxfsm/rxstate [2]), .C(\u_core/u_rxfsm/rxstate [0]), .Y(
        \u_core/u_rxfsm/n16 ) );
  XNOR2xp5_ASAP7_75t_L \u_core/u_rxfsm/U89  ( .A(\u_core/u_rxfsm/rxpos [1]), 
        .B(\u_core/u_rxfsm/N56 ), .Y(\u_core/u_rxfsm/n81 ) );
  XNOR2xp5_ASAP7_75t_L \u_core/u_rxfsm/U88  ( .A(\u_core/u_rxfsm/rxpos [2]), 
        .B(\u_core/u_rxfsm/N57 ), .Y(\u_core/u_rxfsm/n82 ) );
  XNOR2xp5_ASAP7_75t_L \u_core/u_rxfsm/U87  ( .A(\u_core/u_rxfsm/offset[3] ), 
        .B(\u_core/u_rxfsm/rxpos [3]), .Y(\u_core/u_rxfsm/n83 ) );
  XNOR2xp5_ASAP7_75t_L \u_core/u_rxfsm/U86  ( .A(\u_core/u_rxfsm/rxpos [0]), 
        .B(\u_core/u_rxfsm/N55 ), .Y(\u_core/u_rxfsm/n84 ) );
  NAND3xp33_ASAP7_75t_L \u_core/u_rxfsm/U73  ( .A(\u_core/u_rxfsm/n56 ), .B(
        \u_core/u_rxfsm/n34 ), .C(\u_core/u_rxfsm/n80 ), .Y(
        \u_core/u_rxfsm/n55 ) );
  AO22x1_ASAP7_75t_L \u_core/u_rxfsm/U71  ( .A1(\u_core/u_rxfsm/n55 ), .A2(
        \u_core/u_rxfsm/cnt [0]), .B1(\u_core/u_rxfsm/n61 ), .B2(
        \u_core/u_rxfsm/n54 ), .Y(\u_core/u_rxfsm/n122 ) );
  NAND3xp33_ASAP7_75t_L \u_core/u_rxfsm/U70  ( .A(\u_core/u_rxfsm/n60 ), .B(
        \u_core/u_rxfsm/n51 ), .C(\u_core/u_rxfsm/n76 ), .Y(
        \u_core/u_rxfsm/n74 ) );
  OAI311xp33_ASAP7_75t_L \u_core/u_rxfsm/U65  ( .A1(\u_core/u_rxfsm/n42 ), 
        .A2(\u_core/u_rxfsm/rxstate [2]), .A3(\u_core/u_rxfsm/n72 ), .B1(
        \u_core/u_rxfsm/n69 ), .C1(\u_core/u_rxfsm/n13 ), .Y(
        \u_core/u_rxfsm/n78 ) );
  AOI32xp33_ASAP7_75t_L \u_core/u_rxfsm/U64  ( .A1(\u_core/u_rxfsm/si_2d ), 
        .A2(\u_core/u_rxfsm/n42 ), .A3(\u_core/u_rxfsm/n76 ), .B1(
        \u_core/u_rxfsm/n41 ), .B2(\u_core/u_rxfsm/n78 ), .Y(
        \u_core/u_rxfsm/n75 ) );
  NAND3xp33_ASAP7_75t_L \u_core/u_rxfsm/U63  ( .A(\u_core/u_rxfsm/n56 ), .B(
        \u_core/u_rxfsm/n74 ), .C(\u_core/u_rxfsm/n75 ), .Y(
        \u_core/u_rxfsm/n68 ) );
  OR2x2_ASAP7_75t_L \u_core/u_rxfsm/U60  ( .A(cfg_pri_mod[1]), .B(
        cfg_pri_mod[0]), .Y(\u_core/u_rxfsm/n65 ) );
  AND3x1_ASAP7_75t_L \u_core/u_rxfsm/U59  ( .A(\u_core/u_rxfsm/n65 ), .B(
        \u_core/u_rxfsm/n68 ), .C(\u_core/u_rxfsm/n35 ), .Y(
        \u_core/u_rxfsm/n67 ) );
  AND4x1_ASAP7_75t_L \u_core/u_rxfsm/U55  ( .A(cfg_stop_bit), .B(
        \u_core/u_rxfsm/n39 ), .C(\u_core/u_rxfsm/si_2d ), .D(
        \u_core/u_rxfsm/n68 ), .Y(\u_core/u_rxfsm/n62 ) );
  A2O1A1Ixp33_ASAP7_75t_L \u_core/u_rxfsm/U48  ( .A1(\u_core/u_rxfsm/n18 ), 
        .A2(\u_core/u_rxfsm/n58 ), .B(\u_core/u_rxfsm/cnt [2]), .C(
        \u_core/u_rxfsm/n59 ), .Y(\u_core/u_rxfsm/n114 ) );
  A2O1A1Ixp33_ASAP7_75t_L \u_core/u_rxfsm/U41  ( .A1(\u_core/u_rxfsm/cnt [1]), 
        .A2(\u_core/u_rxfsm/n64 ), .B(\u_core/u_rxfsm/n54 ), .C(
        \u_core/u_rxfsm/n55 ), .Y(\u_core/u_rxfsm/n52 ) );
  A2O1A1Ixp33_ASAP7_75t_L \u_core/u_rxfsm/U40  ( .A1(\u_core/u_rxfsm/n18 ), 
        .A2(\u_core/u_rxfsm/cnt [0]), .B(\u_core/u_rxfsm/cnt [1]), .C(
        \u_core/u_rxfsm/n52 ), .Y(\u_core/u_rxfsm/n110 ) );
  AND2x2_ASAP7_75t_L \u_core/u_rxfsm/U39  ( .A(\u_core/u_rxfsm/n45 ), .B(
        \u_core/u_rxfsm/n79 ), .Y(\u_core/u_rxfsm/n48 ) );
  NAND3xp33_ASAP7_75t_L \u_core/u_rxfsm/U18  ( .A(\u_core/u_rxfsm/n27 ), .B(
        \u_core/u_rxfsm/n79 ), .C(\u_core/u_rxfsm/cnt [0]), .Y(
        \u_core/u_rxfsm/n29 ) );
  NAND3xp33_ASAP7_75t_L \u_core/u_rxfsm/U15  ( .A(\u_core/u_rxfsm/n61 ), .B(
        \u_core/u_rxfsm/n79 ), .C(\u_core/u_rxfsm/n27 ), .Y(
        \u_core/u_rxfsm/n24 ) );
  OAI32xp33_ASAP7_75t_L \u_core/u_rxfsm/U11  ( .A1(\u_core/u_rxfsm/n69 ), .A2(
        cfg_pri_mod[0]), .A3(\u_core/u_rxfsm/n88 ), .B1(\u_core/u_rxfsm/n13 ), 
        .B2(\u_core/u_rxfsm/si_2d ), .Y(\u_core/u_rxfsm/n21 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_rxfsm/error_ind_reg[0]  ( .D(
        \u_core/u_rxfsm/n90 ), .CLK(\u_core/u_rxfsm/n3 ), .SETN(
        \u_core/u_rxfsm/n6 ), .RESETN(\u_core/u_rxfsm/n142 ), .QN(
        \u_core/error_ind [0]) );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_rxfsm/error_ind_reg[1]  ( .D(
        \u_core/u_rxfsm/n92 ), .CLK(\u_core/u_rxfsm/n3 ), .SETN(
        \u_core/u_rxfsm/n7 ), .RESETN(\u_core/u_rxfsm/n142 ), .QN(
        \u_core/error_ind [1]) );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_rxfsm/fifo_data_reg[4]  ( .D(
        \u_core/u_rxfsm/n94 ), .CLK(\u_core/u_rxfsm/n3 ), .SETN(
        \u_core/u_rxfsm/n8 ), .RESETN(\u_core/u_rxfsm/n142 ), .QN(rx_data[4])
         );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_rxfsm/fifo_data_reg[5]  ( .D(
        \u_core/u_rxfsm/n96 ), .CLK(\u_core/u_rxfsm/n2 ), .SETN(
        \u_core/u_rxfsm/n7 ), .RESETN(\u_core/u_rxfsm/n142 ), .QN(rx_data[5])
         );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_rxfsm/fifo_data_reg[6]  ( .D(
        \u_core/u_rxfsm/n98 ), .CLK(\u_core/u_rxfsm/n2 ), .SETN(
        \u_core/u_rxfsm/n7 ), .RESETN(\u_core/u_rxfsm/n142 ), .QN(rx_data[6])
         );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_rxfsm/fifo_wr_reg  ( .D(
        \u_core/u_rxfsm/n100 ), .CLK(\u_core/u_rxfsm/n2 ), .SETN(
        \u_core/u_rxfsm/n7 ), .RESETN(\u_core/u_rxfsm/n142 ), .QN(rx_wr) );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_rxfsm/fifo_data_reg[7]  ( .D(
        \u_core/u_rxfsm/n102 ), .CLK(\u_core/u_rxfsm/n2 ), .SETN(
        \u_core/u_rxfsm/n7 ), .RESETN(\u_core/u_rxfsm/n142 ), .QN(rx_data[7])
         );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_rxfsm/fifo_data_reg[2]  ( .D(
        \u_core/u_rxfsm/n104 ), .CLK(\u_core/u_rxfsm/n2 ), .SETN(
        \u_core/u_rxfsm/n7 ), .RESETN(\u_core/u_rxfsm/n142 ), .QN(rx_data[2])
         );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_rxfsm/fifo_data_reg[0]  ( .D(
        \u_core/u_rxfsm/n106 ), .CLK(\u_core/u_rxfsm/n2 ), .SETN(
        \u_core/u_rxfsm/n7 ), .RESETN(\u_core/u_rxfsm/n142 ), .QN(rx_data[0])
         );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_rxfsm/fifo_data_reg[1]  ( .D(
        \u_core/u_rxfsm/n108 ), .CLK(\u_core/u_rxfsm/n2 ), .SETN(
        \u_core/u_rxfsm/n7 ), .RESETN(\u_core/u_rxfsm/n142 ), .QN(rx_data[1])
         );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_rxfsm/cnt_reg[1]  ( .D(
        \u_core/u_rxfsm/n110 ), .CLK(\u_core/u_rxfsm/n2 ), .SETN(
        \u_core/u_rxfsm/n7 ), .RESETN(\u_core/u_rxfsm/n142 ), .QN(
        \u_core/u_rxfsm/cnt [1]) );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_rxfsm/fifo_data_reg[3]  ( .D(
        \u_core/u_rxfsm/n112 ), .CLK(\u_core/u_rxfsm/n2 ), .SETN(
        \u_core/u_rxfsm/n7 ), .RESETN(\u_core/u_rxfsm/n142 ), .QN(rx_data[3])
         );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_rxfsm/cnt_reg[2]  ( .D(
        \u_core/u_rxfsm/n114 ), .CLK(\u_core/u_rxfsm/n2 ), .SETN(
        \u_core/u_rxfsm/n7 ), .RESETN(\u_core/u_rxfsm/n142 ), .QN(
        \u_core/u_rxfsm/cnt [2]) );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_rxfsm/rxstate_reg[2]  ( .D(
        \u_core/u_rxfsm/n116 ), .CLK(\u_core/u_rxfsm/n2 ), .SETN(
        \u_core/u_rxfsm/n6 ), .RESETN(\u_core/u_rxfsm/n142 ), .QN(
        \u_core/u_rxfsm/rxstate [2]) );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_rxfsm/rxstate_reg[0]  ( .D(
        \u_core/u_rxfsm/n118 ), .CLK(\u_core/u_rxfsm/n2 ), .SETN(
        \u_core/u_rxfsm/n6 ), .RESETN(\u_core/u_rxfsm/n142 ), .QN(
        \u_core/u_rxfsm/rxstate [0]) );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_rxfsm/rxstate_reg[1]  ( .D(
        \u_core/u_rxfsm/n120 ), .CLK(\u_core/u_rxfsm/n1 ), .SETN(
        \u_core/u_rxfsm/n6 ), .RESETN(\u_core/u_rxfsm/n142 ), .QN(
        \u_core/u_rxfsm/rxstate [1]) );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_rxfsm/cnt_reg[0]  ( .D(
        \u_core/u_rxfsm/n122 ), .CLK(\u_core/u_rxfsm/n1 ), .SETN(
        \u_core/u_rxfsm/n6 ), .RESETN(\u_core/u_rxfsm/n142 ), .QN(
        \u_core/u_rxfsm/cnt [0]) );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_rxfsm/rxpos_reg[3]  ( .D(
        \u_core/u_rxfsm/n124 ), .CLK(\u_core/u_rxfsm/n1 ), .SETN(
        \u_core/u_rxfsm/n6 ), .RESETN(\u_core/u_rxfsm/n142 ), .QN(
        \u_core/u_rxfsm/rxpos [3]) );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_rxfsm/rxpos_reg[1]  ( .D(
        \u_core/u_rxfsm/n126 ), .CLK(\u_core/u_rxfsm/n1 ), .SETN(
        \u_core/u_rxfsm/n6 ), .RESETN(\u_core/u_rxfsm/n142 ), .QN(
        \u_core/u_rxfsm/rxpos [1]) );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_rxfsm/rxpos_reg[2]  ( .D(
        \u_core/u_rxfsm/n128 ), .CLK(\u_core/u_rxfsm/n1 ), .SETN(
        \u_core/u_rxfsm/n6 ), .RESETN(\u_core/u_rxfsm/n142 ), .QN(
        \u_core/u_rxfsm/rxpos [2]) );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_rxfsm/rxpos_reg[0]  ( .D(
        \u_core/u_rxfsm/n130 ), .CLK(\u_core/u_rxfsm/n1 ), .SETN(
        \u_core/u_rxfsm/n7 ), .RESETN(\u_core/u_rxfsm/n142 ), .QN(
        \u_core/u_rxfsm/rxpos [0]) );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_rxfsm/si_2d_reg  ( .D(\u_core/u_rxfsm/n9 ), 
        .CLK(\u_core/u_rxfsm/n1 ), .SETN(\u_core/u_rxfsm/n142 ), .RESETN(
        \u_core/u_rxfsm/n8 ), .QN(\u_core/u_rxfsm/si_2d ) );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_rxfsm/offset_reg[3]  ( .D(
        \u_core/u_rxfsm/n134 ), .CLK(\u_core/u_rxfsm/n1 ), .SETN(
        \u_core/u_rxfsm/n6 ), .RESETN(\u_core/u_rxfsm/n142 ), .QN(
        \u_core/u_rxfsm/offset[3] ) );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_rxfsm/offset_reg[2]  ( .D(
        \u_core/u_rxfsm/n136 ), .CLK(\u_core/u_rxfsm/n1 ), .SETN(
        \u_core/u_rxfsm/n6 ), .RESETN(\u_core/u_rxfsm/n142 ), .QN(
        \u_core/u_rxfsm/N57 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_rxfsm/offset_reg[1]  ( .D(
        \u_core/u_rxfsm/n138 ), .CLK(\u_core/u_rxfsm/n1 ), .SETN(
        \u_core/u_rxfsm/n6 ), .RESETN(\u_core/u_rxfsm/n142 ), .QN(
        \u_core/u_rxfsm/N56 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_rxfsm/offset_reg[0]  ( .D(
        \u_core/u_rxfsm/N55 ), .CLK(\u_core/u_rxfsm/n1 ), .SETN(
        \u_core/u_rxfsm/n6 ), .RESETN(\u_core/u_rxfsm/n142 ), .QN(
        \u_core/u_rxfsm/N55 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_core/u_rxfsm/si_d_reg  ( .D(\u_core/u_rxfsm/n91 ), 
        .CLK(\u_core/u_rxfsm/n1 ), .SETN(\u_core/u_rxfsm/n142 ), .RESETN(
        \u_core/u_rxfsm/n8 ), .QN(\u_core/u_rxfsm/si_d ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U878  ( .A(\u_msg/TxMsgBuf [10]), .B(
        \u_msg/n647 ), .Y(\u_msg/n867 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U877  ( .A(\u_msg/TxMsgBuf [8]), .B(\u_msg/n647 ), .Y(\u_msg/n865 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U876  ( .A(\u_msg/TxMsgBuf [14]), .B(
        \u_msg/n647 ), .Y(\u_msg/n864 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U873  ( .A(\u_msg/TxMsgBuf [15]), .B(
        \u_msg/n647 ), .Y(\u_msg/n863 ) );
  INVx1_ASAP7_75t_L \u_msg/U872  ( .A(\u_msg/TxMsgBuf [121]), .Y(\u_msg/n862 )
         );
  INVx1_ASAP7_75t_L \u_msg/U871  ( .A(\u_msg/TxMsgBuf [113]), .Y(\u_msg/n860 )
         );
  INVx1_ASAP7_75t_L \u_msg/U870  ( .A(\u_msg/TxMsgBuf [105]), .Y(\u_msg/n858 )
         );
  INVx1_ASAP7_75t_L \u_msg/U868  ( .A(\u_msg/TxMsgBuf [97]), .Y(\u_msg/n857 )
         );
  INVx1_ASAP7_75t_L \u_msg/U866  ( .A(\u_msg/TxMsgBuf [89]), .Y(\u_msg/n856 )
         );
  INVx1_ASAP7_75t_L \u_msg/U865  ( .A(\u_msg/TxMsgBuf [81]), .Y(\u_msg/n855 )
         );
  INVx1_ASAP7_75t_L \u_msg/U864  ( .A(\u_msg/TxMsgBuf [73]), .Y(\u_msg/n854 )
         );
  INVx1_ASAP7_75t_L \u_msg/U863  ( .A(\u_msg/TxMsgBuf [65]), .Y(\u_msg/n848 )
         );
  INVx1_ASAP7_75t_L \u_msg/U862  ( .A(\u_msg/TxMsgBuf [57]), .Y(\u_msg/n847 )
         );
  INVx1_ASAP7_75t_L \u_msg/U856  ( .A(\u_msg/TxMsgBuf [49]), .Y(\u_msg/n839 )
         );
  INVx1_ASAP7_75t_L \u_msg/U855  ( .A(\u_msg/TxMsgBuf [41]), .Y(\u_msg/n834 )
         );
  INVx1_ASAP7_75t_L \u_msg/U847  ( .A(\u_msg/TxMsgBuf [33]), .Y(\u_msg/n833 )
         );
  INVx1_ASAP7_75t_L \u_msg/U842  ( .A(\u_msg/TxMsgBuf [25]), .Y(\u_msg/n831 )
         );
  INVx1_ASAP7_75t_L \u_msg/U841  ( .A(\u_msg/TxMsgBuf [17]), .Y(\u_msg/n823 )
         );
  INVx1_ASAP7_75t_L \u_msg/U839  ( .A(\u_msg/TxMsgBuf [9]), .Y(\u_msg/n821 )
         );
  INVx1_ASAP7_75t_L \u_msg/U833  ( .A(\u_msg/TxMsgBuf [123]), .Y(\u_msg/n816 )
         );
  INVx1_ASAP7_75t_L \u_msg/U831  ( .A(\u_msg/TxMsgBuf [115]), .Y(\u_msg/n815 )
         );
  INVx1_ASAP7_75t_L \u_msg/U826  ( .A(\u_msg/TxMsgBuf [107]), .Y(\u_msg/n814 )
         );
  INVx1_ASAP7_75t_L \u_msg/U825  ( .A(\u_msg/TxMsgBuf [99]), .Y(\u_msg/n813 )
         );
  INVx1_ASAP7_75t_L \u_msg/U824  ( .A(\u_msg/TxMsgBuf [91]), .Y(\u_msg/n811 )
         );
  INVx1_ASAP7_75t_L \u_msg/U822  ( .A(\u_msg/TxMsgBuf [83]), .Y(\u_msg/n810 )
         );
  INVx1_ASAP7_75t_L \u_msg/U821  ( .A(\u_msg/TxMsgBuf [75]), .Y(\u_msg/n806 )
         );
  INVx1_ASAP7_75t_L \u_msg/U815  ( .A(\u_msg/TxMsgBuf [67]), .Y(\u_msg/n804 )
         );
  INVx1_ASAP7_75t_L \u_msg/U813  ( .A(\u_msg/TxMsgBuf [59]), .Y(\u_msg/n803 )
         );
  INVx1_ASAP7_75t_L \u_msg/U812  ( .A(\u_msg/TxMsgBuf [51]), .Y(\u_msg/n798 )
         );
  INVx1_ASAP7_75t_L \u_msg/U808  ( .A(\u_msg/TxMsgBuf [43]), .Y(\u_msg/n795 )
         );
  INVx1_ASAP7_75t_L \u_msg/U806  ( .A(\u_msg/TxMsgBuf [35]), .Y(\u_msg/n787 )
         );
  INVx1_ASAP7_75t_L \u_msg/U797  ( .A(\u_msg/TxMsgBuf [27]), .Y(\u_msg/n779 )
         );
  INVx1_ASAP7_75t_L \u_msg/U787  ( .A(\u_msg/TxMsgBuf [19]), .Y(\u_msg/n771 )
         );
  INVx1_ASAP7_75t_L \u_msg/U778  ( .A(\u_msg/TxMsgBuf [11]), .Y(\u_msg/n756 )
         );
  INVx1_ASAP7_75t_L \u_msg/U762  ( .A(\u_msg/TxMsgBuf [120]), .Y(\u_msg/n751 )
         );
  INVx1_ASAP7_75t_L \u_msg/U755  ( .A(\u_msg/TxMsgBuf [112]), .Y(\u_msg/n748 )
         );
  INVx1_ASAP7_75t_L \u_msg/U753  ( .A(\u_msg/TxMsgBuf [104]), .Y(\u_msg/n746 )
         );
  INVx1_ASAP7_75t_L \u_msg/U750  ( .A(\u_msg/TxMsgBuf [96]), .Y(\u_msg/n744 )
         );
  INVx1_ASAP7_75t_L \u_msg/U748  ( .A(\u_msg/TxMsgBuf [88]), .Y(\u_msg/n742 )
         );
  INVx1_ASAP7_75t_L \u_msg/U747  ( .A(\u_msg/TxMsgBuf [80]), .Y(\u_msg/n740 )
         );
  INVx1_ASAP7_75t_L \u_msg/U745  ( .A(\u_msg/TxMsgBuf [72]), .Y(\u_msg/n739 )
         );
  INVx1_ASAP7_75t_L \u_msg/U743  ( .A(\u_msg/TxMsgBuf [64]), .Y(\u_msg/n738 )
         );
  INVx1_ASAP7_75t_L \u_msg/U742  ( .A(\u_msg/TxMsgBuf [56]), .Y(\u_msg/n736 )
         );
  INVx1_ASAP7_75t_L \u_msg/U740  ( .A(\u_msg/TxMsgBuf [40]), .Y(\u_msg/n734 )
         );
  INVx1_ASAP7_75t_L \u_msg/U737  ( .A(\u_msg/TxMsgBuf [32]), .Y(\u_msg/n733 )
         );
  INVx1_ASAP7_75t_L \u_msg/U736  ( .A(\u_msg/TxMsgBuf [24]), .Y(\u_msg/n732 )
         );
  INVx1_ASAP7_75t_L \u_msg/U735  ( .A(\u_msg/TxMsgBuf [126]), .Y(\u_msg/n731 )
         );
  INVx1_ASAP7_75t_L \u_msg/U734  ( .A(\u_msg/TxMsgBuf [118]), .Y(\u_msg/n648 )
         );
  INVx1_ASAP7_75t_L \u_msg/U733  ( .A(\u_msg/TxMsgBuf [110]), .Y(\u_msg/n475 )
         );
  INVx1_ASAP7_75t_L \u_msg/U732  ( .A(\u_msg/TxMsgBuf [102]), .Y(\u_msg/n462 )
         );
  INVx1_ASAP7_75t_L \u_msg/U731  ( .A(\u_msg/TxMsgBuf [94]), .Y(\u_msg/n461 )
         );
  INVx1_ASAP7_75t_L \u_msg/U730  ( .A(\u_msg/TxMsgBuf [86]), .Y(\u_msg/n460 )
         );
  INVx1_ASAP7_75t_L \u_msg/U729  ( .A(\u_msg/TxMsgBuf [78]), .Y(\u_msg/n459 )
         );
  INVx1_ASAP7_75t_L \u_msg/U728  ( .A(\u_msg/TxMsgBuf [70]), .Y(\u_msg/n458 )
         );
  INVx1_ASAP7_75t_L \u_msg/U727  ( .A(\u_msg/TxMsgBuf [54]), .Y(\u_msg/n457 )
         );
  INVx1_ASAP7_75t_L \u_msg/U726  ( .A(\u_msg/TxMsgBuf [46]), .Y(\u_msg/n456 )
         );
  INVx1_ASAP7_75t_L \u_msg/U725  ( .A(\u_msg/TxMsgBuf [38]), .Y(\u_msg/n455 )
         );
  INVx1_ASAP7_75t_L \u_msg/U724  ( .A(\u_msg/TxMsgBuf [30]), .Y(\u_msg/n454 )
         );
  INVx1_ASAP7_75t_L \u_msg/U723  ( .A(\u_msg/TxMsgBuf [122]), .Y(\u_msg/n453 )
         );
  INVx1_ASAP7_75t_L \u_msg/U722  ( .A(\u_msg/TxMsgBuf [114]), .Y(\u_msg/n452 )
         );
  INVx1_ASAP7_75t_L \u_msg/U721  ( .A(\u_msg/TxMsgBuf [106]), .Y(\u_msg/n451 )
         );
  INVx1_ASAP7_75t_L \u_msg/U720  ( .A(\u_msg/TxMsgBuf [98]), .Y(\u_msg/n450 )
         );
  INVx1_ASAP7_75t_L \u_msg/U719  ( .A(\u_msg/TxMsgBuf [90]), .Y(\u_msg/n449 )
         );
  INVx1_ASAP7_75t_L \u_msg/U718  ( .A(\u_msg/TxMsgBuf [82]), .Y(\u_msg/n448 )
         );
  INVx1_ASAP7_75t_L \u_msg/U717  ( .A(\u_msg/TxMsgBuf [74]), .Y(\u_msg/n447 )
         );
  INVx1_ASAP7_75t_L \u_msg/U716  ( .A(\u_msg/TxMsgBuf [66]), .Y(\u_msg/n446 )
         );
  INVx1_ASAP7_75t_L \u_msg/U715  ( .A(\u_msg/TxMsgBuf [58]), .Y(\u_msg/n445 )
         );
  INVx1_ASAP7_75t_L \u_msg/U714  ( .A(\u_msg/TxMsgBuf [50]), .Y(\u_msg/n444 )
         );
  INVx1_ASAP7_75t_L \u_msg/U713  ( .A(\u_msg/TxMsgBuf [42]), .Y(\u_msg/n443 )
         );
  INVx1_ASAP7_75t_L \u_msg/U712  ( .A(\u_msg/TxMsgBuf [34]), .Y(\u_msg/n442 )
         );
  INVx1_ASAP7_75t_L \u_msg/U711  ( .A(\u_msg/NextState [0]), .Y(\u_msg/n441 )
         );
  INVx1_ASAP7_75t_L \u_msg/U710  ( .A(\u_msg/TxMsgBuf [108]), .Y(\u_msg/n440 )
         );
  INVx1_ASAP7_75t_L \u_msg/U709  ( .A(\u_msg/TxMsgBuf [100]), .Y(\u_msg/n439 )
         );
  INVx1_ASAP7_75t_L \u_msg/U708  ( .A(\u_msg/TxMsgBuf [92]), .Y(\u_msg/n438 )
         );
  INVx1_ASAP7_75t_L \u_msg/U707  ( .A(\u_msg/TxMsgBuf [84]), .Y(\u_msg/n437 )
         );
  INVx1_ASAP7_75t_L \u_msg/U706  ( .A(\u_msg/TxMsgBuf [76]), .Y(\u_msg/n436 )
         );
  INVx1_ASAP7_75t_L \u_msg/U705  ( .A(\u_msg/TxMsgBuf [68]), .Y(\u_msg/n435 )
         );
  INVx1_ASAP7_75t_L \u_msg/U704  ( .A(\u_msg/TxMsgBuf [52]), .Y(\u_msg/n434 )
         );
  INVx1_ASAP7_75t_L \u_msg/U703  ( .A(\u_msg/TxMsgBuf [125]), .Y(\u_msg/n433 )
         );
  INVx1_ASAP7_75t_L \u_msg/U702  ( .A(\u_msg/TxMsgBuf [117]), .Y(\u_msg/n432 )
         );
  INVx1_ASAP7_75t_L \u_msg/U701  ( .A(\u_msg/TxMsgBuf [109]), .Y(\u_msg/n431 )
         );
  INVx1_ASAP7_75t_L \u_msg/U700  ( .A(\u_msg/TxMsgBuf [101]), .Y(\u_msg/n430 )
         );
  INVx1_ASAP7_75t_L \u_msg/U699  ( .A(\u_msg/TxMsgBuf [93]), .Y(\u_msg/n429 )
         );
  INVx1_ASAP7_75t_L \u_msg/U698  ( .A(\u_msg/TxMsgBuf [85]), .Y(\u_msg/n428 )
         );
  INVx1_ASAP7_75t_L \u_msg/U697  ( .A(\u_msg/TxMsgBuf [77]), .Y(\u_msg/n427 )
         );
  INVx1_ASAP7_75t_L \u_msg/U696  ( .A(\u_msg/TxMsgBuf [69]), .Y(\u_msg/n426 )
         );
  INVx1_ASAP7_75t_L \u_msg/U695  ( .A(\u_msg/TxMsgBuf [61]), .Y(\u_msg/n425 )
         );
  INVx1_ASAP7_75t_L \u_msg/U694  ( .A(\u_msg/TxMsgBuf [53]), .Y(\u_msg/n424 )
         );
  INVx1_ASAP7_75t_L \u_msg/U693  ( .A(\u_msg/TxMsgBuf [45]), .Y(\u_msg/n423 )
         );
  INVx1_ASAP7_75t_L \u_msg/U692  ( .A(\u_msg/TxMsgBuf [37]), .Y(\u_msg/n422 )
         );
  INVx1_ASAP7_75t_L \u_msg/U691  ( .A(\u_msg/TxMsgBuf [29]), .Y(\u_msg/n421 )
         );
  INVx1_ASAP7_75t_L \u_msg/U690  ( .A(\u_msg/TxMsgBuf [21]), .Y(\u_msg/n420 )
         );
  INVx1_ASAP7_75t_L \u_msg/U689  ( .A(\u_msg/TxMsgBuf [13]), .Y(\u_msg/n419 )
         );
  INVx1_ASAP7_75t_L \u_msg/U688  ( .A(\u_msg/reg_addr[13] ), .Y(\u_msg/n418 )
         );
  INVx1_ASAP7_75t_L \u_msg/U687  ( .A(\u_msg/reg_addr[9] ), .Y(\u_msg/n417 )
         );
  INVx1_ASAP7_75t_L \u_msg/U686  ( .A(reg_addr[5]), .Y(\u_msg/n416 ) );
  INVx1_ASAP7_75t_L \u_msg/U685  ( .A(\u_msg/reg_addr[1] ), .Y(\u_msg/n415 )
         );
  INVx1_ASAP7_75t_L \u_msg/U684  ( .A(\u_msg/reg_addr[12] ), .Y(\u_msg/n414 )
         );
  INVx1_ASAP7_75t_L \u_msg/U683  ( .A(\u_msg/reg_addr[8] ), .Y(\u_msg/n413 )
         );
  INVx1_ASAP7_75t_L \u_msg/U682  ( .A(reg_addr[4]), .Y(\u_msg/n412 ) );
  INVx1_ASAP7_75t_L \u_msg/U681  ( .A(\u_msg/reg_addr[0] ), .Y(\u_msg/n411 )
         );
  INVx1_ASAP7_75t_L \u_msg/U680  ( .A(\u_msg/reg_addr[14] ), .Y(\u_msg/n410 )
         );
  INVx1_ASAP7_75t_L \u_msg/U679  ( .A(\u_msg/reg_addr[10] ), .Y(\u_msg/n409 )
         );
  INVx1_ASAP7_75t_L \u_msg/U678  ( .A(\u_msg/reg_addr[6] ), .Y(\u_msg/n408 )
         );
  INVx1_ASAP7_75t_L \u_msg/U677  ( .A(reg_addr[2]), .Y(\u_msg/n407 ) );
  INVx1_ASAP7_75t_L \u_msg/U676  ( .A(\u_msg/reg_addr[15] ), .Y(\u_msg/n406 )
         );
  INVx1_ASAP7_75t_L \u_msg/U675  ( .A(\u_msg/reg_addr[11] ), .Y(\u_msg/n405 )
         );
  INVx1_ASAP7_75t_L \u_msg/U674  ( .A(\u_msg/reg_addr[7] ), .Y(\u_msg/n404 )
         );
  INVx1_ASAP7_75t_L \u_msg/U673  ( .A(reg_addr[3]), .Y(\u_msg/n403 ) );
  INVx1_ASAP7_75t_L \u_msg/U672  ( .A(reg_wdata[1]), .Y(\u_msg/n402 ) );
  INVx1_ASAP7_75t_L \u_msg/U671  ( .A(reg_wdata[0]), .Y(\u_msg/n401 ) );
  INVx1_ASAP7_75t_L \u_msg/U670  ( .A(reg_wdata[2]), .Y(\u_msg/n400 ) );
  INVx1_ASAP7_75t_L \u_msg/U669  ( .A(reg_wdata[3]), .Y(\u_msg/n399 ) );
  INVx1_ASAP7_75t_L \u_msg/U668  ( .A(\u_msg/cmd [8]), .Y(\u_msg/n398 ) );
  INVx1_ASAP7_75t_L \u_msg/U667  ( .A(\u_msg/cmd [0]), .Y(\u_msg/n397 ) );
  INVx1_ASAP7_75t_L \u_msg/U666  ( .A(\u_msg/cmd [10]), .Y(\u_msg/n396 ) );
  INVx1_ASAP7_75t_L \u_msg/U665  ( .A(\u_msg/cmd [2]), .Y(\u_msg/n395 ) );
  INVx1_ASAP7_75t_L \u_msg/U664  ( .A(\u_msg/cmd [11]), .Y(\u_msg/n394 ) );
  INVx1_ASAP7_75t_L \u_msg/U663  ( .A(\u_msg/cmd [3]), .Y(\u_msg/n393 ) );
  INVx1_ASAP7_75t_L \u_msg/U662  ( .A(\u_msg/cmd [13]), .Y(\u_msg/n392 ) );
  INVx1_ASAP7_75t_L \u_msg/U661  ( .A(\u_msg/cmd [5]), .Y(\u_msg/n391 ) );
  INVx1_ASAP7_75t_L \u_msg/U660  ( .A(\u_msg/cmd [14]), .Y(\u_msg/n390 ) );
  INVx1_ASAP7_75t_L \u_msg/U659  ( .A(\u_msg/NextState [3]), .Y(\u_msg/n389 )
         );
  INVx1_ASAP7_75t_L \u_msg/U658  ( .A(\u_msg/TxMsgBuf [22]), .Y(\u_msg/n388 )
         );
  INVx1_ASAP7_75t_L \u_msg/U657  ( .A(\u_msg/TxMsgBuf [16]), .Y(\u_msg/n387 )
         );
  INVx1_ASAP7_75t_L \u_msg/U656  ( .A(\u_msg/TxMsgBuf [44]), .Y(\u_msg/n386 )
         );
  INVx1_ASAP7_75t_L \u_msg/U655  ( .A(\u_msg/TxMsgBuf [36]), .Y(\u_msg/n385 )
         );
  INVx1_ASAP7_75t_L \u_msg/U654  ( .A(\u_msg/TxMsgBuf [28]), .Y(\u_msg/n384 )
         );
  INVx1_ASAP7_75t_L \u_msg/U653  ( .A(\u_msg/TxMsgBuf [20]), .Y(\u_msg/n383 )
         );
  INVx1_ASAP7_75t_L \u_msg/U652  ( .A(\u_msg/TxMsgBuf [12]), .Y(\u_msg/n382 )
         );
  INVx1_ASAP7_75t_L \u_msg/U651  ( .A(\u_msg/TxMsgBuf [26]), .Y(\u_msg/n381 )
         );
  INVx1_ASAP7_75t_L \u_msg/U650  ( .A(\u_msg/TxMsgBuf [18]), .Y(\u_msg/n380 )
         );
  INVx1_ASAP7_75t_L \u_msg/U649  ( .A(\u_msg/TxMsgBuf [10]), .Y(\u_msg/n379 )
         );
  INVx1_ASAP7_75t_L \u_msg/U648  ( .A(tx_data_avail), .Y(\u_msg/n378 ) );
  INVx1_ASAP7_75t_L \u_msg/U647  ( .A(\u_msg/TxMsgBuf [1]), .Y(\u_msg/n377 )
         );
  INVx1_ASAP7_75t_L \u_msg/U646  ( .A(\u_msg/TxMsgBuf [3]), .Y(\u_msg/n376 )
         );
  INVx1_ASAP7_75t_L \u_msg/U645  ( .A(\u_msg/TxMsgBuf [5]), .Y(\u_msg/n375 )
         );
  INVx1_ASAP7_75t_L \u_msg/U644  ( .A(\u_msg/State [3]), .Y(\u_msg/n374 ) );
  INVx1_ASAP7_75t_L \u_msg/U643  ( .A(\u_msg/State [2]), .Y(\u_msg/n373 ) );
  INVx1_ASAP7_75t_L \u_msg/U642  ( .A(\u_msg/State [1]), .Y(\u_msg/n372 ) );
  INVx1_ASAP7_75t_L \u_msg/U641  ( .A(\u_msg/NextState [1]), .Y(\u_msg/n371 )
         );
  INVx1_ASAP7_75t_L \u_msg/U640  ( .A(\u_msg/n726 ), .Y(\u_msg/n369 ) );
  INVx1_ASAP7_75t_L \u_msg/U639  ( .A(\u_msg/n643 ), .Y(\u_msg/n368 ) );
  INVx1_ASAP7_75t_L \u_msg/U638  ( .A(\u_msg/n641 ), .Y(\u_msg/n367 ) );
  INVx1_ASAP7_75t_L \u_msg/U637  ( .A(\u_msg/n635 ), .Y(\u_msg/n366 ) );
  INVx1_ASAP7_75t_L \u_msg/U636  ( .A(\u_msg/n642 ), .Y(\u_msg/n365 ) );
  INVx1_ASAP7_75t_L \u_msg/U635  ( .A(\u_msg/State [0]), .Y(\u_msg/n364 ) );
  INVx1_ASAP7_75t_L \u_msg/U634  ( .A(\u_msg/n694 ), .Y(\u_msg/n363 ) );
  INVx1_ASAP7_75t_L \u_msg/U633  ( .A(\u_msg/n687 ), .Y(\u_msg/n362 ) );
  INVx1_ASAP7_75t_L \u_msg/U632  ( .A(\u_msg/n691 ), .Y(\u_msg/n361 ) );
  INVx1_ASAP7_75t_L \u_msg/U631  ( .A(\u_msg/n663 ), .Y(\u_msg/n360 ) );
  INVx1_ASAP7_75t_L \u_msg/U630  ( .A(\u_msg/n543 ), .Y(\u_msg/n359 ) );
  INVx1_ASAP7_75t_L \u_msg/U629  ( .A(\u_msg/n487 ), .Y(\u_msg/n358 ) );
  INVx1_ASAP7_75t_L \u_msg/U628  ( .A(\u_msg/n661 ), .Y(\u_msg/n357 ) );
  INVx1_ASAP7_75t_L \u_msg/U627  ( .A(\u_msg/n489 ), .Y(\u_msg/n356 ) );
  INVx1_ASAP7_75t_L \u_msg/U626  ( .A(\u_msg/n620 ), .Y(\u_msg/n355 ) );
  INVx1_ASAP7_75t_L \u_msg/U625  ( .A(\u_msg/n468 ), .Y(\u_msg/n354 ) );
  INVx1_ASAP7_75t_L \u_msg/U624  ( .A(\u_msg/n465 ), .Y(\u_msg/n353 ) );
  INVx1_ASAP7_75t_L \u_msg/U623  ( .A(reg_rdata[1]), .Y(\u_msg/n352 ) );
  INVx1_ASAP7_75t_L \u_msg/U622  ( .A(reg_rdata[2]), .Y(\u_msg/n351 ) );
  INVx1_ASAP7_75t_L \u_msg/U621  ( .A(\u_msg/n622 ), .Y(\u_msg/n350 ) );
  INVx1_ASAP7_75t_L \u_msg/U620  ( .A(\u_msg/n631 ), .Y(\u_msg/n349 ) );
  INVx1_ASAP7_75t_L \u_msg/U619  ( .A(reg_rdata[3]), .Y(\u_msg/n348 ) );
  INVx1_ASAP7_75t_L \u_msg/U618  ( .A(\u_msg/n630 ), .Y(\u_msg/n347 ) );
  INVx1_ASAP7_75t_L \u_msg/U617  ( .A(\u_msg/n626 ), .Y(\u_msg/n346 ) );
  INVx1_ASAP7_75t_L \u_msg/U616  ( .A(reg_rdata[5]), .Y(\u_msg/n345 ) );
  INVx1_ASAP7_75t_L \u_msg/U615  ( .A(reg_rdata[6]), .Y(\u_msg/n344 ) );
  INVx1_ASAP7_75t_L \u_msg/U614  ( .A(\u_msg/n601 ), .Y(\u_msg/n343 ) );
  INVx1_ASAP7_75t_L \u_msg/U613  ( .A(reg_rdata[7]), .Y(\u_msg/n342 ) );
  INVx1_ASAP7_75t_L \u_msg/U612  ( .A(\u_msg/n598 ), .Y(\u_msg/n341 ) );
  INVx1_ASAP7_75t_L \u_msg/U611  ( .A(\u_msg/n597 ), .Y(\u_msg/n340 ) );
  INVx1_ASAP7_75t_L \u_msg/U610  ( .A(reg_rdata[9]), .Y(\u_msg/n339 ) );
  INVx1_ASAP7_75t_L \u_msg/U609  ( .A(reg_rdata[10]), .Y(\u_msg/n338 ) );
  INVx1_ASAP7_75t_L \u_msg/U608  ( .A(\u_msg/n583 ), .Y(\u_msg/n337 ) );
  INVx1_ASAP7_75t_L \u_msg/U607  ( .A(reg_rdata[11]), .Y(\u_msg/n336 ) );
  INVx1_ASAP7_75t_L \u_msg/U606  ( .A(\u_msg/n590 ), .Y(\u_msg/n335 ) );
  INVx1_ASAP7_75t_L \u_msg/U605  ( .A(reg_rdata[13]), .Y(\u_msg/n334 ) );
  INVx1_ASAP7_75t_L \u_msg/U604  ( .A(reg_rdata[14]), .Y(\u_msg/n333 ) );
  INVx1_ASAP7_75t_L \u_msg/U603  ( .A(\u_msg/n562 ), .Y(\u_msg/n332 ) );
  INVx1_ASAP7_75t_L \u_msg/U602  ( .A(reg_rdata[15]), .Y(\u_msg/n331 ) );
  INVx1_ASAP7_75t_L \u_msg/U601  ( .A(\u_msg/n559 ), .Y(\u_msg/n330 ) );
  INVx1_ASAP7_75t_L \u_msg/U600  ( .A(\u_msg/n558 ), .Y(\u_msg/n329 ) );
  INVx1_ASAP7_75t_L \u_msg/U599  ( .A(reg_rdata[17]), .Y(\u_msg/n328 ) );
  INVx1_ASAP7_75t_L \u_msg/U598  ( .A(reg_rdata[18]), .Y(\u_msg/n327 ) );
  INVx1_ASAP7_75t_L \u_msg/U597  ( .A(\u_msg/n544 ), .Y(\u_msg/n326 ) );
  INVx1_ASAP7_75t_L \u_msg/U596  ( .A(\u_msg/n552 ), .Y(\u_msg/n325 ) );
  INVx1_ASAP7_75t_L \u_msg/U595  ( .A(reg_rdata[19]), .Y(\u_msg/n324 ) );
  INVx1_ASAP7_75t_L \u_msg/U594  ( .A(\u_msg/n551 ), .Y(\u_msg/n323 ) );
  INVx1_ASAP7_75t_L \u_msg/U593  ( .A(\u_msg/n548 ), .Y(\u_msg/n322 ) );
  INVx1_ASAP7_75t_L \u_msg/U592  ( .A(reg_rdata[20]), .Y(\u_msg/n321 ) );
  INVx1_ASAP7_75t_L \u_msg/U591  ( .A(reg_rdata[21]), .Y(\u_msg/n320 ) );
  INVx1_ASAP7_75t_L \u_msg/U590  ( .A(\u_msg/n528 ), .Y(\u_msg/n319 ) );
  INVx1_ASAP7_75t_L \u_msg/U589  ( .A(reg_rdata[23]), .Y(\u_msg/n318 ) );
  INVx1_ASAP7_75t_L \u_msg/U588  ( .A(\u_msg/n523 ), .Y(\u_msg/n317 ) );
  INVx1_ASAP7_75t_L \u_msg/U587  ( .A(reg_rdata[25]), .Y(\u_msg/n316 ) );
  INVx1_ASAP7_75t_L \u_msg/U586  ( .A(reg_rdata[26]), .Y(\u_msg/n315 ) );
  INVx1_ASAP7_75t_L \u_msg/U585  ( .A(\u_msg/n498 ), .Y(\u_msg/n314 ) );
  INVx1_ASAP7_75t_L \u_msg/U584  ( .A(\u_msg/n506 ), .Y(\u_msg/n313 ) );
  INVx1_ASAP7_75t_L \u_msg/U583  ( .A(reg_rdata[27]), .Y(\u_msg/n312 ) );
  INVx1_ASAP7_75t_L \u_msg/U582  ( .A(\u_msg/n509 ), .Y(\u_msg/n311 ) );
  INVx1_ASAP7_75t_L \u_msg/U581  ( .A(reg_rdata[29]), .Y(\u_msg/n310 ) );
  INVx1_ASAP7_75t_L \u_msg/U580  ( .A(reg_rdata[30]), .Y(\u_msg/n309 ) );
  INVx1_ASAP7_75t_L \u_msg/U579  ( .A(reg_rdata[31]), .Y(\u_msg/n308 ) );
  INVx1_ASAP7_75t_L \u_msg/U578  ( .A(\u_msg/n471 ), .Y(\u_msg/n307 ) );
  INVx1_ASAP7_75t_L \u_msg/U577  ( .A(\u_msg/n470 ), .Y(\u_msg/n306 ) );
  INVx1_ASAP7_75t_L \u_msg/U576  ( .A(\u_msg/n924 ), .Y(\u_msg/n305 ) );
  INVx1_ASAP7_75t_L \u_msg/U575  ( .A(\u_msg/N967 ), .Y(\u_msg/n304 ) );
  INVx1_ASAP7_75t_L \u_msg/U574  ( .A(\u_msg/n923 ), .Y(\u_msg/n303 ) );
  INVx1_ASAP7_75t_L \u_msg/U573  ( .A(\u_msg/n922 ), .Y(\u_msg/n302 ) );
  INVx1_ASAP7_75t_L \u_msg/U572  ( .A(\u_msg/n921 ), .Y(\u_msg/n301 ) );
  INVx1_ASAP7_75t_L \u_msg/U571  ( .A(tx_rd), .Y(\u_msg/n300 ) );
  INVx1_ASAP7_75t_L \u_msg/U570  ( .A(\u_msg/n636 ), .Y(\u_msg/n299 ) );
  INVx1_ASAP7_75t_L \u_msg/U569  ( .A(\u_msg/n482 ), .Y(\u_msg/n298 ) );
  INVx1_ASAP7_75t_L \u_msg/U568  ( .A(\u_msg/n801 ), .Y(\u_msg/n297 ) );
  INVx1_ASAP7_75t_L \u_msg/U567  ( .A(\u_msg/n800 ), .Y(\u_msg/n296 ) );
  INVx1_ASAP7_75t_L \u_msg/U566  ( .A(\u_msg/n796 ), .Y(\u_msg/n295 ) );
  INVx1_ASAP7_75t_L \u_msg/U565  ( .A(\u_msg/n793 ), .Y(\u_msg/n294 ) );
  INVx1_ASAP7_75t_L \u_msg/U564  ( .A(\u_msg/n792 ), .Y(\u_msg/n293 ) );
  INVx1_ASAP7_75t_L \u_msg/U563  ( .A(\u_msg/n788 ), .Y(\u_msg/n292 ) );
  INVx1_ASAP7_75t_L \u_msg/U562  ( .A(\u_msg/n785 ), .Y(\u_msg/n291 ) );
  INVx1_ASAP7_75t_L \u_msg/U561  ( .A(\u_msg/n784 ), .Y(\u_msg/n290 ) );
  INVx1_ASAP7_75t_L \u_msg/U560  ( .A(\u_msg/n780 ), .Y(\u_msg/n289 ) );
  INVx1_ASAP7_75t_L \u_msg/U559  ( .A(\u_msg/n777 ), .Y(\u_msg/n288 ) );
  INVx1_ASAP7_75t_L \u_msg/U558  ( .A(\u_msg/n776 ), .Y(\u_msg/n287 ) );
  INVx1_ASAP7_75t_L \u_msg/U557  ( .A(\u_msg/n772 ), .Y(\u_msg/n286 ) );
  INVx1_ASAP7_75t_L \u_msg/U556  ( .A(\u_msg/n769 ), .Y(\u_msg/n285 ) );
  INVx1_ASAP7_75t_L \u_msg/U555  ( .A(\u_msg/n768 ), .Y(\u_msg/n284 ) );
  INVx1_ASAP7_75t_L \u_msg/U554  ( .A(\u_msg/n764 ), .Y(\u_msg/n283 ) );
  INVx1_ASAP7_75t_L \u_msg/U553  ( .A(\u_msg/n762 ), .Y(\u_msg/n282 ) );
  INVx1_ASAP7_75t_L \u_msg/U552  ( .A(\u_msg/n761 ), .Y(\u_msg/n281 ) );
  INVx1_ASAP7_75t_L \u_msg/U551  ( .A(\u_msg/n757 ), .Y(\u_msg/n280 ) );
  INVx1_ASAP7_75t_L \u_msg/U550  ( .A(\u_msg/n754 ), .Y(\u_msg/n279 ) );
  INVx1_ASAP7_75t_L \u_msg/U549  ( .A(\u_msg/n753 ), .Y(\u_msg/n278 ) );
  INVx1_ASAP7_75t_L \u_msg/U548  ( .A(\u_msg/n749 ), .Y(\u_msg/n277 ) );
  INVx1_ASAP7_75t_L \u_msg/U547  ( .A(\u_msg/n745 ), .Y(\u_msg/n276 ) );
  INVx1_ASAP7_75t_L \u_msg/U546  ( .A(\u_msg/n743 ), .Y(\u_msg/n275 ) );
  INVx1_ASAP7_75t_L \u_msg/U545  ( .A(\u_msg/n735 ), .Y(\u_msg/n274 ) );
  INVx1_ASAP7_75t_L \u_msg/U544  ( .A(\u_msg/n737 ), .Y(\u_msg/n273 ) );
  INVx1_ASAP7_75t_L \u_msg/U543  ( .A(\u_msg/n741 ), .Y(\u_msg/n272 ) );
  INVx1_ASAP7_75t_L \u_msg/U542  ( .A(\u_msg/n750 ), .Y(\u_msg/n271 ) );
  INVx1_ASAP7_75t_L \u_msg/U541  ( .A(\u_msg/n755 ), .Y(\u_msg/n270 ) );
  INVx1_ASAP7_75t_L \u_msg/U540  ( .A(\u_msg/n758 ), .Y(\u_msg/n269 ) );
  INVx1_ASAP7_75t_L \u_msg/U539  ( .A(\u_msg/n759 ), .Y(\u_msg/n268 ) );
  INVx1_ASAP7_75t_L \u_msg/U538  ( .A(\u_msg/n760 ), .Y(\u_msg/n267 ) );
  INVx1_ASAP7_75t_L \u_msg/U537  ( .A(\u_msg/n765 ), .Y(\u_msg/n266 ) );
  INVx1_ASAP7_75t_L \u_msg/U536  ( .A(\u_msg/n766 ), .Y(\u_msg/n265 ) );
  INVx1_ASAP7_75t_L \u_msg/U535  ( .A(\u_msg/n767 ), .Y(\u_msg/n264 ) );
  INVx1_ASAP7_75t_L \u_msg/U534  ( .A(\u_msg/n770 ), .Y(\u_msg/n263 ) );
  INVx1_ASAP7_75t_L \u_msg/U533  ( .A(\u_msg/n773 ), .Y(\u_msg/n262 ) );
  INVx1_ASAP7_75t_L \u_msg/U532  ( .A(\u_msg/n774 ), .Y(\u_msg/n261 ) );
  INVx1_ASAP7_75t_L \u_msg/U531  ( .A(\u_msg/n775 ), .Y(\u_msg/n260 ) );
  INVx1_ASAP7_75t_L \u_msg/U530  ( .A(\u_msg/n778 ), .Y(\u_msg/n259 ) );
  INVx1_ASAP7_75t_L \u_msg/U529  ( .A(\u_msg/n781 ), .Y(\u_msg/n258 ) );
  INVx1_ASAP7_75t_L \u_msg/U528  ( .A(\u_msg/n782 ), .Y(\u_msg/n257 ) );
  INVx1_ASAP7_75t_L \u_msg/U527  ( .A(\u_msg/n786 ), .Y(\u_msg/n256 ) );
  INVx1_ASAP7_75t_L \u_msg/U526  ( .A(\u_msg/n789 ), .Y(\u_msg/n255 ) );
  INVx1_ASAP7_75t_L \u_msg/U525  ( .A(\u_msg/n790 ), .Y(\u_msg/n254 ) );
  INVx1_ASAP7_75t_L \u_msg/U524  ( .A(\u_msg/n791 ), .Y(\u_msg/n253 ) );
  INVx1_ASAP7_75t_L \u_msg/U523  ( .A(\u_msg/n794 ), .Y(\u_msg/n252 ) );
  INVx1_ASAP7_75t_L \u_msg/U522  ( .A(\u_msg/n799 ), .Y(\u_msg/n251 ) );
  INVx1_ASAP7_75t_L \u_msg/U521  ( .A(\u_msg/n802 ), .Y(\u_msg/n250 ) );
  INVx1_ASAP7_75t_L \u_msg/U520  ( .A(\u_msg/n805 ), .Y(\u_msg/n249 ) );
  INVx1_ASAP7_75t_L \u_msg/U519  ( .A(\u_msg/n807 ), .Y(\u_msg/n248 ) );
  INVx1_ASAP7_75t_L \u_msg/U518  ( .A(\u_msg/n752 ), .Y(\u_msg/n247 ) );
  INVx1_ASAP7_75t_L \u_msg/U517  ( .A(\u_msg/n747 ), .Y(\u_msg/n246 ) );
  INVx1_ASAP7_75t_L \u_msg/U516  ( .A(\u_msg/n797 ), .Y(\u_msg/n245 ) );
  INVx1_ASAP7_75t_L \u_msg/U515  ( .A(\u_msg/n808 ), .Y(\u_msg/n244 ) );
  INVx1_ASAP7_75t_L \u_msg/U514  ( .A(\u_msg/n763 ), .Y(\u_msg/n243 ) );
  INVx1_ASAP7_75t_L \u_msg/U513  ( .A(\u_msg/n783 ), .Y(\u_msg/n242 ) );
  INVx1_ASAP7_75t_L \u_msg/U512  ( .A(\u_msg/n809 ), .Y(\u_msg/n241 ) );
  INVx1_ASAP7_75t_L \u_msg/U511  ( .A(\u_msg/n812 ), .Y(\u_msg/n240 ) );
  INVx1_ASAP7_75t_L \u_msg/U510  ( .A(\u_msg/n647 ), .Y(\u_msg/n239 ) );
  INVx1_ASAP7_75t_L \u_msg/U509  ( .A(\u_msg/n659 ), .Y(\u_msg/n238 ) );
  INVx1_ASAP7_75t_L \u_msg/U508  ( .A(\u_msg/n653 ), .Y(\u_msg/n237 ) );
  INVx1_ASAP7_75t_L \u_msg/U507  ( .A(\u_msg/n656 ), .Y(\u_msg/n236 ) );
  INVx1_ASAP7_75t_L \u_msg/U506  ( .A(\u_msg/n828 ), .Y(\u_msg/n235 ) );
  INVx1_ASAP7_75t_L \u_msg/U505  ( .A(\u_msg/n827 ), .Y(\u_msg/n234 ) );
  INVx1_ASAP7_75t_L \u_msg/U504  ( .A(\u_msg/n861 ), .Y(\u_msg/n233 ) );
  INVx1_ASAP7_75t_L \u_msg/U503  ( .A(\u_msg/n859 ), .Y(\u_msg/n232 ) );
  INVx1_ASAP7_75t_L \u_msg/U502  ( .A(\u_msg/n853 ), .Y(\u_msg/n231 ) );
  INVx1_ASAP7_75t_L \u_msg/U501  ( .A(\u_msg/n852 ), .Y(\u_msg/n230 ) );
  INVx1_ASAP7_75t_L \u_msg/U500  ( .A(\u_msg/n851 ), .Y(\u_msg/n229 ) );
  INVx1_ASAP7_75t_L \u_msg/U499  ( .A(\u_msg/n850 ), .Y(\u_msg/n228 ) );
  INVx1_ASAP7_75t_L \u_msg/U498  ( .A(\u_msg/n849 ), .Y(\u_msg/n226 ) );
  INVx1_ASAP7_75t_L \u_msg/U497  ( .A(\u_msg/n846 ), .Y(\u_msg/n225 ) );
  INVx1_ASAP7_75t_L \u_msg/U496  ( .A(\u_msg/n845 ), .Y(\u_msg/n224 ) );
  INVx1_ASAP7_75t_L \u_msg/U493  ( .A(\u_msg/n844 ), .Y(\u_msg/n223 ) );
  INVx1_ASAP7_75t_L \u_msg/U488  ( .A(\u_msg/n843 ), .Y(\u_msg/n222 ) );
  INVx1_ASAP7_75t_L \u_msg/U487  ( .A(\u_msg/n842 ), .Y(\u_msg/n221 ) );
  INVx1_ASAP7_75t_L \u_msg/U484  ( .A(\u_msg/n841 ), .Y(\u_msg/n220 ) );
  INVx1_ASAP7_75t_L \u_msg/U483  ( .A(\u_msg/n840 ), .Y(\u_msg/n219 ) );
  INVx1_ASAP7_75t_L \u_msg/U482  ( .A(\u_msg/n838 ), .Y(\u_msg/n218 ) );
  INVx1_ASAP7_75t_L \u_msg/U480  ( .A(\u_msg/n837 ), .Y(\u_msg/n217 ) );
  INVx1_ASAP7_75t_L \u_msg/U479  ( .A(\u_msg/n836 ), .Y(\u_msg/n216 ) );
  INVx1_ASAP7_75t_L \u_msg/U475  ( .A(\u_msg/n835 ), .Y(\u_msg/n215 ) );
  INVx1_ASAP7_75t_L \u_msg/U474  ( .A(\u_msg/n832 ), .Y(\u_msg/n214 ) );
  INVx1_ASAP7_75t_L \u_msg/U471  ( .A(\u_msg/n830 ), .Y(\u_msg/n213 ) );
  INVx1_ASAP7_75t_L \u_msg/U470  ( .A(\u_msg/n829 ), .Y(\u_msg/n212 ) );
  INVx1_ASAP7_75t_L \u_msg/U466  ( .A(\u_msg/n826 ), .Y(\u_msg/n211 ) );
  INVx1_ASAP7_75t_L \u_msg/U464  ( .A(\u_msg/n825 ), .Y(\u_msg/n210 ) );
  INVx1_ASAP7_75t_L \u_msg/U453  ( .A(\u_msg/n824 ), .Y(\u_msg/n209 ) );
  INVx1_ASAP7_75t_L \u_msg/U451  ( .A(\u_msg/n822 ), .Y(\u_msg/n208 ) );
  INVx1_ASAP7_75t_L \u_msg/U450  ( .A(\u_msg/n820 ), .Y(\u_msg/n207 ) );
  INVx1_ASAP7_75t_L \u_msg/U448  ( .A(\u_msg/n819 ), .Y(\u_msg/n206 ) );
  INVx1_ASAP7_75t_L \u_msg/U445  ( .A(\u_msg/n818 ), .Y(\u_msg/n205 ) );
  INVx1_ASAP7_75t_L \u_msg/U442  ( .A(\u_msg/n817 ), .Y(\u_msg/n204 ) );
  INVx1_ASAP7_75t_L \u_msg/U441  ( .A(rx_data[4]), .Y(\u_msg/n203 ) );
  INVx1_ASAP7_75t_L \u_msg/U440  ( .A(rx_data[5]), .Y(\u_msg/n202 ) );
  INVx1_ASAP7_75t_L \u_msg/U439  ( .A(rx_data[2]), .Y(\u_msg/n201 ) );
  INVx1_ASAP7_75t_L \u_msg/U438  ( .A(\u_msg/n725 ), .Y(\u_msg/n200 ) );
  INVx1_ASAP7_75t_L \u_msg/U436  ( .A(rx_data[0]), .Y(\u_msg/n199 ) );
  INVx1_ASAP7_75t_L \u_msg/U435  ( .A(\u_msg/n709 ), .Y(\u_msg/n198 ) );
  INVx1_ASAP7_75t_L \u_msg/U434  ( .A(\u_msg/n688 ), .Y(\u_msg/n197 ) );
  INVx1_ASAP7_75t_L \u_msg/U431  ( .A(\u_msg/n704 ), .Y(\u_msg/n196 ) );
  INVx1_ASAP7_75t_L \u_msg/U429  ( .A(\u_msg/n720 ), .Y(\u_msg/n195 ) );
  INVx1_ASAP7_75t_L \u_msg/U410  ( .A(\u_msg/n942 ), .Y(\u_msg/n193 ) );
  INVx1_ASAP7_75t_L \u_msg/U408  ( .A(\u_msg/n940 ), .Y(\u_msg/n192 ) );
  INVx1_ASAP7_75t_L \u_msg/U407  ( .A(\u_msg/n937 ), .Y(\u_msg/n191 ) );
  INVx1_ASAP7_75t_L \u_msg/U395  ( .A(\u_msg/n934 ), .Y(\u_msg/n190 ) );
  INVx1_ASAP7_75t_L \u_msg/U394  ( .A(\u_msg/n932 ), .Y(\u_msg/n189 ) );
  INVx1_ASAP7_75t_L \u_msg/U393  ( .A(\u_msg/n931 ), .Y(\u_msg/n188 ) );
  INVx1_ASAP7_75t_L \u_msg/U392  ( .A(\u_msg/n929 ), .Y(\u_msg/n187 ) );
  INVx1_ASAP7_75t_L \u_msg/U387  ( .A(\u_msg/n692 ), .Y(\u_msg/n186 ) );
  INVx1_ASAP7_75t_L \u_msg/U386  ( .A(\u_msg/n664 ), .Y(\u_msg/n184 ) );
  INVx1_ASAP7_75t_L \u_msg/U385  ( .A(\u_msg/n879 ), .Y(\u_msg/n182 ) );
  INVx1_ASAP7_75t_L \u_msg/U383  ( .A(\u_msg/n878 ), .Y(\u_msg/n181 ) );
  INVx1_ASAP7_75t_L \u_msg/U382  ( .A(\u_msg/n877 ), .Y(\u_msg/n180 ) );
  INVx1_ASAP7_75t_L \u_msg/U381  ( .A(\u_msg/n876 ), .Y(\u_msg/n179 ) );
  INVx1_ASAP7_75t_L \u_msg/U380  ( .A(\u_msg/n875 ), .Y(\u_msg/n178 ) );
  INVx1_ASAP7_75t_L \u_msg/U379  ( .A(\u_msg/n874 ), .Y(\u_msg/n177 ) );
  INVx1_ASAP7_75t_L \u_msg/U376  ( .A(\u_msg/n873 ), .Y(\u_msg/n176 ) );
  INVx1_ASAP7_75t_L \u_msg/U375  ( .A(\u_msg/n872 ), .Y(\u_msg/n175 ) );
  INVx1_ASAP7_75t_L \u_msg/U374  ( .A(\u_msg/n871 ), .Y(\u_msg/n174 ) );
  INVx1_ASAP7_75t_L \u_msg/U372  ( .A(\u_msg/n870 ), .Y(\u_msg/n173 ) );
  INVx1_ASAP7_75t_L \u_msg/U371  ( .A(\u_msg/n869 ), .Y(\u_msg/n172 ) );
  INVx1_ASAP7_75t_L \u_msg/U370  ( .A(\u_msg/n868 ), .Y(\u_msg/n171 ) );
  INVx1_ASAP7_75t_L \u_msg/U369  ( .A(\u_msg/n700 ), .Y(\u_msg/n170 ) );
  INVx1_ASAP7_75t_L \u_msg/U367  ( .A(\u_msg/n945 ), .Y(\u_msg/n169 ) );
  INVx1_ASAP7_75t_L \u_msg/U366  ( .A(\u_msg/n943 ), .Y(\u_msg/n168 ) );
  INVx1_ASAP7_75t_L \u_msg/U364  ( .A(\u_msg/n926 ), .Y(\u_msg/n167 ) );
  INVx1_ASAP7_75t_L \u_msg/U362  ( .A(\u_msg/n925 ), .Y(\u_msg/n166 ) );
  INVx1_ASAP7_75t_L \u_msg/U361  ( .A(\u_msg/n463 ), .Y(\u_msg/n165 ) );
  INVx1_ASAP7_75t_L \u_msg/U359  ( .A(rx_data[3]), .Y(\u_msg/n164 ) );
  INVx1_ASAP7_75t_L \u_msg/U358  ( .A(\u_msg/n939 ), .Y(\u_msg/n163 ) );
  INVx1_ASAP7_75t_L \u_msg/U354  ( .A(\u_msg/n675 ), .Y(\u_msg/n162 ) );
  INVx1_ASAP7_75t_L \u_msg/U353  ( .A(\u_msg/n682 ), .Y(\u_msg/n161 ) );
  INVx1_ASAP7_75t_L \u_msg/U352  ( .A(\u_msg/n883 ), .Y(\u_msg/n160 ) );
  INVx1_ASAP7_75t_L \u_msg/U350  ( .A(\u_msg/n915 ), .Y(\u_msg/n159 ) );
  INVx1_ASAP7_75t_L \u_msg/U349  ( .A(\u_msg/n882 ), .Y(\u_msg/n158 ) );
  INVx1_ASAP7_75t_L \u_msg/U347  ( .A(\u_msg/n914 ), .Y(\u_msg/n157 ) );
  INVx1_ASAP7_75t_L \u_msg/U346  ( .A(\u_msg/n880 ), .Y(\u_msg/n156 ) );
  INVx1_ASAP7_75t_L \u_msg/U343  ( .A(\u_msg/n912 ), .Y(\u_msg/n155 ) );
  INVx1_ASAP7_75t_L \u_msg/U342  ( .A(\u_msg/n881 ), .Y(\u_msg/n154 ) );
  INVx1_ASAP7_75t_L \u_msg/U341  ( .A(\u_msg/n913 ), .Y(\u_msg/n153 ) );
  OR5x1_ASAP7_75t_L \u_msg/U338  ( .A(\u_msg/RxMsgCnt [4]), .B(
        \u_msg/RxMsgCnt [3]), .C(\u_msg/RxMsgCnt [2]), .D(\u_msg/RxMsgCnt [1]), 
        .E(\u_msg/RxMsgCnt [0]), .Y(\u_msg/N226 ) );
  INVx1_ASAP7_75t_L \u_msg/U334  ( .A(\u_msg/TxMsgSize [2]), .Y(\u_msg/n152 )
         );
  INVx1_ASAP7_75t_L \u_msg/U333  ( .A(\u_msg/TxMsgSize [0]), .Y(\u_msg/N809 )
         );
  XOR2xp5_ASAP7_75t_L \u_msg/U332  ( .A(\u_msg/TxMsgSize [4]), .B(\u_msg/n151 ), .Y(\u_msg/N813 ) );
  NOR2xp33_ASAP7_75t_L \u_msg/U331  ( .A(\u_msg/TxMsgSize [3]), .B(
        \u_msg/n150 ), .Y(\u_msg/n151 ) );
  XNOR2xp5_ASAP7_75t_L \u_msg/U328  ( .A(\u_msg/TxMsgSize [3]), .B(
        \u_msg/n150 ), .Y(\u_msg/N812 ) );
  OAI21xp33_ASAP7_75t_L \u_msg/U326  ( .A1(\u_msg/n149 ), .A2(\u_msg/n152 ), 
        .B(\u_msg/n150 ), .Y(\u_msg/N811 ) );
  NAND2xp33_ASAP7_75t_L \u_msg/U325  ( .A(\u_msg/n149 ), .B(\u_msg/n152 ), .Y(
        \u_msg/n150 ) );
  AO21x1_ASAP7_75t_L \u_msg/U324  ( .A1(\u_msg/TxMsgSize [0]), .A2(
        \u_msg/TxMsgSize [1]), .B(\u_msg/n149 ), .Y(\u_msg/N810 ) );
  NOR2xp33_ASAP7_75t_L \u_msg/U323  ( .A(\u_msg/TxMsgSize [1]), .B(
        \u_msg/TxMsgSize [0]), .Y(\u_msg/n149 ) );
  INVx1_ASAP7_75t_L \u_msg/U319  ( .A(\u_msg/n145 ), .Y(\u_msg/N239 ) );
  INVx1_ASAP7_75t_L \u_msg/U318  ( .A(\u_msg/n144 ), .Y(\u_msg/n148 ) );
  INVx1_ASAP7_75t_L \u_msg/U317  ( .A(\u_msg/n143 ), .Y(\u_msg/N238 ) );
  INVx1_ASAP7_75t_L \u_msg/U316  ( .A(\u_msg/n142 ), .Y(\u_msg/n147 ) );
  INVx1_ASAP7_75t_L \u_msg/U315  ( .A(\u_msg/n141 ), .Y(\u_msg/N237 ) );
  INVx1_ASAP7_75t_L \u_msg/U314  ( .A(\u_msg/RxMsgCnt [0]), .Y(\u_msg/N236 )
         );
  XNOR2xp5_ASAP7_75t_L \u_msg/U312  ( .A(\u_msg/n146 ), .B(\u_msg/RxMsgCnt [4]), .Y(\u_msg/N240 ) );
  NAND3xp33_ASAP7_75t_L \u_msg/U311  ( .A(\u_msg/n730 ), .B(\u_msg/State [0]), 
        .C(\u_msg/State [3]), .Y(\u_msg/n89 ) );
  NAND3xp33_ASAP7_75t_L \u_msg/U309  ( .A(\u_msg/n730 ), .B(\u_msg/State [0]), 
        .C(\u_msg/State [3]), .Y(\u_msg/n88 ) );
  TIEHIx1_ASAP7_75t_L \u_msg/U307  ( .H(\u_msg/n227 ) );
  AOI211xp5_ASAP7_75t_L \u_msg/U306  ( .A1(\u_msg/TxMsgBuf [114]), .A2(
        \u_msg/n99 ), .B(\u_msg/n358 ), .C(\u_msg/n484 ), .Y(\u_msg/n483 ) );
  AOI221xp5_ASAP7_75t_L \u_msg/U301  ( .A1(\u_msg/TxMsgBuf [105]), .A2(
        \u_msg/n100 ), .B1(\u_msg/n370 ), .B2(\u_msg/n508 ), .C(\u_msg/n365 ), 
        .Y(\u_msg/n507 ) );
  O2A1O1Ixp33_ASAP7_75t_L \u_msg/U300  ( .A1(\u_msg/n316 ), .A2(\u_msg/n498 ), 
        .B(\u_msg/n311 ), .C(\u_msg/n486 ), .Y(\u_msg/n497 ) );
  AOI211xp5_ASAP7_75t_L \u_msg/U299  ( .A1(\u_msg/TxMsgBuf [110]), .A2(
        \u_msg/n99 ), .B(\u_msg/n496 ), .C(\u_msg/n497 ), .Y(\u_msg/n495 ) );
  NOR4xp25_ASAP7_75t_L \u_msg/U298  ( .A(\u_msg/n355 ), .B(\u_msg/n514 ), .C(
        \u_msg/n515 ), .D(\u_msg/n516 ), .Y(\u_msg/n513 ) );
  AOI211xp5_ASAP7_75t_L \u_msg/U297  ( .A1(\u_msg/TxMsgBuf [58]), .A2(
        \u_msg/n99 ), .B(\u_msg/n355 ), .C(\u_msg/n624 ), .Y(\u_msg/n623 ) );
  AOI211xp5_ASAP7_75t_L \u_msg/U296  ( .A1(\u_msg/TxMsgBuf [66]), .A2(
        \u_msg/n100 ), .B(\u_msg/n543 ), .C(\u_msg/n607 ), .Y(\u_msg/n606 ) );
  AOI211xp5_ASAP7_75t_L \u_msg/U295  ( .A1(\u_msg/TxMsgBuf [82]), .A2(
        \u_msg/n99 ), .B(\u_msg/n355 ), .C(\u_msg/n569 ), .Y(\u_msg/n568 ) );
  AOI211xp5_ASAP7_75t_L \u_msg/U293  ( .A1(\u_msg/TxMsgBuf [90]), .A2(
        \u_msg/n99 ), .B(\u_msg/n543 ), .C(\u_msg/n546 ), .Y(\u_msg/n545 ) );
  AOI31xp33_ASAP7_75t_L \u_msg/U292  ( .A1(\u_msg/n346 ), .A2(\u_msg/n347 ), 
        .A3(\u_msg/n617 ), .B(\u_msg/n89 ), .Y(\u_msg/n616 ) );
  AOI211xp5_ASAP7_75t_L \u_msg/U289  ( .A1(\u_msg/TxMsgBuf [62]), .A2(
        \u_msg/n99 ), .B(\u_msg/n572 ), .C(\u_msg/n616 ), .Y(\u_msg/n615 ) );
  AOI211xp5_ASAP7_75t_L \u_msg/U288  ( .A1(\u_msg/n370 ), .A2(\u_msg/n595 ), 
        .B(\u_msg/n596 ), .C(\u_msg/n355 ), .Y(\u_msg/n594 ) );
  O2A1O1Ixp33_ASAP7_75t_L \u_msg/U286  ( .A1(\u_msg/n339 ), .A2(\u_msg/n336 ), 
        .B(\u_msg/n335 ), .C(\u_msg/n486 ), .Y(\u_msg/n579 ) );
  AOI211xp5_ASAP7_75t_L \u_msg/U285  ( .A1(\u_msg/TxMsgBuf [78]), .A2(
        \u_msg/n99 ), .B(\u_msg/n578 ), .C(\u_msg/n579 ), .Y(\u_msg/n577 ) );
  AOI31xp33_ASAP7_75t_L \u_msg/U282  ( .A1(\u_msg/n322 ), .A2(\u_msg/n323 ), 
        .A3(\u_msg/n538 ), .B(\u_msg/n486 ), .Y(\u_msg/n537 ) );
  AOI211xp5_ASAP7_75t_L \u_msg/U281  ( .A1(\u_msg/TxMsgBuf [94]), .A2(
        \u_msg/n99 ), .B(\u_msg/n536 ), .C(\u_msg/n537 ), .Y(\u_msg/n535 ) );
  NOR4xp25_ASAP7_75t_L \u_msg/U280  ( .A(\u_msg/n368 ), .B(\u_msg/n367 ), .C(
        \u_msg/n628 ), .D(\u_msg/n629 ), .Y(\u_msg/n627 ) );
  AOI211xp5_ASAP7_75t_L \u_msg/U279  ( .A1(\u_msg/TxMsgBuf [65]), .A2(
        \u_msg/n99 ), .B(\u_msg/n610 ), .C(\u_msg/n611 ), .Y(\u_msg/n609 ) );
  AOI221xp5_ASAP7_75t_L \u_msg/U278  ( .A1(\u_msg/n370 ), .A2(\u_msg/n589 ), 
        .B1(\u_msg/TxMsgBuf [73]), .B2(\u_msg/n100 ), .C(\u_msg/n536 ), .Y(
        \u_msg/n588 ) );
  AOI211xp5_ASAP7_75t_L \u_msg/U274  ( .A1(\u_msg/TxMsgBuf [81]), .A2(
        \u_msg/n99 ), .B(\u_msg/n572 ), .C(\u_msg/n573 ), .Y(\u_msg/n571 ) );
  AOI21xp5_ASAP7_75t_L \u_msg/U272  ( .A1(\u_msg/TxMsgBuf [89]), .A2(
        \u_msg/n99 ), .B(\u_msg/n550 ), .Y(\u_msg/n549 ) );
  AOI221xp5_ASAP7_75t_L \u_msg/U271  ( .A1(\u_msg/TxMsgBuf [97]), .A2(
        \u_msg/n100 ), .B1(\u_msg/n370 ), .B2(\u_msg/n530 ), .C(\u_msg/n355 ), 
        .Y(\u_msg/n529 ) );
  AOI211xp5_ASAP7_75t_L \u_msg/U270  ( .A1(\u_msg/TxMsgBuf [113]), .A2(
        \u_msg/n99 ), .B(\u_msg/n489 ), .C(\u_msg/n490 ), .Y(\u_msg/n488 ) );
  NOR2xp33_ASAP7_75t_L \u_msg/U269  ( .A(\u_msg/n479 ), .B(\u_msg/n493 ), .Y(
        \u_msg/n638 ) );
  AOI31xp33_ASAP7_75t_L \u_msg/U268  ( .A1(reg_rdata[11]), .A2(\u_msg/n97 ), 
        .A3(\u_msg/n337 ), .B(\u_msg/n533 ), .Y(\u_msg/n584 ) );
  NOR2xp33_ASAP7_75t_L \u_msg/U264  ( .A(\u_msg/n237 ), .B(\u_msg/n652 ), .Y(
        \u_msg/n651 ) );
  AOI21xp5_ASAP7_75t_L \u_msg/U263  ( .A1(\u_msg/n97 ), .A2(\u_msg/n532 ), .B(
        \u_msg/n533 ), .Y(\u_msg/n531 ) );
  AOI21xp5_ASAP7_75t_L \u_msg/U262  ( .A1(\u_msg/n97 ), .A2(\u_msg/n492 ), .B(
        \u_msg/n493 ), .Y(\u_msg/n491 ) );
  AOI21xp5_ASAP7_75t_L \u_msg/U261  ( .A1(\u_msg/n97 ), .A2(\u_msg/n554 ), .B(
        \u_msg/n524 ), .Y(\u_msg/n553 ) );
  AOI21xp5_ASAP7_75t_L \u_msg/U260  ( .A1(\u_msg/n96 ), .A2(\u_msg/n603 ), .B(
        \u_msg/n481 ), .Y(\u_msg/n604 ) );
  AOI21xp5_ASAP7_75t_L \u_msg/U258  ( .A1(\u_msg/n97 ), .A2(\u_msg/n519 ), .B(
        \u_msg/n521 ), .Y(\u_msg/n520 ) );
  AOI21xp5_ASAP7_75t_L \u_msg/U254  ( .A1(\u_msg/n96 ), .A2(\u_msg/n592 ), .B(
        \u_msg/n566 ), .Y(\u_msg/n591 ) );
  AOI31xp33_ASAP7_75t_L \u_msg/U253  ( .A1(\u_msg/n96 ), .A2(\u_msg/n352 ), 
        .A3(\u_msg/n350 ), .B(\u_msg/n479 ), .Y(\u_msg/n621 ) );
  AOI21xp5_ASAP7_75t_L \u_msg/U252  ( .A1(\u_msg/n96 ), .A2(\u_msg/n575 ), .B(
        \u_msg/n501 ), .Y(\u_msg/n574 ) );
  AOI21xp5_ASAP7_75t_L \u_msg/U248  ( .A1(\u_msg/n97 ), .A2(\u_msg/n511 ), .B(
        \u_msg/n501 ), .Y(\u_msg/n510 ) );
  AOI221xp5_ASAP7_75t_L \u_msg/U247  ( .A1(\u_msg/n97 ), .A2(\u_msg/n477 ), 
        .B1(\u_msg/n110 ), .B2(\u_msg/n478 ), .C(\u_msg/n479 ), .Y(
        \u_msg/n476 ) );
  AOI211xp5_ASAP7_75t_L \u_msg/U246  ( .A1(\u_msg/NextState [0]), .A2(
        \u_msg/n99 ), .B(\u_msg/n712 ), .C(\u_msg/n196 ), .Y(\u_msg/n714 ) );
  NOR2xp33_ASAP7_75t_L \u_msg/U245  ( .A(\u_msg/n703 ), .B(\u_msg/n362 ), .Y(
        \u_msg/n702 ) );
  NOR4xp25_ASAP7_75t_L \u_msg/U244  ( .A(\u_msg/n363 ), .B(\u_msg/n370 ), .C(
        \u_msg/n701 ), .D(\u_msg/n489 ), .Y(\u_msg/n699 ) );
  AOI21xp5_ASAP7_75t_L \u_msg/U243  ( .A1(\u_msg/N809 ), .A2(\u_msg/n108 ), 
        .B(\u_msg/n96 ), .Y(\u_msg/n644 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U242  ( .A(line_reset_n), .Y(\u_msg/n140 ) );
  AOI21xp5_ASAP7_75t_L \u_msg/U240  ( .A1(reg_rdata[8]), .A2(\u_msg/n336 ), 
        .B(\u_msg/n590 ), .Y(\u_msg/n593 ) );
  NOR4xp25_ASAP7_75t_L \u_msg/U239  ( .A(\u_msg/cmd [7]), .B(\u_msg/cmd [4]), 
        .C(\u_msg/cmd [1]), .D(\u_msg/cmd [15]), .Y(\u_msg/n715 ) );
  AOI21xp5_ASAP7_75t_L \u_msg/U236  ( .A1(\u_msg/TxMsgBuf [12]), .A2(
        \u_msg/n647 ), .B(\u_msg/n238 ), .Y(\u_msg/n866 ) );
  NOR2xp33_ASAP7_75t_L \u_msg/U233  ( .A(\u_msg/n202 ), .B(rx_data[6]), .Y(
        \u_msg/n678 ) );
  AOI21xp5_ASAP7_75t_L \u_msg/U232  ( .A1(\u_msg/n572 ), .A2(reg_ack), .B(
        \u_msg/n543 ), .Y(\u_msg/n729 ) );
  AOI211xp5_ASAP7_75t_L \u_msg/U231  ( .A1(reg_rdata[4]), .A2(\u_msg/n342 ), 
        .B(\u_msg/n598 ), .C(\u_msg/n597 ), .Y(\u_msg/n614 ) );
  AOI211xp5_ASAP7_75t_L \u_msg/U230  ( .A1(reg_rdata[12]), .A2(\u_msg/n331 ), 
        .B(\u_msg/n559 ), .C(\u_msg/n558 ), .Y(\u_msg/n576 ) );
  AOI211xp5_ASAP7_75t_L \u_msg/U229  ( .A1(reg_rdata[24]), .A2(\u_msg/n312 ), 
        .B(\u_msg/n505 ), .C(\u_msg/n509 ), .Y(\u_msg/n512 ) );
  AOI211xp5_ASAP7_75t_L \u_msg/U228  ( .A1(reg_rdata[16]), .A2(\u_msg/n324 ), 
        .B(\u_msg/n551 ), .C(\u_msg/n548 ), .Y(\u_msg/n555 ) );
  NAND4xp25_ASAP7_75t_L \u_msg/U227  ( .A(reg_rdata[23]), .B(reg_rdata[22]), 
        .C(reg_rdata[21]), .D(\u_msg/n321 ), .Y(\u_msg/n527 ) );
  NOR2xp33_ASAP7_75t_L \u_msg/U226  ( .A(\u_msg/n318 ), .B(reg_rdata[22]), .Y(
        \u_msg/n523 ) );
  AOI211xp5_ASAP7_75t_L \u_msg/U225  ( .A1(\u_msg/n679 ), .A2(\u_msg/n162 ), 
        .B(\u_msg/n161 ), .C(\u_msg/n680 ), .Y(\u_msg/n670 ) );
  NOR2xp33_ASAP7_75t_L \u_msg/U224  ( .A(rx_data[2]), .B(rx_data[1]), .Y(
        \u_msg/n679 ) );
  AOI31xp33_ASAP7_75t_L \u_msg/U223  ( .A1(rx_data[0]), .A2(rx_data[1]), .A3(
        \u_msg/n162 ), .B(\u_msg/n677 ), .Y(\u_msg/n676 ) );
  NOR2xp33_ASAP7_75t_L \u_msg/U222  ( .A(\u_msg/State [3]), .B(
        \u_msg/State [0]), .Y(\u_msg/n727 ) );
  AOI221xp5_ASAP7_75t_L \u_msg/U221  ( .A1(\u_msg/n199 ), .A2(\u_msg/n162 ), 
        .B1(rx_data[0]), .B2(\u_msg/n678 ), .C(\u_msg/n161 ), .Y(\u_msg/n669 )
         );
  NOR2xp33_ASAP7_75t_L \u_msg/U220  ( .A(\u_msg/n364 ), .B(\u_msg/State [3]), 
        .Y(\u_msg/n721 ) );
  NAND4xp25_ASAP7_75t_L \u_msg/U219  ( .A(reg_rdata[23]), .B(reg_rdata[22]), 
        .C(\u_msg/n321 ), .D(\u_msg/n320 ), .Y(\u_msg/n517 ) );
  NOR2xp33_ASAP7_75t_L \u_msg/U218  ( .A(\u_msg/State [2]), .B(
        \u_msg/State [1]), .Y(\u_msg/n730 ) );
  NOR4xp25_ASAP7_75t_L \u_msg/U217  ( .A(\u_msg/n328 ), .B(\u_msg/n324 ), .C(
        \u_msg/n327 ), .D(reg_rdata[16]), .Y(\u_msg/n548 ) );
  NOR4xp25_ASAP7_75t_L \u_msg/U216  ( .A(\u_msg/n348 ), .B(\u_msg/n351 ), .C(
        reg_rdata[0]), .D(reg_rdata[1]), .Y(\u_msg/n630 ) );
  NOR4xp25_ASAP7_75t_L \u_msg/U215  ( .A(\u_msg/n324 ), .B(\u_msg/n327 ), .C(
        reg_rdata[16]), .D(reg_rdata[17]), .Y(\u_msg/n551 ) );
  NAND4xp25_ASAP7_75t_L \u_msg/U214  ( .A(rx_data[3]), .B(rx_data[1]), .C(
        \u_msg/n725 ), .D(\u_msg/n202 ), .Y(\u_msg/n720 ) );
  NOR4xp25_ASAP7_75t_L \u_msg/U213  ( .A(\u_msg/n352 ), .B(\u_msg/n348 ), .C(
        \u_msg/n351 ), .D(reg_rdata[0]), .Y(\u_msg/n626 ) );
  NOR4xp25_ASAP7_75t_L \u_msg/U212  ( .A(\u_msg/n312 ), .B(\u_msg/n315 ), .C(
        reg_rdata[24]), .D(reg_rdata[25]), .Y(\u_msg/n509 ) );
  NOR2xp33_ASAP7_75t_L \u_msg/U211  ( .A(\u_msg/n372 ), .B(\u_msg/State [2]), 
        .Y(\u_msg/n728 ) );
  NOR4xp25_ASAP7_75t_L \u_msg/U210  ( .A(\u_msg/n336 ), .B(\u_msg/n338 ), .C(
        reg_rdata[8]), .D(reg_rdata[9]), .Y(\u_msg/n590 ) );
  NOR4xp25_ASAP7_75t_L \u_msg/U209  ( .A(\u_msg/n331 ), .B(\u_msg/n333 ), .C(
        reg_rdata[12]), .D(reg_rdata[13]), .Y(\u_msg/n559 ) );
  NOR4xp25_ASAP7_75t_L \u_msg/U208  ( .A(\u_msg/n308 ), .B(\u_msg/n309 ), .C(
        reg_rdata[28]), .D(reg_rdata[29]), .Y(\u_msg/n471 ) );
  NOR4xp25_ASAP7_75t_L \u_msg/U207  ( .A(\u_msg/n310 ), .B(\u_msg/n308 ), .C(
        \u_msg/n309 ), .D(reg_rdata[28]), .Y(\u_msg/n470 ) );
  NOR4xp25_ASAP7_75t_L \u_msg/U206  ( .A(\u_msg/n312 ), .B(\u_msg/n315 ), .C(
        \u_msg/n316 ), .D(reg_rdata[24]), .Y(\u_msg/n505 ) );
  NOR4xp25_ASAP7_75t_L \u_msg/U205  ( .A(\u_msg/n342 ), .B(\u_msg/n344 ), .C(
        reg_rdata[4]), .D(reg_rdata[5]), .Y(\u_msg/n598 ) );
  AOI21xp5_ASAP7_75t_L \u_msg/U204  ( .A1(\u_msg/n313 ), .A2(reg_rdata[26]), 
        .B(\u_msg/n505 ), .Y(\u_msg/n504 ) );
  NOR4xp25_ASAP7_75t_L \u_msg/U203  ( .A(\u_msg/n334 ), .B(\u_msg/n331 ), .C(
        \u_msg/n333 ), .D(reg_rdata[12]), .Y(\u_msg/n558 ) );
  NOR4xp25_ASAP7_75t_L \u_msg/U202  ( .A(\u_msg/n345 ), .B(\u_msg/n342 ), .C(
        \u_msg/n344 ), .D(reg_rdata[4]), .Y(\u_msg/n597 ) );
  NOR4xp25_ASAP7_75t_L \u_msg/U201  ( .A(\u_msg/RxMsgCnt [0]), .B(
        \u_msg/RxMsgCnt [1]), .C(\u_msg/n197 ), .D(\u_msg/n724 ), .Y(
        \u_msg/n708 ) );
  AOI211xp5_ASAP7_75t_L \u_msg/U200  ( .A1(reg_rdata[0]), .A2(\u_msg/n348 ), 
        .B(\u_msg/n630 ), .C(\u_msg/n626 ), .Y(\u_msg/n634 ) );
  NAND3xp33_ASAP7_75t_L \u_msg/U199  ( .A(\u_msg/State [3]), .B(\u_msg/n364 ), 
        .C(\u_msg/n728 ), .Y(\u_msg/n468 ) );
  NOR4xp25_ASAP7_75t_L \u_msg/U198  ( .A(\u_msg/n202 ), .B(\u_msg/n200 ), .C(
        rx_data[1]), .D(rx_data[3]), .Y(\u_msg/n688 ) );
  AOI211xp5_ASAP7_75t_L \u_msg/U197  ( .A1(reg_rdata[28]), .A2(\u_msg/n308 ), 
        .B(\u_msg/n471 ), .C(\u_msg/n470 ), .Y(\u_msg/n494 ) );
  AOI21xp5_ASAP7_75t_L \u_msg/U196  ( .A1(\u_msg/n691 ), .A2(\u_msg/n726 ), 
        .B(\u_msg/n720 ), .Y(\u_msg/n722 ) );
  NOR2xp33_ASAP7_75t_L \u_msg/U195  ( .A(\u_msg/n97 ), .B(\u_msg/n481 ), .Y(
        \u_msg/n637 ) );
  NOR2xp33_ASAP7_75t_L \u_msg/U194  ( .A(\u_msg/n238 ), .B(\u_msg/n652 ), .Y(
        \u_msg/n654 ) );
  NOR2xp33_ASAP7_75t_L \u_msg/U193  ( .A(\u_msg/n236 ), .B(\u_msg/n652 ), .Y(
        \u_msg/n655 ) );
  AOI21xp5_ASAP7_75t_L \u_msg/U192  ( .A1(\u_msg/n96 ), .A2(\u_msg/n540 ), .B(
        \u_msg/n481 ), .Y(\u_msg/n541 ) );
  AOI31xp33_ASAP7_75t_L \u_msg/U191  ( .A1(\u_msg/n96 ), .A2(\u_msg/n320 ), 
        .A3(\u_msg/n523 ), .B(\u_msg/n524 ), .Y(\u_msg/n522 ) );
  AOI21xp5_ASAP7_75t_L \u_msg/U190  ( .A1(\u_msg/n96 ), .A2(\u_msg/n581 ), .B(
        \u_msg/n566 ), .Y(\u_msg/n582 ) );
  AOI21xp5_ASAP7_75t_L \u_msg/U189  ( .A1(\u_msg/n96 ), .A2(\u_msg/n564 ), .B(
        \u_msg/n566 ), .Y(\u_msg/n565 ) );
  AOI31xp33_ASAP7_75t_L \u_msg/U188  ( .A1(\u_msg/n96 ), .A2(\u_msg/n334 ), 
        .A3(\u_msg/n332 ), .B(\u_msg/n521 ), .Y(\u_msg/n567 ) );
  NOR3xp33_ASAP7_75t_L \u_msg/U187  ( .A(\u_msg/n533 ), .B(\u_msg/n96 ), .C(
        \u_msg/n479 ), .Y(\u_msg/n640 ) );
  AOI211xp5_ASAP7_75t_L \u_msg/U186  ( .A1(\u_msg/n97 ), .A2(\u_msg/n619 ), 
        .B(\u_msg/n493 ), .C(\u_msg/n521 ), .Y(\u_msg/n618 ) );
  AOI21xp5_ASAP7_75t_L \u_msg/U185  ( .A1(\u_msg/n96 ), .A2(\u_msg/n603 ), .B(
        \u_msg/n501 ), .Y(\u_msg/n602 ) );
  AOI21xp5_ASAP7_75t_L \u_msg/U184  ( .A1(\u_msg/n96 ), .A2(\u_msg/n581 ), .B(
        \u_msg/n501 ), .Y(\u_msg/n580 ) );
  AOI21xp5_ASAP7_75t_L \u_msg/U183  ( .A1(\u_msg/n96 ), .A2(\u_msg/n564 ), .B(
        \u_msg/n501 ), .Y(\u_msg/n563 ) );
  AOI21xp5_ASAP7_75t_L \u_msg/U182  ( .A1(\u_msg/n97 ), .A2(\u_msg/n540 ), .B(
        \u_msg/n501 ), .Y(\u_msg/n539 ) );
  AOI21xp5_ASAP7_75t_L \u_msg/U181  ( .A1(\u_msg/n97 ), .A2(\u_msg/n519 ), .B(
        \u_msg/n501 ), .Y(\u_msg/n518 ) );
  AOI21xp5_ASAP7_75t_L \u_msg/U180  ( .A1(\u_msg/n97 ), .A2(\u_msg/n500 ), .B(
        \u_msg/n501 ), .Y(\u_msg/n499 ) );
  NOR3xp33_ASAP7_75t_L \u_msg/U179  ( .A(\u_msg/n478 ), .B(\u_msg/n370 ), .C(
        \u_msg/n367 ), .Y(\u_msg/n696 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U178  ( .A(\u_msg/n466 ), .Y(\u_msg/n109 ) );
  NOR4xp25_ASAP7_75t_L \u_msg/U177  ( .A(\u_msg/n711 ), .B(\u_msg/n370 ), .C(
        \u_msg/n712 ), .D(\u_msg/n362 ), .Y(\u_msg/n710 ) );
  NOR2xp33_ASAP7_75t_L \u_msg/U176  ( .A(\u_msg/n709 ), .B(\u_msg/n708 ), .Y(
        \u_msg/n723 ) );
  NOR2xp33_ASAP7_75t_L \u_msg/U175  ( .A(\u_msg/n201 ), .B(\u_msg/n199 ), .Y(
        \u_msg/n681 ) );
  NOR2xp33_ASAP7_75t_L \u_msg/U174  ( .A(\u_msg/n468 ), .B(\u_msg/n389 ), .Y(
        \u_msg/n701 ) );
  NOR2xp33_ASAP7_75t_L \u_msg/U173  ( .A(\u_msg/n468 ), .B(\u_msg/n462 ), .Y(
        \u_msg/n515 ) );
  NOR2xp33_ASAP7_75t_L \u_msg/U172  ( .A(\u_msg/n468 ), .B(\u_msg/n847 ), .Y(
        \u_msg/n629 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U171  ( .A(\u_msg/n100 ), .B(\u_msg/n140 ), .Y(
        \u_msg/n465 ) );
  NOR2xp33_ASAP7_75t_L \u_msg/U170  ( .A(\u_msg/n348 ), .B(\u_msg/n349 ), .Y(
        \u_msg/n625 ) );
  NOR2xp33_ASAP7_75t_L \u_msg/U169  ( .A(\u_msg/n324 ), .B(\u_msg/n325 ), .Y(
        \u_msg/n547 ) );
  NOR3xp33_ASAP7_75t_L \u_msg/U168  ( .A(\u_msg/n687 ), .B(\u_msg/n195 ), .C(
        \u_msg/n688 ), .Y(\u_msg/n686 ) );
  INVx1_ASAP7_75t_L \u_msg/U167  ( .A(\u_msg/n673 ), .Y(\u_msg/n102 ) );
  NOR2xp33_ASAP7_75t_L \u_msg/U166  ( .A(\u_msg/n620 ), .B(\u_msg/n109 ), .Y(
        \u_msg/n521 ) );
  O2A1O1Ixp33_ASAP7_75t_L \u_msg/U165  ( .A1(\u_msg/n547 ), .A2(\u_msg/n327 ), 
        .B(\u_msg/n322 ), .C(\u_msg/n88 ), .Y(\u_msg/n546 ) );
  O2A1O1Ixp33_ASAP7_75t_L \u_msg/U164  ( .A1(\u_msg/n608 ), .A2(\u_msg/n345 ), 
        .B(\u_msg/n341 ), .C(\u_msg/n88 ), .Y(\u_msg/n611 ) );
  O2A1O1Ixp33_ASAP7_75t_L \u_msg/U163  ( .A1(\u_msg/n570 ), .A2(\u_msg/n334 ), 
        .B(\u_msg/n330 ), .C(\u_msg/n88 ), .Y(\u_msg/n573 ) );
  O2A1O1Ixp33_ASAP7_75t_L \u_msg/U162  ( .A1(\u_msg/n485 ), .A2(\u_msg/n310 ), 
        .B(\u_msg/n307 ), .C(\u_msg/n88 ), .Y(\u_msg/n490 ) );
  NOR3xp33_ASAP7_75t_L \u_msg/U161  ( .A(\u_msg/n198 ), .B(\u_msg/n708 ), .C(
        \u_msg/n195 ), .Y(\u_msg/n692 ) );
  O2A1O1Ixp33_ASAP7_75t_L \u_msg/U160  ( .A1(\u_msg/n608 ), .A2(\u_msg/n344 ), 
        .B(\u_msg/n340 ), .C(\u_msg/n89 ), .Y(\u_msg/n607 ) );
  O2A1O1Ixp33_ASAP7_75t_L \u_msg/U159  ( .A1(\u_msg/n570 ), .A2(\u_msg/n333 ), 
        .B(\u_msg/n329 ), .C(\u_msg/n89 ), .Y(\u_msg/n569 ) );
  O2A1O1Ixp33_ASAP7_75t_L \u_msg/U158  ( .A1(\u_msg/n485 ), .A2(\u_msg/n309 ), 
        .B(\u_msg/n306 ), .C(\u_msg/n89 ), .Y(\u_msg/n484 ) );
  O2A1O1Ixp33_ASAP7_75t_L \u_msg/U157  ( .A1(\u_msg/n625 ), .A2(\u_msg/n351 ), 
        .B(\u_msg/n346 ), .C(\u_msg/n486 ), .Y(\u_msg/n624 ) );
  NOR2xp33_ASAP7_75t_L \u_msg/U156  ( .A(\u_msg/n643 ), .B(\u_msg/n466 ), .Y(
        \u_msg/n566 ) );
  O2A1O1Ixp33_ASAP7_75t_L \u_msg/U155  ( .A1(\u_msg/n625 ), .A2(\u_msg/n352 ), 
        .B(\u_msg/n347 ), .C(\u_msg/n89 ), .Y(\u_msg/n628 ) );
  O2A1O1Ixp33_ASAP7_75t_L \u_msg/U154  ( .A1(\u_msg/n547 ), .A2(\u_msg/n328 ), 
        .B(\u_msg/n323 ), .C(\u_msg/n486 ), .Y(\u_msg/n550 ) );
  O2A1O1Ixp33_ASAP7_75t_L \u_msg/U153  ( .A1(\u_msg/n320 ), .A2(\u_msg/n317 ), 
        .B(\u_msg/n517 ), .C(\u_msg/n89 ), .Y(\u_msg/n514 ) );
  INVx1_ASAP7_75t_L \u_msg/U152  ( .A(\u_msg/n486 ), .Y(\u_msg/n370 ) );
  AOI211xp5_ASAP7_75t_L \u_msg/U151  ( .A1(\u_msg/n140 ), .A2(\u_msg/n367 ), 
        .B(\u_msg/n183 ), .C(\u_msg/n194 ), .Y(\u_msg/n689 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U150  ( .A(\u_msg/n713 ), .B(\u_msg/n140 ), .Y(
        \u_msg/n647 ) );
  NAND3xp33_ASAP7_75t_L \u_msg/U149  ( .A(\u_msg/n361 ), .B(\u_msg/n665 ), .C(
        \u_msg/n692 ), .Y(\u_msg/n707 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U148  ( .A(\u_msg/n102 ), .Y(\u_msg/n101 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U147  ( .A(\u_msg/n109 ), .Y(\u_msg/n113 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U146  ( .A(baud_clk_16x), .Y(\u_msg/n114 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U145  ( .A(baud_clk_16x), .Y(\u_msg/n115 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U144  ( .A(\u_msg/n354 ), .Y(\u_msg/n100 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U143  ( .A(\u_msg/n354 ), .Y(\u_msg/n99 ) );
  NOR2xp33_ASAP7_75t_L \u_msg/U142  ( .A(\u_msg/n369 ), .B(\u_msg/n363 ), .Y(
        \u_msg/n672 ) );
  INVx1_ASAP7_75t_L \u_msg/U141  ( .A(\u_msg/n707 ), .Y(\u_msg/n194 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U140  ( .A(\u_msg/n109 ), .Y(\u_msg/n112 ) );
  NOR3xp33_ASAP7_75t_L \u_msg/U139  ( .A(\u_msg/n367 ), .B(\u_msg/n355 ), .C(
        \u_msg/n635 ), .Y(\u_msg/n662 ) );
  NOR2xp33_ASAP7_75t_L \u_msg/U138  ( .A(\u_msg/n642 ), .B(\u_msg/n111 ), .Y(
        \u_msg/n524 ) );
  NOR2xp33_ASAP7_75t_L \u_msg/U137  ( .A(\u_msg/n647 ), .B(\u_msg/n641 ), .Y(
        \u_msg/n652 ) );
  INVx1_ASAP7_75t_L \u_msg/U136  ( .A(\u_msg/n671 ), .Y(\u_msg/n183 ) );
  NOR2xp33_ASAP7_75t_L \u_msg/U135  ( .A(\u_msg/n641 ), .B(\u_msg/n112 ), .Y(
        \u_msg/n479 ) );
  O2A1O1Ixp33_ASAP7_75t_L \u_msg/U134  ( .A1(\u_msg/n186 ), .A2(\u_msg/n691 ), 
        .B(\u_msg/n672 ), .C(\u_msg/n689 ), .Y(\u_msg/n690 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U133  ( .A(\u_msg/n114 ), .Y(\u_msg/n134 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U132  ( .A(\u_msg/n115 ), .Y(\u_msg/n139 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U131  ( .A(\u_msg/n115 ), .Y(\u_msg/n137 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U130  ( .A(\u_msg/n115 ), .Y(\u_msg/n138 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U129  ( .A(\u_msg/n114 ), .Y(\u_msg/n135 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U128  ( .A(\u_msg/n114 ), .Y(\u_msg/n136 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U127  ( .A(\u_msg/n239 ), .Y(\u_msg/n95 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U126  ( .A(\u_msg/n95 ), .Y(\u_msg/n90 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U125  ( .A(\u_msg/n239 ), .Y(\u_msg/n94 ) );
  INVx1_ASAP7_75t_L \u_msg/U124  ( .A(\u_msg/n111 ), .Y(\u_msg/n110 ) );
  AND2x2_ASAP7_75t_L \u_msg/U123  ( .A(\u_msg/n93 ), .B(\u_msg/n100 ), .Y(
        \u_msg/n87 ) );
  AND2x2_ASAP7_75t_L \u_msg/U122  ( .A(\u_msg/n110 ), .B(\u_msg/n100 ), .Y(
        \u_msg/n86 ) );
  INVx1_ASAP7_75t_L \u_msg/U121  ( .A(\u_msg/n674 ), .Y(\u_msg/n185 ) );
  NOR2xp33_ASAP7_75t_L \u_msg/U120  ( .A(\u_msg/n111 ), .B(\u_msg/n357 ), .Y(
        \u_msg/n481 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U119  ( .A(\u_msg/n94 ), .Y(\u_msg/n93 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U118  ( .A(\u_msg/n87 ), .Y(\u_msg/n105 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U117  ( .A(\u_msg/n134 ), .Y(\u_msg/n133 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U116  ( .A(\u_msg/n139 ), .Y(\u_msg/n116 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U115  ( .A(\u_msg/n137 ), .Y(\u_msg/n124 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U114  ( .A(\u_msg/n137 ), .Y(\u_msg/n123 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U113  ( .A(\u_msg/n137 ), .Y(\u_msg/n122 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U112  ( .A(\u_msg/n138 ), .Y(\u_msg/n121 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U111  ( .A(\u_msg/n138 ), .Y(\u_msg/n120 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U110  ( .A(\u_msg/n135 ), .Y(\u_msg/n128 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U109  ( .A(\u_msg/n138 ), .Y(\u_msg/n119 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U108  ( .A(\u_msg/n139 ), .Y(\u_msg/n118 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U107  ( .A(\u_msg/n139 ), .Y(\u_msg/n117 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U106  ( .A(\u_msg/n134 ), .Y(\u_msg/n132 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U105  ( .A(\u_msg/n134 ), .Y(\u_msg/n131 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U104  ( .A(\u_msg/n135 ), .Y(\u_msg/n129 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U103  ( .A(\u_msg/n135 ), .Y(\u_msg/n130 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U102  ( .A(\u_msg/n136 ), .Y(\u_msg/n127 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U101  ( .A(\u_msg/n136 ), .Y(\u_msg/n126 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U100  ( .A(\u_msg/n136 ), .Y(\u_msg/n125 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U99  ( .A(\u_msg/n298 ), .Y(\u_msg/n98 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U98  ( .A(\u_msg/n94 ), .Y(\u_msg/n92 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U97  ( .A(\u_msg/n94 ), .Y(\u_msg/n91 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U96  ( .A(\u_msg/n86 ), .Y(\u_msg/n108 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U95  ( .A(\u_msg/n298 ), .Y(\u_msg/n97 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U94  ( .A(\u_msg/n298 ), .Y(\u_msg/n96 ) );
  NOR2xp33_ASAP7_75t_L \u_msg/U93  ( .A(\u_msg/n112 ), .B(\u_msg/n356 ), .Y(
        \u_msg/n501 ) );
  INVx1_ASAP7_75t_L \u_msg/U92  ( .A(\u_msg/n107 ), .Y(\u_msg/n106 ) );
  INVx1_ASAP7_75t_L \u_msg/U91  ( .A(\u_msg/n104 ), .Y(\u_msg/n103 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U90  ( .A(\u_msg/n109 ), .Y(\u_msg/n111 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U89  ( .A(\u_msg/n87 ), .Y(\u_msg/n104 ) );
  HB1xp67_ASAP7_75t_L \u_msg/U88  ( .A(\u_msg/n86 ), .Y(\u_msg/n107 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U87  ( .A1(\u_msg/n184 ), .A2(\u_msg/n362 ), 
        .B1(reg_wr), .B2(\u_msg/n664 ), .Y(\u_msg/n85 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U86  ( .A1(reg_req), .A2(\u_msg/n463 ), .B1(
        \u_msg/n165 ), .B2(\u_msg/n464 ), .Y(\u_msg/n84 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U85  ( .A1(\u_msg/RxMsgCnt [1]), .A2(
        \u_msg/n689 ), .B1(\u_msg/N237 ), .B2(\u_msg/n690 ), .Y(\u_msg/n83 )
         );
  AOI22xp5_ASAP7_75t_L \u_msg/U84  ( .A1(\u_msg/RxMsgCnt [0]), .A2(
        \u_msg/n689 ), .B1(\u_msg/N236 ), .B2(\u_msg/n690 ), .Y(\u_msg/n82 )
         );
  AOI22xp5_ASAP7_75t_L \u_msg/U83  ( .A1(\u_msg/RxMsgCnt [2]), .A2(
        \u_msg/n689 ), .B1(\u_msg/N238 ), .B2(\u_msg/n690 ), .Y(\u_msg/n81 )
         );
  AOI22xp5_ASAP7_75t_L \u_msg/U82  ( .A1(\u_msg/RxMsgCnt [3]), .A2(
        \u_msg/n689 ), .B1(\u_msg/N239 ), .B2(\u_msg/n690 ), .Y(\u_msg/n80 )
         );
  AOI22xp5_ASAP7_75t_L \u_msg/U81  ( .A1(\u_msg/RxMsgCnt [4]), .A2(
        \u_msg/n689 ), .B1(\u_msg/N240 ), .B2(\u_msg/n690 ), .Y(\u_msg/n79 )
         );
  AOI22xp5_ASAP7_75t_L \u_msg/U80  ( .A1(reg_wdata[31]), .A2(\u_msg/n673 ), 
        .B1(reg_wdata[27]), .B2(\u_msg/n185 ), .Y(\u_msg/n78 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U79  ( .A1(reg_wdata[30]), .A2(\u_msg/n673 ), 
        .B1(reg_wdata[26]), .B2(\u_msg/n185 ), .Y(\u_msg/n77 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U78  ( .A1(reg_wdata[28]), .A2(\u_msg/n673 ), 
        .B1(reg_wdata[24]), .B2(\u_msg/n185 ), .Y(\u_msg/n76 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U77  ( .A1(reg_wdata[29]), .A2(\u_msg/n673 ), 
        .B1(reg_wdata[25]), .B2(\u_msg/n185 ), .Y(\u_msg/n75 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U76  ( .A1(\u_msg/TxMsgBuf [127]), .A2(
        \u_msg/n353 ), .B1(tx_data[7]), .B2(\u_msg/n465 ), .Y(\u_msg/n74 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U75  ( .A1(\u_msg/TxMsgBuf [125]), .A2(
        \u_msg/n353 ), .B1(tx_data[5]), .B2(\u_msg/n465 ), .Y(\u_msg/n73 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U74  ( .A1(\u_msg/TxMsgBuf [124]), .A2(
        \u_msg/n353 ), .B1(tx_data[4]), .B2(\u_msg/n465 ), .Y(\u_msg/n72 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U73  ( .A1(\u_msg/TxMsgBuf [122]), .A2(
        \u_msg/n353 ), .B1(tx_data[2]), .B2(\u_msg/n465 ), .Y(\u_msg/n71 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U72  ( .A1(\u_msg/TxMsgBuf [126]), .A2(
        \u_msg/n353 ), .B1(tx_data[6]), .B2(\u_msg/n465 ), .Y(\u_msg/n70 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U71  ( .A1(\u_msg/TxMsgBuf [120]), .A2(
        \u_msg/n353 ), .B1(tx_data[0]), .B2(\u_msg/n465 ), .Y(\u_msg/n69 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U70  ( .A1(\u_msg/TxMsgBuf [123]), .A2(
        \u_msg/n353 ), .B1(tx_data[3]), .B2(\u_msg/n465 ), .Y(\u_msg/n68 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U69  ( .A1(\u_msg/TxMsgBuf [121]), .A2(
        \u_msg/n353 ), .B1(tx_data[1]), .B2(\u_msg/n465 ), .Y(\u_msg/n67 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U68  ( .A1(\u_msg/n673 ), .A2(reg_wdata[7]), 
        .B1(\u_msg/n185 ), .B2(reg_wdata[3]), .Y(\u_msg/n66 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U67  ( .A1(\u_msg/n673 ), .A2(reg_wdata[11]), 
        .B1(\u_msg/n185 ), .B2(reg_wdata[7]), .Y(\u_msg/n65 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U66  ( .A1(\u_msg/n673 ), .A2(reg_wdata[15]), 
        .B1(\u_msg/n185 ), .B2(reg_wdata[11]), .Y(\u_msg/n64 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U65  ( .A1(\u_msg/n673 ), .A2(reg_wdata[19]), 
        .B1(\u_msg/n185 ), .B2(reg_wdata[15]), .Y(\u_msg/n63 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U64  ( .A1(\u_msg/n673 ), .A2(reg_wdata[23]), 
        .B1(\u_msg/n185 ), .B2(reg_wdata[19]), .Y(\u_msg/n62 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U63  ( .A1(\u_msg/n673 ), .A2(reg_wdata[27]), 
        .B1(\u_msg/n185 ), .B2(reg_wdata[23]), .Y(\u_msg/n61 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U62  ( .A1(\u_msg/n673 ), .A2(reg_wdata[6]), 
        .B1(\u_msg/n185 ), .B2(reg_wdata[2]), .Y(\u_msg/n60 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U61  ( .A1(\u_msg/n673 ), .A2(reg_wdata[10]), 
        .B1(\u_msg/n185 ), .B2(reg_wdata[6]), .Y(\u_msg/n59 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U60  ( .A1(\u_msg/n673 ), .A2(reg_wdata[14]), 
        .B1(\u_msg/n185 ), .B2(reg_wdata[10]), .Y(\u_msg/n58 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U59  ( .A1(\u_msg/n673 ), .A2(reg_wdata[18]), 
        .B1(\u_msg/n185 ), .B2(reg_wdata[14]), .Y(\u_msg/n57 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U58  ( .A1(\u_msg/n673 ), .A2(reg_wdata[22]), 
        .B1(\u_msg/n185 ), .B2(reg_wdata[18]), .Y(\u_msg/n56 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U57  ( .A1(\u_msg/n673 ), .A2(reg_wdata[26]), 
        .B1(\u_msg/n185 ), .B2(reg_wdata[22]), .Y(\u_msg/n55 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U56  ( .A1(\u_msg/n673 ), .A2(reg_wdata[4]), 
        .B1(\u_msg/n185 ), .B2(reg_wdata[0]), .Y(\u_msg/n54 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U55  ( .A1(\u_msg/n673 ), .A2(reg_wdata[8]), 
        .B1(\u_msg/n185 ), .B2(reg_wdata[4]), .Y(\u_msg/n53 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U54  ( .A1(\u_msg/n673 ), .A2(reg_wdata[12]), 
        .B1(\u_msg/n185 ), .B2(reg_wdata[8]), .Y(\u_msg/n52 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U53  ( .A1(\u_msg/n673 ), .A2(reg_wdata[16]), 
        .B1(\u_msg/n185 ), .B2(reg_wdata[12]), .Y(\u_msg/n51 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U52  ( .A1(\u_msg/n673 ), .A2(reg_wdata[20]), 
        .B1(\u_msg/n185 ), .B2(reg_wdata[16]), .Y(\u_msg/n50 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U51  ( .A1(\u_msg/n673 ), .A2(reg_wdata[24]), 
        .B1(\u_msg/n185 ), .B2(reg_wdata[20]), .Y(\u_msg/n49 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U50  ( .A1(\u_msg/n673 ), .A2(reg_wdata[5]), 
        .B1(\u_msg/n185 ), .B2(reg_wdata[1]), .Y(\u_msg/n48 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U49  ( .A1(\u_msg/n673 ), .A2(reg_wdata[9]), 
        .B1(\u_msg/n185 ), .B2(reg_wdata[5]), .Y(\u_msg/n47 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U48  ( .A1(\u_msg/n673 ), .A2(reg_wdata[13]), 
        .B1(\u_msg/n185 ), .B2(reg_wdata[9]), .Y(\u_msg/n46 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U47  ( .A1(\u_msg/n673 ), .A2(reg_wdata[17]), 
        .B1(\u_msg/n185 ), .B2(reg_wdata[13]), .Y(\u_msg/n45 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U46  ( .A1(\u_msg/n673 ), .A2(reg_wdata[21]), 
        .B1(\u_msg/n185 ), .B2(reg_wdata[17]), .Y(\u_msg/n44 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U45  ( .A1(\u_msg/n673 ), .A2(reg_wdata[25]), 
        .B1(\u_msg/n185 ), .B2(reg_wdata[21]), .Y(\u_msg/n43 ) );
  AOI221xp5_ASAP7_75t_L \u_msg/U44  ( .A1(\u_msg/N813 ), .A2(\u_msg/n108 ), 
        .B1(\u_msg/TxMsgSize [4]), .B2(\u_msg/n113 ), .C(\u_msg/n524 ), .Y(
        \u_msg/n42 ) );
  AOI221xp5_ASAP7_75t_L \u_msg/U43  ( .A1(\u_msg/N810 ), .A2(\u_msg/n108 ), 
        .B1(\u_msg/TxMsgSize [1]), .B2(\u_msg/n113 ), .C(\u_msg/n299 ), .Y(
        \u_msg/n41 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U42  ( .A1(\u_msg/n113 ), .A2(
        \u_msg/TxMsgBuf [63]), .B1(\u_msg/n108 ), .B2(\u_msg/TxMsgBuf [55]), 
        .Y(\u_msg/n40 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U41  ( .A1(\u_msg/n113 ), .A2(
        \u_msg/TxMsgBuf [71]), .B1(\u_msg/n108 ), .B2(\u_msg/TxMsgBuf [63]), 
        .Y(\u_msg/n39 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U40  ( .A1(\u_msg/n113 ), .A2(
        \u_msg/TxMsgBuf [79]), .B1(\u_msg/n108 ), .B2(\u_msg/TxMsgBuf [71]), 
        .Y(\u_msg/n38 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U39  ( .A1(\u_msg/n113 ), .A2(
        \u_msg/TxMsgBuf [87]), .B1(\u_msg/n108 ), .B2(\u_msg/TxMsgBuf [79]), 
        .Y(\u_msg/n37 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U38  ( .A1(\u_msg/n113 ), .A2(
        \u_msg/TxMsgBuf [95]), .B1(\u_msg/n108 ), .B2(\u_msg/TxMsgBuf [87]), 
        .Y(\u_msg/n36 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U37  ( .A1(\u_msg/n113 ), .A2(
        \u_msg/TxMsgBuf [103]), .B1(\u_msg/n108 ), .B2(\u_msg/TxMsgBuf [95]), 
        .Y(\u_msg/n35 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U36  ( .A1(\u_msg/n113 ), .A2(
        \u_msg/TxMsgBuf [111]), .B1(\u_msg/n108 ), .B2(\u_msg/TxMsgBuf [103]), 
        .Y(\u_msg/n34 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U35  ( .A1(\u_msg/n113 ), .A2(
        \u_msg/TxMsgBuf [119]), .B1(\u_msg/n108 ), .B2(\u_msg/TxMsgBuf [111]), 
        .Y(\u_msg/n33 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U34  ( .A1(\u_msg/n113 ), .A2(
        \u_msg/TxMsgBuf [127]), .B1(\u_msg/n108 ), .B2(\u_msg/TxMsgBuf [119]), 
        .Y(\u_msg/n32 ) );
  AOI221xp5_ASAP7_75t_L \u_msg/U33  ( .A1(\u_msg/n108 ), .A2(
        \u_msg/TxMsgBuf [52]), .B1(\u_msg/n109 ), .B2(\u_msg/TxMsgBuf [60]), 
        .C(\u_msg/n481 ), .Y(\u_msg/n31 ) );
  AOI221xp5_ASAP7_75t_L \u_msg/U32  ( .A1(\u_msg/n108 ), .A2(
        \u_msg/TxMsgBuf [116]), .B1(\u_msg/n466 ), .B2(\u_msg/TxMsgBuf [124]), 
        .C(\u_msg/n480 ), .Y(\u_msg/n30 ) );
  AOI221xp5_ASAP7_75t_L \u_msg/U31  ( .A1(\u_msg/n108 ), .A2(
        \u_msg/TxMsgBuf [48]), .B1(\u_msg/n111 ), .B2(\u_msg/TxMsgBuf [56]), 
        .C(\u_msg/n566 ), .Y(\u_msg/n29 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U30  ( .A1(\u_msg/n647 ), .A2(
        \u_msg/TxMsgBuf [5]), .B1(\u_msg/n610 ), .B2(\u_msg/n93 ), .Y(
        \u_msg/n28 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U29  ( .A1(\u_msg/n647 ), .A2(
        \u_msg/TxMsgBuf [16]), .B1(\u_msg/n105 ), .B2(\u_msg/TxMsgBuf [8]), 
        .Y(\u_msg/n27 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U28  ( .A1(\u_msg/n647 ), .A2(
        \u_msg/TxMsgBuf [23]), .B1(\u_msg/n105 ), .B2(\u_msg/TxMsgBuf [15]), 
        .Y(\u_msg/n26 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U27  ( .A1(\u_msg/n647 ), .A2(
        \u_msg/TxMsgBuf [31]), .B1(\u_msg/n105 ), .B2(\u_msg/TxMsgBuf [23]), 
        .Y(\u_msg/n25 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U26  ( .A1(\u_msg/n647 ), .A2(
        \u_msg/TxMsgBuf [39]), .B1(\u_msg/n105 ), .B2(\u_msg/TxMsgBuf [31]), 
        .Y(\u_msg/n24 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U25  ( .A1(\u_msg/n647 ), .A2(
        \u_msg/TxMsgBuf [47]), .B1(\u_msg/n105 ), .B2(\u_msg/TxMsgBuf [39]), 
        .Y(\u_msg/n23 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U24  ( .A1(\u_msg/n647 ), .A2(
        \u_msg/TxMsgBuf [55]), .B1(\u_msg/n105 ), .B2(\u_msg/TxMsgBuf [47]), 
        .Y(\u_msg/n22 ) );
  AOI222xp33_ASAP7_75t_L \u_msg/U23  ( .A1(\u_msg/n108 ), .A2(
        \u_msg/TxMsgBuf [60]), .B1(\u_msg/n619 ), .B2(\u_msg/n98 ), .C1(
        \u_msg/n109 ), .C2(\u_msg/TxMsgBuf [68]), .Y(\u_msg/n21 ) );
  AOI222xp33_ASAP7_75t_L \u_msg/U22  ( .A1(\u_msg/n108 ), .A2(
        \u_msg/TxMsgBuf [108]), .B1(\u_msg/n500 ), .B2(\u_msg/n98 ), .C1(
        \u_msg/n466 ), .C2(\u_msg/TxMsgBuf [116]), .Y(\u_msg/n20 ) );
  AOI222xp33_ASAP7_75t_L \u_msg/U21  ( .A1(\u_msg/n108 ), .A2(
        \u_msg/TxMsgBuf [54]), .B1(\u_msg/n635 ), .B2(\u_msg/n110 ), .C1(
        \u_msg/n111 ), .C2(\u_msg/TxMsgBuf [62]), .Y(\u_msg/n19 ) );
  AOI221xp5_ASAP7_75t_L \u_msg/U20  ( .A1(\u_msg/n105 ), .A2(
        \u_msg/TxMsgBuf [14]), .B1(\u_msg/n647 ), .B2(\u_msg/TxMsgBuf [22]), 
        .C(\u_msg/n238 ), .Y(\u_msg/n18 ) );
  AOI221xp5_ASAP7_75t_L \u_msg/U19  ( .A1(\u_msg/n105 ), .A2(
        \u_msg/TxMsgBuf [40]), .B1(\u_msg/n647 ), .B2(\u_msg/TxMsgBuf [48]), 
        .C(\u_msg/n236 ), .Y(\u_msg/n17 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U18  ( .A1(rx_data[1]), .A2(\u_msg/n194 ), .B1(
        \u_msg/n707 ), .B2(\u_msg/cmd [1]), .Y(\u_msg/n16 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U17  ( .A1(rx_data[4]), .A2(\u_msg/n194 ), .B1(
        \u_msg/n707 ), .B2(\u_msg/cmd [4]), .Y(\u_msg/n15 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U16  ( .A1(rx_data[6]), .A2(\u_msg/n194 ), .B1(
        \u_msg/n707 ), .B2(\u_msg/cmd [6]), .Y(\u_msg/n14 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U15  ( .A1(\u_msg/n194 ), .A2(rx_data[7]), .B1(
        \u_msg/n707 ), .B2(\u_msg/cmd [7]), .Y(\u_msg/n13 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U14  ( .A1(\u_msg/n194 ), .A2(\u_msg/cmd [1]), 
        .B1(\u_msg/n707 ), .B2(\u_msg/cmd [9]), .Y(\u_msg/n12 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U13  ( .A1(\u_msg/n194 ), .A2(\u_msg/cmd [4]), 
        .B1(\u_msg/n707 ), .B2(\u_msg/cmd [12]), .Y(\u_msg/n11 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U12  ( .A1(\u_msg/cmd [6]), .A2(\u_msg/n194 ), 
        .B1(\u_msg/n707 ), .B2(\u_msg/cmd [14]), .Y(\u_msg/n10 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U11  ( .A1(\u_msg/n194 ), .A2(\u_msg/cmd [7]), 
        .B1(\u_msg/n707 ), .B2(\u_msg/cmd [15]), .Y(\u_msg/n9 ) );
  AND3x1_ASAP7_75t_L \u_msg/U10  ( .A(\u_msg/n636 ), .B(\u_msg/n482 ), .C(
        \u_msg/n646 ), .Y(\u_msg/n8 ) );
  OA21x2_ASAP7_75t_L \u_msg/U9  ( .A1(\u_msg/n90 ), .A2(\u_msg/n376 ), .B(
        \u_msg/n659 ), .Y(\u_msg/n7 ) );
  OA21x2_ASAP7_75t_L \u_msg/U8  ( .A1(\u_msg/n90 ), .A2(\u_msg/n377 ), .B(
        \u_msg/n659 ), .Y(\u_msg/n6 ) );
  OA211x2_ASAP7_75t_L \u_msg/U7  ( .A1(\u_msg/n103 ), .A2(\u_msg/n421 ), .B(
        \u_msg/n659 ), .C(\u_msg/n660 ), .Y(\u_msg/n5 ) );
  OA222x2_ASAP7_75t_L \u_msg/U6  ( .A1(\u_msg/n90 ), .A2(\u_msg/n385 ), .B1(
        \u_msg/n103 ), .B2(\u_msg/n384 ), .C1(\u_msg/n487 ), .C2(\u_msg/n647 ), 
        .Y(\u_msg/n4 ) );
  OA222x2_ASAP7_75t_L \u_msg/U5  ( .A1(\u_msg/n103 ), .A2(\u_msg/n375 ), .B1(
        \u_msg/n662 ), .B2(\u_msg/n647 ), .C1(\u_msg/n90 ), .C2(\u_msg/n419 ), 
        .Y(\u_msg/n3 ) );
  OA222x2_ASAP7_75t_L \u_msg/U4  ( .A1(\u_msg/n103 ), .A2(\u_msg/n443 ), .B1(
        \u_msg/n359 ), .B2(\u_msg/n647 ), .C1(\u_msg/n90 ), .C2(\u_msg/n444 ), 
        .Y(\u_msg/n2 ) );
  OA21x2_ASAP7_75t_L \u_msg/U3  ( .A1(\u_msg/n110 ), .A2(\u_msg/n152 ), .B(
        \u_msg/n645 ), .Y(\u_msg/n1 ) );
  HAxp5_ASAP7_75t_L \u_msg/r121/U1_1_3  ( .A(\u_msg/RxMsgCnt [3]), .B(
        \u_msg/n148 ), .CON(\u_msg/n146 ), .SN(\u_msg/n145 ) );
  HAxp5_ASAP7_75t_L \u_msg/r121/U1_1_2  ( .A(\u_msg/RxMsgCnt [2]), .B(
        \u_msg/n147 ), .CON(\u_msg/n144 ), .SN(\u_msg/n143 ) );
  HAxp5_ASAP7_75t_L \u_msg/r121/U1_1_1  ( .A(\u_msg/RxMsgCnt [1]), .B(
        \u_msg/RxMsgCnt [0]), .CON(\u_msg/n142 ), .SN(\u_msg/n141 ) );
  NOR5xp2_ASAP7_75t_L \u_msg/U952  ( .A(\u_msg/TxMsgSize [3]), .B(
        \u_msg/TxMsgSize [4]), .C(\u_msg/TxMsgSize [2]), .D(
        \u_msg/TxMsgSize [0]), .E(\u_msg/TxMsgSize [1]), .Y(\u_msg/n698 ) );
  NAND3xp33_ASAP7_75t_L \u_msg/U950  ( .A(\u_msg/State [2]), .B(
        \u_msg/State [1]), .C(\u_msg/n727 ), .Y(\u_msg/n643 ) );
  NAND3xp33_ASAP7_75t_L \u_msg/U949  ( .A(\u_msg/n730 ), .B(\u_msg/n364 ), .C(
        \u_msg/State [3]), .Y(\u_msg/n620 ) );
  OAI31xp33_ASAP7_75t_L \u_msg/U948  ( .A1(\u_msg/n300 ), .A2(\u_msg/n698 ), 
        .A3(\u_msg/n468 ), .B(\u_msg/n729 ), .Y(\u_msg/n713 ) );
  NAND3xp33_ASAP7_75t_L \u_msg/U947  ( .A(\u_msg/n730 ), .B(\u_msg/State [0]), 
        .C(\u_msg/State [3]), .Y(\u_msg/n486 ) );
  NAND3xp33_ASAP7_75t_L \u_msg/U946  ( .A(\u_msg/State [2]), .B(\u_msg/n372 ), 
        .C(\u_msg/n727 ), .Y(\u_msg/n726 ) );
  NOR5xp2_ASAP7_75t_L \u_msg/U945  ( .A(rx_data[6]), .B(rx_data[7]), .C(
        rx_data[4]), .D(rx_data[0]), .E(rx_data[2]), .Y(\u_msg/n725 ) );
  OR3x1_ASAP7_75t_L \u_msg/U944  ( .A(\u_msg/RxMsgCnt [2]), .B(
        \u_msg/RxMsgCnt [4]), .C(\u_msg/RxMsgCnt [3]), .Y(\u_msg/n724 ) );
  AND2x2_ASAP7_75t_L \u_msg/U943  ( .A(\u_msg/n723 ), .B(\u_msg/n361 ), .Y(
        \u_msg/n685 ) );
  OAI31xp33_ASAP7_75t_L \u_msg/U942  ( .A1(\u_msg/n722 ), .A2(\u_msg/n196 ), 
        .A3(\u_msg/n685 ), .B(rx_wr), .Y(\u_msg/n718 ) );
  NAND3xp33_ASAP7_75t_L \u_msg/U941  ( .A(\u_msg/n721 ), .B(\u_msg/n372 ), .C(
        \u_msg/State [2]), .Y(\u_msg/n687 ) );
  NAND3xp33_ASAP7_75t_L \u_msg/U940  ( .A(\u_msg/State [1]), .B(\u_msg/n721 ), 
        .C(\u_msg/State [2]), .Y(\u_msg/n694 ) );
  AOI32xp33_ASAP7_75t_L \u_msg/U939  ( .A1(rx_wr), .A2(\u_msg/n464 ), .A3(
        \u_msg/n195 ), .B1(\u_msg/n572 ), .B2(reg_ack), .Y(\u_msg/n463 ) );
  NAND5xp2_ASAP7_75t_L \u_msg/U938  ( .A(\u_msg/n718 ), .B(\u_msg/n88 ), .C(
        \u_msg/n719 ), .D(\u_msg/n359 ), .E(\u_msg/n463 ), .Y(\u_msg/n700 ) );
  NAND3xp33_ASAP7_75t_L \u_msg/U937  ( .A(\u_msg/cmd [6]), .B(\u_msg/cmd [5]), 
        .C(\u_msg/cmd [9]), .Y(\u_msg/n717 ) );
  NOR5xp2_ASAP7_75t_L \u_msg/U936  ( .A(\u_msg/n717 ), .B(\u_msg/n392 ), .C(
        \u_msg/n390 ), .D(\u_msg/n395 ), .E(\u_msg/n393 ), .Y(\u_msg/n716 ) );
  AND5x1_ASAP7_75t_L \u_msg/U935  ( .A(\u_msg/cmd [0]), .B(\u_msg/n394 ), .C(
        \u_msg/cmd [12]), .D(\u_msg/n715 ), .E(\u_msg/n716 ), .Y(\u_msg/n706 )
         );
  AND3x1_ASAP7_75t_L \u_msg/U934  ( .A(\u_msg/n396 ), .B(\u_msg/n398 ), .C(
        \u_msg/n706 ), .Y(\u_msg/n705 ) );
  AND2x2_ASAP7_75t_L \u_msg/U933  ( .A(\u_msg/n705 ), .B(\u_msg/n685 ), .Y(
        \u_msg/n712 ) );
  NAND3xp33_ASAP7_75t_L \u_msg/U931  ( .A(\u_msg/n641 ), .B(\u_msg/n620 ), .C(
        \u_msg/n487 ), .Y(\u_msg/n661 ) );
  AND2x2_ASAP7_75t_L \u_msg/U930  ( .A(rx_wr), .B(\u_msg/n140 ), .Y(
        \u_msg/n665 ) );
  AND3x1_ASAP7_75t_L \u_msg/U920  ( .A(\u_msg/cmd [10]), .B(\u_msg/n706 ), .C(
        \u_msg/cmd [8]), .Y(\u_msg/n684 ) );
  OAI32xp33_ASAP7_75t_L \u_msg/U919  ( .A1(\u_msg/n100 ), .A2(\u_msg/N967 ), 
        .A3(\u_msg/n378 ), .B1(\u_msg/n468 ), .B2(\u_msg/n698 ), .Y(
        \u_msg/n924 ) );
  AND2x2_ASAP7_75t_L \u_msg/U918  ( .A(\u_msg/n89 ), .B(\u_msg/n662 ), .Y(
        \u_msg/n697 ) );
  OAI31xp33_ASAP7_75t_L \u_msg/U917  ( .A1(\u_msg/n694 ), .A2(\u_msg/n195 ), 
        .A3(\u_msg/n688 ), .B(\u_msg/n695 ), .Y(\u_msg/n693 ) );
  A2O1A1Ixp33_ASAP7_75t_L \u_msg/U916  ( .A1(\u_msg/n692 ), .A2(\u_msg/n369 ), 
        .B(\u_msg/n693 ), .C(\u_msg/n665 ), .Y(\u_msg/n671 ) );
  A2O1A1Ixp33_ASAP7_75t_L \u_msg/U910  ( .A1(\u_msg/n684 ), .A2(\u_msg/n685 ), 
        .B(\u_msg/n686 ), .C(\u_msg/n665 ), .Y(\u_msg/n673 ) );
  A2O1A1O1Ixp25_ASAP7_75t_L \u_msg/U909  ( .A1(\u_msg/n679 ), .A2(\u_msg/n199 ), .B(\u_msg/n675 ), .C(\u_msg/n203 ), .D(rx_data[7]), .Y(\u_msg/n683 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U908  ( .A1(\u_msg/n679 ), .A2(\u_msg/n164 ), 
        .B1(\u_msg/n678 ), .B2(\u_msg/n203 ), .C(\u_msg/n683 ), .Y(
        \u_msg/n677 ) );
  AOI321xp33_ASAP7_75t_L \u_msg/U907  ( .A1(\u_msg/n162 ), .A2(\u_msg/n199 ), 
        .A3(rx_data[1]), .B1(rx_data[1]), .B2(\u_msg/n681 ), .C(\u_msg/n677 ), 
        .Y(\u_msg/n682 ) );
  AO22x1_ASAP7_75t_L \u_msg/U906  ( .A1(\u_msg/n681 ), .A2(\u_msg/n162 ), .B1(
        \u_msg/n678 ), .B2(rx_data[1]), .Y(\u_msg/n680 ) );
  AND2x2_ASAP7_75t_L \u_msg/U905  ( .A(\u_msg/n676 ), .B(\u_msg/n201 ), .Y(
        \u_msg/n668 ) );
  AND3x1_ASAP7_75t_L \u_msg/U904  ( .A(\u_msg/n675 ), .B(\u_msg/n164 ), .C(
        \u_msg/n676 ), .Y(\u_msg/n667 ) );
  OR2x2_ASAP7_75t_L \u_msg/U875  ( .A(\u_msg/n671 ), .B(\u_msg/n672 ), .Y(
        \u_msg/n666 ) );
  NAND3xp33_ASAP7_75t_L \u_msg/U874  ( .A(\u_msg/n195 ), .B(\u_msg/n464 ), .C(
        \u_msg/n665 ), .Y(\u_msg/n664 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U869  ( .A1(\u_msg/n103 ), .A2(\u_msg/n377 ), 
        .B1(\u_msg/n90 ), .B2(\u_msg/n821 ), .C(\u_msg/n658 ), .Y(\u_msg/n861 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U867  ( .A1(\u_msg/n103 ), .A2(\u_msg/n376 ), 
        .B1(\u_msg/n90 ), .B2(\u_msg/n756 ), .C(\u_msg/n658 ), .Y(\u_msg/n859 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U861  ( .A1(\u_msg/n103 ), .A2(\u_msg/n821 ), 
        .B1(\u_msg/n90 ), .B2(\u_msg/n823 ), .C(\u_msg/n657 ), .Y(\u_msg/n853 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U860  ( .A1(\u_msg/n103 ), .A2(\u_msg/n379 ), 
        .B1(\u_msg/n90 ), .B2(\u_msg/n380 ), .C(\u_msg/n649 ), .Y(\u_msg/n852 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U859  ( .A1(\u_msg/n103 ), .A2(\u_msg/n756 ), 
        .B1(\u_msg/n90 ), .B2(\u_msg/n771 ), .C(\u_msg/n657 ), .Y(\u_msg/n851 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U858  ( .A1(\u_msg/n103 ), .A2(\u_msg/n382 ), 
        .B1(\u_msg/n90 ), .B2(\u_msg/n383 ), .C(\u_msg/n649 ), .Y(\u_msg/n850 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U857  ( .A1(\u_msg/n103 ), .A2(\u_msg/n419 ), 
        .B1(\u_msg/n91 ), .B2(\u_msg/n420 ), .C(\u_msg/n650 ), .Y(\u_msg/n849 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U854  ( .A1(\u_msg/n103 ), .A2(\u_msg/n387 ), 
        .B1(\u_msg/n91 ), .B2(\u_msg/n732 ), .C(\u_msg/n658 ), .Y(\u_msg/n846 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U853  ( .A1(\u_msg/n103 ), .A2(\u_msg/n823 ), 
        .B1(\u_msg/n91 ), .B2(\u_msg/n831 ), .C(\u_msg/n653 ), .Y(\u_msg/n845 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U852  ( .A1(\u_msg/n103 ), .A2(\u_msg/n380 ), 
        .B1(\u_msg/n91 ), .B2(\u_msg/n381 ), .C(\u_msg/n653 ), .Y(\u_msg/n844 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U851  ( .A1(\u_msg/n103 ), .A2(\u_msg/n771 ), 
        .B1(\u_msg/n91 ), .B2(\u_msg/n779 ), .C(\u_msg/n653 ), .Y(\u_msg/n843 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U850  ( .A1(\u_msg/n103 ), .A2(\u_msg/n383 ), 
        .B1(\u_msg/n91 ), .B2(\u_msg/n384 ), .C(\u_msg/n653 ), .Y(\u_msg/n842 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U849  ( .A1(\u_msg/n103 ), .A2(\u_msg/n420 ), 
        .B1(\u_msg/n91 ), .B2(\u_msg/n421 ), .C(\u_msg/n650 ), .Y(\u_msg/n841 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U848  ( .A1(\u_msg/n103 ), .A2(\u_msg/n388 ), 
        .B1(\u_msg/n91 ), .B2(\u_msg/n454 ), .C(\u_msg/n658 ), .Y(\u_msg/n840 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U846  ( .A1(\u_msg/n103 ), .A2(\u_msg/n732 ), 
        .B1(\u_msg/n91 ), .B2(\u_msg/n733 ), .C(\u_msg/n659 ), .Y(\u_msg/n838 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U845  ( .A1(\u_msg/n103 ), .A2(\u_msg/n831 ), 
        .B1(\u_msg/n91 ), .B2(\u_msg/n833 ), .C(\u_msg/n653 ), .Y(\u_msg/n837 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U844  ( .A1(\u_msg/n103 ), .A2(\u_msg/n381 ), 
        .B1(\u_msg/n91 ), .B2(\u_msg/n442 ), .C(\u_msg/n658 ), .Y(\u_msg/n836 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U843  ( .A1(\u_msg/n103 ), .A2(\u_msg/n779 ), 
        .B1(\u_msg/n91 ), .B2(\u_msg/n787 ), .C(\u_msg/n656 ), .Y(\u_msg/n835 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U840  ( .A1(\u_msg/n103 ), .A2(\u_msg/n454 ), 
        .B1(\u_msg/n91 ), .B2(\u_msg/n455 ), .C(\u_msg/n658 ), .Y(\u_msg/n832 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U838  ( .A1(\u_msg/n103 ), .A2(\u_msg/n733 ), 
        .B1(\u_msg/n92 ), .B2(\u_msg/n734 ), .C(\u_msg/n657 ), .Y(\u_msg/n830 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U837  ( .A1(\u_msg/n103 ), .A2(\u_msg/n833 ), 
        .B1(\u_msg/n92 ), .B2(\u_msg/n834 ), .C(\u_msg/n656 ), .Y(\u_msg/n829 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U836  ( .A1(\u_msg/n103 ), .A2(\u_msg/n385 ), 
        .B1(\u_msg/n92 ), .B2(\u_msg/n386 ), .C(\u_msg/n656 ), .Y(\u_msg/n826 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U835  ( .A1(\u_msg/n103 ), .A2(\u_msg/n422 ), 
        .B1(\u_msg/n92 ), .B2(\u_msg/n423 ), .C(\u_msg/n650 ), .Y(\u_msg/n825 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U834  ( .A1(\u_msg/n103 ), .A2(\u_msg/n455 ), 
        .B1(\u_msg/n92 ), .B2(\u_msg/n456 ), .C(\u_msg/n649 ), .Y(\u_msg/n824 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U832  ( .A1(\u_msg/n103 ), .A2(\u_msg/n834 ), 
        .B1(\u_msg/n92 ), .B2(\u_msg/n839 ), .C(\u_msg/n655 ), .Y(\u_msg/n822 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U830  ( .A1(\u_msg/n103 ), .A2(\u_msg/n795 ), 
        .B1(\u_msg/n92 ), .B2(\u_msg/n798 ), .C(\u_msg/n654 ), .Y(\u_msg/n820 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U829  ( .A1(\u_msg/n103 ), .A2(\u_msg/n386 ), 
        .B1(\u_msg/n92 ), .B2(\u_msg/n434 ), .C(\u_msg/n651 ), .Y(\u_msg/n819 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U828  ( .A1(\u_msg/n103 ), .A2(\u_msg/n423 ), 
        .B1(\u_msg/n92 ), .B2(\u_msg/n424 ), .C(\u_msg/n650 ), .Y(\u_msg/n818 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U827  ( .A1(\u_msg/n103 ), .A2(\u_msg/n456 ), 
        .B1(\u_msg/n91 ), .B2(\u_msg/n457 ), .C(\u_msg/n649 ), .Y(\u_msg/n817 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U823  ( .A1(\u_msg/n110 ), .A2(\u_msg/N809 ), 
        .B1(\u_msg/n111 ), .B2(\u_msg/n487 ), .C(\u_msg/n644 ), .Y(
        \u_msg/n812 ) );
  AND2x2_ASAP7_75t_L \u_msg/U820  ( .A(\u_msg/n110 ), .B(\u_msg/n536 ), .Y(
        \u_msg/n533 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U819  ( .A1(\u_msg/n106 ), .A2(\u_msg/n839 ), 
        .B1(\u_msg/n110 ), .B2(\u_msg/n847 ), .C(\u_msg/n640 ), .Y(
        \u_msg/n809 ) );
  AND2x2_ASAP7_75t_L \u_msg/U818  ( .A(\u_msg/n110 ), .B(\u_msg/n639 ), .Y(
        \u_msg/n493 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U817  ( .A1(\u_msg/n106 ), .A2(\u_msg/n444 ), 
        .B1(\u_msg/n110 ), .B2(\u_msg/n445 ), .C(\u_msg/n638 ), .Y(
        \u_msg/n808 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U816  ( .A1(\u_msg/n106 ), .A2(\u_msg/n798 ), 
        .B1(\u_msg/n110 ), .B2(\u_msg/n803 ), .C(\u_msg/n637 ), .Y(
        \u_msg/n807 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U814  ( .A1(\u_msg/n106 ), .A2(\u_msg/n424 ), 
        .B1(\u_msg/n110 ), .B2(\u_msg/n425 ), .C(\u_msg/n636 ), .Y(
        \u_msg/n805 ) );
  OAI331xp33_ASAP7_75t_L \u_msg/U811  ( .A1(\u_msg/n631 ), .A2(reg_rdata[2]), 
        .A3(reg_rdata[1]), .B1(\u_msg/n622 ), .B2(reg_rdata[0]), .B3(
        \u_msg/n352 ), .C1(\u_msg/n634 ), .Y(\u_msg/n633 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U810  ( .A1(\u_msg/n106 ), .A2(\u_msg/n736 ), 
        .B1(\u_msg/n110 ), .B2(\u_msg/n738 ), .C(\u_msg/n632 ), .Y(
        \u_msg/n802 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U809  ( .A1(\u_msg/n106 ), .A2(\u_msg/n803 ), 
        .B1(\u_msg/n110 ), .B2(\u_msg/n804 ), .C(\u_msg/n621 ), .Y(
        \u_msg/n799 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U807  ( .A1(\u_msg/n106 ), .A2(\u_msg/n425 ), 
        .B1(\u_msg/n110 ), .B2(\u_msg/n426 ), .C(\u_msg/n618 ), .Y(
        \u_msg/n797 ) );
  OAI331xp33_ASAP7_75t_L \u_msg/U805  ( .A1(\u_msg/n600 ), .A2(reg_rdata[6]), 
        .A3(reg_rdata[5]), .B1(\u_msg/n601 ), .B2(reg_rdata[4]), .B3(
        \u_msg/n345 ), .C1(\u_msg/n614 ), .Y(\u_msg/n613 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U804  ( .A1(\u_msg/n106 ), .A2(\u_msg/n738 ), 
        .B1(\u_msg/n110 ), .B2(\u_msg/n739 ), .C(\u_msg/n612 ), .Y(
        \u_msg/n794 ) );
  AND2x2_ASAP7_75t_L \u_msg/U803  ( .A(reg_rdata[7]), .B(\u_msg/n600 ), .Y(
        \u_msg/n608 ) );
  AOI321xp33_ASAP7_75t_L \u_msg/U802  ( .A1(\u_msg/n97 ), .A2(\u_msg/n345 ), 
        .A3(\u_msg/n343 ), .B1(\u_msg/TxMsgBuf [67]), .B2(\u_msg/n108 ), .C(
        \u_msg/n479 ), .Y(\u_msg/n605 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U801  ( .A1(\u_msg/n110 ), .A2(\u_msg/n806 ), 
        .B1(\u_msg/n112 ), .B2(\u_msg/n487 ), .C(\u_msg/n605 ), .Y(
        \u_msg/n791 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U800  ( .A1(\u_msg/n106 ), .A2(\u_msg/n435 ), 
        .B1(\u_msg/n110 ), .B2(\u_msg/n436 ), .C(\u_msg/n604 ), .Y(
        \u_msg/n790 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U799  ( .A1(\u_msg/n106 ), .A2(\u_msg/n426 ), 
        .B1(\u_msg/n110 ), .B2(\u_msg/n427 ), .C(\u_msg/n602 ), .Y(
        \u_msg/n789 ) );
  OR3x1_ASAP7_75t_L \u_msg/U798  ( .A(\u_msg/n597 ), .B(\u_msg/n598 ), .C(
        \u_msg/n599 ), .Y(\u_msg/n595 ) );
  OAI321xp33_ASAP7_75t_L \u_msg/U796  ( .A1(\u_msg/n336 ), .A2(reg_rdata[8]), 
        .A3(\u_msg/n339 ), .B1(\u_msg/n587 ), .B2(\u_msg/n583 ), .C(
        \u_msg/n593 ), .Y(\u_msg/n592 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U795  ( .A1(\u_msg/n106 ), .A2(\u_msg/n739 ), 
        .B1(\u_msg/n110 ), .B2(\u_msg/n740 ), .C(\u_msg/n591 ), .Y(
        \u_msg/n786 ) );
  A2O1A1Ixp33_ASAP7_75t_L \u_msg/U794  ( .A1(reg_rdata[11]), .A2(\u_msg/n587 ), 
        .B(\u_msg/n339 ), .C(\u_msg/n335 ), .Y(\u_msg/n589 ) );
  OAI32xp33_ASAP7_75t_L \u_msg/U793  ( .A1(\u_msg/n339 ), .A2(\u_msg/n338 ), 
        .A3(\u_msg/n336 ), .B1(\u_msg/n587 ), .B2(\u_msg/n338 ), .Y(
        \u_msg/n586 ) );
  AO21x1_ASAP7_75t_L \u_msg/U792  ( .A1(\u_msg/n586 ), .A2(\u_msg/n370 ), .B(
        \u_msg/n489 ), .Y(\u_msg/n578 ) );
  AOI321xp33_ASAP7_75t_L \u_msg/U791  ( .A1(\u_msg/n370 ), .A2(\u_msg/n336 ), 
        .A3(reg_rdata[10]), .B1(\u_msg/TxMsgBuf [74]), .B2(\u_msg/n100 ), .C(
        \u_msg/n578 ), .Y(\u_msg/n585 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U790  ( .A1(\u_msg/n106 ), .A2(\u_msg/n806 ), 
        .B1(\u_msg/n110 ), .B2(\u_msg/n810 ), .C(\u_msg/n584 ), .Y(
        \u_msg/n783 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U789  ( .A1(\u_msg/n106 ), .A2(\u_msg/n436 ), 
        .B1(\u_msg/n110 ), .B2(\u_msg/n437 ), .C(\u_msg/n582 ), .Y(
        \u_msg/n782 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U788  ( .A1(\u_msg/n106 ), .A2(\u_msg/n427 ), 
        .B1(\u_msg/n110 ), .B2(\u_msg/n428 ), .C(\u_msg/n580 ), .Y(
        \u_msg/n781 ) );
  OAI331xp33_ASAP7_75t_L \u_msg/U786  ( .A1(\u_msg/n561 ), .A2(reg_rdata[14]), 
        .A3(reg_rdata[13]), .B1(\u_msg/n562 ), .B2(reg_rdata[12]), .B3(
        \u_msg/n334 ), .C1(\u_msg/n576 ), .Y(\u_msg/n575 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U785  ( .A1(\u_msg/n106 ), .A2(\u_msg/n740 ), 
        .B1(\u_msg/n110 ), .B2(\u_msg/n742 ), .C(\u_msg/n574 ), .Y(
        \u_msg/n778 ) );
  AND2x2_ASAP7_75t_L \u_msg/U784  ( .A(reg_rdata[15]), .B(\u_msg/n561 ), .Y(
        \u_msg/n570 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U783  ( .A1(\u_msg/n106 ), .A2(\u_msg/n810 ), 
        .B1(\u_msg/n110 ), .B2(\u_msg/n811 ), .C(\u_msg/n567 ), .Y(
        \u_msg/n775 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U782  ( .A1(\u_msg/n106 ), .A2(\u_msg/n437 ), 
        .B1(\u_msg/n110 ), .B2(\u_msg/n438 ), .C(\u_msg/n565 ), .Y(
        \u_msg/n774 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U781  ( .A1(\u_msg/n106 ), .A2(\u_msg/n428 ), 
        .B1(\u_msg/n110 ), .B2(\u_msg/n429 ), .C(\u_msg/n563 ), .Y(
        \u_msg/n773 ) );
  OAI31xp33_ASAP7_75t_L \u_msg/U780  ( .A1(\u_msg/n558 ), .A2(\u_msg/n559 ), 
        .A3(\u_msg/n560 ), .B(\u_msg/n370 ), .Y(\u_msg/n557 ) );
  OA211x2_ASAP7_75t_L \u_msg/U779  ( .A1(\u_msg/n460 ), .A2(\u_msg/n468 ), .B(
        \u_msg/n356 ), .C(\u_msg/n557 ), .Y(\u_msg/n556 ) );
  OAI331xp33_ASAP7_75t_L \u_msg/U777  ( .A1(\u_msg/n552 ), .A2(reg_rdata[18]), 
        .A3(reg_rdata[17]), .B1(\u_msg/n544 ), .B2(reg_rdata[16]), .B3(
        \u_msg/n328 ), .C1(\u_msg/n555 ), .Y(\u_msg/n554 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U776  ( .A1(\u_msg/n106 ), .A2(\u_msg/n742 ), 
        .B1(\u_msg/n110 ), .B2(\u_msg/n744 ), .C(\u_msg/n553 ), .Y(
        \u_msg/n770 ) );
  AOI32xp33_ASAP7_75t_L \u_msg/U775  ( .A1(\u_msg/n98 ), .A2(\u_msg/n328 ), 
        .A3(\u_msg/n326 ), .B1(\u_msg/n110 ), .B2(\u_msg/n543 ), .Y(
        \u_msg/n542 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U774  ( .A1(\u_msg/n106 ), .A2(\u_msg/n811 ), 
        .B1(\u_msg/n110 ), .B2(\u_msg/n813 ), .C(\u_msg/n542 ), .Y(
        \u_msg/n767 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U773  ( .A1(\u_msg/n106 ), .A2(\u_msg/n438 ), 
        .B1(\u_msg/n110 ), .B2(\u_msg/n439 ), .C(\u_msg/n541 ), .Y(
        \u_msg/n766 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U772  ( .A1(\u_msg/n106 ), .A2(\u_msg/n429 ), 
        .B1(\u_msg/n110 ), .B2(\u_msg/n430 ), .C(\u_msg/n539 ), .Y(
        \u_msg/n765 ) );
  OA211x2_ASAP7_75t_L \u_msg/U771  ( .A1(\u_msg/n321 ), .A2(reg_rdata[23]), 
        .B(\u_msg/n527 ), .C(\u_msg/n517 ), .Y(\u_msg/n534 ) );
  OAI331xp33_ASAP7_75t_L \u_msg/U770  ( .A1(\u_msg/n528 ), .A2(reg_rdata[22]), 
        .A3(reg_rdata[21]), .B1(\u_msg/n317 ), .B2(reg_rdata[20]), .B3(
        \u_msg/n320 ), .C1(\u_msg/n534 ), .Y(\u_msg/n532 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U769  ( .A1(\u_msg/n106 ), .A2(\u_msg/n744 ), 
        .B1(\u_msg/n110 ), .B2(\u_msg/n746 ), .C(\u_msg/n531 ), .Y(
        \u_msg/n763 ) );
  A2O1A1Ixp33_ASAP7_75t_L \u_msg/U768  ( .A1(reg_rdata[23]), .A2(\u_msg/n528 ), 
        .B(\u_msg/n320 ), .C(\u_msg/n517 ), .Y(\u_msg/n530 ) );
  A2O1A1Ixp33_ASAP7_75t_L \u_msg/U767  ( .A1(\u_msg/n526 ), .A2(\u_msg/n527 ), 
        .B(\u_msg/n486 ), .C(\u_msg/n366 ), .Y(\u_msg/n516 ) );
  AOI321xp33_ASAP7_75t_L \u_msg/U766  ( .A1(\u_msg/n370 ), .A2(\u_msg/n318 ), 
        .A3(reg_rdata[22]), .B1(\u_msg/TxMsgBuf [98]), .B2(\u_msg/n100 ), .C(
        \u_msg/n516 ), .Y(\u_msg/n525 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U765  ( .A1(\u_msg/n106 ), .A2(\u_msg/n813 ), 
        .B1(\u_msg/n110 ), .B2(\u_msg/n814 ), .C(\u_msg/n522 ), .Y(
        \u_msg/n760 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U764  ( .A1(\u_msg/n106 ), .A2(\u_msg/n439 ), 
        .B1(\u_msg/n110 ), .B2(\u_msg/n440 ), .C(\u_msg/n520 ), .Y(
        \u_msg/n759 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U763  ( .A1(\u_msg/n106 ), .A2(\u_msg/n430 ), 
        .B1(\u_msg/n110 ), .B2(\u_msg/n431 ), .C(\u_msg/n518 ), .Y(
        \u_msg/n758 ) );
  OAI331xp33_ASAP7_75t_L \u_msg/U761  ( .A1(\u_msg/n506 ), .A2(reg_rdata[26]), 
        .A3(reg_rdata[25]), .B1(\u_msg/n498 ), .B2(reg_rdata[24]), .B3(
        \u_msg/n316 ), .C1(\u_msg/n512 ), .Y(\u_msg/n511 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U760  ( .A1(\u_msg/n106 ), .A2(\u_msg/n746 ), 
        .B1(\u_msg/n110 ), .B2(\u_msg/n748 ), .C(\u_msg/n510 ), .Y(
        \u_msg/n755 ) );
  A2O1A1Ixp33_ASAP7_75t_L \u_msg/U759  ( .A1(reg_rdata[27]), .A2(\u_msg/n506 ), 
        .B(\u_msg/n316 ), .C(\u_msg/n311 ), .Y(\u_msg/n508 ) );
  AOI321xp33_ASAP7_75t_L \u_msg/U758  ( .A1(\u_msg/n370 ), .A2(\u_msg/n312 ), 
        .A3(reg_rdata[26]), .B1(\u_msg/TxMsgBuf [106]), .B2(\u_msg/n100 ), .C(
        \u_msg/n496 ), .Y(\u_msg/n503 ) );
  AOI311xp33_ASAP7_75t_L \u_msg/U757  ( .A1(\u_msg/n97 ), .A2(\u_msg/n316 ), 
        .A3(\u_msg/n314 ), .B(\u_msg/n479 ), .C(\u_msg/n493 ), .Y(\u_msg/n502 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U756  ( .A1(\u_msg/n106 ), .A2(\u_msg/n814 ), 
        .B1(\u_msg/n110 ), .B2(\u_msg/n815 ), .C(\u_msg/n502 ), .Y(
        \u_msg/n752 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U754  ( .A1(\u_msg/n106 ), .A2(\u_msg/n431 ), 
        .B1(\u_msg/n110 ), .B2(\u_msg/n432 ), .C(\u_msg/n499 ), .Y(
        \u_msg/n750 ) );
  OAI331xp33_ASAP7_75t_L \u_msg/U752  ( .A1(\u_msg/n473 ), .A2(reg_rdata[30]), 
        .A3(reg_rdata[29]), .B1(\u_msg/n474 ), .B2(reg_rdata[28]), .B3(
        \u_msg/n310 ), .C1(\u_msg/n494 ), .Y(\u_msg/n492 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U751  ( .A1(\u_msg/n106 ), .A2(\u_msg/n748 ), 
        .B1(\u_msg/n110 ), .B2(\u_msg/n751 ), .C(\u_msg/n491 ), .Y(
        \u_msg/n747 ) );
  AND2x2_ASAP7_75t_L \u_msg/U749  ( .A(reg_rdata[31]), .B(\u_msg/n473 ), .Y(
        \u_msg/n485 ) );
  OAI322xp33_ASAP7_75t_L \u_msg/U746  ( .A1(\u_msg/n482 ), .A2(reg_rdata[29]), 
        .A3(\u_msg/n474 ), .B1(\u_msg/n106 ), .B2(\u_msg/n815 ), .C1(
        \u_msg/n110 ), .C2(\u_msg/n816 ), .Y(\u_msg/n741 ) );
  AO21x1_ASAP7_75t_L \u_msg/U744  ( .A1(\u_msg/n97 ), .A2(\u_msg/n477 ), .B(
        \u_msg/n481 ), .Y(\u_msg/n480 ) );
  OAI221xp5_ASAP7_75t_L \u_msg/U741  ( .A1(\u_msg/n106 ), .A2(\u_msg/n432 ), 
        .B1(\u_msg/n110 ), .B2(\u_msg/n433 ), .C(\u_msg/n476 ), .Y(
        \u_msg/n737 ) );
  OAI31xp33_ASAP7_75t_L \u_msg/U739  ( .A1(\u_msg/n470 ), .A2(\u_msg/n471 ), 
        .A3(\u_msg/n472 ), .B(\u_msg/n370 ), .Y(\u_msg/n469 ) );
  OA211x2_ASAP7_75t_L \u_msg/U738  ( .A1(\u_msg/n648 ), .A2(\u_msg/n468 ), .B(
        \u_msg/n356 ), .C(\u_msg/n469 ), .Y(\u_msg/n467 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U495  ( .A(\u_msg/n643 ), .B(\u_msg/n620 ), .Y(
        \u_msg/n572 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U494  ( .A(\u_msg/n727 ), .B(\u_msg/n730 ), .Y(
        \u_msg/n642 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U492  ( .A(\u_msg/n730 ), .B(\u_msg/n721 ), .Y(
        \u_msg/n487 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U491  ( .A(\u_msg/n642 ), .B(\u_msg/n487 ), .Y(
        \u_msg/n663 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U490  ( .A(\u_msg/n728 ), .B(\u_msg/n727 ), .Y(
        \u_msg/n641 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U489  ( .A(\u_msg/n360 ), .B(\u_msg/n641 ), .Y(
        \u_msg/n543 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U486  ( .A(\u_msg/n729 ), .B(\u_msg/n88 ), .Y(
        \u_msg/N967 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U485  ( .A(\u_msg/n728 ), .B(\u_msg/n721 ), .Y(
        \u_msg/n691 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U481  ( .A(\u_msg/N226 ), .B(\u_msg/n688 ), .Y(
        \u_msg/n709 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U478  ( .A(\u_msg/n369 ), .B(\u_msg/n723 ), .Y(
        \u_msg/n704 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U477  ( .A(\u_msg/n698 ), .B(\u_msg/n100 ), .Y(
        \u_msg/n719 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U476  ( .A(\u_msg/n687 ), .B(\u_msg/n694 ), .Y(
        \u_msg/n464 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U473  ( .A1(\u_msg/n364 ), .A2(\u_msg/n700 ), 
        .B1(\u_msg/n170 ), .B2(\u_msg/n714 ), .Y(\u_msg/n945 ) );
  OAI21xp5_ASAP7_75t_L \u_msg/U472  ( .A1(\u_msg/n370 ), .A2(\u_msg/n713 ), 
        .B(\u_msg/n140 ), .Y(\u_msg/n466 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U469  ( .A(\u_msg/n642 ), .B(\u_msg/n643 ), .Y(
        \u_msg/n635 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U468  ( .A(\u_msg/n357 ), .B(\u_msg/n366 ), .Y(
        \u_msg/n489 ) );
  OAI21xp5_ASAP7_75t_L \u_msg/U467  ( .A1(\u_msg/n468 ), .A2(\u_msg/n371 ), 
        .B(\u_msg/n356 ), .Y(\u_msg/n711 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U465  ( .A1(\u_msg/n170 ), .A2(\u_msg/n710 ), 
        .B1(\u_msg/n372 ), .B2(\u_msg/n700 ), .Y(\u_msg/n943 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U463  ( .A1(\u_msg/n199 ), .A2(\u_msg/n707 ), 
        .B1(\u_msg/n194 ), .B2(\u_msg/n397 ), .Y(\u_msg/n942 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U462  ( .A1(\u_msg/n201 ), .A2(\u_msg/n707 ), 
        .B1(\u_msg/n194 ), .B2(\u_msg/n395 ), .Y(\u_msg/n940 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U461  ( .A1(\u_msg/n164 ), .A2(\u_msg/n707 ), 
        .B1(\u_msg/n194 ), .B2(\u_msg/n393 ), .Y(\u_msg/n939 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U460  ( .A1(\u_msg/n202 ), .A2(\u_msg/n707 ), 
        .B1(\u_msg/n194 ), .B2(\u_msg/n391 ), .Y(\u_msg/n937 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U459  ( .A1(\u_msg/n397 ), .A2(\u_msg/n707 ), 
        .B1(\u_msg/n194 ), .B2(\u_msg/n398 ), .Y(\u_msg/n934 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U458  ( .A1(\u_msg/n395 ), .A2(\u_msg/n707 ), 
        .B1(\u_msg/n194 ), .B2(\u_msg/n396 ), .Y(\u_msg/n932 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U457  ( .A1(\u_msg/n393 ), .A2(\u_msg/n707 ), 
        .B1(\u_msg/n194 ), .B2(\u_msg/n394 ), .Y(\u_msg/n931 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U456  ( .A1(\u_msg/n391 ), .A2(\u_msg/n707 ), 
        .B1(\u_msg/n194 ), .B2(\u_msg/n392 ), .Y(\u_msg/n929 ) );
  OAI21xp5_ASAP7_75t_L \u_msg/U455  ( .A1(\u_msg/n705 ), .A2(\u_msg/n684 ), 
        .B(\u_msg/n685 ), .Y(\u_msg/n695 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U454  ( .A(\u_msg/n695 ), .B(\u_msg/n704 ), .Y(
        \u_msg/n703 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U452  ( .A1(\u_msg/n373 ), .A2(\u_msg/n700 ), 
        .B1(\u_msg/n170 ), .B2(\u_msg/n702 ), .Y(\u_msg/n926 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U449  ( .A1(\u_msg/n699 ), .A2(\u_msg/n170 ), 
        .B1(\u_msg/n374 ), .B2(\u_msg/n700 ), .Y(\u_msg/n925 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U447  ( .A1(\u_msg/N967 ), .A2(\u_msg/n441 ), 
        .B1(\u_msg/n304 ), .B2(\u_msg/n697 ), .Y(\u_msg/n923 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U446  ( .A(\u_msg/n487 ), .B(\u_msg/n643 ), .Y(
        \u_msg/n478 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U444  ( .A1(\u_msg/N967 ), .A2(\u_msg/n371 ), 
        .B1(\u_msg/n304 ), .B2(\u_msg/n696 ), .Y(\u_msg/n922 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U443  ( .A1(\u_msg/N967 ), .A2(\u_msg/n389 ), 
        .B1(\u_msg/n304 ), .B2(\u_msg/n620 ), .Y(\u_msg/n921 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U437  ( .A(rx_data[6]), .B(\u_msg/n164 ), .Y(
        \u_msg/n675 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U433  ( .A(\u_msg/n101 ), .B(\u_msg/n362 ), .Y(
        \u_msg/n674 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U432  ( .A1(\u_msg/n101 ), .A2(\u_msg/n402 ), 
        .B1(\u_msg/n670 ), .B2(\u_msg/n674 ), .Y(\u_msg/n915 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U430  ( .A1(\u_msg/n101 ), .A2(\u_msg/n401 ), 
        .B1(\u_msg/n669 ), .B2(\u_msg/n674 ), .Y(\u_msg/n914 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U428  ( .A1(\u_msg/n101 ), .A2(\u_msg/n400 ), 
        .B1(\u_msg/n668 ), .B2(\u_msg/n674 ), .Y(\u_msg/n913 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U427  ( .A1(\u_msg/n101 ), .A2(\u_msg/n399 ), 
        .B1(\u_msg/n667 ), .B2(\u_msg/n674 ), .Y(\u_msg/n912 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U426  ( .A1(\u_msg/n183 ), .A2(\u_msg/n415 ), 
        .B1(\u_msg/n670 ), .B2(\u_msg/n666 ), .Y(\u_msg/n883 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U425  ( .A1(\u_msg/n183 ), .A2(\u_msg/n411 ), 
        .B1(\u_msg/n669 ), .B2(\u_msg/n666 ), .Y(\u_msg/n882 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U424  ( .A1(\u_msg/n183 ), .A2(\u_msg/n407 ), 
        .B1(\u_msg/n668 ), .B2(\u_msg/n666 ), .Y(\u_msg/n881 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U423  ( .A1(\u_msg/n183 ), .A2(\u_msg/n403 ), 
        .B1(\u_msg/n667 ), .B2(\u_msg/n666 ), .Y(\u_msg/n880 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U422  ( .A1(\u_msg/n183 ), .A2(\u_msg/n412 ), 
        .B1(\u_msg/n666 ), .B2(\u_msg/n411 ), .Y(\u_msg/n879 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U421  ( .A1(\u_msg/n183 ), .A2(\u_msg/n416 ), 
        .B1(\u_msg/n666 ), .B2(\u_msg/n415 ), .Y(\u_msg/n878 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U420  ( .A1(\u_msg/n183 ), .A2(\u_msg/n408 ), 
        .B1(\u_msg/n666 ), .B2(\u_msg/n407 ), .Y(\u_msg/n877 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U419  ( .A1(\u_msg/n183 ), .A2(\u_msg/n404 ), 
        .B1(\u_msg/n666 ), .B2(\u_msg/n403 ), .Y(\u_msg/n876 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U418  ( .A1(\u_msg/n183 ), .A2(\u_msg/n413 ), 
        .B1(\u_msg/n666 ), .B2(\u_msg/n412 ), .Y(\u_msg/n875 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U417  ( .A1(\u_msg/n183 ), .A2(\u_msg/n417 ), 
        .B1(\u_msg/n666 ), .B2(\u_msg/n416 ), .Y(\u_msg/n874 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U416  ( .A1(\u_msg/n183 ), .A2(\u_msg/n409 ), 
        .B1(\u_msg/n666 ), .B2(\u_msg/n408 ), .Y(\u_msg/n873 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U415  ( .A1(\u_msg/n183 ), .A2(\u_msg/n405 ), 
        .B1(\u_msg/n666 ), .B2(\u_msg/n404 ), .Y(\u_msg/n872 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U414  ( .A1(\u_msg/n414 ), .A2(\u_msg/n183 ), 
        .B1(\u_msg/n413 ), .B2(\u_msg/n666 ), .Y(\u_msg/n871 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U413  ( .A1(\u_msg/n418 ), .A2(\u_msg/n183 ), 
        .B1(\u_msg/n417 ), .B2(\u_msg/n666 ), .Y(\u_msg/n870 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U412  ( .A1(\u_msg/n410 ), .A2(\u_msg/n183 ), 
        .B1(\u_msg/n409 ), .B2(\u_msg/n666 ), .Y(\u_msg/n869 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U411  ( .A1(\u_msg/n406 ), .A2(\u_msg/n183 ), 
        .B1(\u_msg/n405 ), .B2(\u_msg/n666 ), .Y(\u_msg/n868 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U409  ( .A(\u_msg/n93 ), .B(\u_msg/n365 ), .Y(
        \u_msg/n659 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U406  ( .A(\u_msg/n357 ), .B(\u_msg/n643 ), .Y(
        \u_msg/n610 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U405  ( .A(\u_msg/n93 ), .B(\u_msg/n663 ), .Y(
        \u_msg/n658 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U404  ( .A(\u_msg/n92 ), .B(\u_msg/n478 ), .Y(
        \u_msg/n657 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U403  ( .A(\u_msg/n360 ), .B(\u_msg/n643 ), .Y(
        \u_msg/n639 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U402  ( .A(\u_msg/n92 ), .B(\u_msg/n639 ), .Y(
        \u_msg/n649 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U401  ( .A(\u_msg/n92 ), .B(\u_msg/n489 ), .Y(
        \u_msg/n650 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U400  ( .A(\u_msg/n92 ), .B(\u_msg/n368 ), .Y(
        \u_msg/n653 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U399  ( .A(\u_msg/n92 ), .B(\u_msg/n635 ), .Y(
        \u_msg/n656 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U398  ( .A1(\u_msg/n90 ), .A2(\u_msg/n661 ), 
        .B1(\u_msg/TxMsgBuf [37]), .B2(\u_msg/n647 ), .Y(\u_msg/n660 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U397  ( .A1(\u_msg/n90 ), .A2(\u_msg/n443 ), 
        .B1(\u_msg/n103 ), .B2(\u_msg/n442 ), .Y(\u_msg/n828 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U396  ( .A1(\u_msg/n90 ), .A2(\u_msg/n795 ), 
        .B1(\u_msg/n103 ), .B2(\u_msg/n787 ), .Y(\u_msg/n827 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U391  ( .A(\u_msg/n110 ), .B(\u_msg/n610 ), .Y(
        \u_msg/n636 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U390  ( .A(\u_msg/n370 ), .B(\u_msg/n110 ), .Y(
        \u_msg/n482 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U389  ( .A1(\u_msg/N812 ), .A2(\u_msg/n108 ), 
        .B1(\u_msg/TxMsgSize [3]), .B2(\u_msg/n466 ), .Y(\u_msg/n646 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U388  ( .A1(\u_msg/n110 ), .A2(\u_msg/n478 ), 
        .B1(\u_msg/N811 ), .B2(\u_msg/n108 ), .Y(\u_msg/n645 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U384  ( .A(\u_msg/n642 ), .B(\u_msg/n620 ), .Y(
        \u_msg/n536 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U378  ( .A(reg_rdata[0]), .B(reg_rdata[3]), .Y(
        \u_msg/n631 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U377  ( .A(reg_rdata[3]), .B(\u_msg/n351 ), .Y(
        \u_msg/n622 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U373  ( .A1(\u_msg/n110 ), .A2(\u_msg/n572 ), 
        .B1(\u_msg/n97 ), .B2(\u_msg/n633 ), .Y(\u_msg/n632 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U368  ( .A1(\u_msg/n110 ), .A2(\u_msg/n848 ), 
        .B1(\u_msg/n627 ), .B2(\u_msg/n112 ), .Y(\u_msg/n801 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U365  ( .A1(\u_msg/n110 ), .A2(\u_msg/n446 ), 
        .B1(\u_msg/n623 ), .B2(\u_msg/n111 ), .Y(\u_msg/n800 ) );
  OAI21xp5_ASAP7_75t_L \u_msg/U363  ( .A1(reg_rdata[2]), .A2(reg_rdata[1]), 
        .B(reg_rdata[3]), .Y(\u_msg/n619 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U360  ( .A1(\u_msg/n349 ), .A2(reg_rdata[2]), 
        .B1(\u_msg/n350 ), .B2(reg_rdata[1]), .Y(\u_msg/n617 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U357  ( .A1(\u_msg/n110 ), .A2(\u_msg/n458 ), 
        .B1(\u_msg/n615 ), .B2(\u_msg/n112 ), .Y(\u_msg/n796 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U356  ( .A(reg_rdata[4]), .B(reg_rdata[7]), .Y(
        \u_msg/n600 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U355  ( .A(reg_rdata[7]), .B(\u_msg/n344 ), .Y(
        \u_msg/n601 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U351  ( .A1(\u_msg/n110 ), .A2(\u_msg/n572 ), 
        .B1(\u_msg/n97 ), .B2(\u_msg/n613 ), .Y(\u_msg/n612 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U348  ( .A1(\u_msg/n110 ), .A2(\u_msg/n854 ), 
        .B1(\u_msg/n609 ), .B2(\u_msg/n466 ), .Y(\u_msg/n793 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U345  ( .A1(\u_msg/n110 ), .A2(\u_msg/n447 ), 
        .B1(\u_msg/n606 ), .B2(\u_msg/n109 ), .Y(\u_msg/n792 ) );
  OAI21xp5_ASAP7_75t_L \u_msg/U344  ( .A1(reg_rdata[6]), .A2(reg_rdata[5]), 
        .B(reg_rdata[7]), .Y(\u_msg/n603 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U340  ( .A1(\u_msg/n600 ), .A2(\u_msg/n344 ), 
        .B1(\u_msg/n601 ), .B2(\u_msg/n345 ), .Y(\u_msg/n599 ) );
  OAI21xp5_ASAP7_75t_L \u_msg/U339  ( .A1(\u_msg/n468 ), .A2(\u_msg/n458 ), 
        .B(\u_msg/n366 ), .Y(\u_msg/n596 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U337  ( .A1(\u_msg/n110 ), .A2(\u_msg/n459 ), 
        .B1(\u_msg/n594 ), .B2(\u_msg/n112 ), .Y(\u_msg/n788 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U336  ( .A(reg_rdata[8]), .B(reg_rdata[11]), .Y(
        \u_msg/n587 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U335  ( .A(\u_msg/n338 ), .B(\u_msg/n339 ), .Y(
        \u_msg/n583 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U330  ( .A1(\u_msg/n110 ), .A2(\u_msg/n855 ), 
        .B1(\u_msg/n588 ), .B2(\u_msg/n111 ), .Y(\u_msg/n785 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U329  ( .A1(\u_msg/n110 ), .A2(\u_msg/n448 ), 
        .B1(\u_msg/n585 ), .B2(\u_msg/n466 ), .Y(\u_msg/n784 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U327  ( .A(reg_rdata[11]), .B(\u_msg/n583 ), .Y(
        \u_msg/n581 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U322  ( .A1(\u_msg/n110 ), .A2(\u_msg/n460 ), 
        .B1(\u_msg/n577 ), .B2(\u_msg/n109 ), .Y(\u_msg/n780 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U321  ( .A(reg_rdata[12]), .B(reg_rdata[15]), 
        .Y(\u_msg/n561 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U320  ( .A(reg_rdata[15]), .B(\u_msg/n333 ), .Y(
        \u_msg/n562 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U313  ( .A1(\u_msg/n110 ), .A2(\u_msg/n856 ), 
        .B1(\u_msg/n571 ), .B2(\u_msg/n112 ), .Y(\u_msg/n777 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U310  ( .A1(\u_msg/n110 ), .A2(\u_msg/n449 ), 
        .B1(\u_msg/n568 ), .B2(\u_msg/n111 ), .Y(\u_msg/n776 ) );
  OAI21xp5_ASAP7_75t_L \u_msg/U308  ( .A1(reg_rdata[14]), .A2(reg_rdata[13]), 
        .B(reg_rdata[15]), .Y(\u_msg/n564 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U305  ( .A1(\u_msg/n561 ), .A2(\u_msg/n333 ), 
        .B1(\u_msg/n562 ), .B2(\u_msg/n334 ), .Y(\u_msg/n560 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U304  ( .A1(\u_msg/n110 ), .A2(\u_msg/n461 ), 
        .B1(\u_msg/n556 ), .B2(\u_msg/n466 ), .Y(\u_msg/n772 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U303  ( .A(reg_rdata[16]), .B(reg_rdata[19]), 
        .Y(\u_msg/n552 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U302  ( .A(reg_rdata[19]), .B(\u_msg/n327 ), .Y(
        \u_msg/n544 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U294  ( .A1(\u_msg/n110 ), .A2(\u_msg/n857 ), 
        .B1(\u_msg/n549 ), .B2(\u_msg/n109 ), .Y(\u_msg/n769 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U291  ( .A1(\u_msg/n110 ), .A2(\u_msg/n450 ), 
        .B1(\u_msg/n545 ), .B2(\u_msg/n112 ), .Y(\u_msg/n768 ) );
  OAI21xp5_ASAP7_75t_L \u_msg/U290  ( .A1(reg_rdata[18]), .A2(reg_rdata[17]), 
        .B(reg_rdata[19]), .Y(\u_msg/n540 ) );
  AOI22xp5_ASAP7_75t_L \u_msg/U287  ( .A1(\u_msg/n325 ), .A2(reg_rdata[18]), 
        .B1(\u_msg/n326 ), .B2(reg_rdata[17]), .Y(\u_msg/n538 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U284  ( .A1(\u_msg/n110 ), .A2(\u_msg/n462 ), 
        .B1(\u_msg/n535 ), .B2(\u_msg/n466 ), .Y(\u_msg/n764 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U283  ( .A(reg_rdata[20]), .B(reg_rdata[23]), 
        .Y(\u_msg/n528 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U277  ( .A1(\u_msg/n110 ), .A2(\u_msg/n858 ), 
        .B1(\u_msg/n529 ), .B2(\u_msg/n111 ), .Y(\u_msg/n762 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U276  ( .A(\u_msg/n319 ), .B(reg_rdata[22]), .Y(
        \u_msg/n526 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U275  ( .A1(\u_msg/n110 ), .A2(\u_msg/n451 ), 
        .B1(\u_msg/n525 ), .B2(\u_msg/n109 ), .Y(\u_msg/n761 ) );
  OAI21xp5_ASAP7_75t_L \u_msg/U273  ( .A1(reg_rdata[22]), .A2(reg_rdata[21]), 
        .B(reg_rdata[23]), .Y(\u_msg/n519 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U267  ( .A1(\u_msg/n110 ), .A2(\u_msg/n475 ), 
        .B1(\u_msg/n513 ), .B2(\u_msg/n112 ), .Y(\u_msg/n757 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U266  ( .A(reg_rdata[24]), .B(reg_rdata[27]), 
        .Y(\u_msg/n506 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U265  ( .A(reg_rdata[27]), .B(\u_msg/n315 ), .Y(
        \u_msg/n498 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U259  ( .A1(\u_msg/n110 ), .A2(\u_msg/n860 ), 
        .B1(\u_msg/n507 ), .B2(\u_msg/n112 ), .Y(\u_msg/n754 ) );
  OAI21xp5_ASAP7_75t_L \u_msg/U257  ( .A1(\u_msg/n504 ), .A2(\u_msg/n88 ), .B(
        \u_msg/n356 ), .Y(\u_msg/n496 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U256  ( .A1(\u_msg/n110 ), .A2(\u_msg/n452 ), 
        .B1(\u_msg/n503 ), .B2(\u_msg/n466 ), .Y(\u_msg/n753 ) );
  OAI21xp5_ASAP7_75t_L \u_msg/U255  ( .A1(reg_rdata[26]), .A2(reg_rdata[25]), 
        .B(reg_rdata[27]), .Y(\u_msg/n500 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U251  ( .A1(\u_msg/n110 ), .A2(\u_msg/n648 ), 
        .B1(\u_msg/n495 ), .B2(\u_msg/n109 ), .Y(\u_msg/n749 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U250  ( .A(reg_rdata[28]), .B(reg_rdata[31]), 
        .Y(\u_msg/n473 ) );
  NAND2xp5_ASAP7_75t_L \u_msg/U249  ( .A(reg_rdata[31]), .B(\u_msg/n309 ), .Y(
        \u_msg/n474 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U241  ( .A1(\u_msg/n110 ), .A2(\u_msg/n862 ), 
        .B1(\u_msg/n488 ), .B2(\u_msg/n112 ), .Y(\u_msg/n745 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U238  ( .A1(\u_msg/n110 ), .A2(\u_msg/n453 ), 
        .B1(\u_msg/n483 ), .B2(\u_msg/n466 ), .Y(\u_msg/n743 ) );
  OAI21xp5_ASAP7_75t_L \u_msg/U237  ( .A1(reg_rdata[30]), .A2(reg_rdata[29]), 
        .B(reg_rdata[31]), .Y(\u_msg/n477 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U235  ( .A1(\u_msg/n473 ), .A2(\u_msg/n309 ), 
        .B1(\u_msg/n474 ), .B2(\u_msg/n310 ), .Y(\u_msg/n472 ) );
  OAI22xp5_ASAP7_75t_L \u_msg/U234  ( .A1(\u_msg/n110 ), .A2(\u_msg/n731 ), 
        .B1(\u_msg/n467 ), .B2(\u_msg/n109 ), .Y(\u_msg/n735 ) );
  DFFASRHQNx1_ASAP7_75t_L \u_msg/reg_req_reg  ( .D(\u_msg/n84 ), .CLK(
        \u_msg/n133 ), .SETN(\u_msg/n140 ), .RESETN(\u_msg/n227 ), .QN(reg_req) );
  DFFHQNx1_ASAP7_75t_L \u_msg/tx_data_reg[1]  ( .D(\u_msg/n67 ), .CLK(
        \u_msg/n124 ), .QN(tx_data[1]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[121]  ( .D(\u_msg/n276 ), .CLK(
        \u_msg/n124 ), .QN(\u_msg/TxMsgBuf [121]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[113]  ( .D(\u_msg/n279 ), .CLK(
        \u_msg/n124 ), .QN(\u_msg/TxMsgBuf [113]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[105]  ( .D(\u_msg/n282 ), .CLK(
        \u_msg/n124 ), .QN(\u_msg/TxMsgBuf [105]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[97]  ( .D(\u_msg/n285 ), .CLK(
        \u_msg/n124 ), .QN(\u_msg/TxMsgBuf [97]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[89]  ( .D(\u_msg/n288 ), .CLK(
        \u_msg/n125 ), .QN(\u_msg/TxMsgBuf [89]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[81]  ( .D(\u_msg/n291 ), .CLK(
        \u_msg/n125 ), .QN(\u_msg/TxMsgBuf [81]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[73]  ( .D(\u_msg/n294 ), .CLK(
        \u_msg/n125 ), .QN(\u_msg/TxMsgBuf [73]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[65]  ( .D(\u_msg/n297 ), .CLK(
        \u_msg/n125 ), .QN(\u_msg/TxMsgBuf [65]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[57]  ( .D(\u_msg/n241 ), .CLK(
        \u_msg/n125 ), .QN(\u_msg/TxMsgBuf [57]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[49]  ( .D(\u_msg/n208 ), .CLK(
        \u_msg/n125 ), .QN(\u_msg/TxMsgBuf [49]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[41]  ( .D(\u_msg/n212 ), .CLK(
        \u_msg/n125 ), .QN(\u_msg/TxMsgBuf [41]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[33]  ( .D(\u_msg/n217 ), .CLK(
        \u_msg/n125 ), .QN(\u_msg/TxMsgBuf [33]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[25]  ( .D(\u_msg/n224 ), .CLK(
        \u_msg/n125 ), .QN(\u_msg/TxMsgBuf [25]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[17]  ( .D(\u_msg/n231 ), .CLK(
        \u_msg/n125 ), .QN(\u_msg/TxMsgBuf [17]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[9]  ( .D(\u_msg/n233 ), .CLK(
        \u_msg/n125 ), .QN(\u_msg/TxMsgBuf [9]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/tx_data_reg[3]  ( .D(\u_msg/n68 ), .CLK(
        \u_msg/n125 ), .QN(tx_data[3]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[123]  ( .D(\u_msg/n272 ), .CLK(
        \u_msg/n126 ), .QN(\u_msg/TxMsgBuf [123]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[115]  ( .D(\u_msg/n247 ), .CLK(
        \u_msg/n126 ), .QN(\u_msg/TxMsgBuf [115]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[107]  ( .D(\u_msg/n267 ), .CLK(
        \u_msg/n126 ), .QN(\u_msg/TxMsgBuf [107]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[99]  ( .D(\u_msg/n264 ), .CLK(
        \u_msg/n126 ), .QN(\u_msg/TxMsgBuf [99]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[91]  ( .D(\u_msg/n260 ), .CLK(
        \u_msg/n126 ), .QN(\u_msg/TxMsgBuf [91]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[83]  ( .D(\u_msg/n242 ), .CLK(
        \u_msg/n126 ), .QN(\u_msg/TxMsgBuf [83]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[75]  ( .D(\u_msg/n253 ), .CLK(
        \u_msg/n126 ), .QN(\u_msg/TxMsgBuf [75]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[67]  ( .D(\u_msg/n251 ), .CLK(
        \u_msg/n126 ), .QN(\u_msg/TxMsgBuf [67]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[59]  ( .D(\u_msg/n248 ), .CLK(
        \u_msg/n126 ), .QN(\u_msg/TxMsgBuf [59]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[51]  ( .D(\u_msg/n207 ), .CLK(
        \u_msg/n126 ), .QN(\u_msg/TxMsgBuf [51]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[43]  ( .D(\u_msg/n234 ), .CLK(
        \u_msg/n126 ), .QN(\u_msg/TxMsgBuf [43]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[35]  ( .D(\u_msg/n215 ), .CLK(
        \u_msg/n126 ), .QN(\u_msg/TxMsgBuf [35]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[27]  ( .D(\u_msg/n222 ), .CLK(
        \u_msg/n127 ), .QN(\u_msg/TxMsgBuf [27]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[19]  ( .D(\u_msg/n229 ), .CLK(
        \u_msg/n127 ), .QN(\u_msg/TxMsgBuf [19]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[11]  ( .D(\u_msg/n232 ), .CLK(
        \u_msg/n127 ), .QN(\u_msg/TxMsgBuf [11]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/tx_data_reg[0]  ( .D(\u_msg/n69 ), .CLK(
        \u_msg/n127 ), .QN(tx_data[0]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[120]  ( .D(\u_msg/n246 ), .CLK(
        \u_msg/n127 ), .QN(\u_msg/TxMsgBuf [120]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[112]  ( .D(\u_msg/n270 ), .CLK(
        \u_msg/n127 ), .QN(\u_msg/TxMsgBuf [112]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[104]  ( .D(\u_msg/n243 ), .CLK(
        \u_msg/n127 ), .QN(\u_msg/TxMsgBuf [104]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[96]  ( .D(\u_msg/n263 ), .CLK(
        \u_msg/n127 ), .QN(\u_msg/TxMsgBuf [96]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[88]  ( .D(\u_msg/n259 ), .CLK(
        \u_msg/n127 ), .QN(\u_msg/TxMsgBuf [88]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[80]  ( .D(\u_msg/n256 ), .CLK(
        \u_msg/n127 ), .QN(\u_msg/TxMsgBuf [80]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[72]  ( .D(\u_msg/n252 ), .CLK(
        \u_msg/n127 ), .QN(\u_msg/TxMsgBuf [72]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[64]  ( .D(\u_msg/n250 ), .CLK(
        \u_msg/n127 ), .QN(\u_msg/TxMsgBuf [64]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[56]  ( .D(\u_msg/n29 ), .CLK(
        \u_msg/n128 ), .QN(\u_msg/TxMsgBuf [56]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[48]  ( .D(\u_msg/n17 ), .CLK(
        \u_msg/n128 ), .QN(\u_msg/TxMsgBuf [48]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[40]  ( .D(\u_msg/n213 ), .CLK(
        \u_msg/n128 ), .QN(\u_msg/TxMsgBuf [40]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[32]  ( .D(\u_msg/n218 ), .CLK(
        \u_msg/n128 ), .QN(\u_msg/TxMsgBuf [32]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[24]  ( .D(\u_msg/n225 ), .CLK(
        \u_msg/n128 ), .QN(\u_msg/TxMsgBuf [24]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/tx_data_reg[6]  ( .D(\u_msg/n70 ), .CLK(
        \u_msg/n128 ), .QN(tx_data[6]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[126]  ( .D(\u_msg/n274 ), .CLK(
        \u_msg/n128 ), .QN(\u_msg/TxMsgBuf [126]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[118]  ( .D(\u_msg/n277 ), .CLK(
        \u_msg/n128 ), .QN(\u_msg/TxMsgBuf [118]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[110]  ( .D(\u_msg/n280 ), .CLK(
        \u_msg/n128 ), .QN(\u_msg/TxMsgBuf [110]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[102]  ( .D(\u_msg/n283 ), .CLK(
        \u_msg/n128 ), .QN(\u_msg/TxMsgBuf [102]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[94]  ( .D(\u_msg/n286 ), .CLK(
        \u_msg/n128 ), .QN(\u_msg/TxMsgBuf [94]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[86]  ( .D(\u_msg/n289 ), .CLK(
        \u_msg/n129 ), .QN(\u_msg/TxMsgBuf [86]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[78]  ( .D(\u_msg/n292 ), .CLK(
        \u_msg/n129 ), .QN(\u_msg/TxMsgBuf [78]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[70]  ( .D(\u_msg/n295 ), .CLK(
        \u_msg/n129 ), .QN(\u_msg/TxMsgBuf [70]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[62]  ( .D(\u_msg/n19 ), .CLK(
        \u_msg/n129 ), .QN(\u_msg/TxMsgBuf [62]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[54]  ( .D(\u_msg/n204 ), .CLK(
        \u_msg/n129 ), .QN(\u_msg/TxMsgBuf [54]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[46]  ( .D(\u_msg/n209 ), .CLK(
        \u_msg/n129 ), .QN(\u_msg/TxMsgBuf [46]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[38]  ( .D(\u_msg/n214 ), .CLK(
        \u_msg/n129 ), .QN(\u_msg/TxMsgBuf [38]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[30]  ( .D(\u_msg/n219 ), .CLK(
        \u_msg/n129 ), .QN(\u_msg/TxMsgBuf [30]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/tx_data_reg[2]  ( .D(\u_msg/n71 ), .CLK(
        \u_msg/n129 ), .QN(tx_data[2]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[122]  ( .D(\u_msg/n275 ), .CLK(
        \u_msg/n129 ), .QN(\u_msg/TxMsgBuf [122]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[114]  ( .D(\u_msg/n278 ), .CLK(
        \u_msg/n129 ), .QN(\u_msg/TxMsgBuf [114]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[106]  ( .D(\u_msg/n281 ), .CLK(
        \u_msg/n130 ), .QN(\u_msg/TxMsgBuf [106]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[98]  ( .D(\u_msg/n284 ), .CLK(
        \u_msg/n130 ), .QN(\u_msg/TxMsgBuf [98]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[90]  ( .D(\u_msg/n287 ), .CLK(
        \u_msg/n130 ), .QN(\u_msg/TxMsgBuf [90]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[82]  ( .D(\u_msg/n290 ), .CLK(
        \u_msg/n130 ), .QN(\u_msg/TxMsgBuf [82]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[74]  ( .D(\u_msg/n293 ), .CLK(
        \u_msg/n130 ), .QN(\u_msg/TxMsgBuf [74]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[66]  ( .D(\u_msg/n296 ), .CLK(
        \u_msg/n130 ), .QN(\u_msg/TxMsgBuf [66]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[58]  ( .D(\u_msg/n244 ), .CLK(
        \u_msg/n130 ), .QN(\u_msg/TxMsgBuf [58]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[50]  ( .D(\u_msg/n2 ), .CLK(
        \u_msg/n130 ), .QN(\u_msg/TxMsgBuf [50]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[42]  ( .D(\u_msg/n235 ), .CLK(
        \u_msg/n130 ), .QN(\u_msg/TxMsgBuf [42]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[34]  ( .D(\u_msg/n216 ), .CLK(
        \u_msg/n130 ), .QN(\u_msg/TxMsgBuf [34]) );
  DFFASRHQNx1_ASAP7_75t_L \u_msg/NextState_reg[0]  ( .D(\u_msg/n303 ), .CLK(
        \u_msg/n133 ), .SETN(\u_msg/n140 ), .RESETN(\u_msg/n227 ), .QN(
        \u_msg/NextState [0]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/tx_data_reg[4]  ( .D(\u_msg/n72 ), .CLK(
        \u_msg/n130 ), .QN(tx_data[4]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[124]  ( .D(\u_msg/n30 ), .CLK(
        \u_msg/n130 ), .QN(\u_msg/TxMsgBuf [124]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[116]  ( .D(\u_msg/n20 ), .CLK(
        \u_msg/n131 ), .QN(\u_msg/TxMsgBuf [116]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[108]  ( .D(\u_msg/n268 ), .CLK(
        \u_msg/n131 ), .QN(\u_msg/TxMsgBuf [108]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[100]  ( .D(\u_msg/n265 ), .CLK(
        \u_msg/n131 ), .QN(\u_msg/TxMsgBuf [100]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[92]  ( .D(\u_msg/n261 ), .CLK(
        \u_msg/n131 ), .QN(\u_msg/TxMsgBuf [92]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[84]  ( .D(\u_msg/n257 ), .CLK(
        \u_msg/n131 ), .QN(\u_msg/TxMsgBuf [84]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[76]  ( .D(\u_msg/n254 ), .CLK(
        \u_msg/n131 ), .QN(\u_msg/TxMsgBuf [76]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[68]  ( .D(\u_msg/n21 ), .CLK(
        \u_msg/n129 ), .QN(\u_msg/TxMsgBuf [68]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[60]  ( .D(\u_msg/n31 ), .CLK(
        \u_msg/n131 ), .QN(\u_msg/TxMsgBuf [60]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[52]  ( .D(\u_msg/n206 ), .CLK(
        \u_msg/n131 ), .QN(\u_msg/TxMsgBuf [52]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/tx_data_reg[5]  ( .D(\u_msg/n73 ), .CLK(
        \u_msg/n131 ), .QN(tx_data[5]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[125]  ( .D(\u_msg/n273 ), .CLK(
        \u_msg/n131 ), .QN(\u_msg/TxMsgBuf [125]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[117]  ( .D(\u_msg/n271 ), .CLK(
        \u_msg/n132 ), .QN(\u_msg/TxMsgBuf [117]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[109]  ( .D(\u_msg/n269 ), .CLK(
        \u_msg/n131 ), .QN(\u_msg/TxMsgBuf [109]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[101]  ( .D(\u_msg/n266 ), .CLK(
        \u_msg/n132 ), .QN(\u_msg/TxMsgBuf [101]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[93]  ( .D(\u_msg/n262 ), .CLK(
        \u_msg/n131 ), .QN(\u_msg/TxMsgBuf [93]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[85]  ( .D(\u_msg/n258 ), .CLK(
        \u_msg/n132 ), .QN(\u_msg/TxMsgBuf [85]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[77]  ( .D(\u_msg/n255 ), .CLK(
        \u_msg/n132 ), .QN(\u_msg/TxMsgBuf [77]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[69]  ( .D(\u_msg/n245 ), .CLK(
        \u_msg/n132 ), .QN(\u_msg/TxMsgBuf [69]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[61]  ( .D(\u_msg/n249 ), .CLK(
        \u_msg/n132 ), .QN(\u_msg/TxMsgBuf [61]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[53]  ( .D(\u_msg/n205 ), .CLK(
        \u_msg/n132 ), .QN(\u_msg/TxMsgBuf [53]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[45]  ( .D(\u_msg/n210 ), .CLK(
        \u_msg/n132 ), .QN(\u_msg/TxMsgBuf [45]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[37]  ( .D(\u_msg/n5 ), .CLK(
        \u_msg/n132 ), .QN(\u_msg/TxMsgBuf [37]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[29]  ( .D(\u_msg/n220 ), .CLK(
        \u_msg/n132 ), .QN(\u_msg/TxMsgBuf [29]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[21]  ( .D(\u_msg/n226 ), .CLK(
        \u_msg/n132 ), .QN(\u_msg/TxMsgBuf [21]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[13]  ( .D(\u_msg/n3 ), .CLK(
        \u_msg/n133 ), .QN(\u_msg/TxMsgBuf [13]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_addr_reg[13]  ( .D(\u_msg/n173 ), .CLK(
        \u_msg/n132 ), .QN(\u_msg/reg_addr[13] ) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_addr_reg[9]  ( .D(\u_msg/n177 ), .CLK(
        \u_msg/n133 ), .QN(\u_msg/reg_addr[9] ) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_addr_reg[5]  ( .D(\u_msg/n181 ), .CLK(
        \u_msg/n120 ), .QN(reg_addr[5]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_addr_reg[1]  ( .D(\u_msg/n160 ), .CLK(
        \u_msg/n116 ), .QN(\u_msg/reg_addr[1] ) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_addr_reg[12]  ( .D(\u_msg/n174 ), .CLK(
        \u_msg/n116 ), .QN(\u_msg/reg_addr[12] ) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_addr_reg[8]  ( .D(\u_msg/n178 ), .CLK(
        \u_msg/n116 ), .QN(\u_msg/reg_addr[8] ) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_addr_reg[4]  ( .D(\u_msg/n182 ), .CLK(
        \u_msg/n116 ), .QN(reg_addr[4]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_addr_reg[0]  ( .D(\u_msg/n158 ), .CLK(
        \u_msg/n116 ), .QN(\u_msg/reg_addr[0] ) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_addr_reg[14]  ( .D(\u_msg/n172 ), .CLK(
        \u_msg/n116 ), .QN(\u_msg/reg_addr[14] ) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_addr_reg[10]  ( .D(\u_msg/n176 ), .CLK(
        \u_msg/n116 ), .QN(\u_msg/reg_addr[10] ) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_addr_reg[6]  ( .D(\u_msg/n180 ), .CLK(
        \u_msg/n116 ), .QN(\u_msg/reg_addr[6] ) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_addr_reg[2]  ( .D(\u_msg/n154 ), .CLK(
        \u_msg/n116 ), .QN(reg_addr[2]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_addr_reg[15]  ( .D(\u_msg/n171 ), .CLK(
        \u_msg/n116 ), .QN(\u_msg/reg_addr[15] ) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_addr_reg[11]  ( .D(\u_msg/n175 ), .CLK(
        \u_msg/n116 ), .QN(\u_msg/reg_addr[11] ) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_addr_reg[7]  ( .D(\u_msg/n179 ), .CLK(
        \u_msg/n117 ), .QN(\u_msg/reg_addr[7] ) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_addr_reg[3]  ( .D(\u_msg/n156 ), .CLK(
        \u_msg/n117 ), .QN(reg_addr[3]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_wdata_reg[29]  ( .D(\u_msg/n75 ), .CLK(
        \u_msg/n117 ), .QN(reg_wdata[29]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_wdata_reg[25]  ( .D(\u_msg/n43 ), .CLK(
        \u_msg/n117 ), .QN(reg_wdata[25]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_wdata_reg[21]  ( .D(\u_msg/n44 ), .CLK(
        \u_msg/n117 ), .QN(reg_wdata[21]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_wdata_reg[17]  ( .D(\u_msg/n45 ), .CLK(
        \u_msg/n117 ), .QN(reg_wdata[17]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_wdata_reg[13]  ( .D(\u_msg/n46 ), .CLK(
        \u_msg/n117 ), .QN(reg_wdata[13]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_wdata_reg[9]  ( .D(\u_msg/n47 ), .CLK(
        \u_msg/n117 ), .QN(reg_wdata[9]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_wdata_reg[5]  ( .D(\u_msg/n48 ), .CLK(
        \u_msg/n117 ), .QN(reg_wdata[5]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_wdata_reg[1]  ( .D(\u_msg/n159 ), .CLK(
        \u_msg/n117 ), .QN(reg_wdata[1]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_wdata_reg[28]  ( .D(\u_msg/n76 ), .CLK(
        \u_msg/n117 ), .QN(reg_wdata[28]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_wdata_reg[24]  ( .D(\u_msg/n49 ), .CLK(
        \u_msg/n117 ), .QN(reg_wdata[24]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_wdata_reg[20]  ( .D(\u_msg/n50 ), .CLK(
        \u_msg/n118 ), .QN(reg_wdata[20]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_wdata_reg[16]  ( .D(\u_msg/n51 ), .CLK(
        \u_msg/n118 ), .QN(reg_wdata[16]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_wdata_reg[12]  ( .D(\u_msg/n52 ), .CLK(
        \u_msg/n118 ), .QN(reg_wdata[12]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_wdata_reg[8]  ( .D(\u_msg/n53 ), .CLK(
        \u_msg/n118 ), .QN(reg_wdata[8]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_wdata_reg[4]  ( .D(\u_msg/n54 ), .CLK(
        \u_msg/n118 ), .QN(reg_wdata[4]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_wdata_reg[0]  ( .D(\u_msg/n157 ), .CLK(
        \u_msg/n118 ), .QN(reg_wdata[0]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_wdata_reg[30]  ( .D(\u_msg/n77 ), .CLK(
        \u_msg/n118 ), .QN(reg_wdata[30]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_wdata_reg[26]  ( .D(\u_msg/n55 ), .CLK(
        \u_msg/n118 ), .QN(reg_wdata[26]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_wdata_reg[22]  ( .D(\u_msg/n56 ), .CLK(
        \u_msg/n118 ), .QN(reg_wdata[22]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_wdata_reg[18]  ( .D(\u_msg/n57 ), .CLK(
        \u_msg/n118 ), .QN(reg_wdata[18]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_wdata_reg[14]  ( .D(\u_msg/n58 ), .CLK(
        \u_msg/n118 ), .QN(reg_wdata[14]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_wdata_reg[10]  ( .D(\u_msg/n59 ), .CLK(
        \u_msg/n118 ), .QN(reg_wdata[10]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_wdata_reg[6]  ( .D(\u_msg/n60 ), .CLK(
        \u_msg/n119 ), .QN(reg_wdata[6]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_wdata_reg[2]  ( .D(\u_msg/n153 ), .CLK(
        \u_msg/n119 ), .QN(reg_wdata[2]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_wdata_reg[31]  ( .D(\u_msg/n78 ), .CLK(
        \u_msg/n119 ), .QN(reg_wdata[31]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_wdata_reg[27]  ( .D(\u_msg/n61 ), .CLK(
        \u_msg/n119 ), .QN(reg_wdata[27]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_wdata_reg[23]  ( .D(\u_msg/n62 ), .CLK(
        \u_msg/n119 ), .QN(reg_wdata[23]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_wdata_reg[19]  ( .D(\u_msg/n63 ), .CLK(
        \u_msg/n119 ), .QN(reg_wdata[19]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_wdata_reg[15]  ( .D(\u_msg/n64 ), .CLK(
        \u_msg/n119 ), .QN(reg_wdata[15]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_wdata_reg[11]  ( .D(\u_msg/n65 ), .CLK(
        \u_msg/n119 ), .QN(reg_wdata[11]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_wdata_reg[7]  ( .D(\u_msg/n66 ), .CLK(
        \u_msg/n119 ), .QN(reg_wdata[7]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_wdata_reg[3]  ( .D(\u_msg/n155 ), .CLK(
        \u_msg/n119 ), .QN(reg_wdata[3]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/cmd_reg[8]  ( .D(\u_msg/n190 ), .CLK(
        \u_msg/n119 ), .QN(\u_msg/cmd [8]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/cmd_reg[0]  ( .D(\u_msg/n193 ), .CLK(
        \u_msg/n119 ), .QN(\u_msg/cmd [0]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/cmd_reg[10]  ( .D(\u_msg/n189 ), .CLK(
        \u_msg/n120 ), .QN(\u_msg/cmd [10]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/cmd_reg[2]  ( .D(\u_msg/n192 ), .CLK(
        \u_msg/n120 ), .QN(\u_msg/cmd [2]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/cmd_reg[11]  ( .D(\u_msg/n188 ), .CLK(
        \u_msg/n120 ), .QN(\u_msg/cmd [11]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/cmd_reg[3]  ( .D(\u_msg/n163 ), .CLK(
        \u_msg/n120 ), .QN(\u_msg/cmd [3]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/cmd_reg[13]  ( .D(\u_msg/n187 ), .CLK(
        \u_msg/n120 ), .QN(\u_msg/cmd [13]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/cmd_reg[5]  ( .D(\u_msg/n191 ), .CLK(
        \u_msg/n120 ), .QN(\u_msg/cmd [5]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/cmd_reg[15]  ( .D(\u_msg/n9 ), .CLK(\u_msg/n120 ), .QN(\u_msg/cmd [15]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/cmd_reg[14]  ( .D(\u_msg/n10 ), .CLK(
        \u_msg/n120 ), .QN(\u_msg/cmd [14]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/cmd_reg[12]  ( .D(\u_msg/n11 ), .CLK(
        \u_msg/n120 ), .QN(\u_msg/cmd [12]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/cmd_reg[9]  ( .D(\u_msg/n12 ), .CLK(\u_msg/n120 ), .QN(\u_msg/cmd [9]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/cmd_reg[7]  ( .D(\u_msg/n13 ), .CLK(\u_msg/n128 ), .QN(\u_msg/cmd [7]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/cmd_reg[6]  ( .D(\u_msg/n14 ), .CLK(\u_msg/n120 ), .QN(\u_msg/cmd [6]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/cmd_reg[4]  ( .D(\u_msg/n15 ), .CLK(\u_msg/n121 ), .QN(\u_msg/cmd [4]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/cmd_reg[1]  ( .D(\u_msg/n16 ), .CLK(\u_msg/n121 ), .QN(\u_msg/cmd [1]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/RxMsgCnt_reg[4]  ( .D(\u_msg/n79 ), .CLK(
        \u_msg/n121 ), .QN(\u_msg/RxMsgCnt [4]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/RxMsgCnt_reg[3]  ( .D(\u_msg/n80 ), .CLK(
        \u_msg/n121 ), .QN(\u_msg/RxMsgCnt [3]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/RxMsgCnt_reg[2]  ( .D(\u_msg/n81 ), .CLK(
        \u_msg/n121 ), .QN(\u_msg/RxMsgCnt [2]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/RxMsgCnt_reg[0]  ( .D(\u_msg/n82 ), .CLK(
        \u_msg/n121 ), .QN(\u_msg/RxMsgCnt [0]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/RxMsgCnt_reg[1]  ( .D(\u_msg/n83 ), .CLK(
        \u_msg/n121 ), .QN(\u_msg/RxMsgCnt [1]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/reg_wr_reg  ( .D(\u_msg/n85 ), .CLK(\u_msg/n121 ), .QN(reg_wr) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgSize_reg[3]  ( .D(\u_msg/n8 ), .CLK(
        \u_msg/n121 ), .QN(\u_msg/TxMsgSize [3]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgSize_reg[1]  ( .D(\u_msg/n41 ), .CLK(
        \u_msg/n121 ), .QN(\u_msg/TxMsgSize [1]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgSize_reg[0]  ( .D(\u_msg/n240 ), .CLK(
        \u_msg/n121 ), .QN(\u_msg/TxMsgSize [0]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgSize_reg[4]  ( .D(\u_msg/n42 ), .CLK(
        \u_msg/n121 ), .QN(\u_msg/TxMsgSize [4]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/tx_data_reg[7]  ( .D(\u_msg/n74 ), .CLK(
        \u_msg/n122 ), .QN(tx_data[7]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[127]  ( .D(\u_msg/n32 ), .CLK(
        \u_msg/n122 ), .QN(\u_msg/TxMsgBuf [127]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[119]  ( .D(\u_msg/n33 ), .CLK(
        \u_msg/n122 ), .QN(\u_msg/TxMsgBuf [119]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[111]  ( .D(\u_msg/n34 ), .CLK(
        \u_msg/n122 ), .QN(\u_msg/TxMsgBuf [111]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[103]  ( .D(\u_msg/n35 ), .CLK(
        \u_msg/n122 ), .QN(\u_msg/TxMsgBuf [103]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[95]  ( .D(\u_msg/n36 ), .CLK(
        \u_msg/n122 ), .QN(\u_msg/TxMsgBuf [95]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[87]  ( .D(\u_msg/n37 ), .CLK(
        \u_msg/n122 ), .QN(\u_msg/TxMsgBuf [87]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[79]  ( .D(\u_msg/n38 ), .CLK(
        \u_msg/n122 ), .QN(\u_msg/TxMsgBuf [79]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[71]  ( .D(\u_msg/n39 ), .CLK(
        \u_msg/n122 ), .QN(\u_msg/TxMsgBuf [71]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[63]  ( .D(\u_msg/n40 ), .CLK(
        \u_msg/n122 ), .QN(\u_msg/TxMsgBuf [63]) );
  DFFASRHQNx1_ASAP7_75t_L \u_msg/NextState_reg[3]  ( .D(\u_msg/n301 ), .CLK(
        \u_msg/n133 ), .SETN(\u_msg/n140 ), .RESETN(\u_msg/n227 ), .QN(
        \u_msg/NextState [3]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[55]  ( .D(\u_msg/n22 ), .CLK(
        \u_msg/n122 ), .QN(\u_msg/TxMsgBuf [55]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[47]  ( .D(\u_msg/n23 ), .CLK(
        \u_msg/n122 ), .QN(\u_msg/TxMsgBuf [47]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[39]  ( .D(\u_msg/n24 ), .CLK(
        \u_msg/n123 ), .QN(\u_msg/TxMsgBuf [39]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[31]  ( .D(\u_msg/n25 ), .CLK(
        \u_msg/n123 ), .QN(\u_msg/TxMsgBuf [31]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[23]  ( .D(\u_msg/n26 ), .CLK(
        \u_msg/n123 ), .QN(\u_msg/TxMsgBuf [23]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[22]  ( .D(\u_msg/n18 ), .CLK(
        \u_msg/n123 ), .QN(\u_msg/TxMsgBuf [22]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[16]  ( .D(\u_msg/n27 ), .CLK(
        \u_msg/n123 ), .QN(\u_msg/TxMsgBuf [16]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[15]  ( .D(\u_msg/n863 ), .CLK(
        \u_msg/n123 ), .QN(\u_msg/TxMsgBuf [15]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[14]  ( .D(\u_msg/n864 ), .CLK(
        \u_msg/n123 ), .QN(\u_msg/TxMsgBuf [14]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[44]  ( .D(\u_msg/n211 ), .CLK(
        \u_msg/n123 ), .QN(\u_msg/TxMsgBuf [44]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[36]  ( .D(\u_msg/n4 ), .CLK(
        \u_msg/n123 ), .QN(\u_msg/TxMsgBuf [36]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[28]  ( .D(\u_msg/n221 ), .CLK(
        \u_msg/n123 ), .QN(\u_msg/TxMsgBuf [28]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[20]  ( .D(\u_msg/n228 ), .CLK(
        \u_msg/n123 ), .QN(\u_msg/TxMsgBuf [20]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[12]  ( .D(\u_msg/n866 ), .CLK(
        \u_msg/n123 ), .QN(\u_msg/TxMsgBuf [12]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[26]  ( .D(\u_msg/n223 ), .CLK(
        \u_msg/n124 ), .QN(\u_msg/TxMsgBuf [26]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[18]  ( .D(\u_msg/n230 ), .CLK(
        \u_msg/n124 ), .QN(\u_msg/TxMsgBuf [18]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[10]  ( .D(\u_msg/n867 ), .CLK(
        \u_msg/n124 ), .QN(\u_msg/TxMsgBuf [10]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[8]  ( .D(\u_msg/n865 ), .CLK(
        \u_msg/n124 ), .QN(\u_msg/TxMsgBuf [8]) );
  DFFASRHQNx1_ASAP7_75t_L \u_msg/tx_data_avail_reg  ( .D(\u_msg/n305 ), .CLK(
        \u_msg/n133 ), .SETN(\u_msg/n140 ), .RESETN(\u_msg/n227 ), .QN(
        tx_data_avail) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[1]  ( .D(\u_msg/n6 ), .CLK(
        \u_msg/n124 ), .QN(\u_msg/TxMsgBuf [1]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[3]  ( .D(\u_msg/n7 ), .CLK(
        \u_msg/n124 ), .QN(\u_msg/TxMsgBuf [3]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgBuf_reg[5]  ( .D(\u_msg/n28 ), .CLK(
        \u_msg/n124 ), .QN(\u_msg/TxMsgBuf [5]) );
  DFFASRHQNx1_ASAP7_75t_L \u_msg/State_reg[3]  ( .D(\u_msg/n166 ), .CLK(
        \u_msg/n133 ), .SETN(\u_msg/n140 ), .RESETN(\u_msg/n227 ), .QN(
        \u_msg/State [3]) );
  DFFASRHQNx1_ASAP7_75t_L \u_msg/State_reg[2]  ( .D(\u_msg/n167 ), .CLK(
        \u_msg/n133 ), .SETN(\u_msg/n140 ), .RESETN(\u_msg/n227 ), .QN(
        \u_msg/State [2]) );
  DFFHQNx1_ASAP7_75t_L \u_msg/TxMsgSize_reg[2]  ( .D(\u_msg/n1 ), .CLK(
        \u_msg/n116 ), .QN(\u_msg/TxMsgSize [2]) );
  DFFASRHQNx1_ASAP7_75t_L \u_msg/State_reg[1]  ( .D(\u_msg/n168 ), .CLK(
        \u_msg/n133 ), .SETN(\u_msg/n140 ), .RESETN(\u_msg/n227 ), .QN(
        \u_msg/State [1]) );
  DFFASRHQNx1_ASAP7_75t_L \u_msg/NextState_reg[1]  ( .D(\u_msg/n302 ), .CLK(
        \u_msg/n133 ), .SETN(\u_msg/n140 ), .RESETN(\u_msg/n227 ), .QN(
        \u_msg/NextState [1]) );
  DFFASRHQNx1_ASAP7_75t_L \u_msg/State_reg[0]  ( .D(\u_msg/n169 ), .CLK(
        \u_msg/n133 ), .SETN(\u_msg/n140 ), .RESETN(\u_msg/n227 ), .QN(
        \u_msg/State [0]) );
endmodule

