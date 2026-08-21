
module tv80 ( nrst_i, clk_i, wbm_adr_o, wbm_tga_o, wbm_dat_i, wbm_dat_o, 
        wbm_cyc_o, wbm_stb_o, wbm_we_o, wbm_ack_i, nmi_req_i, int_req_i, 
        busrq_i, busak_o );
  output [15:0] wbm_adr_o;
  output [1:0] wbm_tga_o;
  input [7:0] wbm_dat_i;
  output [7:0] wbm_dat_o;
  input nrst_i, clk_i, wbm_ack_i, nmi_req_i, int_req_i, busrq_i;
  output wbm_cyc_o, wbm_stb_o, wbm_we_o, busak_o;
  wire   \*Logic0* , wbm_stb_o, wr_n, mreq_n, iorq_n, rd_n, m1_n, wait_n,
         busak_n, n7, n10, n11, n12, n13, \z80_core/n14 , \z80_core/n12 ,
         \z80_core/n10 , \z80_core/n9 , \z80_core/n8 , \z80_core/n7 ,
         \z80_core/n4 , \z80_core/n3 , \z80_core/n35 , \z80_core/n33 ,
         \z80_core/n31 , \z80_core/n29 , \z80_core/n27 , \z80_core/n25 ,
         \z80_core/n23 , \z80_core/n21 , \z80_core/n19 , \z80_core/n17 ,
         \z80_core/n15 , \z80_core/n13 , \z80_core/n11 , \z80_core/n6 ,
         \z80_core/n5 , \z80_core/n2 , \z80_core/n1 , \z80_core/intcycle_n ,
         \z80_core/mcycle[0] , \z80_core/write , \z80_core/no_read ,
         \z80_core/iorq , \z80_core/halt_n , \z80_core/rfsh_n ,
         \z80_core/i_tv80_core/n1218 , \z80_core/i_tv80_core/n1217 ,
         \z80_core/i_tv80_core/n1215 , \z80_core/i_tv80_core/n1213 ,
         \z80_core/i_tv80_core/n1193 , \z80_core/i_tv80_core/n1191 ,
         \z80_core/i_tv80_core/n1189 , \z80_core/i_tv80_core/n1187 ,
         \z80_core/i_tv80_core/n1185 , \z80_core/i_tv80_core/n1183 ,
         \z80_core/i_tv80_core/n1179 , \z80_core/i_tv80_core/n1177 ,
         \z80_core/i_tv80_core/n1175 , \z80_core/i_tv80_core/n1173 ,
         \z80_core/i_tv80_core/n1170 , \z80_core/i_tv80_core/n1168 ,
         \z80_core/i_tv80_core/n1166 , \z80_core/i_tv80_core/n1164 ,
         \z80_core/i_tv80_core/n1162 , \z80_core/i_tv80_core/n1160 ,
         \z80_core/i_tv80_core/n1158 , \z80_core/i_tv80_core/n1156 ,
         \z80_core/i_tv80_core/n1154 , \z80_core/i_tv80_core/n1152 ,
         \z80_core/i_tv80_core/n1150 , \z80_core/i_tv80_core/n1148 ,
         \z80_core/i_tv80_core/n1146 , \z80_core/i_tv80_core/n1144 ,
         \z80_core/i_tv80_core/n1142 , \z80_core/i_tv80_core/n1140 ,
         \z80_core/i_tv80_core/n1138 , \z80_core/i_tv80_core/n1136 ,
         \z80_core/i_tv80_core/n1134 , \z80_core/i_tv80_core/n1132 ,
         \z80_core/i_tv80_core/n1130 , \z80_core/i_tv80_core/n1128 ,
         \z80_core/i_tv80_core/n1126 , \z80_core/i_tv80_core/n1124 ,
         \z80_core/i_tv80_core/n1122 , \z80_core/i_tv80_core/n1120 ,
         \z80_core/i_tv80_core/n1118 , \z80_core/i_tv80_core/n1116 ,
         \z80_core/i_tv80_core/n1114 , \z80_core/i_tv80_core/n1112 ,
         \z80_core/i_tv80_core/n1110 , \z80_core/i_tv80_core/n1108 ,
         \z80_core/i_tv80_core/n1106 , \z80_core/i_tv80_core/n1104 ,
         \z80_core/i_tv80_core/n1099 , \z80_core/i_tv80_core/n1093 ,
         \z80_core/i_tv80_core/n1091 , \z80_core/i_tv80_core/n1089 ,
         \z80_core/i_tv80_core/n1087 , \z80_core/i_tv80_core/n1085 ,
         \z80_core/i_tv80_core/n1083 , \z80_core/i_tv80_core/n1081 ,
         \z80_core/i_tv80_core/n1079 , \z80_core/i_tv80_core/n1077 ,
         \z80_core/i_tv80_core/n1075 , \z80_core/i_tv80_core/n1073 ,
         \z80_core/i_tv80_core/n1071 , \z80_core/i_tv80_core/n1069 ,
         \z80_core/i_tv80_core/n1067 , \z80_core/i_tv80_core/n1065 ,
         \z80_core/i_tv80_core/n1063 , \z80_core/i_tv80_core/n1061 ,
         \z80_core/i_tv80_core/n1059 , \z80_core/i_tv80_core/n1057 ,
         \z80_core/i_tv80_core/n1055 , \z80_core/i_tv80_core/n1053 ,
         \z80_core/i_tv80_core/n1051 , \z80_core/i_tv80_core/n1049 ,
         \z80_core/i_tv80_core/n1047 , \z80_core/i_tv80_core/n1044 ,
         \z80_core/i_tv80_core/n1042 , \z80_core/i_tv80_core/n1040 ,
         \z80_core/i_tv80_core/n1038 , \z80_core/i_tv80_core/n1036 ,
         \z80_core/i_tv80_core/n1034 , \z80_core/i_tv80_core/n1032 ,
         \z80_core/i_tv80_core/n1030 , \z80_core/i_tv80_core/n1028 ,
         \z80_core/i_tv80_core/n1026 , \z80_core/i_tv80_core/n1023 ,
         \z80_core/i_tv80_core/n1021 , \z80_core/i_tv80_core/n1019 ,
         \z80_core/i_tv80_core/n1017 , \z80_core/i_tv80_core/n1015 ,
         \z80_core/i_tv80_core/n1013 , \z80_core/i_tv80_core/n1011 ,
         \z80_core/i_tv80_core/n1009 , \z80_core/i_tv80_core/n1007 ,
         \z80_core/i_tv80_core/n1005 , \z80_core/i_tv80_core/n1003 ,
         \z80_core/i_tv80_core/n1001 , \z80_core/i_tv80_core/n999 ,
         \z80_core/i_tv80_core/n997 , \z80_core/i_tv80_core/n995 ,
         \z80_core/i_tv80_core/n993 , \z80_core/i_tv80_core/n991 ,
         \z80_core/i_tv80_core/n989 , \z80_core/i_tv80_core/n987 ,
         \z80_core/i_tv80_core/n985 , \z80_core/i_tv80_core/n983 ,
         \z80_core/i_tv80_core/n980 , \z80_core/i_tv80_core/n978 ,
         \z80_core/i_tv80_core/n976 , \z80_core/i_tv80_core/n973 ,
         \z80_core/i_tv80_core/n971 , \z80_core/i_tv80_core/n968 ,
         \z80_core/i_tv80_core/n966 , \z80_core/i_tv80_core/n963 ,
         \z80_core/i_tv80_core/n961 , \z80_core/i_tv80_core/n959 ,
         \z80_core/i_tv80_core/n957 , \z80_core/i_tv80_core/n955 ,
         \z80_core/i_tv80_core/n953 , \z80_core/i_tv80_core/n951 ,
         \z80_core/i_tv80_core/n948 , \z80_core/i_tv80_core/n946 ,
         \z80_core/i_tv80_core/n943 , \z80_core/i_tv80_core/n941 ,
         \z80_core/i_tv80_core/n939 , \z80_core/i_tv80_core/n937 ,
         \z80_core/i_tv80_core/n935 , \z80_core/i_tv80_core/n933 ,
         \z80_core/i_tv80_core/n931 , \z80_core/i_tv80_core/n929 ,
         \z80_core/i_tv80_core/n927 , \z80_core/i_tv80_core/n924 ,
         \z80_core/i_tv80_core/n922 , \z80_core/i_tv80_core/n920 ,
         \z80_core/i_tv80_core/n918 , \z80_core/i_tv80_core/n915 ,
         \z80_core/i_tv80_core/n913 , \z80_core/i_tv80_core/n911 ,
         \z80_core/i_tv80_core/n909 , \z80_core/i_tv80_core/n907 ,
         \z80_core/i_tv80_core/n905 , \z80_core/i_tv80_core/n903 ,
         \z80_core/i_tv80_core/n901 , \z80_core/i_tv80_core/n899 ,
         \z80_core/i_tv80_core/n896 , \z80_core/i_tv80_core/n894 ,
         \z80_core/i_tv80_core/n892 , \z80_core/i_tv80_core/n890 ,
         \z80_core/i_tv80_core/n888 , \z80_core/i_tv80_core/n886 ,
         \z80_core/i_tv80_core/n884 , \z80_core/i_tv80_core/n882 ,
         \z80_core/i_tv80_core/n880 , \z80_core/i_tv80_core/n878 ,
         \z80_core/i_tv80_core/n876 , \z80_core/i_tv80_core/n874 ,
         \z80_core/i_tv80_core/n872 , \z80_core/i_tv80_core/n864 ,
         \z80_core/i_tv80_core/n862 , \z80_core/i_tv80_core/n860 ,
         \z80_core/i_tv80_core/n858 , \z80_core/i_tv80_core/n856 ,
         \z80_core/i_tv80_core/n854 , \z80_core/i_tv80_core/n852 ,
         \z80_core/i_tv80_core/n849 , \z80_core/i_tv80_core/n847 ,
         \z80_core/i_tv80_core/n845 , \z80_core/i_tv80_core/n843 ,
         \z80_core/i_tv80_core/n841 , \z80_core/i_tv80_core/n839 ,
         \z80_core/i_tv80_core/n837 , \z80_core/i_tv80_core/n835 ,
         \z80_core/i_tv80_core/n833 , \z80_core/i_tv80_core/n830 ,
         \z80_core/i_tv80_core/n824 , \z80_core/i_tv80_core/n820 ,
         \z80_core/i_tv80_core/n817 , \z80_core/i_tv80_core/n800 ,
         \z80_core/i_tv80_core/n788 , \z80_core/i_tv80_core/n777 ,
         \z80_core/i_tv80_core/n775 , \z80_core/i_tv80_core/n772 ,
         \z80_core/i_tv80_core/n771 , \z80_core/i_tv80_core/n769 ,
         \z80_core/i_tv80_core/n768 , \z80_core/i_tv80_core/n766 ,
         \z80_core/i_tv80_core/n764 , \z80_core/i_tv80_core/n763 ,
         \z80_core/i_tv80_core/n760 , \z80_core/i_tv80_core/n759 ,
         \z80_core/i_tv80_core/n758 , \z80_core/i_tv80_core/n755 ,
         \z80_core/i_tv80_core/n749 , \z80_core/i_tv80_core/n745 ,
         \z80_core/i_tv80_core/n743 , \z80_core/i_tv80_core/n741 ,
         \z80_core/i_tv80_core/n740 , \z80_core/i_tv80_core/n739 ,
         \z80_core/i_tv80_core/n732 , \z80_core/i_tv80_core/n731 ,
         \z80_core/i_tv80_core/n730 , \z80_core/i_tv80_core/n729 ,
         \z80_core/i_tv80_core/n727 , \z80_core/i_tv80_core/n726 ,
         \z80_core/i_tv80_core/n725 , \z80_core/i_tv80_core/n724 ,
         \z80_core/i_tv80_core/n721 , \z80_core/i_tv80_core/n717 ,
         \z80_core/i_tv80_core/n716 , \z80_core/i_tv80_core/n715 ,
         \z80_core/i_tv80_core/n713 , \z80_core/i_tv80_core/n711 ,
         \z80_core/i_tv80_core/n709 , \z80_core/i_tv80_core/n703 ,
         \z80_core/i_tv80_core/n700 , \z80_core/i_tv80_core/n695 ,
         \z80_core/i_tv80_core/n692 , \z80_core/i_tv80_core/n680 ,
         \z80_core/i_tv80_core/n678 , \z80_core/i_tv80_core/n677 ,
         \z80_core/i_tv80_core/n674 , \z80_core/i_tv80_core/n672 ,
         \z80_core/i_tv80_core/n671 , \z80_core/i_tv80_core/n665 ,
         \z80_core/i_tv80_core/n663 , \z80_core/i_tv80_core/n662 ,
         \z80_core/i_tv80_core/n659 , \z80_core/i_tv80_core/n656 ,
         \z80_core/i_tv80_core/n651 , \z80_core/i_tv80_core/n648 ,
         \z80_core/i_tv80_core/n644 , \z80_core/i_tv80_core/n642 ,
         \z80_core/i_tv80_core/n638 , \z80_core/i_tv80_core/n634 ,
         \z80_core/i_tv80_core/n631 , \z80_core/i_tv80_core/n623 ,
         \z80_core/i_tv80_core/n622 , \z80_core/i_tv80_core/n619 ,
         \z80_core/i_tv80_core/n616 , \z80_core/i_tv80_core/n611 ,
         \z80_core/i_tv80_core/n607 , \z80_core/i_tv80_core/n606 ,
         \z80_core/i_tv80_core/n604 , \z80_core/i_tv80_core/n599 ,
         \z80_core/i_tv80_core/n598 , \z80_core/i_tv80_core/n597 ,
         \z80_core/i_tv80_core/n592 , \z80_core/i_tv80_core/n590 ,
         \z80_core/i_tv80_core/n586 , \z80_core/i_tv80_core/n585 ,
         \z80_core/i_tv80_core/n584 , \z80_core/i_tv80_core/n581 ,
         \z80_core/i_tv80_core/n578 , \z80_core/i_tv80_core/n572 ,
         \z80_core/i_tv80_core/n570 , \z80_core/i_tv80_core/n565 ,
         \z80_core/i_tv80_core/n564 , \z80_core/i_tv80_core/n563 ,
         \z80_core/i_tv80_core/n561 , \z80_core/i_tv80_core/n559 ,
         \z80_core/i_tv80_core/n556 , \z80_core/i_tv80_core/n555 ,
         \z80_core/i_tv80_core/n553 , \z80_core/i_tv80_core/n551 ,
         \z80_core/i_tv80_core/n542 , \z80_core/i_tv80_core/n541 ,
         \z80_core/i_tv80_core/n540 , \z80_core/i_tv80_core/n538 ,
         \z80_core/i_tv80_core/n535 , \z80_core/i_tv80_core/n532 ,
         \z80_core/i_tv80_core/n519 , \z80_core/i_tv80_core/n518 ,
         \z80_core/i_tv80_core/n515 , \z80_core/i_tv80_core/n513 ,
         \z80_core/i_tv80_core/n512 , \z80_core/i_tv80_core/n511 ,
         \z80_core/i_tv80_core/n510 , \z80_core/i_tv80_core/n507 ,
         \z80_core/i_tv80_core/n504 , \z80_core/i_tv80_core/n501 ,
         \z80_core/i_tv80_core/n499 , \z80_core/i_tv80_core/n498 ,
         \z80_core/i_tv80_core/n493 , \z80_core/i_tv80_core/n492 ,
         \z80_core/i_tv80_core/n491 , \z80_core/i_tv80_core/n487 ,
         \z80_core/i_tv80_core/n485 , \z80_core/i_tv80_core/n483 ,
         \z80_core/i_tv80_core/n481 , \z80_core/i_tv80_core/n479 ,
         \z80_core/i_tv80_core/n478 , \z80_core/i_tv80_core/n475 ,
         \z80_core/i_tv80_core/n473 , \z80_core/i_tv80_core/n472 ,
         \z80_core/i_tv80_core/n470 , \z80_core/i_tv80_core/n466 ,
         \z80_core/i_tv80_core/n459 , \z80_core/i_tv80_core/n456 ,
         \z80_core/i_tv80_core/n455 , \z80_core/i_tv80_core/n454 ,
         \z80_core/i_tv80_core/n452 , \z80_core/i_tv80_core/n448 ,
         \z80_core/i_tv80_core/n446 , \z80_core/i_tv80_core/n435 ,
         \z80_core/i_tv80_core/n434 , \z80_core/i_tv80_core/n433 ,
         \z80_core/i_tv80_core/n432 , \z80_core/i_tv80_core/n429 ,
         \z80_core/i_tv80_core/n428 , \z80_core/i_tv80_core/n427 ,
         \z80_core/i_tv80_core/n421 , \z80_core/i_tv80_core/n419 ,
         \z80_core/i_tv80_core/n416 , \z80_core/i_tv80_core/n413 ,
         \z80_core/i_tv80_core/n411 , \z80_core/i_tv80_core/n410 ,
         \z80_core/i_tv80_core/n409 , \z80_core/i_tv80_core/n408 ,
         \z80_core/i_tv80_core/n407 , \z80_core/i_tv80_core/n406 ,
         \z80_core/i_tv80_core/n402 , \z80_core/i_tv80_core/n401 ,
         \z80_core/i_tv80_core/n399 , \z80_core/i_tv80_core/n396 ,
         \z80_core/i_tv80_core/n395 , \z80_core/i_tv80_core/n394 ,
         \z80_core/i_tv80_core/n391 , \z80_core/i_tv80_core/n388 ,
         \z80_core/i_tv80_core/n387 , \z80_core/i_tv80_core/n386 ,
         \z80_core/i_tv80_core/n385 , \z80_core/i_tv80_core/n384 ,
         \z80_core/i_tv80_core/n383 , \z80_core/i_tv80_core/n381 ,
         \z80_core/i_tv80_core/n377 , \z80_core/i_tv80_core/n376 ,
         \z80_core/i_tv80_core/n375 , \z80_core/i_tv80_core/n371 ,
         \z80_core/i_tv80_core/n370 , \z80_core/i_tv80_core/n369 ,
         \z80_core/i_tv80_core/n363 , \z80_core/i_tv80_core/n362 ,
         \z80_core/i_tv80_core/n353 , \z80_core/i_tv80_core/n350 ,
         \z80_core/i_tv80_core/n346 , \z80_core/i_tv80_core/n344 ,
         \z80_core/i_tv80_core/n340 , \z80_core/i_tv80_core/n339 ,
         \z80_core/i_tv80_core/n335 , \z80_core/i_tv80_core/n334 ,
         \z80_core/i_tv80_core/n333 , \z80_core/i_tv80_core/n332 ,
         \z80_core/i_tv80_core/n331 , \z80_core/i_tv80_core/n322 ,
         \z80_core/i_tv80_core/n318 , \z80_core/i_tv80_core/n314 ,
         \z80_core/i_tv80_core/n312 , \z80_core/i_tv80_core/n311 ,
         \z80_core/i_tv80_core/n308 , \z80_core/i_tv80_core/n303 ,
         \z80_core/i_tv80_core/n301 , \z80_core/i_tv80_core/n299 ,
         \z80_core/i_tv80_core/n296 , \z80_core/i_tv80_core/n291 ,
         \z80_core/i_tv80_core/n286 , \z80_core/i_tv80_core/n285 ,
         \z80_core/i_tv80_core/n284 , \z80_core/i_tv80_core/n280 ,
         \z80_core/i_tv80_core/n279 , \z80_core/i_tv80_core/n277 ,
         \z80_core/i_tv80_core/n274 , \z80_core/i_tv80_core/n272 ,
         \z80_core/i_tv80_core/n271 , \z80_core/i_tv80_core/n270 ,
         \z80_core/i_tv80_core/n265 , \z80_core/i_tv80_core/n263 ,
         \z80_core/i_tv80_core/n262 , \z80_core/i_tv80_core/n259 ,
         \z80_core/i_tv80_core/n258 , \z80_core/i_tv80_core/n257 ,
         \z80_core/i_tv80_core/n251 , \z80_core/i_tv80_core/n249 ,
         \z80_core/i_tv80_core/n248 , \z80_core/i_tv80_core/n245 ,
         \z80_core/i_tv80_core/n243 , \z80_core/i_tv80_core/n239 ,
         \z80_core/i_tv80_core/n238 , \z80_core/i_tv80_core/n237 ,
         \z80_core/i_tv80_core/n235 , \z80_core/i_tv80_core/n234 ,
         \z80_core/i_tv80_core/n230 , \z80_core/i_tv80_core/n229 ,
         \z80_core/i_tv80_core/n225 , \z80_core/i_tv80_core/n224 ,
         \z80_core/i_tv80_core/n223 , \z80_core/i_tv80_core/n222 ,
         \z80_core/i_tv80_core/n218 , \z80_core/i_tv80_core/n217 ,
         \z80_core/i_tv80_core/n216 , \z80_core/i_tv80_core/n215 ,
         \z80_core/i_tv80_core/n211 , \z80_core/i_tv80_core/n209 ,
         \z80_core/i_tv80_core/n208 , \z80_core/i_tv80_core/n204 ,
         \z80_core/i_tv80_core/n202 , \z80_core/i_tv80_core/n201 ,
         \z80_core/i_tv80_core/n197 , \z80_core/i_tv80_core/n196 ,
         \z80_core/i_tv80_core/n195 , \z80_core/i_tv80_core/n194 ,
         \z80_core/i_tv80_core/n190 , \z80_core/i_tv80_core/n184 ,
         \z80_core/i_tv80_core/n178 , \z80_core/i_tv80_core/n172 ,
         \z80_core/i_tv80_core/n166 , \z80_core/i_tv80_core/n160 ,
         \z80_core/i_tv80_core/n159 , \z80_core/i_tv80_core/n153 ,
         \z80_core/i_tv80_core/n152 , \z80_core/i_tv80_core/n151 ,
         \z80_core/i_tv80_core/ts[3] , \z80_core/i_tv80_core/n138 ,
         \z80_core/i_tv80_core/n134 , \z80_core/i_tv80_core/n131 ,
         \z80_core/i_tv80_core/n124 , \z80_core/i_tv80_core/n123 ,
         \z80_core/i_tv80_core/n122 , \z80_core/i_tv80_core/n119 ,
         \z80_core/i_tv80_core/n116 , \z80_core/i_tv80_core/n112 ,
         \z80_core/i_tv80_core/n106 , \z80_core/i_tv80_core/n99 ,
         \z80_core/i_tv80_core/n90 , \z80_core/i_tv80_core/n89 ,
         \z80_core/i_tv80_core/n85 , \z80_core/i_tv80_core/n82 ,
         \z80_core/i_tv80_core/n80 , \z80_core/i_tv80_core/n78 ,
         \z80_core/i_tv80_core/n72 , \z80_core/i_tv80_core/n71 ,
         \z80_core/i_tv80_core/n70 , \z80_core/i_tv80_core/mc[1] ,
         \z80_core/i_tv80_core/n67 , \z80_core/i_tv80_core/n65 ,
         \z80_core/i_tv80_core/n63 , \z80_core/i_tv80_core/n59 ,
         \z80_core/i_tv80_core/n52 , \z80_core/i_tv80_core/n51 ,
         \z80_core/i_tv80_core/n49 , \z80_core/i_tv80_core/n44 ,
         \z80_core/i_tv80_core/n43 , \z80_core/i_tv80_core/n41 ,
         \z80_core/i_tv80_core/n40 , \z80_core/i_tv80_core/n36 ,
         \z80_core/i_tv80_core/n29 , \z80_core/i_tv80_core/n22 ,
         \z80_core/i_tv80_core/n19 , \z80_core/i_tv80_core/n18 ,
         \z80_core/i_tv80_core/n17 , \z80_core/i_tv80_core/n15 ,
         \z80_core/i_tv80_core/n13 , \z80_core/i_tv80_core/n9 ,
         \z80_core/i_tv80_core/n8 , \z80_core/i_tv80_core/n7 ,
         \z80_core/i_tv80_core/n6 , \z80_core/i_tv80_core/n5 ,
         \z80_core/i_tv80_core/n4 , \z80_core/i_tv80_core/n3 ,
         \z80_core/i_tv80_core/n2 , \z80_core/i_tv80_core/n1 ,
         \z80_core/i_tv80_core/n1224 , \z80_core/i_tv80_core/n1222 ,
         \z80_core/i_tv80_core/n1220 , \z80_core/i_tv80_core/n1216 ,
         \z80_core/i_tv80_core/n1214 , \z80_core/i_tv80_core/n1212 ,
         \z80_core/i_tv80_core/n1211 , \z80_core/i_tv80_core/n1210 ,
         \z80_core/i_tv80_core/n1209 , \z80_core/i_tv80_core/n1208 ,
         \z80_core/i_tv80_core/n1207 , \z80_core/i_tv80_core/n1206 ,
         \z80_core/i_tv80_core/n1205 , \z80_core/i_tv80_core/n1204 ,
         \z80_core/i_tv80_core/n1203 , \z80_core/i_tv80_core/n1202 ,
         \z80_core/i_tv80_core/n1201 , \z80_core/i_tv80_core/n1200 ,
         \z80_core/i_tv80_core/n1199 , \z80_core/i_tv80_core/n1198 ,
         \z80_core/i_tv80_core/n1197 , \z80_core/i_tv80_core/n1196 ,
         \z80_core/i_tv80_core/n1195 , \z80_core/i_tv80_core/n1194 ,
         \z80_core/i_tv80_core/n1192 , \z80_core/i_tv80_core/n1190 ,
         \z80_core/i_tv80_core/n1188 , \z80_core/i_tv80_core/n1186 ,
         \z80_core/i_tv80_core/n1184 , \z80_core/i_tv80_core/n1182 ,
         \z80_core/i_tv80_core/n1181 , \z80_core/i_tv80_core/n1180 ,
         \z80_core/i_tv80_core/n1178 , \z80_core/i_tv80_core/n1176 ,
         \z80_core/i_tv80_core/n1174 , \z80_core/i_tv80_core/n1172 ,
         \z80_core/i_tv80_core/n1171 , \z80_core/i_tv80_core/n1169 ,
         \z80_core/i_tv80_core/n1167 , \z80_core/i_tv80_core/n1165 ,
         \z80_core/i_tv80_core/n1163 , \z80_core/i_tv80_core/n1161 ,
         \z80_core/i_tv80_core/n1159 , \z80_core/i_tv80_core/n1157 ,
         \z80_core/i_tv80_core/n1155 , \z80_core/i_tv80_core/n1153 ,
         \z80_core/i_tv80_core/n1151 , \z80_core/i_tv80_core/n1149 ,
         \z80_core/i_tv80_core/n1147 , \z80_core/i_tv80_core/n1145 ,
         \z80_core/i_tv80_core/n1143 , \z80_core/i_tv80_core/n1141 ,
         \z80_core/i_tv80_core/n1139 , \z80_core/i_tv80_core/n1137 ,
         \z80_core/i_tv80_core/n1135 , \z80_core/i_tv80_core/n1133 ,
         \z80_core/i_tv80_core/n1131 , \z80_core/i_tv80_core/n1129 ,
         \z80_core/i_tv80_core/n1127 , \z80_core/i_tv80_core/n1125 ,
         \z80_core/i_tv80_core/n1123 , \z80_core/i_tv80_core/n1121 ,
         \z80_core/i_tv80_core/n1119 , \z80_core/i_tv80_core/n1117 ,
         \z80_core/i_tv80_core/n1115 , \z80_core/i_tv80_core/n1113 ,
         \z80_core/i_tv80_core/n1111 , \z80_core/i_tv80_core/n1109 ,
         \z80_core/i_tv80_core/n1107 , \z80_core/i_tv80_core/n1105 ,
         \z80_core/i_tv80_core/n1103 , \z80_core/i_tv80_core/n1102 ,
         \z80_core/i_tv80_core/n1101 , \z80_core/i_tv80_core/n1100 ,
         \z80_core/i_tv80_core/n1098 , \z80_core/i_tv80_core/n1097 ,
         \z80_core/i_tv80_core/n1096 , \z80_core/i_tv80_core/n1095 ,
         \z80_core/i_tv80_core/n1094 , \z80_core/i_tv80_core/n1092 ,
         \z80_core/i_tv80_core/n1090 , \z80_core/i_tv80_core/n1088 ,
         \z80_core/i_tv80_core/n1086 , \z80_core/i_tv80_core/n1084 ,
         \z80_core/i_tv80_core/n1082 , \z80_core/i_tv80_core/n1080 ,
         \z80_core/i_tv80_core/n1078 , \z80_core/i_tv80_core/n1076 ,
         \z80_core/i_tv80_core/n1074 , \z80_core/i_tv80_core/n1072 ,
         \z80_core/i_tv80_core/n1070 , \z80_core/i_tv80_core/n1068 ,
         \z80_core/i_tv80_core/n1066 , \z80_core/i_tv80_core/n1064 ,
         \z80_core/i_tv80_core/n1062 , \z80_core/i_tv80_core/n1060 ,
         \z80_core/i_tv80_core/n1058 , \z80_core/i_tv80_core/n1056 ,
         \z80_core/i_tv80_core/n1054 , \z80_core/i_tv80_core/n1052 ,
         \z80_core/i_tv80_core/n1050 , \z80_core/i_tv80_core/n1048 ,
         \z80_core/i_tv80_core/n1046 , \z80_core/i_tv80_core/n1045 ,
         \z80_core/i_tv80_core/n1043 , \z80_core/i_tv80_core/n1041 ,
         \z80_core/i_tv80_core/n1039 , \z80_core/i_tv80_core/n1037 ,
         \z80_core/i_tv80_core/n1035 , \z80_core/i_tv80_core/n1033 ,
         \z80_core/i_tv80_core/n1031 , \z80_core/i_tv80_core/n1029 ,
         \z80_core/i_tv80_core/n1027 , \z80_core/i_tv80_core/n1025 ,
         \z80_core/i_tv80_core/n1024 , \z80_core/i_tv80_core/n1022 ,
         \z80_core/i_tv80_core/n1020 , \z80_core/i_tv80_core/n1018 ,
         \z80_core/i_tv80_core/n1016 , \z80_core/i_tv80_core/n1014 ,
         \z80_core/i_tv80_core/n1012 , \z80_core/i_tv80_core/n1010 ,
         \z80_core/i_tv80_core/n1008 , \z80_core/i_tv80_core/n1006 ,
         \z80_core/i_tv80_core/n1004 , \z80_core/i_tv80_core/n1002 ,
         \z80_core/i_tv80_core/n1000 , \z80_core/i_tv80_core/n998 ,
         \z80_core/i_tv80_core/n996 , \z80_core/i_tv80_core/n994 ,
         \z80_core/i_tv80_core/n992 , \z80_core/i_tv80_core/n990 ,
         \z80_core/i_tv80_core/n988 , \z80_core/i_tv80_core/n986 ,
         \z80_core/i_tv80_core/n984 , \z80_core/i_tv80_core/n982 ,
         \z80_core/i_tv80_core/n981 , \z80_core/i_tv80_core/n979 ,
         \z80_core/i_tv80_core/n977 , \z80_core/i_tv80_core/n975 ,
         \z80_core/i_tv80_core/n974 , \z80_core/i_tv80_core/n972 ,
         \z80_core/i_tv80_core/n970 , \z80_core/i_tv80_core/n969 ,
         \z80_core/i_tv80_core/n967 , \z80_core/i_tv80_core/n965 ,
         \z80_core/i_tv80_core/n964 , \z80_core/i_tv80_core/n962 ,
         \z80_core/i_tv80_core/n960 , \z80_core/i_tv80_core/n958 ,
         \z80_core/i_tv80_core/n956 , \z80_core/i_tv80_core/n954 ,
         \z80_core/i_tv80_core/n952 , \z80_core/i_tv80_core/n950 ,
         \z80_core/i_tv80_core/n949 , \z80_core/i_tv80_core/n947 ,
         \z80_core/i_tv80_core/n945 , \z80_core/i_tv80_core/n944 ,
         \z80_core/i_tv80_core/n942 , \z80_core/i_tv80_core/n940 ,
         \z80_core/i_tv80_core/n938 , \z80_core/i_tv80_core/n936 ,
         \z80_core/i_tv80_core/n934 , \z80_core/i_tv80_core/n932 ,
         \z80_core/i_tv80_core/n930 , \z80_core/i_tv80_core/n928 ,
         \z80_core/i_tv80_core/n926 , \z80_core/i_tv80_core/n925 ,
         \z80_core/i_tv80_core/n923 , \z80_core/i_tv80_core/n921 ,
         \z80_core/i_tv80_core/n919 , \z80_core/i_tv80_core/n917 ,
         \z80_core/i_tv80_core/n916 , \z80_core/i_tv80_core/n914 ,
         \z80_core/i_tv80_core/n912 , \z80_core/i_tv80_core/n910 ,
         \z80_core/i_tv80_core/n908 , \z80_core/i_tv80_core/n906 ,
         \z80_core/i_tv80_core/n904 , \z80_core/i_tv80_core/n902 ,
         \z80_core/i_tv80_core/n900 , \z80_core/i_tv80_core/n898 ,
         \z80_core/i_tv80_core/n897 , \z80_core/i_tv80_core/n895 ,
         \z80_core/i_tv80_core/n893 , \z80_core/i_tv80_core/n891 ,
         \z80_core/i_tv80_core/n889 , \z80_core/i_tv80_core/n887 ,
         \z80_core/i_tv80_core/n885 , \z80_core/i_tv80_core/n883 ,
         \z80_core/i_tv80_core/n881 , \z80_core/i_tv80_core/n879 ,
         \z80_core/i_tv80_core/n877 , \z80_core/i_tv80_core/n875 ,
         \z80_core/i_tv80_core/n873 , \z80_core/i_tv80_core/n871 ,
         \z80_core/i_tv80_core/n870 , \z80_core/i_tv80_core/n868 ,
         \z80_core/i_tv80_core/n867 , \z80_core/i_tv80_core/n865 ,
         \z80_core/i_tv80_core/n863 , \z80_core/i_tv80_core/n861 ,
         \z80_core/i_tv80_core/n859 , \z80_core/i_tv80_core/n857 ,
         \z80_core/i_tv80_core/n855 , \z80_core/i_tv80_core/n853 ,
         \z80_core/i_tv80_core/n851 , \z80_core/i_tv80_core/n850 ,
         \z80_core/i_tv80_core/n848 , \z80_core/i_tv80_core/n846 ,
         \z80_core/i_tv80_core/n844 , \z80_core/i_tv80_core/n842 ,
         \z80_core/i_tv80_core/n840 , \z80_core/i_tv80_core/n838 ,
         \z80_core/i_tv80_core/n836 , \z80_core/i_tv80_core/n834 ,
         \z80_core/i_tv80_core/n832 , \z80_core/i_tv80_core/n831 ,
         \z80_core/i_tv80_core/n829 , \z80_core/i_tv80_core/n828 ,
         \z80_core/i_tv80_core/n827 , \z80_core/i_tv80_core/n826 ,
         \z80_core/i_tv80_core/n825 , \z80_core/i_tv80_core/n823 ,
         \z80_core/i_tv80_core/n822 , \z80_core/i_tv80_core/n821 ,
         \z80_core/i_tv80_core/n819 , \z80_core/i_tv80_core/n818 ,
         \z80_core/i_tv80_core/n816 , \z80_core/i_tv80_core/n815 ,
         \z80_core/i_tv80_core/n814 , \z80_core/i_tv80_core/n813 ,
         \z80_core/i_tv80_core/n812 , \z80_core/i_tv80_core/n811 ,
         \z80_core/i_tv80_core/n810 , \z80_core/i_tv80_core/n809 ,
         \z80_core/i_tv80_core/n808 , \z80_core/i_tv80_core/n807 ,
         \z80_core/i_tv80_core/n806 , \z80_core/i_tv80_core/n805 ,
         \z80_core/i_tv80_core/n804 , \z80_core/i_tv80_core/n803 ,
         \z80_core/i_tv80_core/n802 , \z80_core/i_tv80_core/n801 ,
         \z80_core/i_tv80_core/n799 , \z80_core/i_tv80_core/n798 ,
         \z80_core/i_tv80_core/n797 , \z80_core/i_tv80_core/n796 ,
         \z80_core/i_tv80_core/n795 , \z80_core/i_tv80_core/n794 ,
         \z80_core/i_tv80_core/n793 , \z80_core/i_tv80_core/n792 ,
         \z80_core/i_tv80_core/n791 , \z80_core/i_tv80_core/n790 ,
         \z80_core/i_tv80_core/n789 , \z80_core/i_tv80_core/n787 ,
         \z80_core/i_tv80_core/n786 , \z80_core/i_tv80_core/n785 ,
         \z80_core/i_tv80_core/n784 , \z80_core/i_tv80_core/n783 ,
         \z80_core/i_tv80_core/n782 , \z80_core/i_tv80_core/n781 ,
         \z80_core/i_tv80_core/n780 , \z80_core/i_tv80_core/n779 ,
         \z80_core/i_tv80_core/n778 , \z80_core/i_tv80_core/n776 ,
         \z80_core/i_tv80_core/n774 , \z80_core/i_tv80_core/n773 ,
         \z80_core/i_tv80_core/n770 , \z80_core/i_tv80_core/n767 ,
         \z80_core/i_tv80_core/n765 , \z80_core/i_tv80_core/n762 ,
         \z80_core/i_tv80_core/n761 , \z80_core/i_tv80_core/n757 ,
         \z80_core/i_tv80_core/n756 , \z80_core/i_tv80_core/n754 ,
         \z80_core/i_tv80_core/n753 , \z80_core/i_tv80_core/n752 ,
         \z80_core/i_tv80_core/n751 , \z80_core/i_tv80_core/n750 ,
         \z80_core/i_tv80_core/n748 , \z80_core/i_tv80_core/n747 ,
         \z80_core/i_tv80_core/n746 , \z80_core/i_tv80_core/n744 ,
         \z80_core/i_tv80_core/n742 , \z80_core/i_tv80_core/n738 ,
         \z80_core/i_tv80_core/n737 , \z80_core/i_tv80_core/n736 ,
         \z80_core/i_tv80_core/n735 , \z80_core/i_tv80_core/n734 ,
         \z80_core/i_tv80_core/n728 , \z80_core/i_tv80_core/n723 ,
         \z80_core/i_tv80_core/n722 , \z80_core/i_tv80_core/n720 ,
         \z80_core/i_tv80_core/n719 , \z80_core/i_tv80_core/n718 ,
         \z80_core/i_tv80_core/n714 , \z80_core/i_tv80_core/n712 ,
         \z80_core/i_tv80_core/n710 , \z80_core/i_tv80_core/n708 ,
         \z80_core/i_tv80_core/n707 , \z80_core/i_tv80_core/n706 ,
         \z80_core/i_tv80_core/n705 , \z80_core/i_tv80_core/n704 ,
         \z80_core/i_tv80_core/n702 , \z80_core/i_tv80_core/n701 ,
         \z80_core/i_tv80_core/n699 , \z80_core/i_tv80_core/n698 ,
         \z80_core/i_tv80_core/n697 , \z80_core/i_tv80_core/n696 ,
         \z80_core/i_tv80_core/n694 , \z80_core/i_tv80_core/n693 ,
         \z80_core/i_tv80_core/n691 , \z80_core/i_tv80_core/n690 ,
         \z80_core/i_tv80_core/n689 , \z80_core/i_tv80_core/n688 ,
         \z80_core/i_tv80_core/n687 , \z80_core/i_tv80_core/n686 ,
         \z80_core/i_tv80_core/n685 , \z80_core/i_tv80_core/n684 ,
         \z80_core/i_tv80_core/n683 , \z80_core/i_tv80_core/n682 ,
         \z80_core/i_tv80_core/n681 , \z80_core/i_tv80_core/n679 ,
         \z80_core/i_tv80_core/n676 , \z80_core/i_tv80_core/n675 ,
         \z80_core/i_tv80_core/n673 , \z80_core/i_tv80_core/n670 ,
         \z80_core/i_tv80_core/n669 , \z80_core/i_tv80_core/n668 ,
         \z80_core/i_tv80_core/n667 , \z80_core/i_tv80_core/n666 ,
         \z80_core/i_tv80_core/n664 , \z80_core/i_tv80_core/n661 ,
         \z80_core/i_tv80_core/n660 , \z80_core/i_tv80_core/n658 ,
         \z80_core/i_tv80_core/n657 , \z80_core/i_tv80_core/n655 ,
         \z80_core/i_tv80_core/n654 , \z80_core/i_tv80_core/n653 ,
         \z80_core/i_tv80_core/n652 , \z80_core/i_tv80_core/n650 ,
         \z80_core/i_tv80_core/n649 , \z80_core/i_tv80_core/n647 ,
         \z80_core/i_tv80_core/n646 , \z80_core/i_tv80_core/n645 ,
         \z80_core/i_tv80_core/n643 , \z80_core/i_tv80_core/n641 ,
         \z80_core/i_tv80_core/n640 , \z80_core/i_tv80_core/n639 ,
         \z80_core/i_tv80_core/n637 , \z80_core/i_tv80_core/n636 ,
         \z80_core/i_tv80_core/n635 , \z80_core/i_tv80_core/n633 ,
         \z80_core/i_tv80_core/n632 , \z80_core/i_tv80_core/n630 ,
         \z80_core/i_tv80_core/n629 , \z80_core/i_tv80_core/n628 ,
         \z80_core/i_tv80_core/n627 , \z80_core/i_tv80_core/n626 ,
         \z80_core/i_tv80_core/n625 , \z80_core/i_tv80_core/n624 ,
         \z80_core/i_tv80_core/n621 , \z80_core/i_tv80_core/n620 ,
         \z80_core/i_tv80_core/n618 , \z80_core/i_tv80_core/n617 ,
         \z80_core/i_tv80_core/n615 , \z80_core/i_tv80_core/n614 ,
         \z80_core/i_tv80_core/n613 , \z80_core/i_tv80_core/n612 ,
         \z80_core/i_tv80_core/n610 , \z80_core/i_tv80_core/n609 ,
         \z80_core/i_tv80_core/n608 , \z80_core/i_tv80_core/n605 ,
         \z80_core/i_tv80_core/n603 , \z80_core/i_tv80_core/n602 ,
         \z80_core/i_tv80_core/n601 , \z80_core/i_tv80_core/n600 ,
         \z80_core/i_tv80_core/n596 , \z80_core/i_tv80_core/n595 ,
         \z80_core/i_tv80_core/n594 , \z80_core/i_tv80_core/n593 ,
         \z80_core/i_tv80_core/n591 , \z80_core/i_tv80_core/n589 ,
         \z80_core/i_tv80_core/n588 , \z80_core/i_tv80_core/n587 ,
         \z80_core/i_tv80_core/n583 , \z80_core/i_tv80_core/n582 ,
         \z80_core/i_tv80_core/n580 , \z80_core/i_tv80_core/n579 ,
         \z80_core/i_tv80_core/n577 , \z80_core/i_tv80_core/n576 ,
         \z80_core/i_tv80_core/n575 , \z80_core/i_tv80_core/n574 ,
         \z80_core/i_tv80_core/n573 , \z80_core/i_tv80_core/n571 ,
         \z80_core/i_tv80_core/n569 , \z80_core/i_tv80_core/n568 ,
         \z80_core/i_tv80_core/n567 , \z80_core/i_tv80_core/n566 ,
         \z80_core/i_tv80_core/n562 , \z80_core/i_tv80_core/n560 ,
         \z80_core/i_tv80_core/n558 , \z80_core/i_tv80_core/n557 ,
         \z80_core/i_tv80_core/n554 , \z80_core/i_tv80_core/n552 ,
         \z80_core/i_tv80_core/n550 , \z80_core/i_tv80_core/n549 ,
         \z80_core/i_tv80_core/n548 , \z80_core/i_tv80_core/n547 ,
         \z80_core/i_tv80_core/n546 , \z80_core/i_tv80_core/n545 ,
         \z80_core/i_tv80_core/n544 , \z80_core/i_tv80_core/n543 ,
         \z80_core/i_tv80_core/n539 , \z80_core/i_tv80_core/n537 ,
         \z80_core/i_tv80_core/n536 , \z80_core/i_tv80_core/n534 ,
         \z80_core/i_tv80_core/n533 , \z80_core/i_tv80_core/n531 ,
         \z80_core/i_tv80_core/n530 , \z80_core/i_tv80_core/n529 ,
         \z80_core/i_tv80_core/n528 , \z80_core/i_tv80_core/n527 ,
         \z80_core/i_tv80_core/n526 , \z80_core/i_tv80_core/n525 ,
         \z80_core/i_tv80_core/n524 , \z80_core/i_tv80_core/n523 ,
         \z80_core/i_tv80_core/n522 , \z80_core/i_tv80_core/n521 ,
         \z80_core/i_tv80_core/n520 , \z80_core/i_tv80_core/n517 ,
         \z80_core/i_tv80_core/n516 , \z80_core/i_tv80_core/n514 ,
         \z80_core/i_tv80_core/n509 , \z80_core/i_tv80_core/n508 ,
         \z80_core/i_tv80_core/n506 , \z80_core/i_tv80_core/n505 ,
         \z80_core/i_tv80_core/n503 , \z80_core/i_tv80_core/n502 ,
         \z80_core/i_tv80_core/n500 , \z80_core/i_tv80_core/n497 ,
         \z80_core/i_tv80_core/n496 , \z80_core/i_tv80_core/n495 ,
         \z80_core/i_tv80_core/n494 , \z80_core/i_tv80_core/n490 ,
         \z80_core/i_tv80_core/n489 , \z80_core/i_tv80_core/n488 ,
         \z80_core/i_tv80_core/n486 , \z80_core/i_tv80_core/n484 ,
         \z80_core/i_tv80_core/n482 , \z80_core/i_tv80_core/n480 ,
         \z80_core/i_tv80_core/n477 , \z80_core/i_tv80_core/n476 ,
         \z80_core/i_tv80_core/n474 , \z80_core/i_tv80_core/n471 ,
         \z80_core/i_tv80_core/n469 , \z80_core/i_tv80_core/n468 ,
         \z80_core/i_tv80_core/n467 , \z80_core/i_tv80_core/n465 ,
         \z80_core/i_tv80_core/n464 , \z80_core/i_tv80_core/n463 ,
         \z80_core/i_tv80_core/n462 , \z80_core/i_tv80_core/n461 ,
         \z80_core/i_tv80_core/n460 , \z80_core/i_tv80_core/n458 ,
         \z80_core/i_tv80_core/n457 , \z80_core/i_tv80_core/n453 ,
         \z80_core/i_tv80_core/n451 , \z80_core/i_tv80_core/n450 ,
         \z80_core/i_tv80_core/n449 , \z80_core/i_tv80_core/n447 ,
         \z80_core/i_tv80_core/n445 , \z80_core/i_tv80_core/n444 ,
         \z80_core/i_tv80_core/n443 , \z80_core/i_tv80_core/n442 ,
         \z80_core/i_tv80_core/n441 , \z80_core/i_tv80_core/n440 ,
         \z80_core/i_tv80_core/n439 , \z80_core/i_tv80_core/n438 ,
         \z80_core/i_tv80_core/n437 , \z80_core/i_tv80_core/n436 ,
         \z80_core/i_tv80_core/n431 , \z80_core/i_tv80_core/n430 ,
         \z80_core/i_tv80_core/n426 , \z80_core/i_tv80_core/n425 ,
         \z80_core/i_tv80_core/n424 , \z80_core/i_tv80_core/n423 ,
         \z80_core/i_tv80_core/n422 , \z80_core/i_tv80_core/n420 ,
         \z80_core/i_tv80_core/n418 , \z80_core/i_tv80_core/n417 ,
         \z80_core/i_tv80_core/n415 , \z80_core/i_tv80_core/n414 ,
         \z80_core/i_tv80_core/n412 , \z80_core/i_tv80_core/n405 ,
         \z80_core/i_tv80_core/n404 , \z80_core/i_tv80_core/n403 ,
         \z80_core/i_tv80_core/n400 , \z80_core/i_tv80_core/n398 ,
         \z80_core/i_tv80_core/n397 , \z80_core/i_tv80_core/n393 ,
         \z80_core/i_tv80_core/n392 , \z80_core/i_tv80_core/n390 ,
         \z80_core/i_tv80_core/n389 , \z80_core/i_tv80_core/n382 ,
         \z80_core/i_tv80_core/n380 , \z80_core/i_tv80_core/n379 ,
         \z80_core/i_tv80_core/n378 , \z80_core/i_tv80_core/n374 ,
         \z80_core/i_tv80_core/n373 , \z80_core/i_tv80_core/n372 ,
         \z80_core/i_tv80_core/n368 , \z80_core/i_tv80_core/n367 ,
         \z80_core/i_tv80_core/n366 , \z80_core/i_tv80_core/n365 ,
         \z80_core/i_tv80_core/n364 , \z80_core/i_tv80_core/n361 ,
         \z80_core/i_tv80_core/n360 , \z80_core/i_tv80_core/n359 ,
         \z80_core/i_tv80_core/n358 , \z80_core/i_tv80_core/n357 ,
         \z80_core/i_tv80_core/n356 , \z80_core/i_tv80_core/n355 ,
         \z80_core/i_tv80_core/n354 , \z80_core/i_tv80_core/n352 ,
         \z80_core/i_tv80_core/n351 , \z80_core/i_tv80_core/n349 ,
         \z80_core/i_tv80_core/n348 , \z80_core/i_tv80_core/n347 ,
         \z80_core/i_tv80_core/n345 , \z80_core/i_tv80_core/n343 ,
         \z80_core/i_tv80_core/n342 , \z80_core/i_tv80_core/n341 ,
         \z80_core/i_tv80_core/n338 , \z80_core/i_tv80_core/n337 ,
         \z80_core/i_tv80_core/n336 , \z80_core/i_tv80_core/n330 ,
         \z80_core/i_tv80_core/n329 , \z80_core/i_tv80_core/n328 ,
         \z80_core/i_tv80_core/n327 , \z80_core/i_tv80_core/n326 ,
         \z80_core/i_tv80_core/n325 , \z80_core/i_tv80_core/n324 ,
         \z80_core/i_tv80_core/n323 , \z80_core/i_tv80_core/n321 ,
         \z80_core/i_tv80_core/n320 , \z80_core/i_tv80_core/n319 ,
         \z80_core/i_tv80_core/n317 , \z80_core/i_tv80_core/n316 ,
         \z80_core/i_tv80_core/n315 , \z80_core/i_tv80_core/n313 ,
         \z80_core/i_tv80_core/n310 , \z80_core/i_tv80_core/n309 ,
         \z80_core/i_tv80_core/n307 , \z80_core/i_tv80_core/n306 ,
         \z80_core/i_tv80_core/n305 , \z80_core/i_tv80_core/n304 ,
         \z80_core/i_tv80_core/n302 , \z80_core/i_tv80_core/n300 ,
         \z80_core/i_tv80_core/n298 , \z80_core/i_tv80_core/n297 ,
         \z80_core/i_tv80_core/n295 , \z80_core/i_tv80_core/n294 ,
         \z80_core/i_tv80_core/n293 , \z80_core/i_tv80_core/n292 ,
         \z80_core/i_tv80_core/n290 , \z80_core/i_tv80_core/n289 ,
         \z80_core/i_tv80_core/n288 , \z80_core/i_tv80_core/n287 ,
         \z80_core/i_tv80_core/n283 , \z80_core/i_tv80_core/n282 ,
         \z80_core/i_tv80_core/n281 , \z80_core/i_tv80_core/n278 ,
         \z80_core/i_tv80_core/n276 , \z80_core/i_tv80_core/n275 ,
         \z80_core/i_tv80_core/n273 , \z80_core/i_tv80_core/n269 ,
         \z80_core/i_tv80_core/n268 , \z80_core/i_tv80_core/n267 ,
         \z80_core/i_tv80_core/n266 , \z80_core/i_tv80_core/n264 ,
         \z80_core/i_tv80_core/n261 , \z80_core/i_tv80_core/n260 ,
         \z80_core/i_tv80_core/n256 , \z80_core/i_tv80_core/n255 ,
         \z80_core/i_tv80_core/n254 , \z80_core/i_tv80_core/n253 ,
         \z80_core/i_tv80_core/n252 , \z80_core/i_tv80_core/n250 ,
         \z80_core/i_tv80_core/n247 , \z80_core/i_tv80_core/n246 ,
         \z80_core/i_tv80_core/n244 , \z80_core/i_tv80_core/n242 ,
         \z80_core/i_tv80_core/n241 , \z80_core/i_tv80_core/n240 ,
         \z80_core/i_tv80_core/n236 , \z80_core/i_tv80_core/n233 ,
         \z80_core/i_tv80_core/n232 , \z80_core/i_tv80_core/n231 ,
         \z80_core/i_tv80_core/n228 , \z80_core/i_tv80_core/n227 ,
         \z80_core/i_tv80_core/n226 , \z80_core/i_tv80_core/n221 ,
         \z80_core/i_tv80_core/n220 , \z80_core/i_tv80_core/n219 ,
         \z80_core/i_tv80_core/n214 , \z80_core/i_tv80_core/n213 ,
         \z80_core/i_tv80_core/n212 , \z80_core/i_tv80_core/n210 ,
         \z80_core/i_tv80_core/n207 , \z80_core/i_tv80_core/n206 ,
         \z80_core/i_tv80_core/n205 , \z80_core/i_tv80_core/n203 ,
         \z80_core/i_tv80_core/n200 , \z80_core/i_tv80_core/n199 ,
         \z80_core/i_tv80_core/n198 , \z80_core/i_tv80_core/n193 ,
         \z80_core/i_tv80_core/n192 , \z80_core/i_tv80_core/n191 ,
         \z80_core/i_tv80_core/n189 , \z80_core/i_tv80_core/n188 ,
         \z80_core/i_tv80_core/n187 , \z80_core/i_tv80_core/n186 ,
         \z80_core/i_tv80_core/n185 , \z80_core/i_tv80_core/n183 ,
         \z80_core/i_tv80_core/n182 , \z80_core/i_tv80_core/n181 ,
         \z80_core/i_tv80_core/n180 , \z80_core/i_tv80_core/n179 ,
         \z80_core/i_tv80_core/n177 , \z80_core/i_tv80_core/n176 ,
         \z80_core/i_tv80_core/n175 , \z80_core/i_tv80_core/n174 ,
         \z80_core/i_tv80_core/n173 , \z80_core/i_tv80_core/n171 ,
         \z80_core/i_tv80_core/n170 , \z80_core/i_tv80_core/n169 ,
         \z80_core/i_tv80_core/n168 , \z80_core/i_tv80_core/n167 ,
         \z80_core/i_tv80_core/n165 , \z80_core/i_tv80_core/n164 ,
         \z80_core/i_tv80_core/n163 , \z80_core/i_tv80_core/n162 ,
         \z80_core/i_tv80_core/n161 , \z80_core/i_tv80_core/n158 ,
         \z80_core/i_tv80_core/n157 , \z80_core/i_tv80_core/n156 ,
         \z80_core/i_tv80_core/n155 , \z80_core/i_tv80_core/n154 ,
         \z80_core/i_tv80_core/n150 , \z80_core/i_tv80_core/n149 ,
         \z80_core/i_tv80_core/n148 , \z80_core/i_tv80_core/n146 ,
         \z80_core/i_tv80_core/n145 , \z80_core/i_tv80_core/n143 ,
         \z80_core/i_tv80_core/n142 , \z80_core/i_tv80_core/n141 ,
         \z80_core/i_tv80_core/n140 , \z80_core/i_tv80_core/n139 ,
         \z80_core/i_tv80_core/n137 , \z80_core/i_tv80_core/n136 ,
         \z80_core/i_tv80_core/n135 , \z80_core/i_tv80_core/n133 ,
         \z80_core/i_tv80_core/n132 , \z80_core/i_tv80_core/n130 ,
         \z80_core/i_tv80_core/n129 , \z80_core/i_tv80_core/n128 ,
         \z80_core/i_tv80_core/n127 , \z80_core/i_tv80_core/n126 ,
         \z80_core/i_tv80_core/n125 , \z80_core/i_tv80_core/n121 ,
         \z80_core/i_tv80_core/n120 , \z80_core/i_tv80_core/n118 ,
         \z80_core/i_tv80_core/n117 , \z80_core/i_tv80_core/n115 ,
         \z80_core/i_tv80_core/n114 , \z80_core/i_tv80_core/n113 ,
         \z80_core/i_tv80_core/n111 , \z80_core/i_tv80_core/n110 ,
         \z80_core/i_tv80_core/n109 , \z80_core/i_tv80_core/n108 ,
         \z80_core/i_tv80_core/n107 , \z80_core/i_tv80_core/n105 ,
         \z80_core/i_tv80_core/n104 , \z80_core/i_tv80_core/n103 ,
         \z80_core/i_tv80_core/n102 , \z80_core/i_tv80_core/n101 ,
         \z80_core/i_tv80_core/n98 , \z80_core/i_tv80_core/n97 ,
         \z80_core/i_tv80_core/n96 , \z80_core/i_tv80_core/n95 ,
         \z80_core/i_tv80_core/n94 , \z80_core/i_tv80_core/n93 ,
         \z80_core/i_tv80_core/n92 , \z80_core/i_tv80_core/n91 ,
         \z80_core/i_tv80_core/n88 , \z80_core/i_tv80_core/n87 ,
         \z80_core/i_tv80_core/n86 , \z80_core/i_tv80_core/n84 ,
         \z80_core/i_tv80_core/n83 , \z80_core/i_tv80_core/n81 ,
         \z80_core/i_tv80_core/n79 , \z80_core/i_tv80_core/n77 ,
         \z80_core/i_tv80_core/n76 , \z80_core/i_tv80_core/n75 ,
         \z80_core/i_tv80_core/n74 , \z80_core/i_tv80_core/n73 ,
         \z80_core/i_tv80_core/n68 , \z80_core/i_tv80_core/n66 ,
         \z80_core/i_tv80_core/n64 , \z80_core/i_tv80_core/n62 ,
         \z80_core/i_tv80_core/n61 , \z80_core/i_tv80_core/n60 ,
         \z80_core/i_tv80_core/n58 , \z80_core/i_tv80_core/n57 ,
         \z80_core/i_tv80_core/n56 , \z80_core/i_tv80_core/n55 ,
         \z80_core/i_tv80_core/n54 , \z80_core/i_tv80_core/n53 ,
         \z80_core/i_tv80_core/n50 , \z80_core/i_tv80_core/n48 ,
         \z80_core/i_tv80_core/n47 , \z80_core/i_tv80_core/n46 ,
         \z80_core/i_tv80_core/n45 , \z80_core/i_tv80_core/n42 ,
         \z80_core/i_tv80_core/n39 , \z80_core/i_tv80_core/n38 ,
         \z80_core/i_tv80_core/n37 , \z80_core/i_tv80_core/n35 ,
         \z80_core/i_tv80_core/n34 , \z80_core/i_tv80_core/n33 ,
         \z80_core/i_tv80_core/n32 , \z80_core/i_tv80_core/n31 ,
         \z80_core/i_tv80_core/n30 , \z80_core/i_tv80_core/n28 ,
         \z80_core/i_tv80_core/n27 , \z80_core/i_tv80_core/n26 ,
         \z80_core/i_tv80_core/n25 , \z80_core/i_tv80_core/n24 ,
         \z80_core/i_tv80_core/n23 , \z80_core/i_tv80_core/n21 ,
         \z80_core/i_tv80_core/n20 , \z80_core/i_tv80_core/n16 ,
         \z80_core/i_tv80_core/n14 , \z80_core/i_tv80_core/n12 ,
         \z80_core/i_tv80_core/n11 , \z80_core/i_tv80_core/n10 ,
         \z80_core/i_tv80_core/Auto_Wait_t2 , \z80_core/i_tv80_core/Oldnmi_n ,
         \z80_core/i_tv80_core/NMI_s , \z80_core/i_tv80_core/INT_s ,
         \z80_core/i_tv80_core/BusReq_s , \z80_core/i_tv80_core/RegWEL ,
         \z80_core/i_tv80_core/RegWEH , \z80_core/i_tv80_core/N997 ,
         \z80_core/i_tv80_core/N983 , \z80_core/i_tv80_core/N978 ,
         \z80_core/i_tv80_core/IncDecZ , \z80_core/i_tv80_core/N316 ,
         \z80_core/i_tv80_core/N315 , \z80_core/i_tv80_core/N314 ,
         \z80_core/i_tv80_core/N313 , \z80_core/i_tv80_core/N312 ,
         \z80_core/i_tv80_core/N311 , \z80_core/i_tv80_core/N310 ,
         \z80_core/i_tv80_core/N309 , \z80_core/i_tv80_core/N308 ,
         \z80_core/i_tv80_core/N307 , \z80_core/i_tv80_core/N306 ,
         \z80_core/i_tv80_core/N305 , \z80_core/i_tv80_core/N304 ,
         \z80_core/i_tv80_core/N303 , \z80_core/i_tv80_core/N302 ,
         \z80_core/i_tv80_core/N301 , \z80_core/i_tv80_core/No_BTR ,
         \z80_core/i_tv80_core/Alternate , \z80_core/i_tv80_core/Auto_Wait_t1 ,
         \z80_core/i_tv80_core/PreserveC_r , \z80_core/i_tv80_core/IntE_FF2 ,
         \z80_core/i_tv80_core/BTR_r , \z80_core/i_tv80_core/Halt_FF ,
         \z80_core/i_tv80_core/Save_ALU_r , \z80_core/i_tv80_core/XY_Ind ,
         \z80_core/i_tv80_core/BusAck , \z80_core/i_tv80_core/Z16_r ,
         \z80_core/i_tv80_core/Arith16_r , \z80_core/i_tv80_core/Halt ,
         \z80_core/i_tv80_core/SetEI , \z80_core/i_tv80_core/SetDI ,
         \z80_core/i_tv80_core/I_INRC , \z80_core/i_tv80_core/I_RRD ,
         \z80_core/i_tv80_core/I_RLD , \z80_core/i_tv80_core/I_BTR ,
         \z80_core/i_tv80_core/I_BC , \z80_core/i_tv80_core/I_BT ,
         \z80_core/i_tv80_core/I_RETN , \z80_core/i_tv80_core/I_SCF ,
         \z80_core/i_tv80_core/I_CCF , \z80_core/i_tv80_core/I_CPL ,
         \z80_core/i_tv80_core/ExchangeRS , \z80_core/i_tv80_core/ExchangeAF ,
         \z80_core/i_tv80_core/ExchangeRp , \z80_core/i_tv80_core/ExchangeDH ,
         \z80_core/i_tv80_core/LDSPHL , \z80_core/i_tv80_core/LDW ,
         \z80_core/i_tv80_core/LDZ , \z80_core/i_tv80_core/RstP ,
         \z80_core/i_tv80_core/Call , \z80_core/i_tv80_core/JumpXY ,
         \z80_core/i_tv80_core/JumpE , \z80_core/i_tv80_core/Jump ,
         \z80_core/i_tv80_core/Arith16 , \z80_core/i_tv80_core/PreserveC ,
         \z80_core/i_tv80_core/Save_ALU , \z80_core/i_tv80_core/Read_To_Reg ,
         \z80_core/i_tv80_core/Read_To_Acc , \z80_core/i_tv80_core/Inc_WZ ,
         \z80_core/i_tv80_core/Inc_PC , \z80_core/i_tv80_core/IntCycle ,
         \z80_core/i_tv80_core/NMICycle , \z80_core/i_tv80_core/stop ,
         \z80_core/i_tv80_core/IntE , \z80_core/i_tv80_core/ts[0] ,
         \z80_core/i_tv80_core/n1225 , \z80_core/i_tv80_core/n1223 ,
         \z80_core/i_tv80_core/ts[4] , \z80_core/i_tv80_core/ts[5] ,
         \z80_core/i_tv80_core/ts[6] , \z80_core/i_tv80_core/n1221 ,
         \z80_core/i_tv80_core/n1219 , \z80_core/i_tv80_core/mc[2] ,
         \z80_core/i_tv80_core/mc[3] , \z80_core/i_tv80_core/mc[4] ,
         \z80_core/i_tv80_core/mc[5] , \z80_core/i_tv80_core/mc[6] ,
         \z80_core/i_tv80_core/*Logic1* , \z80_core/i_tv80_core/i_mcode/n649 ,
         \z80_core/i_tv80_core/i_mcode/n648 ,
         \z80_core/i_tv80_core/i_mcode/n647 ,
         \z80_core/i_tv80_core/i_mcode/n646 ,
         \z80_core/i_tv80_core/i_mcode/n645 ,
         \z80_core/i_tv80_core/i_mcode/n644 ,
         \z80_core/i_tv80_core/i_mcode/n643 ,
         \z80_core/i_tv80_core/i_mcode/n642 ,
         \z80_core/i_tv80_core/i_mcode/n641 ,
         \z80_core/i_tv80_core/i_mcode/n640 ,
         \z80_core/i_tv80_core/i_mcode/n639 ,
         \z80_core/i_tv80_core/i_mcode/n638 ,
         \z80_core/i_tv80_core/i_mcode/n637 ,
         \z80_core/i_tv80_core/i_mcode/n636 ,
         \z80_core/i_tv80_core/i_mcode/n635 ,
         \z80_core/i_tv80_core/i_mcode/n634 ,
         \z80_core/i_tv80_core/i_mcode/n633 ,
         \z80_core/i_tv80_core/i_mcode/n617 ,
         \z80_core/i_tv80_core/i_mcode/n616 ,
         \z80_core/i_tv80_core/i_mcode/n149 ,
         \z80_core/i_tv80_core/i_mcode/n148 ,
         \z80_core/i_tv80_core/i_mcode/n147 ,
         \z80_core/i_tv80_core/i_mcode/n146 ,
         \z80_core/i_tv80_core/i_mcode/n145 ,
         \z80_core/i_tv80_core/i_mcode/n144 ,
         \z80_core/i_tv80_core/i_mcode/n143 ,
         \z80_core/i_tv80_core/i_mcode/n142 ,
         \z80_core/i_tv80_core/i_mcode/n141 ,
         \z80_core/i_tv80_core/i_mcode/n140 ,
         \z80_core/i_tv80_core/i_mcode/n139 ,
         \z80_core/i_tv80_core/i_mcode/n138 ,
         \z80_core/i_tv80_core/i_mcode/n137 ,
         \z80_core/i_tv80_core/i_mcode/n136 ,
         \z80_core/i_tv80_core/i_mcode/n135 ,
         \z80_core/i_tv80_core/i_mcode/n134 ,
         \z80_core/i_tv80_core/i_mcode/n133 ,
         \z80_core/i_tv80_core/i_mcode/n132 ,
         \z80_core/i_tv80_core/i_mcode/n131 ,
         \z80_core/i_tv80_core/i_mcode/n130 ,
         \z80_core/i_tv80_core/i_mcode/n129 ,
         \z80_core/i_tv80_core/i_mcode/n128 ,
         \z80_core/i_tv80_core/i_mcode/n127 ,
         \z80_core/i_tv80_core/i_mcode/n126 ,
         \z80_core/i_tv80_core/i_mcode/n125 ,
         \z80_core/i_tv80_core/i_mcode/n124 ,
         \z80_core/i_tv80_core/i_mcode/n123 ,
         \z80_core/i_tv80_core/i_mcode/n122 ,
         \z80_core/i_tv80_core/i_mcode/n121 ,
         \z80_core/i_tv80_core/i_mcode/n120 ,
         \z80_core/i_tv80_core/i_mcode/n119 ,
         \z80_core/i_tv80_core/i_mcode/n118 ,
         \z80_core/i_tv80_core/i_mcode/n117 ,
         \z80_core/i_tv80_core/i_mcode/n116 ,
         \z80_core/i_tv80_core/i_mcode/n115 ,
         \z80_core/i_tv80_core/i_mcode/n114 ,
         \z80_core/i_tv80_core/i_mcode/n113 ,
         \z80_core/i_tv80_core/i_mcode/n112 ,
         \z80_core/i_tv80_core/i_mcode/n111 ,
         \z80_core/i_tv80_core/i_mcode/n110 ,
         \z80_core/i_tv80_core/i_mcode/n109 ,
         \z80_core/i_tv80_core/i_mcode/n108 ,
         \z80_core/i_tv80_core/i_mcode/n107 ,
         \z80_core/i_tv80_core/i_mcode/n106 ,
         \z80_core/i_tv80_core/i_mcode/n105 ,
         \z80_core/i_tv80_core/i_mcode/n104 ,
         \z80_core/i_tv80_core/i_mcode/n103 ,
         \z80_core/i_tv80_core/i_mcode/n102 ,
         \z80_core/i_tv80_core/i_mcode/n101 ,
         \z80_core/i_tv80_core/i_mcode/n100 ,
         \z80_core/i_tv80_core/i_mcode/n99 ,
         \z80_core/i_tv80_core/i_mcode/n98 ,
         \z80_core/i_tv80_core/i_mcode/n97 ,
         \z80_core/i_tv80_core/i_mcode/n96 ,
         \z80_core/i_tv80_core/i_mcode/n95 ,
         \z80_core/i_tv80_core/i_mcode/n94 ,
         \z80_core/i_tv80_core/i_mcode/n93 ,
         \z80_core/i_tv80_core/i_mcode/n92 ,
         \z80_core/i_tv80_core/i_mcode/n91 ,
         \z80_core/i_tv80_core/i_mcode/n90 ,
         \z80_core/i_tv80_core/i_mcode/n89 ,
         \z80_core/i_tv80_core/i_mcode/n88 ,
         \z80_core/i_tv80_core/i_mcode/n87 ,
         \z80_core/i_tv80_core/i_mcode/n86 ,
         \z80_core/i_tv80_core/i_mcode/n85 ,
         \z80_core/i_tv80_core/i_mcode/n84 ,
         \z80_core/i_tv80_core/i_mcode/n83 ,
         \z80_core/i_tv80_core/i_mcode/n82 ,
         \z80_core/i_tv80_core/i_mcode/n81 ,
         \z80_core/i_tv80_core/i_mcode/n80 ,
         \z80_core/i_tv80_core/i_mcode/n79 ,
         \z80_core/i_tv80_core/i_mcode/n78 ,
         \z80_core/i_tv80_core/i_mcode/n75 ,
         \z80_core/i_tv80_core/i_mcode/n74 ,
         \z80_core/i_tv80_core/i_mcode/n73 ,
         \z80_core/i_tv80_core/i_mcode/n72 ,
         \z80_core/i_tv80_core/i_mcode/n71 ,
         \z80_core/i_tv80_core/i_mcode/n70 ,
         \z80_core/i_tv80_core/i_mcode/n69 ,
         \z80_core/i_tv80_core/i_mcode/n68 ,
         \z80_core/i_tv80_core/i_mcode/n67 ,
         \z80_core/i_tv80_core/i_mcode/n66 ,
         \z80_core/i_tv80_core/i_mcode/n65 ,
         \z80_core/i_tv80_core/i_mcode/n64 ,
         \z80_core/i_tv80_core/i_mcode/n63 ,
         \z80_core/i_tv80_core/i_mcode/n62 ,
         \z80_core/i_tv80_core/i_mcode/n61 ,
         \z80_core/i_tv80_core/i_mcode/n60 ,
         \z80_core/i_tv80_core/i_mcode/n59 ,
         \z80_core/i_tv80_core/i_mcode/n58 ,
         \z80_core/i_tv80_core/i_mcode/n57 ,
         \z80_core/i_tv80_core/i_mcode/n56 ,
         \z80_core/i_tv80_core/i_mcode/n55 ,
         \z80_core/i_tv80_core/i_mcode/n54 ,
         \z80_core/i_tv80_core/i_mcode/n53 ,
         \z80_core/i_tv80_core/i_mcode/n52 ,
         \z80_core/i_tv80_core/i_mcode/n51 ,
         \z80_core/i_tv80_core/i_mcode/n50 ,
         \z80_core/i_tv80_core/i_mcode/n49 ,
         \z80_core/i_tv80_core/i_mcode/n48 ,
         \z80_core/i_tv80_core/i_mcode/n47 ,
         \z80_core/i_tv80_core/i_mcode/n46 ,
         \z80_core/i_tv80_core/i_mcode/n45 ,
         \z80_core/i_tv80_core/i_mcode/n44 ,
         \z80_core/i_tv80_core/i_mcode/n43 ,
         \z80_core/i_tv80_core/i_mcode/n42 ,
         \z80_core/i_tv80_core/i_mcode/n41 ,
         \z80_core/i_tv80_core/i_mcode/n40 ,
         \z80_core/i_tv80_core/i_mcode/n39 ,
         \z80_core/i_tv80_core/i_mcode/n38 ,
         \z80_core/i_tv80_core/i_mcode/n37 ,
         \z80_core/i_tv80_core/i_mcode/n36 ,
         \z80_core/i_tv80_core/i_mcode/n35 ,
         \z80_core/i_tv80_core/i_mcode/n34 ,
         \z80_core/i_tv80_core/i_mcode/n33 ,
         \z80_core/i_tv80_core/i_mcode/n32 ,
         \z80_core/i_tv80_core/i_mcode/n31 ,
         \z80_core/i_tv80_core/i_mcode/n30 ,
         \z80_core/i_tv80_core/i_mcode/n29 ,
         \z80_core/i_tv80_core/i_mcode/n28 ,
         \z80_core/i_tv80_core/i_mcode/n27 ,
         \z80_core/i_tv80_core/i_mcode/n26 ,
         \z80_core/i_tv80_core/i_mcode/n25 ,
         \z80_core/i_tv80_core/i_mcode/n24 ,
         \z80_core/i_tv80_core/i_mcode/n23 ,
         \z80_core/i_tv80_core/i_mcode/n22 ,
         \z80_core/i_tv80_core/i_mcode/n21 ,
         \z80_core/i_tv80_core/i_mcode/n20 ,
         \z80_core/i_tv80_core/i_mcode/n19 ,
         \z80_core/i_tv80_core/i_mcode/n18 ,
         \z80_core/i_tv80_core/i_mcode/n17 ,
         \z80_core/i_tv80_core/i_mcode/n16 ,
         \z80_core/i_tv80_core/i_mcode/n15 ,
         \z80_core/i_tv80_core/i_mcode/n14 ,
         \z80_core/i_tv80_core/i_mcode/n13 ,
         \z80_core/i_tv80_core/i_mcode/n12 ,
         \z80_core/i_tv80_core/i_mcode/n11 ,
         \z80_core/i_tv80_core/i_mcode/n10 , \z80_core/i_tv80_core/i_mcode/n9 ,
         \z80_core/i_tv80_core/i_mcode/n8 , \z80_core/i_tv80_core/i_mcode/n7 ,
         \z80_core/i_tv80_core/i_mcode/n6 , \z80_core/i_tv80_core/i_mcode/n5 ,
         \z80_core/i_tv80_core/i_mcode/n4 , \z80_core/i_tv80_core/i_mcode/n3 ,
         \z80_core/i_tv80_core/i_mcode/n2 , \z80_core/i_tv80_core/i_mcode/n1 ,
         \z80_core/i_tv80_core/i_mcode/n632 ,
         \z80_core/i_tv80_core/i_mcode/n631 ,
         \z80_core/i_tv80_core/i_mcode/n630 ,
         \z80_core/i_tv80_core/i_mcode/n629 ,
         \z80_core/i_tv80_core/i_mcode/n628 ,
         \z80_core/i_tv80_core/i_mcode/n627 ,
         \z80_core/i_tv80_core/i_mcode/n626 ,
         \z80_core/i_tv80_core/i_mcode/n625 ,
         \z80_core/i_tv80_core/i_mcode/n624 ,
         \z80_core/i_tv80_core/i_mcode/n623 ,
         \z80_core/i_tv80_core/i_mcode/n622 ,
         \z80_core/i_tv80_core/i_mcode/n621 ,
         \z80_core/i_tv80_core/i_mcode/n620 ,
         \z80_core/i_tv80_core/i_mcode/n619 ,
         \z80_core/i_tv80_core/i_mcode/n618 ,
         \z80_core/i_tv80_core/i_mcode/n615 ,
         \z80_core/i_tv80_core/i_mcode/n614 ,
         \z80_core/i_tv80_core/i_mcode/n613 ,
         \z80_core/i_tv80_core/i_mcode/n612 ,
         \z80_core/i_tv80_core/i_mcode/n611 ,
         \z80_core/i_tv80_core/i_mcode/n610 ,
         \z80_core/i_tv80_core/i_mcode/n609 ,
         \z80_core/i_tv80_core/i_mcode/n608 ,
         \z80_core/i_tv80_core/i_mcode/n607 ,
         \z80_core/i_tv80_core/i_mcode/n606 ,
         \z80_core/i_tv80_core/i_mcode/n605 ,
         \z80_core/i_tv80_core/i_mcode/n604 ,
         \z80_core/i_tv80_core/i_mcode/n603 ,
         \z80_core/i_tv80_core/i_mcode/n602 ,
         \z80_core/i_tv80_core/i_mcode/n601 ,
         \z80_core/i_tv80_core/i_mcode/n600 ,
         \z80_core/i_tv80_core/i_mcode/n599 ,
         \z80_core/i_tv80_core/i_mcode/n598 ,
         \z80_core/i_tv80_core/i_mcode/n597 ,
         \z80_core/i_tv80_core/i_mcode/n596 ,
         \z80_core/i_tv80_core/i_mcode/n595 ,
         \z80_core/i_tv80_core/i_mcode/n594 ,
         \z80_core/i_tv80_core/i_mcode/n593 ,
         \z80_core/i_tv80_core/i_mcode/n592 ,
         \z80_core/i_tv80_core/i_mcode/n591 ,
         \z80_core/i_tv80_core/i_mcode/n590 ,
         \z80_core/i_tv80_core/i_mcode/n589 ,
         \z80_core/i_tv80_core/i_mcode/n588 ,
         \z80_core/i_tv80_core/i_mcode/n587 ,
         \z80_core/i_tv80_core/i_mcode/n586 ,
         \z80_core/i_tv80_core/i_mcode/n585 ,
         \z80_core/i_tv80_core/i_mcode/n584 ,
         \z80_core/i_tv80_core/i_mcode/n583 ,
         \z80_core/i_tv80_core/i_mcode/n582 ,
         \z80_core/i_tv80_core/i_mcode/n581 ,
         \z80_core/i_tv80_core/i_mcode/n580 ,
         \z80_core/i_tv80_core/i_mcode/n579 ,
         \z80_core/i_tv80_core/i_mcode/n578 ,
         \z80_core/i_tv80_core/i_mcode/n577 ,
         \z80_core/i_tv80_core/i_mcode/n576 ,
         \z80_core/i_tv80_core/i_mcode/n575 ,
         \z80_core/i_tv80_core/i_mcode/n574 ,
         \z80_core/i_tv80_core/i_mcode/n573 ,
         \z80_core/i_tv80_core/i_mcode/n572 ,
         \z80_core/i_tv80_core/i_mcode/n571 ,
         \z80_core/i_tv80_core/i_mcode/n570 ,
         \z80_core/i_tv80_core/i_mcode/n569 ,
         \z80_core/i_tv80_core/i_mcode/n568 ,
         \z80_core/i_tv80_core/i_mcode/n567 ,
         \z80_core/i_tv80_core/i_mcode/n566 ,
         \z80_core/i_tv80_core/i_mcode/n565 ,
         \z80_core/i_tv80_core/i_mcode/n564 ,
         \z80_core/i_tv80_core/i_mcode/n563 ,
         \z80_core/i_tv80_core/i_mcode/n562 ,
         \z80_core/i_tv80_core/i_mcode/n561 ,
         \z80_core/i_tv80_core/i_mcode/n560 ,
         \z80_core/i_tv80_core/i_mcode/n559 ,
         \z80_core/i_tv80_core/i_mcode/n558 ,
         \z80_core/i_tv80_core/i_mcode/n557 ,
         \z80_core/i_tv80_core/i_mcode/n556 ,
         \z80_core/i_tv80_core/i_mcode/n555 ,
         \z80_core/i_tv80_core/i_mcode/n554 ,
         \z80_core/i_tv80_core/i_mcode/n553 ,
         \z80_core/i_tv80_core/i_mcode/n552 ,
         \z80_core/i_tv80_core/i_mcode/n551 ,
         \z80_core/i_tv80_core/i_mcode/n550 ,
         \z80_core/i_tv80_core/i_mcode/n549 ,
         \z80_core/i_tv80_core/i_mcode/n548 ,
         \z80_core/i_tv80_core/i_mcode/n547 ,
         \z80_core/i_tv80_core/i_mcode/n546 ,
         \z80_core/i_tv80_core/i_mcode/n545 ,
         \z80_core/i_tv80_core/i_mcode/n544 ,
         \z80_core/i_tv80_core/i_mcode/n543 ,
         \z80_core/i_tv80_core/i_mcode/n542 ,
         \z80_core/i_tv80_core/i_mcode/n541 ,
         \z80_core/i_tv80_core/i_mcode/n540 ,
         \z80_core/i_tv80_core/i_mcode/n539 ,
         \z80_core/i_tv80_core/i_mcode/n538 ,
         \z80_core/i_tv80_core/i_mcode/n537 ,
         \z80_core/i_tv80_core/i_mcode/n536 ,
         \z80_core/i_tv80_core/i_mcode/n535 ,
         \z80_core/i_tv80_core/i_mcode/n534 ,
         \z80_core/i_tv80_core/i_mcode/n533 ,
         \z80_core/i_tv80_core/i_mcode/n532 ,
         \z80_core/i_tv80_core/i_mcode/n531 ,
         \z80_core/i_tv80_core/i_mcode/n530 ,
         \z80_core/i_tv80_core/i_mcode/n529 ,
         \z80_core/i_tv80_core/i_mcode/n528 ,
         \z80_core/i_tv80_core/i_mcode/n527 ,
         \z80_core/i_tv80_core/i_mcode/n526 ,
         \z80_core/i_tv80_core/i_mcode/n525 ,
         \z80_core/i_tv80_core/i_mcode/n524 ,
         \z80_core/i_tv80_core/i_mcode/n523 ,
         \z80_core/i_tv80_core/i_mcode/n522 ,
         \z80_core/i_tv80_core/i_mcode/n521 ,
         \z80_core/i_tv80_core/i_mcode/n520 ,
         \z80_core/i_tv80_core/i_mcode/n519 ,
         \z80_core/i_tv80_core/i_mcode/n518 ,
         \z80_core/i_tv80_core/i_mcode/n517 ,
         \z80_core/i_tv80_core/i_mcode/n516 ,
         \z80_core/i_tv80_core/i_mcode/n515 ,
         \z80_core/i_tv80_core/i_mcode/n514 ,
         \z80_core/i_tv80_core/i_mcode/n513 ,
         \z80_core/i_tv80_core/i_mcode/n512 ,
         \z80_core/i_tv80_core/i_mcode/n511 ,
         \z80_core/i_tv80_core/i_mcode/n510 ,
         \z80_core/i_tv80_core/i_mcode/n509 ,
         \z80_core/i_tv80_core/i_mcode/n508 ,
         \z80_core/i_tv80_core/i_mcode/n507 ,
         \z80_core/i_tv80_core/i_mcode/n506 ,
         \z80_core/i_tv80_core/i_mcode/n505 ,
         \z80_core/i_tv80_core/i_mcode/n504 ,
         \z80_core/i_tv80_core/i_mcode/n503 ,
         \z80_core/i_tv80_core/i_mcode/n502 ,
         \z80_core/i_tv80_core/i_mcode/n501 ,
         \z80_core/i_tv80_core/i_mcode/n500 ,
         \z80_core/i_tv80_core/i_mcode/n499 ,
         \z80_core/i_tv80_core/i_mcode/n498 ,
         \z80_core/i_tv80_core/i_mcode/n497 ,
         \z80_core/i_tv80_core/i_mcode/n496 ,
         \z80_core/i_tv80_core/i_mcode/n495 ,
         \z80_core/i_tv80_core/i_mcode/n494 ,
         \z80_core/i_tv80_core/i_mcode/n493 ,
         \z80_core/i_tv80_core/i_mcode/n492 ,
         \z80_core/i_tv80_core/i_mcode/n491 ,
         \z80_core/i_tv80_core/i_mcode/n490 ,
         \z80_core/i_tv80_core/i_mcode/n489 ,
         \z80_core/i_tv80_core/i_mcode/n488 ,
         \z80_core/i_tv80_core/i_mcode/n487 ,
         \z80_core/i_tv80_core/i_mcode/n486 ,
         \z80_core/i_tv80_core/i_mcode/n485 ,
         \z80_core/i_tv80_core/i_mcode/n484 ,
         \z80_core/i_tv80_core/i_mcode/n483 ,
         \z80_core/i_tv80_core/i_mcode/n482 ,
         \z80_core/i_tv80_core/i_mcode/n481 ,
         \z80_core/i_tv80_core/i_mcode/n480 ,
         \z80_core/i_tv80_core/i_mcode/n479 ,
         \z80_core/i_tv80_core/i_mcode/n478 ,
         \z80_core/i_tv80_core/i_mcode/n477 ,
         \z80_core/i_tv80_core/i_mcode/n476 ,
         \z80_core/i_tv80_core/i_mcode/n475 ,
         \z80_core/i_tv80_core/i_mcode/n474 ,
         \z80_core/i_tv80_core/i_mcode/n473 ,
         \z80_core/i_tv80_core/i_mcode/n472 ,
         \z80_core/i_tv80_core/i_mcode/n471 ,
         \z80_core/i_tv80_core/i_mcode/n470 ,
         \z80_core/i_tv80_core/i_mcode/n469 ,
         \z80_core/i_tv80_core/i_mcode/n468 ,
         \z80_core/i_tv80_core/i_mcode/n467 ,
         \z80_core/i_tv80_core/i_mcode/n466 ,
         \z80_core/i_tv80_core/i_mcode/n465 ,
         \z80_core/i_tv80_core/i_mcode/n464 ,
         \z80_core/i_tv80_core/i_mcode/n463 ,
         \z80_core/i_tv80_core/i_mcode/n462 ,
         \z80_core/i_tv80_core/i_mcode/n461 ,
         \z80_core/i_tv80_core/i_mcode/n460 ,
         \z80_core/i_tv80_core/i_mcode/n459 ,
         \z80_core/i_tv80_core/i_mcode/n458 ,
         \z80_core/i_tv80_core/i_mcode/n457 ,
         \z80_core/i_tv80_core/i_mcode/n456 ,
         \z80_core/i_tv80_core/i_mcode/n455 ,
         \z80_core/i_tv80_core/i_mcode/n454 ,
         \z80_core/i_tv80_core/i_mcode/n453 ,
         \z80_core/i_tv80_core/i_mcode/n452 ,
         \z80_core/i_tv80_core/i_mcode/n451 ,
         \z80_core/i_tv80_core/i_mcode/n450 ,
         \z80_core/i_tv80_core/i_mcode/n449 ,
         \z80_core/i_tv80_core/i_mcode/n448 ,
         \z80_core/i_tv80_core/i_mcode/n447 ,
         \z80_core/i_tv80_core/i_mcode/n446 ,
         \z80_core/i_tv80_core/i_mcode/n445 ,
         \z80_core/i_tv80_core/i_mcode/n444 ,
         \z80_core/i_tv80_core/i_mcode/n443 ,
         \z80_core/i_tv80_core/i_mcode/n442 ,
         \z80_core/i_tv80_core/i_mcode/n441 ,
         \z80_core/i_tv80_core/i_mcode/n440 ,
         \z80_core/i_tv80_core/i_mcode/n439 ,
         \z80_core/i_tv80_core/i_mcode/n438 ,
         \z80_core/i_tv80_core/i_mcode/n437 ,
         \z80_core/i_tv80_core/i_mcode/n436 ,
         \z80_core/i_tv80_core/i_mcode/n435 ,
         \z80_core/i_tv80_core/i_mcode/n434 ,
         \z80_core/i_tv80_core/i_mcode/n433 ,
         \z80_core/i_tv80_core/i_mcode/n432 ,
         \z80_core/i_tv80_core/i_mcode/n431 ,
         \z80_core/i_tv80_core/i_mcode/n430 ,
         \z80_core/i_tv80_core/i_mcode/n429 ,
         \z80_core/i_tv80_core/i_mcode/n428 ,
         \z80_core/i_tv80_core/i_mcode/n427 ,
         \z80_core/i_tv80_core/i_mcode/n426 ,
         \z80_core/i_tv80_core/i_mcode/n425 ,
         \z80_core/i_tv80_core/i_mcode/n424 ,
         \z80_core/i_tv80_core/i_mcode/n423 ,
         \z80_core/i_tv80_core/i_mcode/n422 ,
         \z80_core/i_tv80_core/i_mcode/n421 ,
         \z80_core/i_tv80_core/i_mcode/n420 ,
         \z80_core/i_tv80_core/i_mcode/n419 ,
         \z80_core/i_tv80_core/i_mcode/n418 ,
         \z80_core/i_tv80_core/i_mcode/n417 ,
         \z80_core/i_tv80_core/i_mcode/n416 ,
         \z80_core/i_tv80_core/i_mcode/n415 ,
         \z80_core/i_tv80_core/i_mcode/n414 ,
         \z80_core/i_tv80_core/i_mcode/n413 ,
         \z80_core/i_tv80_core/i_mcode/n412 ,
         \z80_core/i_tv80_core/i_mcode/n411 ,
         \z80_core/i_tv80_core/i_mcode/n410 ,
         \z80_core/i_tv80_core/i_mcode/n409 ,
         \z80_core/i_tv80_core/i_mcode/n408 ,
         \z80_core/i_tv80_core/i_mcode/n407 ,
         \z80_core/i_tv80_core/i_mcode/n406 ,
         \z80_core/i_tv80_core/i_mcode/n405 ,
         \z80_core/i_tv80_core/i_mcode/n404 ,
         \z80_core/i_tv80_core/i_mcode/n403 ,
         \z80_core/i_tv80_core/i_mcode/n402 ,
         \z80_core/i_tv80_core/i_mcode/n401 ,
         \z80_core/i_tv80_core/i_mcode/n400 ,
         \z80_core/i_tv80_core/i_mcode/n399 ,
         \z80_core/i_tv80_core/i_mcode/n398 ,
         \z80_core/i_tv80_core/i_mcode/n397 ,
         \z80_core/i_tv80_core/i_mcode/n396 ,
         \z80_core/i_tv80_core/i_mcode/n395 ,
         \z80_core/i_tv80_core/i_mcode/n394 ,
         \z80_core/i_tv80_core/i_mcode/n393 ,
         \z80_core/i_tv80_core/i_mcode/n392 ,
         \z80_core/i_tv80_core/i_mcode/n391 ,
         \z80_core/i_tv80_core/i_mcode/n390 ,
         \z80_core/i_tv80_core/i_mcode/n389 ,
         \z80_core/i_tv80_core/i_mcode/n388 ,
         \z80_core/i_tv80_core/i_mcode/n387 ,
         \z80_core/i_tv80_core/i_mcode/n386 ,
         \z80_core/i_tv80_core/i_mcode/n385 ,
         \z80_core/i_tv80_core/i_mcode/n384 ,
         \z80_core/i_tv80_core/i_mcode/n383 ,
         \z80_core/i_tv80_core/i_mcode/n382 ,
         \z80_core/i_tv80_core/i_mcode/n381 ,
         \z80_core/i_tv80_core/i_mcode/n380 ,
         \z80_core/i_tv80_core/i_mcode/n379 ,
         \z80_core/i_tv80_core/i_mcode/n378 ,
         \z80_core/i_tv80_core/i_mcode/n377 ,
         \z80_core/i_tv80_core/i_mcode/n376 ,
         \z80_core/i_tv80_core/i_mcode/n375 ,
         \z80_core/i_tv80_core/i_mcode/n374 ,
         \z80_core/i_tv80_core/i_mcode/n373 ,
         \z80_core/i_tv80_core/i_mcode/n372 ,
         \z80_core/i_tv80_core/i_mcode/n371 ,
         \z80_core/i_tv80_core/i_mcode/n370 ,
         \z80_core/i_tv80_core/i_mcode/n369 ,
         \z80_core/i_tv80_core/i_mcode/n368 ,
         \z80_core/i_tv80_core/i_mcode/n367 ,
         \z80_core/i_tv80_core/i_mcode/n366 ,
         \z80_core/i_tv80_core/i_mcode/n365 ,
         \z80_core/i_tv80_core/i_mcode/n364 ,
         \z80_core/i_tv80_core/i_mcode/n363 ,
         \z80_core/i_tv80_core/i_mcode/n362 ,
         \z80_core/i_tv80_core/i_mcode/n361 ,
         \z80_core/i_tv80_core/i_mcode/n360 ,
         \z80_core/i_tv80_core/i_mcode/n359 ,
         \z80_core/i_tv80_core/i_mcode/n358 ,
         \z80_core/i_tv80_core/i_mcode/n357 ,
         \z80_core/i_tv80_core/i_mcode/n356 ,
         \z80_core/i_tv80_core/i_mcode/n355 ,
         \z80_core/i_tv80_core/i_mcode/n354 ,
         \z80_core/i_tv80_core/i_mcode/n353 ,
         \z80_core/i_tv80_core/i_mcode/n352 ,
         \z80_core/i_tv80_core/i_mcode/n351 ,
         \z80_core/i_tv80_core/i_mcode/n350 ,
         \z80_core/i_tv80_core/i_mcode/n349 ,
         \z80_core/i_tv80_core/i_mcode/n348 ,
         \z80_core/i_tv80_core/i_mcode/n347 ,
         \z80_core/i_tv80_core/i_mcode/n346 ,
         \z80_core/i_tv80_core/i_mcode/n345 ,
         \z80_core/i_tv80_core/i_mcode/n344 ,
         \z80_core/i_tv80_core/i_mcode/n343 ,
         \z80_core/i_tv80_core/i_mcode/n342 ,
         \z80_core/i_tv80_core/i_mcode/n341 ,
         \z80_core/i_tv80_core/i_mcode/n340 ,
         \z80_core/i_tv80_core/i_mcode/n339 ,
         \z80_core/i_tv80_core/i_mcode/n338 ,
         \z80_core/i_tv80_core/i_mcode/n337 ,
         \z80_core/i_tv80_core/i_mcode/n336 ,
         \z80_core/i_tv80_core/i_mcode/n335 ,
         \z80_core/i_tv80_core/i_mcode/n334 ,
         \z80_core/i_tv80_core/i_mcode/n333 ,
         \z80_core/i_tv80_core/i_mcode/n332 ,
         \z80_core/i_tv80_core/i_mcode/n331 ,
         \z80_core/i_tv80_core/i_mcode/n330 ,
         \z80_core/i_tv80_core/i_mcode/n329 ,
         \z80_core/i_tv80_core/i_mcode/n328 ,
         \z80_core/i_tv80_core/i_mcode/n327 ,
         \z80_core/i_tv80_core/i_mcode/n326 ,
         \z80_core/i_tv80_core/i_mcode/n325 ,
         \z80_core/i_tv80_core/i_mcode/n324 ,
         \z80_core/i_tv80_core/i_mcode/n323 ,
         \z80_core/i_tv80_core/i_mcode/n322 ,
         \z80_core/i_tv80_core/i_mcode/n321 ,
         \z80_core/i_tv80_core/i_mcode/n320 ,
         \z80_core/i_tv80_core/i_mcode/n319 ,
         \z80_core/i_tv80_core/i_mcode/n318 ,
         \z80_core/i_tv80_core/i_mcode/n317 ,
         \z80_core/i_tv80_core/i_mcode/n316 ,
         \z80_core/i_tv80_core/i_mcode/n315 ,
         \z80_core/i_tv80_core/i_mcode/n314 ,
         \z80_core/i_tv80_core/i_mcode/n313 ,
         \z80_core/i_tv80_core/i_mcode/n312 ,
         \z80_core/i_tv80_core/i_mcode/n311 ,
         \z80_core/i_tv80_core/i_mcode/n310 ,
         \z80_core/i_tv80_core/i_mcode/n309 ,
         \z80_core/i_tv80_core/i_mcode/n308 ,
         \z80_core/i_tv80_core/i_mcode/n307 ,
         \z80_core/i_tv80_core/i_mcode/n306 ,
         \z80_core/i_tv80_core/i_mcode/n305 ,
         \z80_core/i_tv80_core/i_mcode/n304 ,
         \z80_core/i_tv80_core/i_mcode/n303 ,
         \z80_core/i_tv80_core/i_mcode/n302 ,
         \z80_core/i_tv80_core/i_mcode/n301 ,
         \z80_core/i_tv80_core/i_mcode/n300 ,
         \z80_core/i_tv80_core/i_mcode/n299 ,
         \z80_core/i_tv80_core/i_mcode/n298 ,
         \z80_core/i_tv80_core/i_mcode/n297 ,
         \z80_core/i_tv80_core/i_mcode/n296 ,
         \z80_core/i_tv80_core/i_mcode/n295 ,
         \z80_core/i_tv80_core/i_mcode/n294 ,
         \z80_core/i_tv80_core/i_mcode/n293 ,
         \z80_core/i_tv80_core/i_mcode/n292 ,
         \z80_core/i_tv80_core/i_mcode/n291 ,
         \z80_core/i_tv80_core/i_mcode/n290 ,
         \z80_core/i_tv80_core/i_mcode/n289 ,
         \z80_core/i_tv80_core/i_mcode/n288 ,
         \z80_core/i_tv80_core/i_mcode/n287 ,
         \z80_core/i_tv80_core/i_mcode/n286 ,
         \z80_core/i_tv80_core/i_mcode/n285 ,
         \z80_core/i_tv80_core/i_mcode/n284 ,
         \z80_core/i_tv80_core/i_mcode/n283 ,
         \z80_core/i_tv80_core/i_mcode/n282 ,
         \z80_core/i_tv80_core/i_mcode/n281 ,
         \z80_core/i_tv80_core/i_mcode/n280 ,
         \z80_core/i_tv80_core/i_mcode/n279 ,
         \z80_core/i_tv80_core/i_mcode/n278 ,
         \z80_core/i_tv80_core/i_mcode/n277 ,
         \z80_core/i_tv80_core/i_mcode/n276 ,
         \z80_core/i_tv80_core/i_mcode/n275 ,
         \z80_core/i_tv80_core/i_mcode/n274 ,
         \z80_core/i_tv80_core/i_mcode/n273 ,
         \z80_core/i_tv80_core/i_mcode/n272 ,
         \z80_core/i_tv80_core/i_mcode/n271 ,
         \z80_core/i_tv80_core/i_mcode/n270 ,
         \z80_core/i_tv80_core/i_mcode/n269 ,
         \z80_core/i_tv80_core/i_mcode/n268 ,
         \z80_core/i_tv80_core/i_mcode/n267 ,
         \z80_core/i_tv80_core/i_mcode/n266 ,
         \z80_core/i_tv80_core/i_mcode/n265 ,
         \z80_core/i_tv80_core/i_mcode/n264 ,
         \z80_core/i_tv80_core/i_mcode/n263 ,
         \z80_core/i_tv80_core/i_mcode/n262 ,
         \z80_core/i_tv80_core/i_mcode/n261 ,
         \z80_core/i_tv80_core/i_mcode/n260 ,
         \z80_core/i_tv80_core/i_mcode/n259 ,
         \z80_core/i_tv80_core/i_mcode/n258 ,
         \z80_core/i_tv80_core/i_mcode/n257 ,
         \z80_core/i_tv80_core/i_mcode/n256 ,
         \z80_core/i_tv80_core/i_mcode/n255 ,
         \z80_core/i_tv80_core/i_mcode/n254 ,
         \z80_core/i_tv80_core/i_mcode/n253 ,
         \z80_core/i_tv80_core/i_mcode/n252 ,
         \z80_core/i_tv80_core/i_mcode/n251 ,
         \z80_core/i_tv80_core/i_mcode/n250 ,
         \z80_core/i_tv80_core/i_mcode/n249 ,
         \z80_core/i_tv80_core/i_mcode/n248 ,
         \z80_core/i_tv80_core/i_mcode/n247 ,
         \z80_core/i_tv80_core/i_mcode/n246 ,
         \z80_core/i_tv80_core/i_mcode/n245 ,
         \z80_core/i_tv80_core/i_mcode/n244 ,
         \z80_core/i_tv80_core/i_mcode/n243 ,
         \z80_core/i_tv80_core/i_mcode/n242 ,
         \z80_core/i_tv80_core/i_mcode/n241 ,
         \z80_core/i_tv80_core/i_mcode/n240 ,
         \z80_core/i_tv80_core/i_mcode/n239 ,
         \z80_core/i_tv80_core/i_mcode/n238 ,
         \z80_core/i_tv80_core/i_mcode/n237 ,
         \z80_core/i_tv80_core/i_mcode/n236 ,
         \z80_core/i_tv80_core/i_mcode/n235 ,
         \z80_core/i_tv80_core/i_mcode/n234 ,
         \z80_core/i_tv80_core/i_mcode/n233 ,
         \z80_core/i_tv80_core/i_mcode/n232 ,
         \z80_core/i_tv80_core/i_mcode/n231 ,
         \z80_core/i_tv80_core/i_mcode/n230 ,
         \z80_core/i_tv80_core/i_mcode/n229 ,
         \z80_core/i_tv80_core/i_mcode/n228 ,
         \z80_core/i_tv80_core/i_mcode/n227 ,
         \z80_core/i_tv80_core/i_mcode/n226 ,
         \z80_core/i_tv80_core/i_mcode/n225 ,
         \z80_core/i_tv80_core/i_mcode/n224 ,
         \z80_core/i_tv80_core/i_mcode/n223 ,
         \z80_core/i_tv80_core/i_mcode/n222 ,
         \z80_core/i_tv80_core/i_mcode/n221 ,
         \z80_core/i_tv80_core/i_mcode/n220 ,
         \z80_core/i_tv80_core/i_mcode/n219 ,
         \z80_core/i_tv80_core/i_mcode/n218 ,
         \z80_core/i_tv80_core/i_mcode/n217 ,
         \z80_core/i_tv80_core/i_mcode/n216 ,
         \z80_core/i_tv80_core/i_mcode/n215 ,
         \z80_core/i_tv80_core/i_mcode/n214 ,
         \z80_core/i_tv80_core/i_mcode/n213 ,
         \z80_core/i_tv80_core/i_mcode/n212 ,
         \z80_core/i_tv80_core/i_mcode/n211 ,
         \z80_core/i_tv80_core/i_mcode/n210 ,
         \z80_core/i_tv80_core/i_mcode/n209 ,
         \z80_core/i_tv80_core/i_mcode/n208 ,
         \z80_core/i_tv80_core/i_mcode/n207 ,
         \z80_core/i_tv80_core/i_mcode/n206 ,
         \z80_core/i_tv80_core/i_mcode/n205 ,
         \z80_core/i_tv80_core/i_mcode/n204 ,
         \z80_core/i_tv80_core/i_mcode/n203 ,
         \z80_core/i_tv80_core/i_mcode/n202 ,
         \z80_core/i_tv80_core/i_mcode/n201 ,
         \z80_core/i_tv80_core/i_mcode/n200 ,
         \z80_core/i_tv80_core/i_mcode/n199 ,
         \z80_core/i_tv80_core/i_mcode/n198 ,
         \z80_core/i_tv80_core/i_mcode/n197 ,
         \z80_core/i_tv80_core/i_mcode/n196 ,
         \z80_core/i_tv80_core/i_mcode/n195 ,
         \z80_core/i_tv80_core/i_mcode/n194 ,
         \z80_core/i_tv80_core/i_mcode/n193 ,
         \z80_core/i_tv80_core/i_mcode/n192 ,
         \z80_core/i_tv80_core/i_mcode/n191 ,
         \z80_core/i_tv80_core/i_mcode/n190 ,
         \z80_core/i_tv80_core/i_mcode/n189 ,
         \z80_core/i_tv80_core/i_mcode/n188 ,
         \z80_core/i_tv80_core/i_mcode/n187 ,
         \z80_core/i_tv80_core/i_mcode/n186 ,
         \z80_core/i_tv80_core/i_mcode/n185 ,
         \z80_core/i_tv80_core/i_mcode/n184 ,
         \z80_core/i_tv80_core/i_mcode/n183 ,
         \z80_core/i_tv80_core/i_mcode/n182 ,
         \z80_core/i_tv80_core/i_mcode/n181 ,
         \z80_core/i_tv80_core/i_mcode/n180 ,
         \z80_core/i_tv80_core/i_mcode/n179 ,
         \z80_core/i_tv80_core/i_mcode/n178 ,
         \z80_core/i_tv80_core/i_mcode/n177 ,
         \z80_core/i_tv80_core/i_mcode/n176 ,
         \z80_core/i_tv80_core/i_mcode/n175 ,
         \z80_core/i_tv80_core/i_mcode/n174 ,
         \z80_core/i_tv80_core/i_mcode/n173 ,
         \z80_core/i_tv80_core/i_mcode/n172 ,
         \z80_core/i_tv80_core/i_mcode/n171 ,
         \z80_core/i_tv80_core/i_mcode/n170 ,
         \z80_core/i_tv80_core/i_mcode/n169 ,
         \z80_core/i_tv80_core/i_mcode/n168 ,
         \z80_core/i_tv80_core/i_mcode/n167 ,
         \z80_core/i_tv80_core/i_mcode/n166 ,
         \z80_core/i_tv80_core/i_mcode/n165 ,
         \z80_core/i_tv80_core/i_mcode/n164 ,
         \z80_core/i_tv80_core/i_mcode/n163 ,
         \z80_core/i_tv80_core/i_mcode/n162 ,
         \z80_core/i_tv80_core/i_mcode/n161 ,
         \z80_core/i_tv80_core/i_mcode/n160 ,
         \z80_core/i_tv80_core/i_mcode/n159 ,
         \z80_core/i_tv80_core/i_mcode/n158 ,
         \z80_core/i_tv80_core/i_mcode/n157 ,
         \z80_core/i_tv80_core/i_mcode/n156 ,
         \z80_core/i_tv80_core/i_mcode/n155 ,
         \z80_core/i_tv80_core/i_mcode/n154 ,
         \z80_core/i_tv80_core/i_mcode/n153 ,
         \z80_core/i_tv80_core/i_mcode/n152 ,
         \z80_core/i_tv80_core/i_mcode/n151 ,
         \z80_core/i_tv80_core/i_mcode/n150 ,
         \z80_core/i_tv80_core/i_alu/n272 , \z80_core/i_tv80_core/i_alu/n271 ,
         \z80_core/i_tv80_core/i_alu/n270 , \z80_core/i_tv80_core/i_alu/n269 ,
         \z80_core/i_tv80_core/i_alu/n268 , \z80_core/i_tv80_core/i_alu/n267 ,
         \z80_core/i_tv80_core/i_alu/n266 , \z80_core/i_tv80_core/i_alu/n265 ,
         \z80_core/i_tv80_core/i_alu/n264 , \z80_core/i_tv80_core/i_alu/n263 ,
         \z80_core/i_tv80_core/i_alu/n262 , \z80_core/i_tv80_core/i_alu/n261 ,
         \z80_core/i_tv80_core/i_alu/n260 , \z80_core/i_tv80_core/i_alu/n259 ,
         \z80_core/i_tv80_core/i_alu/n258 , \z80_core/i_tv80_core/i_alu/n257 ,
         \z80_core/i_tv80_core/i_alu/n256 , \z80_core/i_tv80_core/i_alu/n255 ,
         \z80_core/i_tv80_core/i_alu/n254 , \z80_core/i_tv80_core/i_alu/n253 ,
         \z80_core/i_tv80_core/i_alu/n252 , \z80_core/i_tv80_core/i_alu/n251 ,
         \z80_core/i_tv80_core/i_alu/n250 , \z80_core/i_tv80_core/i_alu/n249 ,
         \z80_core/i_tv80_core/i_alu/n248 , \z80_core/i_tv80_core/i_alu/n247 ,
         \z80_core/i_tv80_core/i_alu/n246 , \z80_core/i_tv80_core/i_alu/n245 ,
         \z80_core/i_tv80_core/i_alu/n99 , \z80_core/i_tv80_core/i_alu/n98 ,
         \z80_core/i_tv80_core/i_alu/n97 , \z80_core/i_tv80_core/i_alu/n96 ,
         \z80_core/i_tv80_core/i_alu/n95 , \z80_core/i_tv80_core/i_alu/n94 ,
         \z80_core/i_tv80_core/i_alu/n93 , \z80_core/i_tv80_core/i_alu/n92 ,
         \z80_core/i_tv80_core/i_alu/n91 , \z80_core/i_tv80_core/i_alu/n90 ,
         \z80_core/i_tv80_core/i_alu/n89 , \z80_core/i_tv80_core/i_alu/n88 ,
         \z80_core/i_tv80_core/i_alu/n87 , \z80_core/i_tv80_core/i_alu/n86 ,
         \z80_core/i_tv80_core/i_alu/n85 , \z80_core/i_tv80_core/i_alu/n84 ,
         \z80_core/i_tv80_core/i_alu/n83 , \z80_core/i_tv80_core/i_alu/n82 ,
         \z80_core/i_tv80_core/i_alu/n81 , \z80_core/i_tv80_core/i_alu/n80 ,
         \z80_core/i_tv80_core/i_alu/n79 , \z80_core/i_tv80_core/i_alu/n78 ,
         \z80_core/i_tv80_core/i_alu/n77 , \z80_core/i_tv80_core/i_alu/n76 ,
         \z80_core/i_tv80_core/i_alu/n75 , \z80_core/i_tv80_core/i_alu/n74 ,
         \z80_core/i_tv80_core/i_alu/n73 , \z80_core/i_tv80_core/i_alu/n72 ,
         \z80_core/i_tv80_core/i_alu/n71 , \z80_core/i_tv80_core/i_alu/n70 ,
         \z80_core/i_tv80_core/i_alu/n69 , \z80_core/i_tv80_core/i_alu/n68 ,
         \z80_core/i_tv80_core/i_alu/n67 , \z80_core/i_tv80_core/i_alu/n66 ,
         \z80_core/i_tv80_core/i_alu/n65 , \z80_core/i_tv80_core/i_alu/n64 ,
         \z80_core/i_tv80_core/i_alu/n63 , \z80_core/i_tv80_core/i_alu/n62 ,
         \z80_core/i_tv80_core/i_alu/n61 , \z80_core/i_tv80_core/i_alu/n60 ,
         \z80_core/i_tv80_core/i_alu/n59 , \z80_core/i_tv80_core/i_alu/n58 ,
         \z80_core/i_tv80_core/i_alu/n57 , \z80_core/i_tv80_core/i_alu/n56 ,
         \z80_core/i_tv80_core/i_alu/n55 , \z80_core/i_tv80_core/i_alu/n54 ,
         \z80_core/i_tv80_core/i_alu/n53 , \z80_core/i_tv80_core/i_alu/n52 ,
         \z80_core/i_tv80_core/i_alu/n51 , \z80_core/i_tv80_core/i_alu/n50 ,
         \z80_core/i_tv80_core/i_alu/n49 , \z80_core/i_tv80_core/i_alu/n48 ,
         \z80_core/i_tv80_core/i_alu/n47 , \z80_core/i_tv80_core/i_alu/n46 ,
         \z80_core/i_tv80_core/i_alu/n45 , \z80_core/i_tv80_core/i_alu/n44 ,
         \z80_core/i_tv80_core/i_alu/n43 , \z80_core/i_tv80_core/i_alu/n42 ,
         \z80_core/i_tv80_core/i_alu/n41 , \z80_core/i_tv80_core/i_alu/n40 ,
         \z80_core/i_tv80_core/i_alu/n39 , \z80_core/i_tv80_core/i_alu/n38 ,
         \z80_core/i_tv80_core/i_alu/n37 , \z80_core/i_tv80_core/i_alu/n36 ,
         \z80_core/i_tv80_core/i_alu/n35 , \z80_core/i_tv80_core/i_alu/n34 ,
         \z80_core/i_tv80_core/i_alu/n33 , \z80_core/i_tv80_core/i_alu/n32 ,
         \z80_core/i_tv80_core/i_alu/n31 , \z80_core/i_tv80_core/i_alu/n30 ,
         \z80_core/i_tv80_core/i_alu/n29 , \z80_core/i_tv80_core/i_alu/n28 ,
         \z80_core/i_tv80_core/i_alu/n27 , \z80_core/i_tv80_core/i_alu/n26 ,
         \z80_core/i_tv80_core/i_alu/n25 , \z80_core/i_tv80_core/i_alu/n24 ,
         \z80_core/i_tv80_core/i_alu/n23 , \z80_core/i_tv80_core/i_alu/n22 ,
         \z80_core/i_tv80_core/i_alu/n21 , \z80_core/i_tv80_core/i_alu/n20 ,
         \z80_core/i_tv80_core/i_alu/n19 , \z80_core/i_tv80_core/i_alu/n18 ,
         \z80_core/i_tv80_core/i_alu/n17 , \z80_core/i_tv80_core/i_alu/n16 ,
         \z80_core/i_tv80_core/i_alu/n15 , \z80_core/i_tv80_core/i_alu/n14 ,
         \z80_core/i_tv80_core/i_alu/n13 , \z80_core/i_tv80_core/i_alu/n12 ,
         \z80_core/i_tv80_core/i_alu/n11 , \z80_core/i_tv80_core/i_alu/n10 ,
         \z80_core/i_tv80_core/i_alu/n9 , \z80_core/i_tv80_core/i_alu/n8 ,
         \z80_core/i_tv80_core/i_alu/n7 , \z80_core/i_tv80_core/i_alu/n6 ,
         \z80_core/i_tv80_core/i_alu/n5 , \z80_core/i_tv80_core/i_alu/n4 ,
         \z80_core/i_tv80_core/i_alu/n3 , \z80_core/i_tv80_core/i_alu/n2 ,
         \z80_core/i_tv80_core/i_alu/n1 , \z80_core/i_tv80_core/i_alu/n244 ,
         \z80_core/i_tv80_core/i_alu/n243 , \z80_core/i_tv80_core/i_alu/n242 ,
         \z80_core/i_tv80_core/i_alu/n241 , \z80_core/i_tv80_core/i_alu/n240 ,
         \z80_core/i_tv80_core/i_alu/n239 , \z80_core/i_tv80_core/i_alu/n238 ,
         \z80_core/i_tv80_core/i_alu/n237 , \z80_core/i_tv80_core/i_alu/n236 ,
         \z80_core/i_tv80_core/i_alu/n235 , \z80_core/i_tv80_core/i_alu/n234 ,
         \z80_core/i_tv80_core/i_alu/n233 , \z80_core/i_tv80_core/i_alu/n232 ,
         \z80_core/i_tv80_core/i_alu/n231 , \z80_core/i_tv80_core/i_alu/n230 ,
         \z80_core/i_tv80_core/i_alu/n229 , \z80_core/i_tv80_core/i_alu/n228 ,
         \z80_core/i_tv80_core/i_alu/n227 , \z80_core/i_tv80_core/i_alu/n226 ,
         \z80_core/i_tv80_core/i_alu/n225 , \z80_core/i_tv80_core/i_alu/n224 ,
         \z80_core/i_tv80_core/i_alu/n223 , \z80_core/i_tv80_core/i_alu/n222 ,
         \z80_core/i_tv80_core/i_alu/n221 , \z80_core/i_tv80_core/i_alu/n220 ,
         \z80_core/i_tv80_core/i_alu/n219 , \z80_core/i_tv80_core/i_alu/n218 ,
         \z80_core/i_tv80_core/i_alu/n217 , \z80_core/i_tv80_core/i_alu/n216 ,
         \z80_core/i_tv80_core/i_alu/n215 , \z80_core/i_tv80_core/i_alu/n214 ,
         \z80_core/i_tv80_core/i_alu/n213 , \z80_core/i_tv80_core/i_alu/n212 ,
         \z80_core/i_tv80_core/i_alu/n211 , \z80_core/i_tv80_core/i_alu/n210 ,
         \z80_core/i_tv80_core/i_alu/n209 , \z80_core/i_tv80_core/i_alu/n208 ,
         \z80_core/i_tv80_core/i_alu/n207 , \z80_core/i_tv80_core/i_alu/n206 ,
         \z80_core/i_tv80_core/i_alu/n205 , \z80_core/i_tv80_core/i_alu/n204 ,
         \z80_core/i_tv80_core/i_alu/n203 , \z80_core/i_tv80_core/i_alu/n202 ,
         \z80_core/i_tv80_core/i_alu/n201 , \z80_core/i_tv80_core/i_alu/n200 ,
         \z80_core/i_tv80_core/i_alu/n199 , \z80_core/i_tv80_core/i_alu/n198 ,
         \z80_core/i_tv80_core/i_alu/n197 , \z80_core/i_tv80_core/i_alu/n196 ,
         \z80_core/i_tv80_core/i_alu/n195 , \z80_core/i_tv80_core/i_alu/n194 ,
         \z80_core/i_tv80_core/i_alu/n193 , \z80_core/i_tv80_core/i_alu/n192 ,
         \z80_core/i_tv80_core/i_alu/n191 , \z80_core/i_tv80_core/i_alu/n190 ,
         \z80_core/i_tv80_core/i_alu/n189 , \z80_core/i_tv80_core/i_alu/n188 ,
         \z80_core/i_tv80_core/i_alu/n187 , \z80_core/i_tv80_core/i_alu/n186 ,
         \z80_core/i_tv80_core/i_alu/n185 , \z80_core/i_tv80_core/i_alu/n184 ,
         \z80_core/i_tv80_core/i_alu/n183 , \z80_core/i_tv80_core/i_alu/n182 ,
         \z80_core/i_tv80_core/i_alu/n181 , \z80_core/i_tv80_core/i_alu/n180 ,
         \z80_core/i_tv80_core/i_alu/n179 , \z80_core/i_tv80_core/i_alu/n178 ,
         \z80_core/i_tv80_core/i_alu/n177 , \z80_core/i_tv80_core/i_alu/n176 ,
         \z80_core/i_tv80_core/i_alu/n175 , \z80_core/i_tv80_core/i_alu/n174 ,
         \z80_core/i_tv80_core/i_alu/n173 , \z80_core/i_tv80_core/i_alu/n172 ,
         \z80_core/i_tv80_core/i_alu/n171 , \z80_core/i_tv80_core/i_alu/n170 ,
         \z80_core/i_tv80_core/i_alu/n169 , \z80_core/i_tv80_core/i_alu/n168 ,
         \z80_core/i_tv80_core/i_alu/n167 , \z80_core/i_tv80_core/i_alu/n166 ,
         \z80_core/i_tv80_core/i_alu/n165 , \z80_core/i_tv80_core/i_alu/n164 ,
         \z80_core/i_tv80_core/i_alu/n163 , \z80_core/i_tv80_core/i_alu/n162 ,
         \z80_core/i_tv80_core/i_alu/n161 , \z80_core/i_tv80_core/i_alu/n160 ,
         \z80_core/i_tv80_core/i_alu/n159 , \z80_core/i_tv80_core/i_alu/n158 ,
         \z80_core/i_tv80_core/i_alu/n157 , \z80_core/i_tv80_core/i_alu/n156 ,
         \z80_core/i_tv80_core/i_alu/n155 , \z80_core/i_tv80_core/i_alu/n154 ,
         \z80_core/i_tv80_core/i_alu/n153 , \z80_core/i_tv80_core/i_alu/n152 ,
         \z80_core/i_tv80_core/i_alu/n151 , \z80_core/i_tv80_core/i_alu/n150 ,
         \z80_core/i_tv80_core/i_alu/n149 , \z80_core/i_tv80_core/i_alu/n148 ,
         \z80_core/i_tv80_core/i_alu/n147 , \z80_core/i_tv80_core/i_alu/n146 ,
         \z80_core/i_tv80_core/i_alu/n145 , \z80_core/i_tv80_core/i_alu/n144 ,
         \z80_core/i_tv80_core/i_alu/n143 , \z80_core/i_tv80_core/i_alu/n142 ,
         \z80_core/i_tv80_core/i_alu/n141 , \z80_core/i_tv80_core/i_alu/n140 ,
         \z80_core/i_tv80_core/i_alu/n139 , \z80_core/i_tv80_core/i_alu/n138 ,
         \z80_core/i_tv80_core/i_alu/n137 , \z80_core/i_tv80_core/i_alu/n136 ,
         \z80_core/i_tv80_core/i_alu/n135 , \z80_core/i_tv80_core/i_alu/n134 ,
         \z80_core/i_tv80_core/i_alu/n133 , \z80_core/i_tv80_core/i_alu/n132 ,
         \z80_core/i_tv80_core/i_alu/n131 , \z80_core/i_tv80_core/i_alu/n130 ,
         \z80_core/i_tv80_core/i_alu/n129 , \z80_core/i_tv80_core/i_alu/n128 ,
         \z80_core/i_tv80_core/i_alu/n127 , \z80_core/i_tv80_core/i_alu/n126 ,
         \z80_core/i_tv80_core/i_alu/n125 , \z80_core/i_tv80_core/i_alu/n124 ,
         \z80_core/i_tv80_core/i_alu/n123 , \z80_core/i_tv80_core/i_alu/n122 ,
         \z80_core/i_tv80_core/i_alu/n121 , \z80_core/i_tv80_core/i_alu/n120 ,
         \z80_core/i_tv80_core/i_alu/n119 , \z80_core/i_tv80_core/i_alu/n118 ,
         \z80_core/i_tv80_core/i_alu/n117 , \z80_core/i_tv80_core/i_alu/n116 ,
         \z80_core/i_tv80_core/i_alu/n115 , \z80_core/i_tv80_core/i_alu/n114 ,
         \z80_core/i_tv80_core/i_alu/n113 , \z80_core/i_tv80_core/i_alu/n112 ,
         \z80_core/i_tv80_core/i_alu/n111 , \z80_core/i_tv80_core/i_alu/n110 ,
         \z80_core/i_tv80_core/i_alu/n109 , \z80_core/i_tv80_core/i_alu/n108 ,
         \z80_core/i_tv80_core/i_alu/n107 , \z80_core/i_tv80_core/i_alu/n106 ,
         \z80_core/i_tv80_core/i_alu/n105 , \z80_core/i_tv80_core/i_alu/n104 ,
         \z80_core/i_tv80_core/i_alu/n103 , \z80_core/i_tv80_core/i_alu/n102 ,
         \z80_core/i_tv80_core/i_alu/n101 , \z80_core/i_tv80_core/i_alu/n100 ,
         \z80_core/i_tv80_core/i_alu/N323 , \z80_core/i_tv80_core/i_alu/N322 ,
         \z80_core/i_tv80_core/i_alu/N321 , \z80_core/i_tv80_core/i_alu/N320 ,
         \z80_core/i_tv80_core/i_alu/N319 , \z80_core/i_tv80_core/i_alu/N318 ,
         \z80_core/i_tv80_core/i_alu/N317 , \z80_core/i_tv80_core/i_alu/N316 ,
         \z80_core/i_tv80_core/i_alu/N315 , \z80_core/i_tv80_core/i_alu/N244 ,
         \z80_core/i_tv80_core/i_alu/N240 , \z80_core/i_tv80_core/i_alu/N234 ,
         \z80_core/i_tv80_core/i_alu/N219 , \z80_core/i_tv80_core/i_alu/N214 ,
         \z80_core/i_tv80_core/i_alu/N212 , \z80_core/i_tv80_core/i_alu/N211 ,
         \z80_core/i_tv80_core/i_alu/N210 , \z80_core/i_tv80_core/i_alu/N209 ,
         \z80_core/i_tv80_core/i_alu/N208 , \z80_core/i_tv80_core/i_alu/N205 ,
         \z80_core/i_tv80_core/i_alu/N204 , \z80_core/i_tv80_core/i_alu/N203 ,
         \z80_core/i_tv80_core/i_alu/N202 , \z80_core/i_tv80_core/i_alu/N201 ,
         \z80_core/i_tv80_core/i_alu/N200 ,
         \z80_core/i_tv80_core/i_alu/Carry_v ,
         \z80_core/i_tv80_core/i_alu/N66 ,
         \z80_core/i_tv80_core/i_alu/Carry7_v ,
         \z80_core/i_tv80_core/i_alu/N60 , \z80_core/i_tv80_core/i_alu/N59 ,
         \z80_core/i_tv80_core/i_alu/N58 ,
         \z80_core/i_tv80_core/i_alu/HalfCarry_v ,
         \z80_core/i_tv80_core/i_alu/N49 , \z80_core/i_tv80_core/i_alu/N48 ,
         \z80_core/i_tv80_core/i_alu/N47 , \z80_core/i_tv80_core/i_alu/N46 ,
         \z80_core/i_tv80_core/i_alu/N41 , \z80_core/i_tv80_core/i_reg/n411 ,
         \z80_core/i_tv80_core/i_reg/n410 , \z80_core/i_tv80_core/i_reg/n409 ,
         \z80_core/i_tv80_core/i_reg/n408 , \z80_core/i_tv80_core/i_reg/n407 ,
         \z80_core/i_tv80_core/i_reg/n406 , \z80_core/i_tv80_core/i_reg/n405 ,
         \z80_core/i_tv80_core/i_reg/n404 , \z80_core/i_tv80_core/i_reg/n403 ,
         \z80_core/i_tv80_core/i_reg/n402 , \z80_core/i_tv80_core/i_reg/n401 ,
         \z80_core/i_tv80_core/i_reg/n400 , \z80_core/i_tv80_core/i_reg/n399 ,
         \z80_core/i_tv80_core/i_reg/n398 , \z80_core/i_tv80_core/i_reg/n397 ,
         \z80_core/i_tv80_core/i_reg/n396 , \z80_core/i_tv80_core/i_reg/n395 ,
         \z80_core/i_tv80_core/i_reg/n394 , \z80_core/i_tv80_core/i_reg/n393 ,
         \z80_core/i_tv80_core/i_reg/n392 , \z80_core/i_tv80_core/i_reg/n391 ,
         \z80_core/i_tv80_core/i_reg/n390 , \z80_core/i_tv80_core/i_reg/n389 ,
         \z80_core/i_tv80_core/i_reg/n388 , \z80_core/i_tv80_core/i_reg/n387 ,
         \z80_core/i_tv80_core/i_reg/n386 , \z80_core/i_tv80_core/i_reg/n385 ,
         \z80_core/i_tv80_core/i_reg/n384 , \z80_core/i_tv80_core/i_reg/n383 ,
         \z80_core/i_tv80_core/i_reg/n382 , \z80_core/i_tv80_core/i_reg/n381 ,
         \z80_core/i_tv80_core/i_reg/n380 , \z80_core/i_tv80_core/i_reg/n379 ,
         \z80_core/i_tv80_core/i_reg/n378 , \z80_core/i_tv80_core/i_reg/n377 ,
         \z80_core/i_tv80_core/i_reg/n376 , \z80_core/i_tv80_core/i_reg/n375 ,
         \z80_core/i_tv80_core/i_reg/n374 , \z80_core/i_tv80_core/i_reg/n373 ,
         \z80_core/i_tv80_core/i_reg/n372 , \z80_core/i_tv80_core/i_reg/n371 ,
         \z80_core/i_tv80_core/i_reg/n370 , \z80_core/i_tv80_core/i_reg/n369 ,
         \z80_core/i_tv80_core/i_reg/n368 , \z80_core/i_tv80_core/i_reg/n367 ,
         \z80_core/i_tv80_core/i_reg/n366 , \z80_core/i_tv80_core/i_reg/n365 ,
         \z80_core/i_tv80_core/i_reg/n364 , \z80_core/i_tv80_core/i_reg/n363 ,
         \z80_core/i_tv80_core/i_reg/n362 , \z80_core/i_tv80_core/i_reg/n361 ,
         \z80_core/i_tv80_core/i_reg/n360 , \z80_core/i_tv80_core/i_reg/n359 ,
         \z80_core/i_tv80_core/i_reg/n358 , \z80_core/i_tv80_core/i_reg/n357 ,
         \z80_core/i_tv80_core/i_reg/n356 , \z80_core/i_tv80_core/i_reg/n355 ,
         \z80_core/i_tv80_core/i_reg/n354 , \z80_core/i_tv80_core/i_reg/n353 ,
         \z80_core/i_tv80_core/i_reg/n352 , \z80_core/i_tv80_core/i_reg/n351 ,
         \z80_core/i_tv80_core/i_reg/n350 , \z80_core/i_tv80_core/i_reg/n349 ,
         \z80_core/i_tv80_core/i_reg/n348 , \z80_core/i_tv80_core/i_reg/n347 ,
         \z80_core/i_tv80_core/i_reg/n346 , \z80_core/i_tv80_core/i_reg/n345 ,
         \z80_core/i_tv80_core/i_reg/n344 , \z80_core/i_tv80_core/i_reg/n343 ,
         \z80_core/i_tv80_core/i_reg/n342 , \z80_core/i_tv80_core/i_reg/n341 ,
         \z80_core/i_tv80_core/i_reg/n340 , \z80_core/i_tv80_core/i_reg/n339 ,
         \z80_core/i_tv80_core/i_reg/n338 , \z80_core/i_tv80_core/i_reg/n337 ,
         \z80_core/i_tv80_core/i_reg/n336 , \z80_core/i_tv80_core/i_reg/n335 ,
         \z80_core/i_tv80_core/i_reg/n334 , \z80_core/i_tv80_core/i_reg/n333 ,
         \z80_core/i_tv80_core/i_reg/n332 , \z80_core/i_tv80_core/i_reg/n331 ,
         \z80_core/i_tv80_core/i_reg/n330 , \z80_core/i_tv80_core/i_reg/n329 ,
         \z80_core/i_tv80_core/i_reg/n328 , \z80_core/i_tv80_core/i_reg/n327 ,
         \z80_core/i_tv80_core/i_reg/n326 , \z80_core/i_tv80_core/i_reg/n325 ,
         \z80_core/i_tv80_core/i_reg/n324 , \z80_core/i_tv80_core/i_reg/n323 ,
         \z80_core/i_tv80_core/i_reg/n322 , \z80_core/i_tv80_core/i_reg/n321 ,
         \z80_core/i_tv80_core/i_reg/n320 , \z80_core/i_tv80_core/i_reg/n319 ,
         \z80_core/i_tv80_core/i_reg/n318 , \z80_core/i_tv80_core/i_reg/n317 ,
         \z80_core/i_tv80_core/i_reg/n316 , \z80_core/i_tv80_core/i_reg/n315 ,
         \z80_core/i_tv80_core/i_reg/n314 , \z80_core/i_tv80_core/i_reg/n313 ,
         \z80_core/i_tv80_core/i_reg/n312 , \z80_core/i_tv80_core/i_reg/n311 ,
         \z80_core/i_tv80_core/i_reg/n310 , \z80_core/i_tv80_core/i_reg/n309 ,
         \z80_core/i_tv80_core/i_reg/n308 , \z80_core/i_tv80_core/i_reg/n307 ,
         \z80_core/i_tv80_core/i_reg/n306 , \z80_core/i_tv80_core/i_reg/n305 ,
         \z80_core/i_tv80_core/i_reg/n304 , \z80_core/i_tv80_core/i_reg/n303 ,
         \z80_core/i_tv80_core/i_reg/n302 , \z80_core/i_tv80_core/i_reg/n301 ,
         \z80_core/i_tv80_core/i_reg/n300 , \z80_core/i_tv80_core/i_reg/n299 ,
         \z80_core/i_tv80_core/i_reg/n298 , \z80_core/i_tv80_core/i_reg/n297 ,
         \z80_core/i_tv80_core/i_reg/n296 , \z80_core/i_tv80_core/i_reg/n295 ,
         \z80_core/i_tv80_core/i_reg/n294 , \z80_core/i_tv80_core/i_reg/n293 ,
         \z80_core/i_tv80_core/i_reg/n292 , \z80_core/i_tv80_core/i_reg/n291 ,
         \z80_core/i_tv80_core/i_reg/n290 , \z80_core/i_tv80_core/i_reg/n289 ,
         \z80_core/i_tv80_core/i_reg/n288 , \z80_core/i_tv80_core/i_reg/n287 ,
         \z80_core/i_tv80_core/i_reg/n286 , \z80_core/i_tv80_core/i_reg/n285 ,
         \z80_core/i_tv80_core/i_reg/n284 , \z80_core/i_tv80_core/i_reg/n283 ,
         \z80_core/i_tv80_core/i_reg/n282 , \z80_core/i_tv80_core/i_reg/n281 ,
         \z80_core/i_tv80_core/i_reg/n280 , \z80_core/i_tv80_core/i_reg/n279 ,
         \z80_core/i_tv80_core/i_reg/n278 , \z80_core/i_tv80_core/i_reg/n277 ,
         \z80_core/i_tv80_core/i_reg/n276 , \z80_core/i_tv80_core/i_reg/n275 ,
         \z80_core/i_tv80_core/i_reg/n274 , \z80_core/i_tv80_core/i_reg/n273 ,
         \z80_core/i_tv80_core/i_reg/n272 , \z80_core/i_tv80_core/i_reg/n271 ,
         \z80_core/i_tv80_core/i_reg/n270 , \z80_core/i_tv80_core/i_reg/n269 ,
         \z80_core/i_tv80_core/i_reg/n268 , \z80_core/i_tv80_core/i_reg/n267 ,
         \z80_core/i_tv80_core/i_reg/n266 , \z80_core/i_tv80_core/i_reg/n265 ,
         \z80_core/i_tv80_core/i_reg/n264 , \z80_core/i_tv80_core/i_reg/n263 ,
         \z80_core/i_tv80_core/i_reg/n262 , \z80_core/i_tv80_core/i_reg/n261 ,
         \z80_core/i_tv80_core/i_reg/n260 , \z80_core/i_tv80_core/i_reg/n259 ,
         \z80_core/i_tv80_core/i_reg/n258 , \z80_core/i_tv80_core/i_reg/n257 ,
         \z80_core/i_tv80_core/i_reg/n256 , \z80_core/i_tv80_core/i_reg/n255 ,
         \z80_core/i_tv80_core/i_reg/n254 , \z80_core/i_tv80_core/i_reg/n253 ,
         \z80_core/i_tv80_core/i_reg/n252 , \z80_core/i_tv80_core/i_reg/n251 ,
         \z80_core/i_tv80_core/i_reg/n250 , \z80_core/i_tv80_core/i_reg/n249 ,
         \z80_core/i_tv80_core/i_reg/n248 , \z80_core/i_tv80_core/i_reg/n247 ,
         \z80_core/i_tv80_core/i_reg/n246 , \z80_core/i_tv80_core/i_reg/n245 ,
         \z80_core/i_tv80_core/i_reg/n244 , \z80_core/i_tv80_core/i_reg/n243 ,
         \z80_core/i_tv80_core/i_reg/n242 , \z80_core/i_tv80_core/i_reg/n241 ,
         \z80_core/i_tv80_core/i_reg/n240 , \z80_core/i_tv80_core/i_reg/n239 ,
         \z80_core/i_tv80_core/i_reg/n238 , \z80_core/i_tv80_core/i_reg/n237 ,
         \z80_core/i_tv80_core/i_reg/n236 , \z80_core/i_tv80_core/i_reg/n235 ,
         \z80_core/i_tv80_core/i_reg/n234 , \z80_core/i_tv80_core/i_reg/n233 ,
         \z80_core/i_tv80_core/i_reg/n232 , \z80_core/i_tv80_core/i_reg/n231 ,
         \z80_core/i_tv80_core/i_reg/n230 , \z80_core/i_tv80_core/i_reg/n229 ,
         \z80_core/i_tv80_core/i_reg/n228 , \z80_core/i_tv80_core/i_reg/n227 ,
         \z80_core/i_tv80_core/i_reg/n226 , \z80_core/i_tv80_core/i_reg/n225 ,
         \z80_core/i_tv80_core/i_reg/n224 , \z80_core/i_tv80_core/i_reg/n223 ,
         \z80_core/i_tv80_core/i_reg/n222 , \z80_core/i_tv80_core/i_reg/n221 ,
         \z80_core/i_tv80_core/i_reg/n220 , \z80_core/i_tv80_core/i_reg/n219 ,
         \z80_core/i_tv80_core/i_reg/n218 , \z80_core/i_tv80_core/i_reg/n217 ,
         \z80_core/i_tv80_core/i_reg/n216 , \z80_core/i_tv80_core/i_reg/n215 ,
         \z80_core/i_tv80_core/i_reg/n214 , \z80_core/i_tv80_core/i_reg/n213 ,
         \z80_core/i_tv80_core/i_reg/n212 , \z80_core/i_tv80_core/i_reg/n211 ,
         \z80_core/i_tv80_core/i_reg/n210 , \z80_core/i_tv80_core/i_reg/n209 ,
         \z80_core/i_tv80_core/i_reg/n208 , \z80_core/i_tv80_core/i_reg/n207 ,
         \z80_core/i_tv80_core/i_reg/n206 , \z80_core/i_tv80_core/i_reg/n205 ,
         \z80_core/i_tv80_core/i_reg/n204 , \z80_core/i_tv80_core/i_reg/n203 ,
         \z80_core/i_tv80_core/i_reg/n202 , \z80_core/i_tv80_core/i_reg/n201 ,
         \z80_core/i_tv80_core/i_reg/n200 , \z80_core/i_tv80_core/i_reg/n199 ,
         \z80_core/i_tv80_core/i_reg/n198 , \z80_core/i_tv80_core/i_reg/n197 ,
         \z80_core/i_tv80_core/i_reg/n196 , \z80_core/i_tv80_core/i_reg/n195 ,
         \z80_core/i_tv80_core/i_reg/n194 , \z80_core/i_tv80_core/i_reg/n193 ,
         \z80_core/i_tv80_core/i_reg/n192 , \z80_core/i_tv80_core/i_reg/n191 ,
         \z80_core/i_tv80_core/i_reg/n190 , \z80_core/i_tv80_core/i_reg/n189 ,
         \z80_core/i_tv80_core/i_reg/n188 , \z80_core/i_tv80_core/i_reg/n187 ,
         \z80_core/i_tv80_core/i_reg/n186 , \z80_core/i_tv80_core/i_reg/n185 ,
         \z80_core/i_tv80_core/i_reg/n184 , \z80_core/i_tv80_core/i_reg/n183 ,
         \z80_core/i_tv80_core/i_reg/n182 , \z80_core/i_tv80_core/i_reg/n181 ,
         \z80_core/i_tv80_core/i_reg/n180 , \z80_core/i_tv80_core/i_reg/n179 ,
         \z80_core/i_tv80_core/i_reg/n178 , \z80_core/i_tv80_core/i_reg/n177 ,
         \z80_core/i_tv80_core/i_reg/n176 , \z80_core/i_tv80_core/i_reg/n175 ,
         \z80_core/i_tv80_core/i_reg/n174 , \z80_core/i_tv80_core/i_reg/n147 ,
         \z80_core/i_tv80_core/i_reg/n146 , \z80_core/i_tv80_core/i_reg/n145 ,
         \z80_core/i_tv80_core/i_reg/n144 , \z80_core/i_tv80_core/i_reg/n143 ,
         \z80_core/i_tv80_core/i_reg/n142 , \z80_core/i_tv80_core/i_reg/n141 ,
         \z80_core/i_tv80_core/i_reg/n140 , \z80_core/i_tv80_core/i_reg/n139 ,
         \z80_core/i_tv80_core/i_reg/n138 , \z80_core/i_tv80_core/i_reg/n137 ,
         \z80_core/i_tv80_core/i_reg/n136 , \z80_core/i_tv80_core/i_reg/n135 ,
         \z80_core/i_tv80_core/i_reg/n134 , \z80_core/i_tv80_core/i_reg/n133 ,
         \z80_core/i_tv80_core/i_reg/n132 , \z80_core/i_tv80_core/i_reg/n131 ,
         \z80_core/i_tv80_core/i_reg/n130 , \z80_core/i_tv80_core/i_reg/n129 ,
         \z80_core/i_tv80_core/i_reg/n128 , \z80_core/i_tv80_core/i_reg/n127 ,
         \z80_core/i_tv80_core/i_reg/n126 , \z80_core/i_tv80_core/i_reg/n125 ,
         \z80_core/i_tv80_core/i_reg/n124 , \z80_core/i_tv80_core/i_reg/n123 ,
         \z80_core/i_tv80_core/i_reg/n122 , \z80_core/i_tv80_core/i_reg/n121 ,
         \z80_core/i_tv80_core/i_reg/n120 , \z80_core/i_tv80_core/i_reg/n119 ,
         \z80_core/i_tv80_core/i_reg/n118 , \z80_core/i_tv80_core/i_reg/n117 ,
         \z80_core/i_tv80_core/i_reg/n116 , \z80_core/i_tv80_core/i_reg/n115 ,
         \z80_core/i_tv80_core/i_reg/n114 , \z80_core/i_tv80_core/i_reg/n113 ,
         \z80_core/i_tv80_core/i_reg/n112 , \z80_core/i_tv80_core/i_reg/n111 ,
         \z80_core/i_tv80_core/i_reg/n110 , \z80_core/i_tv80_core/i_reg/n109 ,
         \z80_core/i_tv80_core/i_reg/n108 , \z80_core/i_tv80_core/i_reg/n107 ,
         \z80_core/i_tv80_core/i_reg/n106 , \z80_core/i_tv80_core/i_reg/n105 ,
         \z80_core/i_tv80_core/i_reg/n104 , \z80_core/i_tv80_core/i_reg/n103 ,
         \z80_core/i_tv80_core/i_reg/n102 , \z80_core/i_tv80_core/i_reg/n101 ,
         \z80_core/i_tv80_core/i_reg/n100 , \z80_core/i_tv80_core/i_reg/n99 ,
         \z80_core/i_tv80_core/i_reg/n98 , \z80_core/i_tv80_core/i_reg/n97 ,
         \z80_core/i_tv80_core/i_reg/n96 , \z80_core/i_tv80_core/i_reg/n95 ,
         \z80_core/i_tv80_core/i_reg/n94 , \z80_core/i_tv80_core/i_reg/n93 ,
         \z80_core/i_tv80_core/i_reg/n92 , \z80_core/i_tv80_core/i_reg/n91 ,
         \z80_core/i_tv80_core/i_reg/n90 , \z80_core/i_tv80_core/i_reg/n89 ,
         \z80_core/i_tv80_core/i_reg/n88 , \z80_core/i_tv80_core/i_reg/n87 ,
         \z80_core/i_tv80_core/i_reg/n86 , \z80_core/i_tv80_core/i_reg/n85 ,
         \z80_core/i_tv80_core/i_reg/n84 , \z80_core/i_tv80_core/i_reg/n83 ,
         \z80_core/i_tv80_core/i_reg/n82 , \z80_core/i_tv80_core/i_reg/n81 ,
         \z80_core/i_tv80_core/i_reg/n80 , \z80_core/i_tv80_core/i_reg/n79 ,
         \z80_core/i_tv80_core/i_reg/n78 , \z80_core/i_tv80_core/i_reg/n77 ,
         \z80_core/i_tv80_core/i_reg/n76 , \z80_core/i_tv80_core/i_reg/n75 ,
         \z80_core/i_tv80_core/i_reg/n74 , \z80_core/i_tv80_core/i_reg/n73 ,
         \z80_core/i_tv80_core/i_reg/n72 , \z80_core/i_tv80_core/i_reg/n71 ,
         \z80_core/i_tv80_core/i_reg/n70 , \z80_core/i_tv80_core/i_reg/n69 ,
         \z80_core/i_tv80_core/i_reg/n68 , \z80_core/i_tv80_core/i_reg/n67 ,
         \z80_core/i_tv80_core/i_reg/n66 , \z80_core/i_tv80_core/i_reg/n65 ,
         \z80_core/i_tv80_core/i_reg/n64 , \z80_core/i_tv80_core/i_reg/n63 ,
         \z80_core/i_tv80_core/i_reg/n62 , \z80_core/i_tv80_core/i_reg/n61 ,
         \z80_core/i_tv80_core/i_reg/n60 , \z80_core/i_tv80_core/i_reg/n59 ,
         \z80_core/i_tv80_core/i_reg/n58 , \z80_core/i_tv80_core/i_reg/n57 ,
         \z80_core/i_tv80_core/i_reg/n56 , \z80_core/i_tv80_core/i_reg/n55 ,
         \z80_core/i_tv80_core/i_reg/n54 , \z80_core/i_tv80_core/i_reg/n53 ,
         \z80_core/i_tv80_core/i_reg/n52 , \z80_core/i_tv80_core/i_reg/n51 ,
         \z80_core/i_tv80_core/i_reg/n50 , \z80_core/i_tv80_core/i_reg/n49 ,
         \z80_core/i_tv80_core/i_reg/n48 , \z80_core/i_tv80_core/i_reg/n47 ,
         \z80_core/i_tv80_core/i_reg/n46 , \z80_core/i_tv80_core/i_reg/n45 ,
         \z80_core/i_tv80_core/i_reg/n44 , \z80_core/i_tv80_core/i_reg/n43 ,
         \z80_core/i_tv80_core/i_reg/n42 , \z80_core/i_tv80_core/i_reg/n41 ,
         \z80_core/i_tv80_core/i_reg/n40 , \z80_core/i_tv80_core/i_reg/n39 ,
         \z80_core/i_tv80_core/i_reg/n38 , \z80_core/i_tv80_core/i_reg/n37 ,
         \z80_core/i_tv80_core/i_reg/n36 , \z80_core/i_tv80_core/i_reg/n35 ,
         \z80_core/i_tv80_core/i_reg/n34 , \z80_core/i_tv80_core/i_reg/n33 ,
         \z80_core/i_tv80_core/i_reg/n32 , \z80_core/i_tv80_core/i_reg/n31 ,
         \z80_core/i_tv80_core/i_reg/n30 , \z80_core/i_tv80_core/i_reg/n29 ,
         \z80_core/i_tv80_core/i_reg/n28 , \z80_core/i_tv80_core/i_reg/n27 ,
         \z80_core/i_tv80_core/i_reg/n26 , \z80_core/i_tv80_core/i_reg/n25 ,
         \z80_core/i_tv80_core/i_reg/n24 , \z80_core/i_tv80_core/i_reg/n23 ,
         \z80_core/i_tv80_core/i_reg/n22 , \z80_core/i_tv80_core/i_reg/n21 ,
         \z80_core/i_tv80_core/i_reg/n20 , \z80_core/i_tv80_core/i_reg/n19 ,
         \z80_core/i_tv80_core/i_reg/n18 , \z80_core/i_tv80_core/i_reg/n17 ,
         \z80_core/i_tv80_core/i_reg/n16 , \z80_core/i_tv80_core/i_reg/n15 ,
         \z80_core/i_tv80_core/i_reg/n14 , \z80_core/i_tv80_core/i_reg/n13 ,
         \z80_core/i_tv80_core/i_reg/n12 , \z80_core/i_tv80_core/i_reg/n11 ,
         \z80_core/i_tv80_core/i_reg/n10 , \z80_core/i_tv80_core/i_reg/n9 ,
         \z80_core/i_tv80_core/i_reg/n8 , \z80_core/i_tv80_core/i_reg/n7 ,
         \z80_core/i_tv80_core/i_reg/n6 , \z80_core/i_tv80_core/i_reg/n5 ,
         \z80_core/i_tv80_core/i_reg/n4 , \z80_core/i_tv80_core/i_reg/n3 ,
         \z80_core/i_tv80_core/i_reg/n2 , \z80_core/i_tv80_core/i_reg/n1 ,
         \z80_core/i_tv80_core/i_reg/n173 , \z80_core/i_tv80_core/i_reg/n172 ,
         \z80_core/i_tv80_core/i_reg/n171 , \z80_core/i_tv80_core/i_reg/n170 ,
         \z80_core/i_tv80_core/i_reg/n169 , \z80_core/i_tv80_core/i_reg/n168 ,
         \z80_core/i_tv80_core/i_reg/n167 , \z80_core/i_tv80_core/i_reg/n166 ,
         \z80_core/i_tv80_core/i_reg/n165 , \z80_core/i_tv80_core/i_reg/n164 ,
         \z80_core/i_tv80_core/i_reg/n163 , \z80_core/i_tv80_core/i_reg/n162 ,
         \z80_core/i_tv80_core/i_reg/n161 , \z80_core/i_tv80_core/i_reg/n160 ,
         \z80_core/i_tv80_core/i_reg/n159 , \z80_core/i_tv80_core/i_reg/n158 ,
         \z80_core/i_tv80_core/i_reg/n157 , \z80_core/i_tv80_core/i_reg/n156 ,
         \z80_core/i_tv80_core/i_reg/n155 , \z80_core/i_tv80_core/i_reg/n154 ,
         \z80_core/i_tv80_core/i_reg/n153 , \z80_core/i_tv80_core/i_reg/n152 ,
         \z80_core/i_tv80_core/i_reg/n151 , \z80_core/i_tv80_core/i_reg/n150 ,
         \z80_core/i_tv80_core/i_reg/n149 , \z80_core/i_tv80_core/i_reg/n148 ,
         \z80_core/i_tv80_core/i_reg/RegsL[0][7] ,
         \z80_core/i_tv80_core/i_reg/RegsL[0][6] ,
         \z80_core/i_tv80_core/i_reg/RegsL[0][5] ,
         \z80_core/i_tv80_core/i_reg/RegsL[0][4] ,
         \z80_core/i_tv80_core/i_reg/RegsL[0][3] ,
         \z80_core/i_tv80_core/i_reg/RegsL[0][2] ,
         \z80_core/i_tv80_core/i_reg/RegsL[0][1] ,
         \z80_core/i_tv80_core/i_reg/RegsL[0][0] ,
         \z80_core/i_tv80_core/i_reg/RegsL[1][7] ,
         \z80_core/i_tv80_core/i_reg/RegsL[1][6] ,
         \z80_core/i_tv80_core/i_reg/RegsL[1][5] ,
         \z80_core/i_tv80_core/i_reg/RegsL[1][4] ,
         \z80_core/i_tv80_core/i_reg/RegsL[1][3] ,
         \z80_core/i_tv80_core/i_reg/RegsL[1][2] ,
         \z80_core/i_tv80_core/i_reg/RegsL[1][1] ,
         \z80_core/i_tv80_core/i_reg/RegsL[1][0] ,
         \z80_core/i_tv80_core/i_reg/RegsL[2][7] ,
         \z80_core/i_tv80_core/i_reg/RegsL[2][6] ,
         \z80_core/i_tv80_core/i_reg/RegsL[2][5] ,
         \z80_core/i_tv80_core/i_reg/RegsL[2][4] ,
         \z80_core/i_tv80_core/i_reg/RegsL[2][3] ,
         \z80_core/i_tv80_core/i_reg/RegsL[2][2] ,
         \z80_core/i_tv80_core/i_reg/RegsL[2][1] ,
         \z80_core/i_tv80_core/i_reg/RegsL[2][0] ,
         \z80_core/i_tv80_core/i_reg/RegsL[3][7] ,
         \z80_core/i_tv80_core/i_reg/RegsL[3][6] ,
         \z80_core/i_tv80_core/i_reg/RegsL[3][5] ,
         \z80_core/i_tv80_core/i_reg/RegsL[3][4] ,
         \z80_core/i_tv80_core/i_reg/RegsL[3][3] ,
         \z80_core/i_tv80_core/i_reg/RegsL[3][2] ,
         \z80_core/i_tv80_core/i_reg/RegsL[3][1] ,
         \z80_core/i_tv80_core/i_reg/RegsL[3][0] ,
         \z80_core/i_tv80_core/i_reg/RegsL[4][7] ,
         \z80_core/i_tv80_core/i_reg/RegsL[4][6] ,
         \z80_core/i_tv80_core/i_reg/RegsL[4][5] ,
         \z80_core/i_tv80_core/i_reg/RegsL[4][4] ,
         \z80_core/i_tv80_core/i_reg/RegsL[4][3] ,
         \z80_core/i_tv80_core/i_reg/RegsL[4][2] ,
         \z80_core/i_tv80_core/i_reg/RegsL[4][1] ,
         \z80_core/i_tv80_core/i_reg/RegsL[4][0] ,
         \z80_core/i_tv80_core/i_reg/RegsL[5][7] ,
         \z80_core/i_tv80_core/i_reg/RegsL[5][6] ,
         \z80_core/i_tv80_core/i_reg/RegsL[5][5] ,
         \z80_core/i_tv80_core/i_reg/RegsL[5][4] ,
         \z80_core/i_tv80_core/i_reg/RegsL[5][3] ,
         \z80_core/i_tv80_core/i_reg/RegsL[5][2] ,
         \z80_core/i_tv80_core/i_reg/RegsL[5][1] ,
         \z80_core/i_tv80_core/i_reg/RegsL[5][0] ,
         \z80_core/i_tv80_core/i_reg/RegsL[6][7] ,
         \z80_core/i_tv80_core/i_reg/RegsL[6][6] ,
         \z80_core/i_tv80_core/i_reg/RegsL[6][5] ,
         \z80_core/i_tv80_core/i_reg/RegsL[6][4] ,
         \z80_core/i_tv80_core/i_reg/RegsL[6][3] ,
         \z80_core/i_tv80_core/i_reg/RegsL[6][2] ,
         \z80_core/i_tv80_core/i_reg/RegsL[6][1] ,
         \z80_core/i_tv80_core/i_reg/RegsL[6][0] ,
         \z80_core/i_tv80_core/i_reg/RegsL[7][7] ,
         \z80_core/i_tv80_core/i_reg/RegsL[7][6] ,
         \z80_core/i_tv80_core/i_reg/RegsL[7][5] ,
         \z80_core/i_tv80_core/i_reg/RegsL[7][4] ,
         \z80_core/i_tv80_core/i_reg/RegsL[7][3] ,
         \z80_core/i_tv80_core/i_reg/RegsL[7][2] ,
         \z80_core/i_tv80_core/i_reg/RegsL[7][1] ,
         \z80_core/i_tv80_core/i_reg/RegsL[7][0] ,
         \z80_core/i_tv80_core/i_reg/RegsH[0][7] ,
         \z80_core/i_tv80_core/i_reg/RegsH[0][6] ,
         \z80_core/i_tv80_core/i_reg/RegsH[0][5] ,
         \z80_core/i_tv80_core/i_reg/RegsH[0][4] ,
         \z80_core/i_tv80_core/i_reg/RegsH[0][3] ,
         \z80_core/i_tv80_core/i_reg/RegsH[0][2] ,
         \z80_core/i_tv80_core/i_reg/RegsH[0][1] ,
         \z80_core/i_tv80_core/i_reg/RegsH[0][0] ,
         \z80_core/i_tv80_core/i_reg/RegsH[1][7] ,
         \z80_core/i_tv80_core/i_reg/RegsH[1][6] ,
         \z80_core/i_tv80_core/i_reg/RegsH[1][5] ,
         \z80_core/i_tv80_core/i_reg/RegsH[1][4] ,
         \z80_core/i_tv80_core/i_reg/RegsH[1][3] ,
         \z80_core/i_tv80_core/i_reg/RegsH[1][2] ,
         \z80_core/i_tv80_core/i_reg/RegsH[1][1] ,
         \z80_core/i_tv80_core/i_reg/RegsH[1][0] ,
         \z80_core/i_tv80_core/i_reg/RegsH[2][7] ,
         \z80_core/i_tv80_core/i_reg/RegsH[2][6] ,
         \z80_core/i_tv80_core/i_reg/RegsH[2][5] ,
         \z80_core/i_tv80_core/i_reg/RegsH[2][4] ,
         \z80_core/i_tv80_core/i_reg/RegsH[2][3] ,
         \z80_core/i_tv80_core/i_reg/RegsH[2][2] ,
         \z80_core/i_tv80_core/i_reg/RegsH[2][1] ,
         \z80_core/i_tv80_core/i_reg/RegsH[2][0] ,
         \z80_core/i_tv80_core/i_reg/RegsH[3][7] ,
         \z80_core/i_tv80_core/i_reg/RegsH[3][6] ,
         \z80_core/i_tv80_core/i_reg/RegsH[3][5] ,
         \z80_core/i_tv80_core/i_reg/RegsH[3][4] ,
         \z80_core/i_tv80_core/i_reg/RegsH[3][3] ,
         \z80_core/i_tv80_core/i_reg/RegsH[3][2] ,
         \z80_core/i_tv80_core/i_reg/RegsH[3][1] ,
         \z80_core/i_tv80_core/i_reg/RegsH[3][0] ,
         \z80_core/i_tv80_core/i_reg/RegsH[4][7] ,
         \z80_core/i_tv80_core/i_reg/RegsH[4][6] ,
         \z80_core/i_tv80_core/i_reg/RegsH[4][5] ,
         \z80_core/i_tv80_core/i_reg/RegsH[4][4] ,
         \z80_core/i_tv80_core/i_reg/RegsH[4][3] ,
         \z80_core/i_tv80_core/i_reg/RegsH[4][2] ,
         \z80_core/i_tv80_core/i_reg/RegsH[4][1] ,
         \z80_core/i_tv80_core/i_reg/RegsH[4][0] ,
         \z80_core/i_tv80_core/i_reg/RegsH[5][7] ,
         \z80_core/i_tv80_core/i_reg/RegsH[5][6] ,
         \z80_core/i_tv80_core/i_reg/RegsH[5][5] ,
         \z80_core/i_tv80_core/i_reg/RegsH[5][4] ,
         \z80_core/i_tv80_core/i_reg/RegsH[5][3] ,
         \z80_core/i_tv80_core/i_reg/RegsH[5][2] ,
         \z80_core/i_tv80_core/i_reg/RegsH[5][1] ,
         \z80_core/i_tv80_core/i_reg/RegsH[5][0] ,
         \z80_core/i_tv80_core/i_reg/RegsH[6][7] ,
         \z80_core/i_tv80_core/i_reg/RegsH[6][6] ,
         \z80_core/i_tv80_core/i_reg/RegsH[6][5] ,
         \z80_core/i_tv80_core/i_reg/RegsH[6][4] ,
         \z80_core/i_tv80_core/i_reg/RegsH[6][3] ,
         \z80_core/i_tv80_core/i_reg/RegsH[6][2] ,
         \z80_core/i_tv80_core/i_reg/RegsH[6][1] ,
         \z80_core/i_tv80_core/i_reg/RegsH[6][0] ,
         \z80_core/i_tv80_core/i_reg/RegsH[7][7] ,
         \z80_core/i_tv80_core/i_reg/RegsH[7][6] ,
         \z80_core/i_tv80_core/i_reg/RegsH[7][5] ,
         \z80_core/i_tv80_core/i_reg/RegsH[7][4] ,
         \z80_core/i_tv80_core/i_reg/RegsH[7][3] ,
         \z80_core/i_tv80_core/i_reg/RegsH[7][2] ,
         \z80_core/i_tv80_core/i_reg/RegsH[7][1] ,
         \z80_core/i_tv80_core/i_reg/RegsH[7][0] ,
         \z80_core/i_tv80_core/add_614/n56 ,
         \z80_core/i_tv80_core/add_614/n55 ,
         \z80_core/i_tv80_core/add_614/n54 ,
         \z80_core/i_tv80_core/add_614/n53 ,
         \z80_core/i_tv80_core/add_614/n52 ,
         \z80_core/i_tv80_core/add_614/n51 ,
         \z80_core/i_tv80_core/add_614/n50 ,
         \z80_core/i_tv80_core/add_614/n49 ,
         \z80_core/i_tv80_core/add_614/n48 ,
         \z80_core/i_tv80_core/add_614/n47 ,
         \z80_core/i_tv80_core/add_614/n46 ,
         \z80_core/i_tv80_core/add_614/n45 ,
         \z80_core/i_tv80_core/add_614/n44 ,
         \z80_core/i_tv80_core/add_614/n43 ,
         \z80_core/i_tv80_core/add_614/n42 ,
         \z80_core/i_tv80_core/add_614/n41 ,
         \z80_core/i_tv80_core/add_614/n40 ,
         \z80_core/i_tv80_core/add_614/n39 ,
         \z80_core/i_tv80_core/add_614/n38 ,
         \z80_core/i_tv80_core/add_614/n37 ,
         \z80_core/i_tv80_core/add_614/n36 ,
         \z80_core/i_tv80_core/add_614/n35 ,
         \z80_core/i_tv80_core/add_614/n34 ,
         \z80_core/i_tv80_core/add_614/n33 ,
         \z80_core/i_tv80_core/add_614/n32 ,
         \z80_core/i_tv80_core/add_614/n31 ,
         \z80_core/i_tv80_core/add_614/n30 ,
         \z80_core/i_tv80_core/add_614/n29 ,
         \z80_core/i_tv80_core/add_614/n27 ,
         \z80_core/i_tv80_core/add_614/n25 ,
         \z80_core/i_tv80_core/add_614/n23 ,
         \z80_core/i_tv80_core/add_614/n21 ,
         \z80_core/i_tv80_core/add_614/n19 ,
         \z80_core/i_tv80_core/add_614/n17 ,
         \z80_core/i_tv80_core/add_614/n15 ,
         \z80_core/i_tv80_core/add_614/n13 ,
         \z80_core/i_tv80_core/add_614/n11 , \z80_core/i_tv80_core/add_614/n9 ,
         \z80_core/i_tv80_core/add_614/n7 , \z80_core/i_tv80_core/add_614/n5 ,
         \z80_core/i_tv80_core/add_614/n3 ;
  wire   [6:0] \z80_core/tstate ;
  wire   [7:0] \z80_core/di_reg ;
  wire   [15:0] \z80_core/i_tv80_core/SP16_B ;
  wire   [15:0] \z80_core/i_tv80_core/SP16_A ;
  wire   [15:0] \z80_core/i_tv80_core/PC16_B ;
  wire   [2:0] \z80_core/i_tv80_core/Pre_XY_F_M ;
  wire   [7:0] \z80_core/i_tv80_core/RegDIL ;
  wire   [7:0] \z80_core/i_tv80_core/RegDIH ;
  wire   [15:0] \z80_core/i_tv80_core/RegBusB ;
  wire   [2:0] \z80_core/i_tv80_core/RegAddrB ;
  wire   [2:0] \z80_core/i_tv80_core/RegAddrA ;
  wire   [15:0] \z80_core/i_tv80_core/RegBusA ;
  wire   [15:0] \z80_core/i_tv80_core/RegBusA_r ;
  wire   [15:0] \z80_core/i_tv80_core/ID16 ;
  wire   [2:0] \z80_core/i_tv80_core/RegAddrC ;
  wire   [2:0] \z80_core/i_tv80_core/RegAddrB_r ;
  wire   [2:0] \z80_core/i_tv80_core/RegAddrA_r ;
  wire   [7:0] \z80_core/i_tv80_core/Ap ;
  wire   [7:0] \z80_core/i_tv80_core/Fp ;
  wire   [15:0] \z80_core/i_tv80_core/SP ;
  wire   [4:0] \z80_core/i_tv80_core/Read_To_Reg_r ;
  wire   [15:0] \z80_core/i_tv80_core/SP16 ;
  wire   [7:0] \z80_core/i_tv80_core/ACC ;
  wire   [15:0] \z80_core/i_tv80_core/PC ;
  wire   [7:0] \z80_core/i_tv80_core/I ;
  wire   [15:0] \z80_core/i_tv80_core/RegBusC ;
  wire   [15:0] \z80_core/i_tv80_core/TmpAddr ;
  wire   [1:0] \z80_core/i_tv80_core/IStatus ;
  wire   [15:0] \z80_core/i_tv80_core/PC16 ;
  wire   [1:0] \z80_core/i_tv80_core/XY_State ;
  wire   [2:0] \z80_core/i_tv80_core/mcycles ;
  wire   [7:0] \z80_core/i_tv80_core/F_Out ;
  wire   [7:0] \z80_core/i_tv80_core/ALU_Q ;
  wire   [7:0] \z80_core/i_tv80_core/BusB ;
  wire   [7:0] \z80_core/i_tv80_core/BusA ;
  wire   [3:0] \z80_core/i_tv80_core/ALU_Op_r ;
  wire   [1:0] \z80_core/i_tv80_core/IMode ;
  wire   [2:0] \z80_core/i_tv80_core/Special_LD ;
  wire   [2:0] \z80_core/i_tv80_core/Set_Addr_To ;
  wire   [3:0] \z80_core/i_tv80_core/ALU_Op ;
  wire   [3:0] \z80_core/i_tv80_core/Set_BusA_To ;
  wire   [3:0] \z80_core/i_tv80_core/Set_BusB_To ;
  wire   [3:0] \z80_core/i_tv80_core/IncDec_16 ;
  wire   [1:0] \z80_core/i_tv80_core/Prefix ;
  wire   [2:0] \z80_core/i_tv80_core/tstates ;
  wire   [2:0] \z80_core/i_tv80_core/mcycles_d ;
  wire   [7:0] \z80_core/i_tv80_core/F ;
  wire   [1:0] \z80_core/i_tv80_core/ISet ;
  wire   [7:0] \z80_core/i_tv80_core/IR ;
  wire   [7:0] \z80_core/i_tv80_core/i_alu/Q_v ;
  assign wbm_tga_o[1] = \*Logic0* ;
  assign wbm_cyc_o = wbm_stb_o;

  NAND2xp5_ASAP7_75t_L U4 ( .A(n10), .B(wbm_stb_o), .Y(wait_n) );
  AOI22xp5_ASAP7_75t_L U5 ( .A1(m1_n), .A2(n7), .B1(wr_n), .B2(rd_n), .Y(
        wbm_stb_o) );
  AND2x2_ASAP7_75t_L U12 ( .A(mreq_n), .B(iorq_n), .Y(n7) );
  NOR2xp33_ASAP7_75t_L U13 ( .A(wr_n), .B(n7), .Y(wbm_we_o) );
  TIELOx1_ASAP7_75t_L U14 ( .L(\*Logic0* ) );
  INVx1_ASAP7_75t_L U15 ( .A(busak_n), .Y(busak_o) );
  INVx1_ASAP7_75t_L U16 ( .A(iorq_n), .Y(wbm_tga_o[0]) );
  INVx1_ASAP7_75t_L U17 ( .A(wbm_ack_i), .Y(n10) );
  INVx1_ASAP7_75t_L U18 ( .A(nmi_req_i), .Y(n11) );
  INVx1_ASAP7_75t_L U19 ( .A(int_req_i), .Y(n12) );
  INVx1_ASAP7_75t_L U20 ( .A(busrq_i), .Y(n13) );
  INVx1_ASAP7_75t_L \z80_core/U28  ( .A(wait_n), .Y(\z80_core/n14 ) );
  INVx1_ASAP7_75t_L \z80_core/U27  ( .A(\z80_core/n11 ), .Y(\z80_core/n12 ) );
  INVx1_ASAP7_75t_L \z80_core/U26  ( .A(\z80_core/n6 ), .Y(\z80_core/n10 ) );
  INVx1_ASAP7_75t_L \z80_core/U25  ( .A(\z80_core/iorq ), .Y(\z80_core/n9 ) );
  INVx1_ASAP7_75t_L \z80_core/U16  ( .A(\z80_core/n5 ), .Y(\z80_core/n8 ) );
  INVx1_ASAP7_75t_L \z80_core/U15  ( .A(\z80_core/intcycle_n ), .Y(
        \z80_core/n7 ) );
  INVx1_ASAP7_75t_L \z80_core/U14  ( .A(\z80_core/write ), .Y(\z80_core/n4 )
         );
  HB1xp67_ASAP7_75t_L \z80_core/U13  ( .A(nrst_i), .Y(\z80_core/n3 ) );
  AOI21xp5_ASAP7_75t_L \z80_core/U12  ( .A1(\z80_core/tstate [2]), .A2(
        \z80_core/n14 ), .B(\z80_core/tstate [1]), .Y(\z80_core/n6 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/U11  ( .A(wait_n), .B(\z80_core/tstate [2]), 
        .Y(\z80_core/n11 ) );
  NOR3xp33_ASAP7_75t_L \z80_core/U10  ( .A(\z80_core/no_read ), .B(
        \z80_core/mcycle[0] ), .C(\z80_core/n6 ), .Y(\z80_core/n5 ) );
  NOR3xp33_ASAP7_75t_L \z80_core/U8  ( .A(\z80_core/n6 ), .B(
        \z80_core/mcycle[0] ), .C(\z80_core/n4 ), .Y(\z80_core/n13 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/U7  ( .A(\z80_core/n13 ), .B(\z80_core/n5 ), 
        .Y(\z80_core/n1 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/U6  ( .A(\z80_core/mcycle[0] ), .B(
        \z80_core/n10 ), .Y(\z80_core/n2 ) );
  TIEHIx1_ASAP7_75t_L \z80_core/U5  ( .H(\z80_core/rfsh_n ) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/mreq_n_reg  ( .D(\z80_core/n15 ), .CLK(
        clk_i), .SETN(\z80_core/rfsh_n ), .RESETN(\z80_core/n3 ), .QN(mreq_n)
         );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/iorq_n_reg  ( .D(\z80_core/n17 ), .CLK(
        clk_i), .SETN(\z80_core/rfsh_n ), .RESETN(\z80_core/n3 ), .QN(iorq_n)
         );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/rd_n_reg  ( .D(\z80_core/n19 ), .CLK(clk_i), .SETN(\z80_core/rfsh_n ), .RESETN(\z80_core/n3 ), .QN(rd_n) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/wr_n_reg  ( .D(\z80_core/n13 ), .CLK(clk_i), .SETN(\z80_core/rfsh_n ), .RESETN(nrst_i), .QN(wr_n) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/di_reg_reg[0]  ( .D(\z80_core/n35 ), .CLK(
        clk_i), .SETN(\z80_core/n3 ), .RESETN(\z80_core/rfsh_n ), .QN(
        \z80_core/di_reg [0]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/di_reg_reg[1]  ( .D(\z80_core/n21 ), .CLK(
        clk_i), .SETN(\z80_core/n3 ), .RESETN(\z80_core/rfsh_n ), .QN(
        \z80_core/di_reg [1]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/di_reg_reg[2]  ( .D(\z80_core/n23 ), .CLK(
        clk_i), .SETN(\z80_core/n3 ), .RESETN(\z80_core/rfsh_n ), .QN(
        \z80_core/di_reg [2]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/di_reg_reg[3]  ( .D(\z80_core/n25 ), .CLK(
        clk_i), .SETN(\z80_core/n3 ), .RESETN(\z80_core/rfsh_n ), .QN(
        \z80_core/di_reg [3]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/di_reg_reg[4]  ( .D(\z80_core/n27 ), .CLK(
        clk_i), .SETN(\z80_core/n3 ), .RESETN(\z80_core/rfsh_n ), .QN(
        \z80_core/di_reg [4]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/di_reg_reg[5]  ( .D(\z80_core/n29 ), .CLK(
        clk_i), .SETN(\z80_core/n3 ), .RESETN(\z80_core/rfsh_n ), .QN(
        \z80_core/di_reg [5]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/di_reg_reg[6]  ( .D(\z80_core/n31 ), .CLK(
        clk_i), .SETN(\z80_core/n3 ), .RESETN(\z80_core/rfsh_n ), .QN(
        \z80_core/di_reg [6]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/di_reg_reg[7]  ( .D(\z80_core/n33 ), .CLK(
        clk_i), .SETN(\z80_core/n3 ), .RESETN(\z80_core/rfsh_n ), .QN(
        \z80_core/di_reg [7]) );
  OAI22xp5_ASAP7_75t_L \z80_core/U24  ( .A1(wbm_dat_i[0]), .A2(\z80_core/n11 ), 
        .B1(\z80_core/di_reg [0]), .B2(\z80_core/n12 ), .Y(\z80_core/n35 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/U23  ( .A1(wbm_dat_i[7]), .A2(\z80_core/n11 ), 
        .B1(\z80_core/di_reg [7]), .B2(\z80_core/n12 ), .Y(\z80_core/n33 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/U22  ( .A1(wbm_dat_i[6]), .A2(\z80_core/n11 ), 
        .B1(\z80_core/di_reg [6]), .B2(\z80_core/n12 ), .Y(\z80_core/n31 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/U21  ( .A1(wbm_dat_i[5]), .A2(\z80_core/n11 ), 
        .B1(\z80_core/di_reg [5]), .B2(\z80_core/n12 ), .Y(\z80_core/n29 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/U20  ( .A1(wbm_dat_i[4]), .A2(\z80_core/n11 ), 
        .B1(\z80_core/di_reg [4]), .B2(\z80_core/n12 ), .Y(\z80_core/n27 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/U19  ( .A1(wbm_dat_i[3]), .A2(\z80_core/n11 ), 
        .B1(\z80_core/di_reg [3]), .B2(\z80_core/n12 ), .Y(\z80_core/n25 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/U18  ( .A1(wbm_dat_i[2]), .A2(\z80_core/n11 ), 
        .B1(\z80_core/di_reg [2]), .B2(\z80_core/n12 ), .Y(\z80_core/n23 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/U17  ( .A1(wbm_dat_i[1]), .A2(\z80_core/n11 ), 
        .B1(\z80_core/di_reg [1]), .B2(\z80_core/n12 ), .Y(\z80_core/n21 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/U9  ( .A1(\z80_core/write ), .A2(
        \z80_core/n8 ), .B1(\z80_core/n2 ), .B2(\z80_core/n7 ), .Y(
        \z80_core/n19 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/U4  ( .A1(\z80_core/n1 ), .A2(\z80_core/n9 ), 
        .B1(\z80_core/intcycle_n ), .B2(\z80_core/n2 ), .Y(\z80_core/n17 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/U3  ( .A1(\z80_core/iorq ), .A2(\z80_core/n1 ), .B1(\z80_core/n2 ), .B2(\z80_core/n7 ), .Y(\z80_core/n15 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1241  ( .A(n12), .Y(
        \z80_core/i_tv80_core/n1218 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1240  ( .A(n11), .Y(
        \z80_core/i_tv80_core/n1217 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1239  ( .A(wbm_dat_i[3]), .Y(
        \z80_core/i_tv80_core/n1215 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1238  ( .A(wbm_dat_i[4]), .Y(
        \z80_core/i_tv80_core/n1213 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1237  ( .A(wbm_dat_i[5]), .Y(
        \z80_core/i_tv80_core/n1193 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1236  ( .A(\z80_core/di_reg [1]), 
        .Y(\z80_core/i_tv80_core/n1191 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1235  ( .A(\z80_core/di_reg [2]), 
        .Y(\z80_core/i_tv80_core/n1189 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1234  ( .A(\z80_core/di_reg [3]), 
        .Y(\z80_core/i_tv80_core/n1187 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1233  ( .A(\z80_core/di_reg [4]), 
        .Y(\z80_core/i_tv80_core/n1185 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1232  ( .A(\z80_core/di_reg [5]), 
        .Y(\z80_core/i_tv80_core/n1183 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1231  ( .A(\z80_core/di_reg [6]), 
        .Y(\z80_core/i_tv80_core/n1179 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1230  ( .A(\z80_core/di_reg [7]), 
        .Y(\z80_core/i_tv80_core/n1177 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1229  ( .A(\z80_core/di_reg [0]), 
        .Y(\z80_core/i_tv80_core/n1175 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1228  ( .A(\z80_core/rfsh_n ), .Y(
        \z80_core/i_tv80_core/n1173 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1227  ( .A(
        \z80_core/i_tv80_core/Fp [7]), .Y(\z80_core/i_tv80_core/n1170 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1226  ( .A(
        \z80_core/i_tv80_core/Fp [1]), .Y(\z80_core/i_tv80_core/n1168 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1225  ( .A(
        \z80_core/i_tv80_core/BusB [6]), .Y(\z80_core/i_tv80_core/n1166 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1224  ( .A(
        \z80_core/i_tv80_core/PC [15]), .Y(\z80_core/i_tv80_core/n1164 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1223  ( .A(
        \z80_core/i_tv80_core/PC [14]), .Y(\z80_core/i_tv80_core/n1162 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1222  ( .A(
        \z80_core/i_tv80_core/Fp [5]), .Y(\z80_core/i_tv80_core/n1160 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1221  ( .A(
        \z80_core/i_tv80_core/I [5]), .Y(\z80_core/i_tv80_core/n1158 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1220  ( .A(
        \z80_core/i_tv80_core/Ap [5]), .Y(\z80_core/i_tv80_core/n1156 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1219  ( .A(
        \z80_core/i_tv80_core/ACC [5]), .Y(\z80_core/i_tv80_core/n1154 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1218  ( .A(
        \z80_core/i_tv80_core/SP [15]), .Y(\z80_core/i_tv80_core/n1152 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1217  ( .A(
        \z80_core/i_tv80_core/TmpAddr [15]), .Y(\z80_core/i_tv80_core/n1150 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1216  ( .A(
        \z80_core/i_tv80_core/SP [14]), .Y(\z80_core/i_tv80_core/n1148 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1215  ( .A(
        \z80_core/i_tv80_core/TmpAddr [14]), .Y(\z80_core/i_tv80_core/n1146 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1214  ( .A(
        \z80_core/i_tv80_core/SP [13]), .Y(\z80_core/i_tv80_core/n1144 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1213  ( .A(
        \z80_core/i_tv80_core/TmpAddr [13]), .Y(\z80_core/i_tv80_core/n1142 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1212  ( .A(
        \z80_core/i_tv80_core/PC [12]), .Y(\z80_core/i_tv80_core/n1140 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1211  ( .A(
        \z80_core/i_tv80_core/I [4]), .Y(\z80_core/i_tv80_core/n1138 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1210  ( .A(
        \z80_core/i_tv80_core/Ap [4]), .Y(\z80_core/i_tv80_core/n1136 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1209  ( .A(
        \z80_core/i_tv80_core/ACC [4]), .Y(\z80_core/i_tv80_core/n1134 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1208  ( .A(
        \z80_core/i_tv80_core/SP [4]), .Y(\z80_core/i_tv80_core/n1132 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1207  ( .A(
        \z80_core/i_tv80_core/BusB [4]), .Y(\z80_core/i_tv80_core/n1130 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1206  ( .A(
        \z80_core/i_tv80_core/SP [12]), .Y(\z80_core/i_tv80_core/n1128 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1205  ( .A(
        \z80_core/i_tv80_core/TmpAddr [12]), .Y(\z80_core/i_tv80_core/n1126 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1204  ( .A(
        \z80_core/i_tv80_core/Fp [3]), .Y(\z80_core/i_tv80_core/n1124 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1203  ( .A(
        \z80_core/i_tv80_core/PC [11]), .Y(\z80_core/i_tv80_core/n1122 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1202  ( .A(
        \z80_core/i_tv80_core/I [3]), .Y(\z80_core/i_tv80_core/n1120 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1201  ( .A(
        \z80_core/i_tv80_core/Ap [3]), .Y(\z80_core/i_tv80_core/n1118 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1200  ( .A(
        \z80_core/i_tv80_core/BusA [3]), .Y(\z80_core/i_tv80_core/n1116 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1199  ( .A(
        \z80_core/i_tv80_core/ACC [3]), .Y(\z80_core/i_tv80_core/n1114 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1198  ( .A(
        \z80_core/i_tv80_core/SP [3]), .Y(\z80_core/i_tv80_core/n1112 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1197  ( .A(
        \z80_core/i_tv80_core/SP [11]), .Y(\z80_core/i_tv80_core/n1110 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1196  ( .A(
        \z80_core/i_tv80_core/TmpAddr [11]), .Y(\z80_core/i_tv80_core/n1108 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1195  ( .A(
        \z80_core/i_tv80_core/PC [10]), .Y(\z80_core/i_tv80_core/n1104 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1194  ( .A(
        \z80_core/i_tv80_core/I [2]), .Y(\z80_core/i_tv80_core/n1099 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1193  ( .A(
        \z80_core/i_tv80_core/Ap [2]), .Y(\z80_core/i_tv80_core/n1093 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1192  ( .A(
        \z80_core/i_tv80_core/BusA [2]), .Y(\z80_core/i_tv80_core/n1091 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1191  ( .A(
        \z80_core/i_tv80_core/ACC [2]), .Y(\z80_core/i_tv80_core/n1089 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1190  ( .A(
        \z80_core/i_tv80_core/SP [2]), .Y(\z80_core/i_tv80_core/n1087 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1189  ( .A(
        \z80_core/i_tv80_core/SP [10]), .Y(\z80_core/i_tv80_core/n1085 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1188  ( .A(
        \z80_core/i_tv80_core/TmpAddr [10]), .Y(\z80_core/i_tv80_core/n1083 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1187  ( .A(
        \z80_core/i_tv80_core/BusA [1]), .Y(\z80_core/i_tv80_core/n1081 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1186  ( .A(
        \z80_core/i_tv80_core/SP [9]), .Y(\z80_core/i_tv80_core/n1079 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1185  ( .A(
        \z80_core/i_tv80_core/PC [9]), .Y(\z80_core/i_tv80_core/n1077 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1184  ( .A(
        \z80_core/i_tv80_core/TmpAddr [9]), .Y(\z80_core/i_tv80_core/n1075 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1183  ( .A(
        \z80_core/i_tv80_core/BusA [0]), .Y(\z80_core/i_tv80_core/n1073 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1182  ( .A(
        \z80_core/i_tv80_core/SP [8]), .Y(\z80_core/i_tv80_core/n1071 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1181  ( .A(
        \z80_core/i_tv80_core/PC [8]), .Y(\z80_core/i_tv80_core/n1069 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1180  ( .A(
        \z80_core/i_tv80_core/TmpAddr [8]), .Y(\z80_core/i_tv80_core/n1067 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1179  ( .A(
        \z80_core/i_tv80_core/TmpAddr [7]), .Y(\z80_core/i_tv80_core/n1065 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1178  ( .A(
        \z80_core/i_tv80_core/SP [7]), .Y(\z80_core/i_tv80_core/n1063 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1177  ( .A(
        \z80_core/i_tv80_core/PC [6]), .Y(\z80_core/i_tv80_core/n1061 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1176  ( .A(
        \z80_core/i_tv80_core/TmpAddr [6]), .Y(\z80_core/i_tv80_core/n1059 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1175  ( .A(
        \z80_core/i_tv80_core/SP [6]), .Y(\z80_core/i_tv80_core/n1057 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1174  ( .A(
        \z80_core/i_tv80_core/PC [5]), .Y(\z80_core/i_tv80_core/n1055 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1173  ( .A(
        \z80_core/i_tv80_core/TmpAddr [5]), .Y(\z80_core/i_tv80_core/n1053 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1172  ( .A(
        \z80_core/i_tv80_core/TmpAddr [4]), .Y(\z80_core/i_tv80_core/n1051 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1171  ( .A(
        \z80_core/i_tv80_core/TmpAddr [3]), .Y(\z80_core/i_tv80_core/n1049 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1170  ( .A(
        \z80_core/i_tv80_core/PC [2]), .Y(\z80_core/i_tv80_core/n1047 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1169  ( .A(
        \z80_core/i_tv80_core/TmpAddr [2]), .Y(\z80_core/i_tv80_core/n1044 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1168  ( .A(
        \z80_core/i_tv80_core/TmpAddr [1]), .Y(\z80_core/i_tv80_core/n1042 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1167  ( .A(
        \z80_core/i_tv80_core/SP [1]), .Y(\z80_core/i_tv80_core/n1040 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1166  ( .A(
        \z80_core/i_tv80_core/SP [0]), .Y(\z80_core/i_tv80_core/n1038 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1165  ( .A(
        \z80_core/i_tv80_core/SP [5]), .Y(\z80_core/i_tv80_core/n1036 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1164  ( .A(
        \z80_core/i_tv80_core/BusB [5]), .Y(\z80_core/i_tv80_core/n1034 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1163  ( .A(
        \z80_core/i_tv80_core/PC [13]), .Y(\z80_core/i_tv80_core/n1032 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1162  ( .A(
        \z80_core/i_tv80_core/IntE_FF2 ), .Y(\z80_core/i_tv80_core/n1026 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1161  ( .A(
        \z80_core/i_tv80_core/mc[6] ), .Y(\z80_core/i_tv80_core/n1023 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1160  ( .A(
        \z80_core/i_tv80_core/I [0]), .Y(\z80_core/i_tv80_core/n1021 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1159  ( .A(
        \z80_core/i_tv80_core/Ap [0]), .Y(\z80_core/i_tv80_core/n1019 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1158  ( .A(
        \z80_core/i_tv80_core/ACC [0]), .Y(\z80_core/i_tv80_core/n1017 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1157  ( .A(
        \z80_core/i_tv80_core/I [1]), .Y(\z80_core/i_tv80_core/n1015 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1156  ( .A(
        \z80_core/i_tv80_core/Ap [1]), .Y(\z80_core/i_tv80_core/n1013 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1155  ( .A(
        \z80_core/i_tv80_core/ACC [1]), .Y(\z80_core/i_tv80_core/n1011 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1154  ( .A(
        \z80_core/i_tv80_core/I [6]), .Y(\z80_core/i_tv80_core/n1009 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1153  ( .A(
        \z80_core/i_tv80_core/Ap [6]), .Y(\z80_core/i_tv80_core/n1007 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1152  ( .A(
        \z80_core/i_tv80_core/ACC [6]), .Y(\z80_core/i_tv80_core/n1005 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1151  ( .A(
        \z80_core/i_tv80_core/Auto_Wait_t1 ), .Y(\z80_core/i_tv80_core/n1003 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1150  ( .A(
        \z80_core/i_tv80_core/ALU_Op_r [0]), .Y(\z80_core/i_tv80_core/n1001 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1149  ( .A(
        \z80_core/i_tv80_core/Save_ALU_r ), .Y(\z80_core/i_tv80_core/n999 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1148  ( .A(
        \z80_core/i_tv80_core/Read_To_Reg_r [0]), .Y(
        \z80_core/i_tv80_core/n997 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1147  ( .A(
        \z80_core/i_tv80_core/n781 ), .Y(\z80_core/i_tv80_core/n995 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1146  ( .A(
        \z80_core/i_tv80_core/Read_To_Reg_r [3]), .Y(
        \z80_core/i_tv80_core/n993 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1145  ( .A(
        \z80_core/i_tv80_core/n723 ), .Y(\z80_core/i_tv80_core/n991 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1144  ( .A(
        \z80_core/i_tv80_core/Ap [7]), .Y(\z80_core/i_tv80_core/n989 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1143  ( .A(
        \z80_core/i_tv80_core/n554 ), .Y(\z80_core/i_tv80_core/n987 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1142  ( .A(\z80_core/tstate [2]), 
        .Y(\z80_core/i_tv80_core/n985 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1141  ( .A(
        \z80_core/i_tv80_core/n323 ), .Y(\z80_core/i_tv80_core/n983 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1140  ( .A(
        \z80_core/i_tv80_core/n325 ), .Y(\z80_core/i_tv80_core/n980 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1139  ( .A(
        \z80_core/i_tv80_core/n111 ), .Y(\z80_core/i_tv80_core/n978 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1138  ( .A(
        \z80_core/i_tv80_core/n89 ), .Y(\z80_core/i_tv80_core/n976 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1137  ( .A(
        \z80_core/i_tv80_core/n463 ), .Y(\z80_core/i_tv80_core/n968 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1136  ( .A(
        \z80_core/i_tv80_core/n431 ), .Y(\z80_core/i_tv80_core/n966 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1135  ( .A(
        \z80_core/i_tv80_core/mc[5] ), .Y(\z80_core/i_tv80_core/n963 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1134  ( .A(
        \z80_core/i_tv80_core/mc[4] ), .Y(\z80_core/i_tv80_core/n961 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1133  ( .A(
        \z80_core/i_tv80_core/n520 ), .Y(\z80_core/i_tv80_core/n959 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1132  ( .A(
        \z80_core/i_tv80_core/n521 ), .Y(\z80_core/i_tv80_core/n957 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1131  ( .A(
        \z80_core/i_tv80_core/n114 ), .Y(\z80_core/i_tv80_core/n953 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1130  ( .A(
        \z80_core/i_tv80_core/n358 ), .Y(\z80_core/i_tv80_core/n948 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1129  ( .A(
        \z80_core/i_tv80_core/I_BC ), .Y(\z80_core/i_tv80_core/n946 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1128  ( .A(
        \z80_core/i_tv80_core/SetEI ), .Y(\z80_core/i_tv80_core/n943 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1127  ( .A(
        \z80_core/i_tv80_core/LDSPHL ), .Y(\z80_core/i_tv80_core/n941 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1126  ( .A(
        \z80_core/i_tv80_core/Prefix [0]), .Y(\z80_core/i_tv80_core/n939 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1125  ( .A(
        \z80_core/i_tv80_core/Prefix [1]), .Y(\z80_core/i_tv80_core/n937 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1124  ( .A(
        \z80_core/i_tv80_core/n784 ), .Y(\z80_core/i_tv80_core/n935 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1123  ( .A(
        \z80_core/i_tv80_core/n436 ), .Y(\z80_core/i_tv80_core/n931 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1122  ( .A(
        \z80_core/i_tv80_core/n612 ), .Y(\z80_core/i_tv80_core/n929 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1121  ( .A(
        \z80_core/i_tv80_core/JumpXY ), .Y(\z80_core/i_tv80_core/n927 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1120  ( .A(
        \z80_core/i_tv80_core/Call ), .Y(\z80_core/i_tv80_core/n924 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1119  ( .A(
        \z80_core/i_tv80_core/I_SCF ), .Y(\z80_core/i_tv80_core/n922 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1118  ( .A(
        \z80_core/i_tv80_core/n573 ), .Y(\z80_core/i_tv80_core/n920 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1117  ( .A(
        \z80_core/i_tv80_core/n276 ), .Y(\z80_core/i_tv80_core/n918 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1116  ( .A(
        \z80_core/i_tv80_core/ExchangeAF ), .Y(\z80_core/i_tv80_core/n915 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1115  ( .A(
        \z80_core/i_tv80_core/n115 ), .Y(\z80_core/i_tv80_core/n913 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1114  ( .A(
        \z80_core/i_tv80_core/I_CPL ), .Y(\z80_core/i_tv80_core/n911 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1113  ( .A(
        \z80_core/i_tv80_core/Halt ), .Y(\z80_core/i_tv80_core/n907 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1112  ( .A(
        \z80_core/i_tv80_core/ExchangeRp ), .Y(\z80_core/i_tv80_core/n905 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1111  ( .A(
        \z80_core/i_tv80_core/Special_LD [1]), .Y(\z80_core/i_tv80_core/n901 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1110  ( .A(
        \z80_core/i_tv80_core/n273 ), .Y(\z80_core/i_tv80_core/n899 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1109  ( .A(
        \z80_core/i_tv80_core/n275 ), .Y(\z80_core/i_tv80_core/n896 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1108  ( .A(
        \z80_core/i_tv80_core/Special_LD [0]), .Y(\z80_core/i_tv80_core/n894 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1107  ( .A(\z80_core/iorq ), .Y(
        \z80_core/i_tv80_core/n892 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1106  ( .A(
        \z80_core/i_tv80_core/N978 ), .Y(\z80_core/i_tv80_core/n890 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1104  ( .A(
        \z80_core/i_tv80_core/LDW ), .Y(\z80_core/i_tv80_core/n888 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1101  ( .A(
        \z80_core/i_tv80_core/Inc_WZ ), .Y(\z80_core/i_tv80_core/n886 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1099  ( .A(
        \z80_core/i_tv80_core/ALU_Op [0]), .Y(\z80_core/i_tv80_core/n884 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1097  ( .A(
        \z80_core/i_tv80_core/Set_BusA_To [3]), .Y(\z80_core/i_tv80_core/n882 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1095  ( .A(
        \z80_core/i_tv80_core/Set_BusB_To [1]), .Y(\z80_core/i_tv80_core/n880 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1093  ( .A(
        \z80_core/i_tv80_core/n414 ), .Y(\z80_core/i_tv80_core/n878 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1091  ( .A(
        \z80_core/i_tv80_core/Set_BusA_To [1]), .Y(\z80_core/i_tv80_core/n876 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1089  ( .A(
        \z80_core/i_tv80_core/n600 ), .Y(\z80_core/i_tv80_core/n874 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1088  ( .A(
        \z80_core/i_tv80_core/Set_Addr_To [2]), .Y(\z80_core/i_tv80_core/n872 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1087  ( .A(
        \z80_core/i_tv80_core/Halt_FF ), .Y(\z80_core/halt_n ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1086  ( .A(
        \z80_core/i_tv80_core/n530 ), .Y(\z80_core/i_tv80_core/n864 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1085  ( .A(
        \z80_core/i_tv80_core/n539 ), .Y(\z80_core/i_tv80_core/n860 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1083  ( .A(
        \z80_core/i_tv80_core/LDZ ), .Y(\z80_core/i_tv80_core/n858 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1082  ( .A(
        \z80_core/i_tv80_core/n750 ), .Y(\z80_core/i_tv80_core/n856 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1081  ( .A(
        \z80_core/i_tv80_core/PC [1]), .Y(\z80_core/i_tv80_core/n854 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1080  ( .A(
        \z80_core/i_tv80_core/mcycles [2]), .Y(\z80_core/i_tv80_core/n852 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1079  ( .A(
        \z80_core/i_tv80_core/mcycles [1]), .Y(\z80_core/i_tv80_core/n849 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1078  ( .A(
        \z80_core/i_tv80_core/mcycles [0]), .Y(\z80_core/i_tv80_core/n847 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1077  ( .A(
        \z80_core/i_tv80_core/n571 ), .Y(\z80_core/i_tv80_core/n845 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1076  ( .A(
        \z80_core/i_tv80_core/IStatus [0]), .Y(\z80_core/i_tv80_core/n843 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1075  ( .A(
        \z80_core/i_tv80_core/n757 ), .Y(\z80_core/i_tv80_core/n841 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1074  ( .A(
        \z80_core/i_tv80_core/n72 ), .Y(\z80_core/i_tv80_core/n839 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1073  ( .A(
        \z80_core/i_tv80_core/n605 ), .Y(\z80_core/i_tv80_core/n837 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1072  ( .A(
        \z80_core/i_tv80_core/N983 ), .Y(\z80_core/i_tv80_core/n835 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1071  ( .A(
        \z80_core/i_tv80_core/n560 ), .Y(\z80_core/i_tv80_core/n800 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1070  ( .A(
        \z80_core/i_tv80_core/Set_BusB_To [3]), .Y(\z80_core/i_tv80_core/n788 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1067  ( .A(
        \z80_core/i_tv80_core/tstates [0]), .Y(\z80_core/i_tv80_core/n777 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1066  ( .A(
        \z80_core/i_tv80_core/tstates [1]), .Y(\z80_core/i_tv80_core/n775 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1063  ( .A(
        \z80_core/i_tv80_core/Set_Addr_To [1]), .Y(\z80_core/i_tv80_core/n772 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1061  ( .A(
        \z80_core/i_tv80_core/n242 ), .Y(\z80_core/i_tv80_core/n771 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1060  ( .A(
        \z80_core/i_tv80_core/n240 ), .Y(\z80_core/i_tv80_core/n769 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1059  ( .A(
        \z80_core/i_tv80_core/tstates [2]), .Y(\z80_core/i_tv80_core/n768 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1058  ( .A(
        \z80_core/i_tv80_core/n688 ), .Y(\z80_core/i_tv80_core/n766 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1057  ( .A(
        \z80_core/i_tv80_core/n708 ), .Y(\z80_core/i_tv80_core/n764 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1055  ( .A(
        \z80_core/i_tv80_core/n694 ), .Y(\z80_core/i_tv80_core/n763 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1054  ( .A(
        \z80_core/i_tv80_core/n629 ), .Y(\z80_core/i_tv80_core/n760 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1052  ( .A(
        \z80_core/i_tv80_core/Set_BusB_To [0]), .Y(\z80_core/i_tv80_core/n759 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1050  ( .A(
        \z80_core/i_tv80_core/n735 ), .Y(\z80_core/i_tv80_core/n758 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1048  ( .A(
        \z80_core/i_tv80_core/I [7]), .Y(\z80_core/i_tv80_core/n755 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1046  ( .A(
        \z80_core/i_tv80_core/ACC [7]), .Y(\z80_core/i_tv80_core/n749 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1045  ( .A(
        \z80_core/i_tv80_core/BusB [7]), .Y(\z80_core/i_tv80_core/n745 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1043  ( .A(
        \z80_core/i_tv80_core/n417 ), .Y(\z80_core/i_tv80_core/n743 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1041  ( .A(
        \z80_core/i_tv80_core/PC [0]), .Y(\z80_core/i_tv80_core/n741 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1039  ( .A(
        \z80_core/i_tv80_core/TmpAddr [0]), .Y(\z80_core/i_tv80_core/n740 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1038  ( .A(
        \z80_core/i_tv80_core/IStatus [1]), .Y(\z80_core/i_tv80_core/n739 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1037  ( .A(
        \z80_core/i_tv80_core/BusAck ), .Y(busak_n) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1033  ( .A(
        \z80_core/i_tv80_core/n679 ), .Y(\z80_core/i_tv80_core/n732 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1032  ( .A(
        \z80_core/i_tv80_core/n31 ), .Y(\z80_core/i_tv80_core/n730 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1028  ( .A(
        \z80_core/i_tv80_core/n28 ), .Y(\z80_core/i_tv80_core/n729 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1027  ( .A(
        \z80_core/i_tv80_core/n12 ), .Y(\z80_core/i_tv80_core/n726 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1023  ( .A(
        \z80_core/i_tv80_core/n704 ), .Y(\z80_core/i_tv80_core/n721 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1022  ( .A(
        \z80_core/i_tv80_core/n156 ), .Y(\z80_core/i_tv80_core/n717 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1018  ( .A(
        \z80_core/i_tv80_core/n293 ), .Y(\z80_core/i_tv80_core/n716 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1016  ( .A(
        \z80_core/i_tv80_core/n558 ), .Y(\z80_core/i_tv80_core/n715 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1014  ( .A(
        \z80_core/i_tv80_core/n566 ), .Y(\z80_core/i_tv80_core/n713 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1012  ( .A(
        \z80_core/i_tv80_core/n125 ), .Y(\z80_core/i_tv80_core/n711 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1010  ( .A(
        \z80_core/i_tv80_core/n609 ), .Y(\z80_core/i_tv80_core/n709 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1008  ( .A(
        \z80_core/i_tv80_core/n608 ), .Y(\z80_core/i_tv80_core/n703 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1006  ( .A(
        \z80_core/i_tv80_core/n640 ), .Y(\z80_core/i_tv80_core/n700 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1004  ( .A(
        \z80_core/i_tv80_core/n444 ), .Y(\z80_core/i_tv80_core/n695 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1002  ( .A(
        \z80_core/i_tv80_core/n443 ), .Y(\z80_core/i_tv80_core/n692 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1001  ( .A(
        \z80_core/i_tv80_core/n610 ), .Y(\z80_core/i_tv80_core/n680 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U1000  ( .A(
        \z80_core/i_tv80_core/n635 ), .Y(\z80_core/i_tv80_core/n677 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U997  ( .A(
        \z80_core/i_tv80_core/n618 ), .Y(\z80_core/i_tv80_core/n674 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U996  ( .A(
        \z80_core/i_tv80_core/n664 ), .Y(\z80_core/i_tv80_core/n672 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U994  ( .A(
        \z80_core/i_tv80_core/n655 ), .Y(\z80_core/i_tv80_core/n671 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U993  ( .A(
        \z80_core/i_tv80_core/n505 ), .Y(\z80_core/i_tv80_core/n665 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U992  ( .A(
        \z80_core/i_tv80_core/n660 ), .Y(\z80_core/i_tv80_core/n663 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U990  ( .A(
        \z80_core/i_tv80_core/n630 ), .Y(\z80_core/i_tv80_core/n659 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U988  ( .A(
        \z80_core/i_tv80_core/n626 ), .Y(\z80_core/i_tv80_core/n656 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U987  ( .A(
        \z80_core/i_tv80_core/n625 ), .Y(\z80_core/i_tv80_core/n651 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U986  ( .A(
        \z80_core/i_tv80_core/BusReq_s ), .Y(\z80_core/i_tv80_core/n648 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U985  ( .A(
        \z80_core/i_tv80_core/n770 ), .Y(\z80_core/i_tv80_core/n644 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U981  ( .A(
        \z80_core/i_tv80_core/n533 ), .Y(\z80_core/i_tv80_core/n642 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U980  ( .A(
        \z80_core/i_tv80_core/n548 ), .Y(\z80_core/i_tv80_core/n638 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U972  ( .A(
        \z80_core/i_tv80_core/RegBusA [8]), .Y(\z80_core/i_tv80_core/n634 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U971  ( .A(
        \z80_core/i_tv80_core/RegBusA [9]), .Y(\z80_core/i_tv80_core/n631 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U969  ( .A(
        \z80_core/i_tv80_core/RegBusA [10]), .Y(\z80_core/i_tv80_core/n623 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U968  ( .A(
        \z80_core/i_tv80_core/RegBusA [11]), .Y(\z80_core/i_tv80_core/n622 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U966  ( .A(
        \z80_core/i_tv80_core/RegBusA [12]), .Y(\z80_core/i_tv80_core/n619 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U965  ( .A(
        \z80_core/i_tv80_core/RegBusA [13]), .Y(\z80_core/i_tv80_core/n616 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U963  ( .A(
        \z80_core/i_tv80_core/RegBusA [14]), .Y(\z80_core/i_tv80_core/n611 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U962  ( .A(
        \z80_core/i_tv80_core/RegBusA [15]), .Y(\z80_core/i_tv80_core/n607 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U960  ( .A(
        \z80_core/i_tv80_core/RegBusC [0]), .Y(\z80_core/i_tv80_core/n606 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U959  ( .A(
        \z80_core/i_tv80_core/RegBusC [1]), .Y(\z80_core/i_tv80_core/n604 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U957  ( .A(
        \z80_core/i_tv80_core/RegBusC [2]), .Y(\z80_core/i_tv80_core/n598 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U956  ( .A(
        \z80_core/i_tv80_core/RegBusC [3]), .Y(\z80_core/i_tv80_core/n592 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U954  ( .A(
        \z80_core/i_tv80_core/RegBusC [4]), .Y(\z80_core/i_tv80_core/n586 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U953  ( .A(
        \z80_core/i_tv80_core/RegBusC [5]), .Y(\z80_core/i_tv80_core/n584 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U946  ( .A(
        \z80_core/i_tv80_core/RegBusC [6]), .Y(\z80_core/i_tv80_core/n578 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U945  ( .A(
        \z80_core/i_tv80_core/RegBusC [7]), .Y(\z80_core/i_tv80_core/n570 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U944  ( .A(
        \z80_core/i_tv80_core/n400 ), .Y(\z80_core/i_tv80_core/n564 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U943  ( .A(
        \z80_core/i_tv80_core/n356 ), .Y(\z80_core/i_tv80_core/n563 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U942  ( .A(
        \z80_core/i_tv80_core/n329 ), .Y(\z80_core/i_tv80_core/n561 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U940  ( .A(
        \z80_core/i_tv80_core/n288 ), .Y(\z80_core/i_tv80_core/n559 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U938  ( .A(
        \z80_core/i_tv80_core/n57 ), .Y(\z80_core/i_tv80_core/n556 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U937  ( .A(
        \z80_core/i_tv80_core/n61 ), .Y(\z80_core/i_tv80_core/n555 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U936  ( .A(
        \z80_core/i_tv80_core/n316 ), .Y(\z80_core/i_tv80_core/n553 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U935  ( .A(
        \z80_core/i_tv80_core/F_Out [6]), .Y(\z80_core/i_tv80_core/n551 ) );
  AND4x1_ASAP7_75t_L \z80_core/i_tv80_core/U934  ( .A(
        \z80_core/i_tv80_core/n542 ), .B(\z80_core/i_tv80_core/n541 ), .C(
        \z80_core/i_tv80_core/n540 ), .D(\z80_core/i_tv80_core/n538 ), .Y(
        \z80_core/i_tv80_core/N997 ) );
  NOR4xp25_ASAP7_75t_L \z80_core/i_tv80_core/U932  ( .A(
        \z80_core/i_tv80_core/ID16 [9]), .B(\z80_core/i_tv80_core/ID16 [8]), 
        .C(\z80_core/i_tv80_core/ID16 [7]), .D(\z80_core/i_tv80_core/ID16 [6]), 
        .Y(\z80_core/i_tv80_core/n538 ) );
  NOR4xp25_ASAP7_75t_L \z80_core/i_tv80_core/U928  ( .A(
        \z80_core/i_tv80_core/ID16 [5]), .B(\z80_core/i_tv80_core/ID16 [4]), 
        .C(\z80_core/i_tv80_core/ID16 [3]), .D(\z80_core/i_tv80_core/ID16 [2]), 
        .Y(\z80_core/i_tv80_core/n540 ) );
  NOR4xp25_ASAP7_75t_L \z80_core/i_tv80_core/U927  ( .A(
        \z80_core/i_tv80_core/ID16 [1]), .B(\z80_core/i_tv80_core/ID16 [15]), 
        .C(\z80_core/i_tv80_core/ID16 [14]), .D(
        \z80_core/i_tv80_core/ID16 [13]), .Y(\z80_core/i_tv80_core/n541 ) );
  NOR4xp25_ASAP7_75t_L \z80_core/i_tv80_core/U923  ( .A(
        \z80_core/i_tv80_core/ID16 [12]), .B(\z80_core/i_tv80_core/ID16 [11]), 
        .C(\z80_core/i_tv80_core/ID16 [10]), .D(\z80_core/i_tv80_core/ID16 [0]), .Y(\z80_core/i_tv80_core/n542 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U921  ( .A(
        \z80_core/i_tv80_core/n493 ), .Y(\z80_core/i_tv80_core/SP16 [15]) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U920  ( .A(
        \z80_core/i_tv80_core/n491 ), .Y(\z80_core/i_tv80_core/SP16 [14]) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U919  ( .A(
        \z80_core/i_tv80_core/n485 ), .Y(\z80_core/i_tv80_core/SP16 [13]) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U916  ( .A(
        \z80_core/i_tv80_core/n481 ), .Y(\z80_core/i_tv80_core/SP16 [12]) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U915  ( .A(
        \z80_core/i_tv80_core/n478 ), .Y(\z80_core/i_tv80_core/SP16 [11]) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U914  ( .A(
        \z80_core/i_tv80_core/n473 ), .Y(\z80_core/i_tv80_core/SP16 [10]) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U912  ( .A(
        \z80_core/i_tv80_core/n470 ), .Y(\z80_core/i_tv80_core/SP16 [9]) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U911  ( .A(
        \z80_core/i_tv80_core/n459 ), .Y(\z80_core/i_tv80_core/SP16 [8]) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U910  ( .A(
        \z80_core/i_tv80_core/n455 ), .Y(\z80_core/i_tv80_core/SP16 [7]) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U909  ( .A(
        \z80_core/i_tv80_core/n454 ), .Y(\z80_core/i_tv80_core/n510 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U907  ( .A(
        \z80_core/i_tv80_core/n452 ), .Y(\z80_core/i_tv80_core/SP16 [6]) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U906  ( .A(
        \z80_core/i_tv80_core/n446 ), .Y(\z80_core/i_tv80_core/SP16 [5]) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U904  ( .A(
        \z80_core/i_tv80_core/n435 ), .Y(\z80_core/i_tv80_core/n504 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U903  ( .A(
        \z80_core/i_tv80_core/n434 ), .Y(\z80_core/i_tv80_core/SP16 [4]) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U902  ( .A(
        \z80_core/i_tv80_core/n432 ), .Y(\z80_core/i_tv80_core/SP16 [3]) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U898  ( .A(
        \z80_core/i_tv80_core/n429 ), .Y(\z80_core/i_tv80_core/n499 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U897  ( .A(
        \z80_core/i_tv80_core/n428 ), .Y(\z80_core/i_tv80_core/SP16 [2]) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U896  ( .A(
        \z80_core/i_tv80_core/n427 ), .Y(\z80_core/i_tv80_core/n498 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U895  ( .A(
        \z80_core/i_tv80_core/n421 ), .Y(\z80_core/i_tv80_core/SP16 [1]) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U894  ( .A(
        \z80_core/i_tv80_core/n419 ), .Y(\z80_core/i_tv80_core/SP16 [0]) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U891  ( .A(
        \z80_core/i_tv80_core/n391 ), .Y(\z80_core/i_tv80_core/PC16 [15]) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U890  ( .A(
        \z80_core/i_tv80_core/n388 ), .Y(\z80_core/i_tv80_core/n416 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U889  ( .A(
        \z80_core/i_tv80_core/n387 ), .Y(\z80_core/i_tv80_core/PC16 [14]) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U887  ( .A(
        \z80_core/i_tv80_core/n386 ), .Y(\z80_core/i_tv80_core/n413 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U886  ( .A(
        \z80_core/i_tv80_core/n385 ), .Y(\z80_core/i_tv80_core/PC16 [13]) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U884  ( .A(
        \z80_core/i_tv80_core/n384 ), .Y(\z80_core/i_tv80_core/n411 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U883  ( .A(
        \z80_core/i_tv80_core/n383 ), .Y(\z80_core/i_tv80_core/PC16 [12]) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U882  ( .A(
        \z80_core/i_tv80_core/n381 ), .Y(\z80_core/i_tv80_core/n410 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U880  ( .A(
        \z80_core/i_tv80_core/n377 ), .Y(\z80_core/i_tv80_core/PC16 [11]) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U879  ( .A(
        \z80_core/i_tv80_core/n376 ), .Y(\z80_core/i_tv80_core/n409 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U876  ( .A(
        \z80_core/i_tv80_core/n375 ), .Y(\z80_core/i_tv80_core/PC16 [10]) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U874  ( .A(
        \z80_core/i_tv80_core/n371 ), .Y(\z80_core/i_tv80_core/n408 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U873  ( .A(
        \z80_core/i_tv80_core/n370 ), .Y(\z80_core/i_tv80_core/PC16 [9]) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U872  ( .A(
        \z80_core/i_tv80_core/n369 ), .Y(\z80_core/i_tv80_core/n407 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U869  ( .A(
        \z80_core/i_tv80_core/n363 ), .Y(\z80_core/i_tv80_core/PC16 [8]) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U866  ( .A(
        \z80_core/i_tv80_core/n362 ), .Y(\z80_core/i_tv80_core/n406 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U865  ( .A(
        \z80_core/i_tv80_core/n353 ), .Y(\z80_core/i_tv80_core/PC16 [7]) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U864  ( .A(
        \z80_core/i_tv80_core/n350 ), .Y(\z80_core/i_tv80_core/n402 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U863  ( .A(
        \z80_core/i_tv80_core/n346 ), .Y(\z80_core/i_tv80_core/PC16 [6]) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U862  ( .A(
        \z80_core/i_tv80_core/n344 ), .Y(\z80_core/i_tv80_core/n401 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U859  ( .A(
        \z80_core/i_tv80_core/n340 ), .Y(\z80_core/i_tv80_core/PC16 [5]) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U858  ( .A(
        \z80_core/i_tv80_core/n339 ), .Y(\z80_core/i_tv80_core/n399 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U857  ( .A(
        \z80_core/i_tv80_core/n335 ), .Y(\z80_core/i_tv80_core/PC16 [4]) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U853  ( .A(
        \z80_core/i_tv80_core/n334 ), .Y(\z80_core/i_tv80_core/n396 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U852  ( .A(
        \z80_core/i_tv80_core/n333 ), .Y(\z80_core/i_tv80_core/PC16 [3]) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U851  ( .A(
        \z80_core/i_tv80_core/n332 ), .Y(\z80_core/i_tv80_core/n395 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U850  ( .A(
        \z80_core/i_tv80_core/n331 ), .Y(\z80_core/i_tv80_core/PC16 [2]) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U849  ( .A(
        \z80_core/i_tv80_core/n322 ), .Y(\z80_core/i_tv80_core/n394 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U848  ( .A(
        \z80_core/i_tv80_core/n318 ), .Y(\z80_core/i_tv80_core/PC16 [1]) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U845  ( .A(
        \z80_core/i_tv80_core/n245 ), .Y(\z80_core/i_tv80_core/ID16 [8]) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U844  ( .A(
        \z80_core/i_tv80_core/n239 ), .Y(\z80_core/i_tv80_core/ID16 [7]) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U840  ( .A(
        \z80_core/i_tv80_core/n237 ), .Y(\z80_core/i_tv80_core/ID16 [6]) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U839  ( .A(
        \z80_core/i_tv80_core/n234 ), .Y(\z80_core/i_tv80_core/ID16 [5]) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U838  ( .A(
        \z80_core/i_tv80_core/n229 ), .Y(\z80_core/i_tv80_core/ID16 [4]) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U835  ( .A(
        \z80_core/i_tv80_core/n224 ), .Y(\z80_core/i_tv80_core/ID16 [3]) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U834  ( .A(
        \z80_core/i_tv80_core/n222 ), .Y(\z80_core/i_tv80_core/ID16 [2]) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U831  ( .A(
        \z80_core/i_tv80_core/n217 ), .Y(\z80_core/i_tv80_core/ID16 [1]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/U820  ( .A1(
        \z80_core/i_tv80_core/n41 ), .A2(\z80_core/mcycle[0] ), .B1(
        \z80_core/i_tv80_core/IncDec_16 [0]), .B2(
        \z80_core/i_tv80_core/IncDec_16 [1]), .Y(\z80_core/i_tv80_core/n783 )
         );
  INVxp67_ASAP7_75t_L \z80_core/i_tv80_core/U819  ( .A(
        \z80_core/i_tv80_core/RegBusA [0]), .Y(\z80_core/i_tv80_core/ID16 [0])
         );
  OAI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/U818  ( .A1(
        \z80_core/i_tv80_core/RegBusA_r [0]), .A2(\z80_core/i_tv80_core/n112 ), 
        .B1(\z80_core/i_tv80_core/RegBusA [0]), .B2(\z80_core/i_tv80_core/n36 ), .Y(\z80_core/i_tv80_core/n1202 ) );
  NOR3xp33_ASAP7_75t_L \z80_core/i_tv80_core/U817  ( .A(
        \z80_core/i_tv80_core/n490 ), .B(\z80_core/i_tv80_core/n820 ), .C(
        \z80_core/i_tv80_core/n824 ), .Y(\z80_core/i_tv80_core/n489 ) );
  INVxp33_ASAP7_75t_L \z80_core/i_tv80_core/U816  ( .A(
        \z80_core/i_tv80_core/RegBusA [1]), .Y(\z80_core/i_tv80_core/n599 ) );
  NOR4xp25_ASAP7_75t_L \z80_core/i_tv80_core/U815  ( .A(
        \z80_core/i_tv80_core/n43 ), .B(\z80_core/i_tv80_core/n59 ), .C(
        \z80_core/i_tv80_core/n131 ), .D(\z80_core/i_tv80_core/IR [0]), .Y(
        \z80_core/i_tv80_core/n670 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/U814  ( .A(
        \z80_core/i_tv80_core/n44 ), .B(\z80_core/i_tv80_core/n59 ), .C(
        \z80_core/i_tv80_core/n131 ), .D(\z80_core/i_tv80_core/n1 ), .Y(
        \z80_core/i_tv80_core/n669 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U813  ( .A1(
        \z80_core/i_tv80_core/n635 ), .A2(\z80_core/i_tv80_core/n44 ), .B1(
        \z80_core/i_tv80_core/n636 ), .B2(wbm_dat_i[7]), .C(
        \z80_core/i_tv80_core/n637 ), .Y(\z80_core/i_tv80_core/n1155 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U812  ( .A(
        \z80_core/i_tv80_core/n277 ), .Y(\z80_core/i_tv80_core/ID16 [15]) );
  OAI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/U811  ( .A1(
        \z80_core/i_tv80_core/n820 ), .A2(\z80_core/i_tv80_core/n825 ), .B1(
        \z80_core/i_tv80_core/n833 ), .B2(\z80_core/i_tv80_core/n827 ), .Y(
        \z80_core/i_tv80_core/RegAddrA [0]) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/U810  ( .A(
        \z80_core/i_tv80_core/IR [0]), .B(\z80_core/i_tv80_core/n973 ), .C(
        \z80_core/i_tv80_core/n138 ), .D(\z80_core/i_tv80_core/n70 ), .Y(
        \z80_core/i_tv80_core/n668 ) );
  AOI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/U808  ( .A1(
        \z80_core/i_tv80_core/RegAddrA_r [0]), .A2(\z80_core/i_tv80_core/n935 ), .B(\z80_core/i_tv80_core/n817 ), .C(\z80_core/i_tv80_core/n787 ), .Y(
        \z80_core/i_tv80_core/n827 ) );
  INVxp33_ASAP7_75t_L \z80_core/i_tv80_core/U807  ( .A(
        \z80_core/i_tv80_core/IncDec_16 [2]), .Y(\z80_core/i_tv80_core/n830 )
         );
  OAI21xp33_ASAP7_75t_L \z80_core/i_tv80_core/U806  ( .A1(
        \z80_core/i_tv80_core/n138 ), .A2(\z80_core/i_tv80_core/n1106 ), .B(
        \z80_core/i_tv80_core/n948 ), .Y(\z80_core/i_tv80_core/n675 ) );
  INVxp33_ASAP7_75t_L \z80_core/i_tv80_core/U805  ( .A(
        \z80_core/i_tv80_core/mc[1] ), .Y(\z80_core/i_tv80_core/n955 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U803  ( .A(
        \z80_core/i_tv80_core/n70 ), .B(\z80_core/i_tv80_core/n620 ), .Y(
        \z80_core/i_tv80_core/n617 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U802  ( .A1(
        \z80_core/i_tv80_core/n824 ), .A2(\z80_core/i_tv80_core/n825 ), .B1(
        \z80_core/i_tv80_core/n833 ), .B2(\z80_core/i_tv80_core/n826 ), .Y(
        \z80_core/i_tv80_core/RegAddrA [1]) );
  OAI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/U800  ( .A1(
        \z80_core/i_tv80_core/Fp [7]), .A2(\z80_core/i_tv80_core/n35 ), .B1(
        \z80_core/i_tv80_core/F [7]), .B2(\z80_core/i_tv80_core/n731 ), .Y(
        \z80_core/i_tv80_core/n836 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/U799  ( .A1(
        \z80_core/i_tv80_core/n462 ), .A2(\z80_core/i_tv80_core/n134 ), .B1(
        \z80_core/i_tv80_core/n463 ), .B2(\z80_core/i_tv80_core/SP16 [4]), .Y(
        \z80_core/i_tv80_core/n467 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U797  ( .A1(
        \z80_core/i_tv80_core/n635 ), .A2(\z80_core/i_tv80_core/n134 ), .B1(
        \z80_core/i_tv80_core/n636 ), .B2(wbm_dat_i[4]), .C(
        \z80_core/i_tv80_core/n637 ), .Y(\z80_core/i_tv80_core/n1135 ) );
  INVxp33_ASAP7_75t_L \z80_core/i_tv80_core/U796  ( .A(
        \z80_core/i_tv80_core/n138 ), .Y(\z80_core/i_tv80_core/n134 ) );
  INVxp33_ASAP7_75t_L \z80_core/i_tv80_core/U795  ( .A(
        \z80_core/i_tv80_core/F [2]), .Y(\z80_core/i_tv80_core/n1106 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U793  ( .A1(
        \z80_core/i_tv80_core/n635 ), .A2(\z80_core/i_tv80_core/n71 ), .B1(
        \z80_core/i_tv80_core/n636 ), .B2(wbm_dat_i[5]), .C(
        \z80_core/i_tv80_core/n637 ), .Y(\z80_core/i_tv80_core/n1133 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/U792  ( .A1(
        \z80_core/i_tv80_core/n462 ), .A2(\z80_core/i_tv80_core/n131 ), .B1(
        \z80_core/i_tv80_core/n463 ), .B2(\z80_core/i_tv80_core/SP16 [3]), .Y(
        \z80_core/i_tv80_core/n471 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U790  ( .A1(
        \z80_core/i_tv80_core/n635 ), .A2(\z80_core/i_tv80_core/n131 ), .B1(
        \z80_core/i_tv80_core/n636 ), .B2(wbm_dat_i[3]), .C(
        \z80_core/i_tv80_core/n637 ), .Y(\z80_core/i_tv80_core/n1137 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U789  ( .A(
        \z80_core/i_tv80_core/n70 ), .Y(\z80_core/i_tv80_core/n71 ) );
  INVxp33_ASAP7_75t_L \z80_core/i_tv80_core/U787  ( .A(
        \z80_core/i_tv80_core/IR [5]), .Y(\z80_core/i_tv80_core/n70 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/U786  ( .A(
        \z80_core/i_tv80_core/n67 ), .Y(\z80_core/i_tv80_core/mc[1] ) );
  INVxp33_ASAP7_75t_L \z80_core/i_tv80_core/U785  ( .A(
        \z80_core/i_tv80_core/IncDec_16 [0]), .Y(\z80_core/i_tv80_core/n820 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U784  ( .A(
        \z80_core/i_tv80_core/IncDec_16 [0]), .Y(\z80_core/i_tv80_core/n65 )
         );
  INVxp33_ASAP7_75t_L \z80_core/i_tv80_core/U782  ( .A(
        \z80_core/i_tv80_core/mc[2] ), .Y(\z80_core/i_tv80_core/n1028 ) );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/U777  ( .A1(
        \z80_core/i_tv80_core/mc[2] ), .A2(\z80_core/i_tv80_core/n955 ), .B(
        \z80_core/i_tv80_core/n1030 ), .C(\z80_core/i_tv80_core/mc[4] ), .Y(
        \z80_core/i_tv80_core/n633 ) );
  INVxp33_ASAP7_75t_L \z80_core/i_tv80_core/U776  ( .A(
        \z80_core/i_tv80_core/n51 ), .Y(\z80_core/i_tv80_core/n973 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U773  ( .A1(
        \z80_core/i_tv80_core/n635 ), .A2(\z80_core/i_tv80_core/n51 ), .B1(
        \z80_core/i_tv80_core/n636 ), .B2(wbm_dat_i[2]), .C(
        \z80_core/i_tv80_core/n637 ), .Y(\z80_core/i_tv80_core/n1139 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U772  ( .A(
        \z80_core/i_tv80_core/n52 ), .Y(\z80_core/i_tv80_core/n59 ) );
  INVxp33_ASAP7_75t_L \z80_core/i_tv80_core/U770  ( .A(
        \z80_core/i_tv80_core/IR [6]), .Y(\z80_core/i_tv80_core/n52 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U766  ( .A1(
        \z80_core/i_tv80_core/n635 ), .A2(\z80_core/i_tv80_core/IR [0]), .B1(
        wbm_dat_i[0]), .B2(\z80_core/i_tv80_core/n636 ), .C(
        \z80_core/i_tv80_core/n637 ), .Y(\z80_core/i_tv80_core/n1129 ) );
  OAI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/U764  ( .A1(
        \z80_core/i_tv80_core/F [0]), .A2(\z80_core/i_tv80_core/n713 ), .B1(
        \z80_core/i_tv80_core/n566 ), .B2(\z80_core/i_tv80_core/n567 ), .Y(
        \z80_core/i_tv80_core/n1048 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U761  ( .A(
        \z80_core/i_tv80_core/IR [2]), .Y(\z80_core/i_tv80_core/n49 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/U757  ( .A(
        \z80_core/i_tv80_core/n43 ), .Y(\z80_core/i_tv80_core/n44 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/U756  ( .A(
        \z80_core/i_tv80_core/IR [3]), .Y(\z80_core/i_tv80_core/n131 ) );
  INVxp33_ASAP7_75t_L \z80_core/i_tv80_core/U754  ( .A(
        \z80_core/i_tv80_core/IR [4]), .Y(\z80_core/i_tv80_core/n138 ) );
  AOI21xp33_ASAP7_75t_L \z80_core/i_tv80_core/U753  ( .A1(
        \z80_core/i_tv80_core/n922 ), .A2(\z80_core/i_tv80_core/F [0]), .B(
        \z80_core/i_tv80_core/ExchangeAF ), .Y(\z80_core/i_tv80_core/n276 ) );
  OAI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/U752  ( .A1(
        \z80_core/i_tv80_core/Fp [0]), .A2(\z80_core/i_tv80_core/n35 ), .B1(
        \z80_core/i_tv80_core/F [0]), .B2(\z80_core/i_tv80_core/n731 ), .Y(
        \z80_core/i_tv80_core/n1046 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/U751  ( .A(
        \z80_core/i_tv80_core/IR [7]), .Y(\z80_core/i_tv80_core/n43 ) );
  XNOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U750  ( .A(
        \z80_core/i_tv80_core/SP16_B [0]), .B(\z80_core/i_tv80_core/SP16_A [0]), .Y(\z80_core/i_tv80_core/n419 ) );
  NOR4xp25_ASAP7_75t_L \z80_core/i_tv80_core/U749  ( .A(
        \z80_core/i_tv80_core/n993 ), .B(
        \z80_core/i_tv80_core/Read_To_Reg_r [0]), .C(
        \z80_core/i_tv80_core/Read_To_Reg_r [1]), .D(
        \z80_core/i_tv80_core/Read_To_Reg_r [2]), .Y(
        \z80_core/i_tv80_core/n423 ) );
  NOR3xp33_ASAP7_75t_L \z80_core/i_tv80_core/U747  ( .A(\z80_core/intcycle_n ), 
        .B(\z80_core/i_tv80_core/IStatus [1]), .C(\z80_core/i_tv80_core/n843 ), 
        .Y(\z80_core/i_tv80_core/n652 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U745  ( .A(
        \z80_core/i_tv80_core/n71 ), .B(\z80_core/i_tv80_core/n620 ), .Y(
        \z80_core/i_tv80_core/n621 ) );
  NOR3xp33_ASAP7_75t_L \z80_core/i_tv80_core/U743  ( .A(
        \z80_core/i_tv80_core/n997 ), .B(
        \z80_core/i_tv80_core/Read_To_Reg_r [2]), .C(
        \z80_core/i_tv80_core/n993 ), .Y(\z80_core/i_tv80_core/n723 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U732  ( .A(
        \z80_core/i_tv80_core/n991 ), .B(
        \z80_core/i_tv80_core/Read_To_Reg_r [1]), .Y(
        \z80_core/i_tv80_core/n426 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U729  ( .A(
        \z80_core/i_tv80_core/IntCycle ), .B(\z80_core/i_tv80_core/NMICycle ), 
        .Y(\z80_core/i_tv80_core/n591 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U728  ( .A(
        \z80_core/i_tv80_core/XY_Ind ), .B(\z80_core/i_tv80_core/n236 ), .Y(
        \z80_core/i_tv80_core/n603 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U727  ( .A1(
        \z80_core/i_tv80_core/n635 ), .A2(\z80_core/i_tv80_core/n1 ), .B1(
        \z80_core/i_tv80_core/n636 ), .B2(wbm_dat_i[1]), .C(
        \z80_core/i_tv80_core/n637 ), .Y(\z80_core/i_tv80_core/n1141 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U721  ( .A1(
        \z80_core/i_tv80_core/n635 ), .A2(\z80_core/i_tv80_core/n59 ), .B1(
        \z80_core/i_tv80_core/n636 ), .B2(wbm_dat_i[6]), .C(
        \z80_core/i_tv80_core/n637 ), .Y(\z80_core/i_tv80_core/n1131 ) );
  NOR3xp33_ASAP7_75t_L \z80_core/i_tv80_core/U719  ( .A(
        \z80_core/i_tv80_core/n29 ), .B(\z80_core/i_tv80_core/ISet [1]), .C(
        \z80_core/i_tv80_core/n1023 ), .Y(\z80_core/i_tv80_core/n654 ) );
  AOI31xp33_ASAP7_75t_L \z80_core/i_tv80_core/U717  ( .A1(
        \z80_core/i_tv80_core/n654 ), .A2(\z80_core/i_tv80_core/n987 ), .A3(
        \z80_core/i_tv80_core/ISet [0]), .B(\z80_core/i_tv80_core/n680 ), .Y(
        \z80_core/i_tv80_core/n635 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U716  ( .A(
        \z80_core/i_tv80_core/PreserveC_r ), .B(\z80_core/i_tv80_core/n913 ), 
        .Y(\z80_core/i_tv80_core/n571 ) );
  AOI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/U715  ( .A1(
        \z80_core/i_tv80_core/Fp [0]), .A2(\z80_core/i_tv80_core/ExchangeAF ), 
        .B(\z80_core/i_tv80_core/n571 ), .C(\z80_core/i_tv80_core/n276 ), .Y(
        \z80_core/i_tv80_core/n568 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U711  ( .A(
        \z80_core/i_tv80_core/ALU_Op_r [3]), .B(\z80_core/i_tv80_core/n1001 ), 
        .Y(\z80_core/i_tv80_core/n786 ) );
  AOI31xp33_ASAP7_75t_L \z80_core/i_tv80_core/U708  ( .A1(
        \z80_core/i_tv80_core/ALU_Op_r [2]), .A2(
        \z80_core/i_tv80_core/ALU_Op_r [1]), .A3(\z80_core/i_tv80_core/n786 ), 
        .B(\z80_core/i_tv80_core/n999 ), .Y(\z80_core/i_tv80_core/n785 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U706  ( .A(
        \z80_core/i_tv80_core/ALU_Op_r [3]), .Y(\z80_core/i_tv80_core/n124 )
         );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/U705  ( .A1(
        \z80_core/i_tv80_core/n903 ), .A2(\z80_core/i_tv80_core/n1130 ), .B(
        \z80_core/i_tv80_core/n304 ), .C(\z80_core/i_tv80_core/n54 ), .Y(
        \z80_core/i_tv80_core/n302 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U704  ( .A1(wbm_dat_o[0]), .A2(
        \z80_core/i_tv80_core/n47 ), .B1(\z80_core/i_tv80_core/n48 ), .B2(
        \z80_core/i_tv80_core/n743 ), .C(\z80_core/i_tv80_core/n302 ), .Y(
        \z80_core/i_tv80_core/n923 ) );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/U703  ( .A1(
        \z80_core/i_tv80_core/n1034 ), .A2(\z80_core/i_tv80_core/n903 ), .B(
        \z80_core/i_tv80_core/n53 ), .C(\z80_core/i_tv80_core/n54 ), .Y(
        \z80_core/i_tv80_core/n50 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U698  ( .A1(wbm_dat_o[1]), .A2(
        \z80_core/i_tv80_core/n47 ), .B1(\z80_core/i_tv80_core/n48 ), .B2(
        \z80_core/i_tv80_core/n564 ), .C(\z80_core/i_tv80_core/n50 ), .Y(
        \z80_core/i_tv80_core/n840 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/U695  ( .A(
        \z80_core/i_tv80_core/n127 ), .Y(\z80_core/i_tv80_core/n106 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U694  ( .A(
        \z80_core/i_tv80_core/ExchangeRp ), .B(
        \z80_core/i_tv80_core/Save_ALU_r ), .Y(\z80_core/i_tv80_core/n802 ) );
  OAI31xp33_ASAP7_75t_L \z80_core/i_tv80_core/U693  ( .A1(\z80_core/tstate [1]), .A2(\z80_core/i_tv80_core/ts[3] ), .A3(\z80_core/tstate [2]), .B(
        \z80_core/mcycle[0] ), .Y(\z80_core/i_tv80_core/n458 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/U692  ( .A(
        \z80_core/i_tv80_core/n458 ), .Y(\z80_core/i_tv80_core/n89 ) );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/U691  ( .A1(
        \z80_core/i_tv80_core/n903 ), .A2(\z80_core/i_tv80_core/n1166 ), .B(
        \z80_core/i_tv80_core/n68 ), .C(\z80_core/i_tv80_core/n54 ), .Y(
        \z80_core/i_tv80_core/n66 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U690  ( .A1(wbm_dat_o[2]), .A2(
        \z80_core/i_tv80_core/n47 ), .B1(\z80_core/i_tv80_core/n48 ), .B2(
        \z80_core/i_tv80_core/n563 ), .C(\z80_core/i_tv80_core/n66 ), .Y(
        \z80_core/i_tv80_core/n848 ) );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/U689  ( .A1(
        \z80_core/i_tv80_core/n903 ), .A2(\z80_core/i_tv80_core/n745 ), .B(
        \z80_core/i_tv80_core/n315 ), .C(\z80_core/i_tv80_core/n54 ), .Y(
        \z80_core/i_tv80_core/n313 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U688  ( .A1(wbm_dat_o[3]), .A2(
        \z80_core/i_tv80_core/n47 ), .B1(\z80_core/i_tv80_core/n48 ), .B2(
        \z80_core/i_tv80_core/n561 ), .C(\z80_core/i_tv80_core/n313 ), .Y(
        \z80_core/i_tv80_core/n930 ) );
  AOI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U687  ( .A1(
        \z80_core/i_tv80_core/ExchangeRp ), .A2(\z80_core/i_tv80_core/BusB [0]), .B(\z80_core/i_tv80_core/n815 ), .Y(\z80_core/i_tv80_core/n417 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U684  ( .A(
        \z80_core/i_tv80_core/n72 ), .B(\z80_core/i_tv80_core/Halt_FF ), .Y(
        \z80_core/i_tv80_core/n756 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U683  ( .A1(
        \z80_core/i_tv80_core/n292 ), .A2(\z80_core/i_tv80_core/RegBusC [0]), 
        .B1(\z80_core/i_tv80_core/SP [0]), .B2(\z80_core/i_tv80_core/n293 ), 
        .C(\z80_core/i_tv80_core/n482 ), .Y(\z80_core/i_tv80_core/n1020 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U682  ( .A1(
        \z80_core/i_tv80_core/n292 ), .A2(\z80_core/i_tv80_core/RegBusC [1]), 
        .B1(\z80_core/i_tv80_core/SP [1]), .B2(\z80_core/i_tv80_core/n293 ), 
        .C(\z80_core/i_tv80_core/n480 ), .Y(\z80_core/i_tv80_core/n1018 ) );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/U681  ( .A1(
        \z80_core/i_tv80_core/n1081 ), .A2(\z80_core/i_tv80_core/n903 ), .B(
        \z80_core/i_tv80_core/n60 ), .C(\z80_core/i_tv80_core/n54 ), .Y(
        \z80_core/i_tv80_core/n58 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U680  ( .A1(wbm_dat_o[5]), .A2(
        \z80_core/i_tv80_core/n47 ), .B1(\z80_core/i_tv80_core/n48 ), .B2(
        \z80_core/i_tv80_core/n57 ), .C(\z80_core/i_tv80_core/n58 ), .Y(
        \z80_core/i_tv80_core/n842 ) );
  AOI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U677  ( .A1(
        \z80_core/i_tv80_core/ExchangeRp ), .A2(\z80_core/i_tv80_core/BusB [2]), .B(\z80_core/i_tv80_core/n812 ), .Y(\z80_core/i_tv80_core/n356 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U676  ( .A1(
        \z80_core/i_tv80_core/n292 ), .A2(\z80_core/i_tv80_core/RegBusC [2]), 
        .B1(\z80_core/i_tv80_core/SP [2]), .B2(\z80_core/i_tv80_core/n293 ), 
        .C(\z80_core/i_tv80_core/n382 ), .Y(\z80_core/i_tv80_core/n967 ) );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/U675  ( .A1(
        \z80_core/i_tv80_core/n903 ), .A2(\z80_core/i_tv80_core/n1073 ), .B(
        \z80_core/i_tv80_core/n300 ), .C(\z80_core/i_tv80_core/n54 ), .Y(
        \z80_core/i_tv80_core/n298 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U673  ( .A1(wbm_dat_o[4]), .A2(
        \z80_core/i_tv80_core/n47 ), .B1(\z80_core/i_tv80_core/n48 ), .B2(
        \z80_core/i_tv80_core/n288 ), .C(\z80_core/i_tv80_core/n298 ), .Y(
        \z80_core/i_tv80_core/n921 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U671  ( .A(
        \z80_core/i_tv80_core/F_Out [0]), .B(\z80_core/i_tv80_core/n845 ), .Y(
        \z80_core/i_tv80_core/n569 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U670  ( .A1(
        \z80_core/i_tv80_core/SP16 [0]), .A2(\z80_core/i_tv80_core/n440 ), 
        .B1(wbm_dat_i[0]), .B2(\z80_core/i_tv80_core/n441 ), .C(
        \z80_core/i_tv80_core/n767 ), .Y(\z80_core/i_tv80_core/n1214 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U668  ( .A1(
        \z80_core/i_tv80_core/SP16 [1]), .A2(\z80_core/i_tv80_core/n440 ), 
        .B1(wbm_dat_i[1]), .B2(\z80_core/i_tv80_core/n441 ), .C(
        \z80_core/i_tv80_core/n477 ), .Y(\z80_core/i_tv80_core/n1016 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U667  ( .A1(
        \z80_core/i_tv80_core/n440 ), .A2(\z80_core/i_tv80_core/SP16 [2]), 
        .B1(wbm_dat_i[2]), .B2(\z80_core/i_tv80_core/n441 ), .C(
        \z80_core/i_tv80_core/n476 ), .Y(\z80_core/i_tv80_core/n1014 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U666  ( .A1(
        \z80_core/i_tv80_core/n292 ), .A2(\z80_core/i_tv80_core/RegBusC [3]), 
        .B1(\z80_core/i_tv80_core/SP [3]), .B2(\z80_core/i_tv80_core/n293 ), 
        .C(\z80_core/i_tv80_core/n345 ), .Y(\z80_core/i_tv80_core/n947 ) );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/U664  ( .A1(
        \z80_core/i_tv80_core/n903 ), .A2(\z80_core/i_tv80_core/n1116 ), .B(
        \z80_core/i_tv80_core/n319 ), .C(\z80_core/i_tv80_core/n54 ), .Y(
        \z80_core/i_tv80_core/n317 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U663  ( .A1(wbm_dat_o[7]), .A2(
        \z80_core/i_tv80_core/n47 ), .B1(\z80_core/i_tv80_core/n48 ), .B2(
        \z80_core/i_tv80_core/n316 ), .C(\z80_core/i_tv80_core/n317 ), .Y(
        \z80_core/i_tv80_core/n932 ) );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/U662  ( .A1(
        \z80_core/i_tv80_core/n903 ), .A2(\z80_core/i_tv80_core/n1091 ), .B(
        \z80_core/i_tv80_core/n64 ), .C(\z80_core/i_tv80_core/n54 ), .Y(
        \z80_core/i_tv80_core/n62 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U660  ( .A1(wbm_dat_o[6]), .A2(
        \z80_core/i_tv80_core/n47 ), .B1(\z80_core/i_tv80_core/n48 ), .B2(
        \z80_core/i_tv80_core/n61 ), .C(\z80_core/i_tv80_core/n62 ), .Y(
        \z80_core/i_tv80_core/n846 ) );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/U659  ( .A1(
        \z80_core/i_tv80_core/n89 ), .A2(\z80_core/i_tv80_core/n1215 ), .B(
        \z80_core/i_tv80_core/n471 ), .C(\z80_core/i_tv80_core/n461 ), .Y(
        \z80_core/i_tv80_core/n469 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U657  ( .A1(
        \z80_core/i_tv80_core/n692 ), .A2(\z80_core/i_tv80_core/TmpAddr [3]), 
        .B1(\z80_core/i_tv80_core/n695 ), .B2(\z80_core/di_reg [3]), .C(
        \z80_core/i_tv80_core/n469 ), .Y(\z80_core/i_tv80_core/n1010 ) );
  NOR3xp33_ASAP7_75t_L \z80_core/i_tv80_core/U652  ( .A(
        \z80_core/i_tv80_core/JumpE ), .B(\z80_core/i_tv80_core/Inc_PC ), .C(
        \z80_core/i_tv80_core/BTR_r ), .Y(\z80_core/i_tv80_core/n750 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U649  ( .A1(
        \z80_core/i_tv80_core/n292 ), .A2(\z80_core/i_tv80_core/RegBusC [4]), 
        .B1(\z80_core/i_tv80_core/SP [4]), .B2(\z80_core/i_tv80_core/n293 ), 
        .C(\z80_core/i_tv80_core/n294 ), .Y(\z80_core/i_tv80_core/n919 ) );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/U648  ( .A1(
        \z80_core/i_tv80_core/n89 ), .A2(\z80_core/i_tv80_core/n1213 ), .B(
        \z80_core/i_tv80_core/n467 ), .C(\z80_core/i_tv80_core/n461 ), .Y(
        \z80_core/i_tv80_core/n465 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U647  ( .A1(
        \z80_core/i_tv80_core/n692 ), .A2(\z80_core/i_tv80_core/TmpAddr [4]), 
        .B1(\z80_core/i_tv80_core/n695 ), .B2(\z80_core/di_reg [4]), .C(
        \z80_core/i_tv80_core/n465 ), .Y(\z80_core/i_tv80_core/n1006 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U644  ( .A1(
        \z80_core/i_tv80_core/n292 ), .A2(\z80_core/i_tv80_core/RegBusC [5]), 
        .B1(\z80_core/i_tv80_core/SP [5]), .B2(\z80_core/i_tv80_core/n293 ), 
        .C(\z80_core/i_tv80_core/n484 ), .Y(\z80_core/i_tv80_core/n1022 ) );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/U643  ( .A1(
        \z80_core/i_tv80_core/n89 ), .A2(\z80_core/i_tv80_core/n1193 ), .B(
        \z80_core/i_tv80_core/n460 ), .C(\z80_core/i_tv80_core/n461 ), .Y(
        \z80_core/i_tv80_core/n457 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U640  ( .A1(
        \z80_core/i_tv80_core/n692 ), .A2(\z80_core/i_tv80_core/TmpAddr [5]), 
        .B1(\z80_core/i_tv80_core/n695 ), .B2(\z80_core/di_reg [5]), .C(
        \z80_core/i_tv80_core/n457 ), .Y(\z80_core/i_tv80_core/n1002 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U637  ( .A1(
        \z80_core/i_tv80_core/SP16 [6]), .A2(\z80_core/i_tv80_core/n440 ), 
        .B1(wbm_dat_i[6]), .B2(\z80_core/i_tv80_core/n441 ), .C(
        \z80_core/i_tv80_core/n450 ), .Y(\z80_core/i_tv80_core/n996 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/U634  ( .A(
        \z80_core/i_tv80_core/Jump ), .Y(\z80_core/i_tv80_core/n72 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U633  ( .A1(
        \z80_core/i_tv80_core/n292 ), .A2(\z80_core/i_tv80_core/RegBusC [6]), 
        .B1(\z80_core/i_tv80_core/SP [6]), .B2(\z80_core/i_tv80_core/n293 ), 
        .C(\z80_core/i_tv80_core/n451 ), .Y(\z80_core/i_tv80_core/n998 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U632  ( .A1(
        \z80_core/i_tv80_core/SP16 [7]), .A2(\z80_core/i_tv80_core/n440 ), 
        .B1(wbm_dat_i[7]), .B2(\z80_core/i_tv80_core/n441 ), .C(
        \z80_core/i_tv80_core/n442 ), .Y(\z80_core/i_tv80_core/n990 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U630  ( .A1(
        \z80_core/i_tv80_core/n292 ), .A2(\z80_core/i_tv80_core/RegBusC [7]), 
        .B1(\z80_core/i_tv80_core/SP [7]), .B2(\z80_core/i_tv80_core/n293 ), 
        .C(\z80_core/i_tv80_core/n445 ), .Y(\z80_core/i_tv80_core/n992 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U627  ( .A1(
        \z80_core/i_tv80_core/RegBusC [8]), .A2(\z80_core/i_tv80_core/n155 ), 
        .B1(\z80_core/i_tv80_core/SP [8]), .B2(\z80_core/i_tv80_core/n156 ), 
        .C(\z80_core/i_tv80_core/n415 ), .Y(\z80_core/i_tv80_core/n982 ) );
  NOR3xp33_ASAP7_75t_L \z80_core/i_tv80_core/U626  ( .A(
        \z80_core/i_tv80_core/n547 ), .B(\z80_core/i_tv80_core/mc[6] ), .C(
        \z80_core/i_tv80_core/BusReq_s ), .Y(\z80_core/i_tv80_core/n546 ) );
  AOI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U625  ( .A1(
        \z80_core/i_tv80_core/n358 ), .A2(\z80_core/i_tv80_core/n951 ), .B(
        \z80_core/i_tv80_core/No_BTR ), .Y(\z80_core/i_tv80_core/n503 ) );
  NOR3xp33_ASAP7_75t_L \z80_core/i_tv80_core/U624  ( .A(
        \z80_core/i_tv80_core/n771 ), .B(\z80_core/i_tv80_core/mc[6] ), .C(
        \z80_core/i_tv80_core/n649 ), .Y(\z80_core/i_tv80_core/n552 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U618  ( .A1(
        \z80_core/i_tv80_core/I_RETN ), .A2(\z80_core/i_tv80_core/n1026 ), 
        .B1(\z80_core/i_tv80_core/n536 ), .B2(\z80_core/i_tv80_core/n537 ), 
        .C(\z80_core/i_tv80_core/n525 ), .Y(\z80_core/i_tv80_core/n534 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U615  ( .A1(
        \z80_core/i_tv80_core/RegBusC [9]), .A2(\z80_core/i_tv80_core/n155 ), 
        .B1(\z80_core/i_tv80_core/SP [9]), .B2(\z80_core/i_tv80_core/n156 ), 
        .C(\z80_core/i_tv80_core/n398 ), .Y(\z80_core/i_tv80_core/n975 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U614  ( .A1(
        \z80_core/i_tv80_core/n766 ), .A2(\z80_core/i_tv80_core/I [7]), .B1(
        \z80_core/i_tv80_core/F_Out [7]), .B2(\z80_core/i_tv80_core/n364 ), 
        .C(\z80_core/i_tv80_core/n707 ), .Y(\z80_core/i_tv80_core/n706 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U613  ( .A1(
        \z80_core/i_tv80_core/RegBusC [10]), .A2(\z80_core/i_tv80_core/n155 ), 
        .B1(\z80_core/i_tv80_core/SP [10]), .B2(\z80_core/i_tv80_core/n156 ), 
        .C(\z80_core/i_tv80_core/n390 ), .Y(\z80_core/i_tv80_core/n970 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/U612  ( .A(
        \z80_core/i_tv80_core/n509 ), .B(\z80_core/i_tv80_core/n646 ), .C(
        \z80_core/i_tv80_core/n506 ), .D(\z80_core/i_tv80_core/n963 ), .Y(
        \z80_core/i_tv80_core/n645 ) );
  AOI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U611  ( .A1(\z80_core/iorq ), 
        .A2(\z80_core/i_tv80_core/n1003 ), .B(\z80_core/i_tv80_core/n545 ), 
        .Y(\z80_core/i_tv80_core/n628 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U610  ( .A(
        \z80_core/i_tv80_core/n505 ), .B(\z80_core/i_tv80_core/mc[6] ), .Y(
        \z80_core/i_tv80_core/n509 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/U609  ( .A(
        \z80_core/i_tv80_core/n509 ), .B(\z80_core/i_tv80_core/n1030 ), .C(
        \z80_core/i_tv80_core/n961 ), .D(\z80_core/i_tv80_core/n963 ), .Y(
        \z80_core/i_tv80_core/n508 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U608  ( .A(
        \z80_core/i_tv80_core/n659 ), .B(\z80_core/i_tv80_core/Pre_XY_F_M [0]), 
        .Y(\z80_core/i_tv80_core/n522 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U607  ( .A(
        \z80_core/i_tv80_core/n658 ), .B(\z80_core/i_tv80_core/BusReq_s ), .Y(
        \z80_core/i_tv80_core/n647 ) );
  AOI31xp33_ASAP7_75t_L \z80_core/i_tv80_core/U606  ( .A1(
        \z80_core/i_tv80_core/n358 ), .A2(\z80_core/i_tv80_core/n764 ), .A3(
        \z80_core/i_tv80_core/n920 ), .B(\z80_core/i_tv80_core/n29 ), .Y(
        \z80_core/i_tv80_core/n354 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U605  ( .A1(
        \z80_core/i_tv80_core/n5 ), .A2(\z80_core/i_tv80_core/n85 ), .B1(
        \z80_core/i_tv80_core/n678 ), .B2(\z80_core/i_tv80_core/PC [0]), .C(
        \z80_core/i_tv80_core/n748 ), .Y(\z80_core/i_tv80_core/n1212 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U600  ( .A1(
        \z80_core/i_tv80_core/PC16 [3]), .A2(\z80_core/i_tv80_core/n85 ), .B1(
        \z80_core/i_tv80_core/PC [3]), .B2(\z80_core/i_tv80_core/n678 ), .C(
        \z80_core/i_tv80_core/n468 ), .Y(\z80_core/i_tv80_core/n1008 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U595  ( .A1(
        \z80_core/i_tv80_core/PC16 [4]), .A2(\z80_core/i_tv80_core/n85 ), .B1(
        \z80_core/i_tv80_core/PC [4]), .B2(\z80_core/i_tv80_core/n678 ), .C(
        \z80_core/i_tv80_core/n464 ), .Y(\z80_core/i_tv80_core/n1004 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U594  ( .A1(
        \z80_core/i_tv80_core/PC16 [7]), .A2(\z80_core/i_tv80_core/n85 ), .B1(
        \z80_core/i_tv80_core/PC [7]), .B2(\z80_core/i_tv80_core/n678 ), .C(
        \z80_core/i_tv80_core/n437 ), .Y(\z80_core/i_tv80_core/n988 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U591  ( .A1(
        \z80_core/i_tv80_core/RegBusC [11]), .A2(\z80_core/i_tv80_core/n155 ), 
        .B1(\z80_core/i_tv80_core/SP [11]), .B2(\z80_core/i_tv80_core/n156 ), 
        .C(\z80_core/i_tv80_core/n352 ), .Y(\z80_core/i_tv80_core/n950 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U589  ( .A1(
        \z80_core/i_tv80_core/PC16 [1]), .A2(\z80_core/i_tv80_core/n85 ), .B1(
        \z80_core/i_tv80_core/n678 ), .B2(\z80_core/i_tv80_core/PC [1]), .C(
        \z80_core/i_tv80_core/n702 ), .Y(\z80_core/i_tv80_core/n1172 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U586  ( .A1(
        \z80_core/i_tv80_core/PC16 [6]), .A2(\z80_core/i_tv80_core/n85 ), .B1(
        \z80_core/i_tv80_core/n678 ), .B2(\z80_core/i_tv80_core/PC [6]), .C(
        \z80_core/i_tv80_core/n447 ), .Y(\z80_core/i_tv80_core/n994 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U582  ( .A1(
        \z80_core/i_tv80_core/PC16 [2]), .A2(\z80_core/i_tv80_core/n85 ), .B1(
        \z80_core/i_tv80_core/PC [2]), .B2(\z80_core/i_tv80_core/n678 ), .C(
        \z80_core/i_tv80_core/n474 ), .Y(\z80_core/i_tv80_core/n1012 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U581  ( .A1(
        \z80_core/i_tv80_core/PC16 [5]), .A2(\z80_core/i_tv80_core/n85 ), .B1(
        \z80_core/i_tv80_core/PC [5]), .B2(\z80_core/i_tv80_core/n678 ), .C(
        \z80_core/i_tv80_core/n453 ), .Y(\z80_core/i_tv80_core/n1000 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U579  ( .A1(
        \z80_core/i_tv80_core/RegBusC [12]), .A2(\z80_core/i_tv80_core/n155 ), 
        .B1(\z80_core/i_tv80_core/SP [12]), .B2(\z80_core/i_tv80_core/n156 ), 
        .C(\z80_core/i_tv80_core/n310 ), .Y(\z80_core/i_tv80_core/n926 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U577  ( .A(
        \z80_core/i_tv80_core/n755 ), .B(\z80_core/i_tv80_core/n145 ), .Y(
        \z80_core/i_tv80_core/n719 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U573  ( .A(
        \z80_core/i_tv80_core/n1009 ), .B(\z80_core/i_tv80_core/n145 ), .Y(
        \z80_core/i_tv80_core/n583 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U566  ( .A(
        \z80_core/i_tv80_core/n145 ), .B(\z80_core/i_tv80_core/n1015 ), .Y(
        \z80_core/i_tv80_core/n580 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U563  ( .A(
        \z80_core/i_tv80_core/n145 ), .B(\z80_core/i_tv80_core/n1021 ), .Y(
        \z80_core/i_tv80_core/n577 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U560  ( .A(
        \z80_core/i_tv80_core/n145 ), .B(\z80_core/i_tv80_core/n1099 ), .Y(
        \z80_core/i_tv80_core/n380 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U558  ( .A(
        \z80_core/i_tv80_core/n145 ), .B(\z80_core/i_tv80_core/n1120 ), .Y(
        \z80_core/i_tv80_core/n343 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U554  ( .A(
        \z80_core/i_tv80_core/n145 ), .B(\z80_core/i_tv80_core/n1138 ), .Y(
        \z80_core/i_tv80_core/n290 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U539  ( .A(
        \z80_core/i_tv80_core/n1158 ), .B(\z80_core/i_tv80_core/n145 ), .Y(
        \z80_core/i_tv80_core/n141 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U538  ( .A1(
        \z80_core/i_tv80_core/n155 ), .A2(\z80_core/i_tv80_core/RegBusC [13]), 
        .B1(\z80_core/i_tv80_core/SP [13]), .B2(\z80_core/i_tv80_core/n156 ), 
        .C(\z80_core/i_tv80_core/n264 ), .Y(\z80_core/i_tv80_core/n902 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U533  ( .A(
        \z80_core/i_tv80_core/XY_State [0]), .B(
        \z80_core/i_tv80_core/XY_State [1]), .Y(\z80_core/i_tv80_core/n236 )
         );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/U531  ( .A(
        \z80_core/i_tv80_core/n1225 ), .Y(\z80_core/tstate [2]) );
  AOI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/U527  ( .A1(wbm_adr_o[3]), .A2(
        \z80_core/i_tv80_core/n725 ), .B(\z80_core/i_tv80_core/n220 ), .C(
        \z80_core/i_tv80_core/n221 ), .Y(\z80_core/i_tv80_core/n891 ) );
  AOI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/U525  ( .A1(wbm_adr_o[4]), .A2(
        \z80_core/i_tv80_core/n725 ), .B(\z80_core/i_tv80_core/n213 ), .C(
        \z80_core/i_tv80_core/n214 ), .Y(\z80_core/i_tv80_core/n889 ) );
  AOI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/U524  ( .A1(wbm_adr_o[7]), .A2(
        \z80_core/i_tv80_core/n725 ), .B(\z80_core/i_tv80_core/n192 ), .C(
        \z80_core/i_tv80_core/n193 ), .Y(\z80_core/i_tv80_core/n883 ) );
  AOI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/U520  ( .A1(wbm_adr_o[0]), .A2(
        \z80_core/i_tv80_core/n725 ), .B(\z80_core/i_tv80_core/n10 ), .C(
        \z80_core/i_tv80_core/n11 ), .Y(\z80_core/i_tv80_core/n832 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U518  ( .A(
        \z80_core/i_tv80_core/n227 ), .B(\z80_core/i_tv80_core/n228 ), .Y(
        \z80_core/i_tv80_core/n893 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U517  ( .A(
        \z80_core/i_tv80_core/n206 ), .B(\z80_core/i_tv80_core/n207 ), .Y(
        \z80_core/i_tv80_core/n887 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U511  ( .A(
        \z80_core/i_tv80_core/n199 ), .B(\z80_core/i_tv80_core/n200 ), .Y(
        \z80_core/i_tv80_core/n885 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U510  ( .A(
        \z80_core/i_tv80_core/n37 ), .B(\z80_core/i_tv80_core/n38 ), .Y(
        \z80_core/i_tv80_core/n838 ) );
  AOI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/U509  ( .A1(wbm_adr_o[8]), .A2(
        \z80_core/i_tv80_core/n725 ), .B(\z80_core/i_tv80_core/n186 ), .C(
        \z80_core/i_tv80_core/n187 ), .Y(\z80_core/i_tv80_core/n881 ) );
  AOI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/U508  ( .A1(wbm_adr_o[9]), .A2(
        \z80_core/i_tv80_core/n725 ), .B(\z80_core/i_tv80_core/n180 ), .C(
        \z80_core/i_tv80_core/n181 ), .Y(\z80_core/i_tv80_core/n879 ) );
  AOI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/U507  ( .A1(wbm_adr_o[10]), .A2(
        \z80_core/i_tv80_core/n725 ), .B(\z80_core/i_tv80_core/n174 ), .C(
        \z80_core/i_tv80_core/n175 ), .Y(\z80_core/i_tv80_core/n877 ) );
  AOI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/U506  ( .A1(wbm_adr_o[11]), .A2(
        \z80_core/i_tv80_core/n725 ), .B(\z80_core/i_tv80_core/n168 ), .C(
        \z80_core/i_tv80_core/n169 ), .Y(\z80_core/i_tv80_core/n875 ) );
  AOI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/U505  ( .A1(wbm_adr_o[12]), .A2(
        \z80_core/i_tv80_core/n725 ), .B(\z80_core/i_tv80_core/n162 ), .C(
        \z80_core/i_tv80_core/n163 ), .Y(\z80_core/i_tv80_core/n873 ) );
  AOI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/U503  ( .A1(wbm_adr_o[13]), .A2(
        \z80_core/i_tv80_core/n725 ), .B(\z80_core/i_tv80_core/n102 ), .C(
        \z80_core/i_tv80_core/n103 ), .Y(\z80_core/i_tv80_core/n857 ) );
  AOI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/U502  ( .A1(wbm_adr_o[14]), .A2(
        \z80_core/i_tv80_core/n725 ), .B(\z80_core/i_tv80_core/n94 ), .C(
        \z80_core/i_tv80_core/n95 ), .Y(\z80_core/i_tv80_core/n853 ) );
  AOI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/U501  ( .A1(wbm_adr_o[15]), .A2(
        \z80_core/i_tv80_core/n725 ), .B(\z80_core/i_tv80_core/n23 ), .C(
        \z80_core/i_tv80_core/n24 ), .Y(\z80_core/i_tv80_core/n834 ) );
  AOI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/U499  ( .A1(
        \z80_core/i_tv80_core/RegAddrA_r [1]), .A2(\z80_core/i_tv80_core/n935 ), .B(\z80_core/i_tv80_core/n817 ), .C(\z80_core/i_tv80_core/n933 ), .Y(
        \z80_core/i_tv80_core/n826 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/U497  ( .A(\z80_core/n3 ), .Y(
        \z80_core/i_tv80_core/n153 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/U496  ( .A(\z80_core/n3 ), .Y(
        \z80_core/i_tv80_core/n152 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U492  ( .A(
        \z80_core/i_tv80_core/n151 ), .B(\z80_core/i_tv80_core/n554 ), .Y(
        \z80_core/i_tv80_core/n549 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U489  ( .A(
        \z80_core/i_tv80_core/n431 ), .B(\z80_core/i_tv80_core/n976 ), .Y(
        \z80_core/i_tv80_core/n463 ) );
  NOR3xp33_ASAP7_75t_L \z80_core/i_tv80_core/U488  ( .A(
        \z80_core/i_tv80_core/n426 ), .B(\z80_core/i_tv80_core/n423 ), .C(
        \z80_core/i_tv80_core/n424 ), .Y(\z80_core/i_tv80_core/n722 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U481  ( .A(
        \z80_core/i_tv80_core/n985 ), .B(wait_n), .Y(
        \z80_core/i_tv80_core/n547 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/U479  ( .A(
        \z80_core/i_tv80_core/n106 ), .Y(\z80_core/i_tv80_core/n123 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U478  ( .A(
        \z80_core/i_tv80_core/n424 ), .B(\z80_core/i_tv80_core/n980 ), .Y(
        \z80_core/i_tv80_core/n113 ) );
  NOR3xp33_ASAP7_75t_L \z80_core/i_tv80_core/U477  ( .A(
        \z80_core/i_tv80_core/n426 ), .B(\z80_core/i_tv80_core/n423 ), .C(
        \z80_core/i_tv80_core/n422 ), .Y(\z80_core/i_tv80_core/n111 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U474  ( .A(
        \z80_core/i_tv80_core/n325 ), .B(\z80_core/i_tv80_core/n326 ), .Y(
        \z80_core/i_tv80_core/n323 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U469  ( .A1(
        \z80_core/i_tv80_core/n323 ), .A2(\z80_core/i_tv80_core/n324 ), .B(
        \z80_core/i_tv80_core/n112 ), .Y(\z80_core/i_tv80_core/n47 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/U468  ( .A(
        \z80_core/i_tv80_core/n980 ), .B(\z80_core/i_tv80_core/n712 ), .C(
        \z80_core/i_tv80_core/n320 ), .D(\z80_core/i_tv80_core/n326 ), .Y(
        \z80_core/i_tv80_core/n422 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U467  ( .A(
        \z80_core/i_tv80_core/n115 ), .B(\z80_core/i_tv80_core/n953 ), .Y(
        \z80_core/i_tv80_core/n117 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U463  ( .A(
        \z80_core/i_tv80_core/n320 ), .B(\z80_core/i_tv80_core/n325 ), .Y(
        \z80_core/i_tv80_core/n720 ) );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/U461  ( .A1(
        \z80_core/i_tv80_core/n151 ), .A2(\z80_core/i_tv80_core/n41 ), .B(
        \z80_core/i_tv80_core/n985 ), .C(\z80_core/i_tv80_core/n830 ), .Y(
        \z80_core/i_tv80_core/n562 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/U459  ( .A(
        \z80_core/i_tv80_core/n106 ), .Y(\z80_core/i_tv80_core/n122 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U455  ( .A(
        \z80_core/i_tv80_core/n999 ), .B(\z80_core/i_tv80_core/ExchangeRp ), 
        .Y(\z80_core/i_tv80_core/n803 ) );
  NOR3xp33_ASAP7_75t_L \z80_core/i_tv80_core/U454  ( .A(
        \z80_core/i_tv80_core/n90 ), .B(\z80_core/i_tv80_core/LDW ), .C(
        \z80_core/i_tv80_core/n431 ), .Y(\z80_core/i_tv80_core/n254 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/U446  ( .A(
        \z80_core/i_tv80_core/n252 ), .Y(\z80_core/i_tv80_core/n90 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U444  ( .A1(
        \z80_core/i_tv80_core/n486 ), .A2(\z80_core/i_tv80_core/n425 ), .B(
        \z80_core/i_tv80_core/n112 ), .Y(\z80_core/i_tv80_core/n293 ) );
  AOI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U443  ( .A1(
        \z80_core/i_tv80_core/n151 ), .A2(\z80_core/i_tv80_core/n554 ), .B(
        \z80_core/i_tv80_core/n830 ), .Y(\z80_core/i_tv80_core/n494 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U441  ( .A1(
        \z80_core/i_tv80_core/n418 ), .A2(\z80_core/i_tv80_core/n425 ), .B(
        \z80_core/i_tv80_core/n112 ), .Y(\z80_core/i_tv80_core/n156 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U440  ( .A(
        \z80_core/i_tv80_core/n927 ), .B(\z80_core/i_tv80_core/n72 ), .Y(
        \z80_core/i_tv80_core/n93 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U438  ( .A(
        \z80_core/i_tv80_core/n461 ), .B(\z80_core/i_tv80_core/n89 ), .Y(
        \z80_core/i_tv80_core/n441 ) );
  NOR4xp25_ASAP7_75t_L \z80_core/i_tv80_core/U437  ( .A(
        \z80_core/i_tv80_core/Call ), .B(\z80_core/i_tv80_core/n72 ), .C(
        \z80_core/i_tv80_core/JumpXY ), .D(\z80_core/i_tv80_core/RstP ), .Y(
        \z80_core/i_tv80_core/n757 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/U434  ( .A(
        \z80_core/i_tv80_core/PC16_B [9]), .Y(\z80_core/i_tv80_core/n80 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U433  ( .A(
        \z80_core/i_tv80_core/ts[3] ), .Y(\z80_core/i_tv80_core/n41 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/U431  ( .A(
        \z80_core/i_tv80_core/n526 ), .B(\z80_core/i_tv80_core/n529 ), .C(
        \z80_core/i_tv80_core/n530 ), .D(\z80_core/i_tv80_core/n531 ), .Y(
        \z80_core/i_tv80_core/n528 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/U430  ( .A(
        \z80_core/i_tv80_core/SP16_B [9]), .Y(\z80_core/i_tv80_core/n82 ) );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/U428  ( .A1(
        \z80_core/i_tv80_core/n554 ), .A2(\z80_core/i_tv80_core/n750 ), .B(
        \z80_core/i_tv80_core/n89 ), .C(\z80_core/i_tv80_core/n678 ), .Y(
        \z80_core/i_tv80_core/n87 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/U426  ( .A(
        \z80_core/i_tv80_core/n87 ), .Y(\z80_core/i_tv80_core/n85 ) );
  AOI31xp33_ASAP7_75t_L \z80_core/i_tv80_core/U425  ( .A1(
        \z80_core/i_tv80_core/n693 ), .A2(\z80_core/i_tv80_core/n763 ), .A3(
        \z80_core/i_tv80_core/n764 ), .B(\z80_core/i_tv80_core/n29 ), .Y(
        \z80_core/i_tv80_core/n266 ) );
  NOR3xp33_ASAP7_75t_L \z80_core/i_tv80_core/U423  ( .A(
        \z80_core/i_tv80_core/n771 ), .B(\z80_core/i_tv80_core/n236 ), .C(
        \z80_core/i_tv80_core/n769 ), .Y(\z80_core/i_tv80_core/n32 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U421  ( .A(
        \z80_core/i_tv80_core/n647 ), .Y(\z80_core/i_tv80_core/n662 ) );
  NOR3xp33_ASAP7_75t_L \z80_core/i_tv80_core/U420  ( .A(
        \z80_core/i_tv80_core/n1023 ), .B(\z80_core/i_tv80_core/n771 ), .C(
        \z80_core/i_tv80_core/n662 ), .Y(\z80_core/i_tv80_core/n630 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U419  ( .A(
        \z80_core/i_tv80_core/n751 ), .Y(\z80_core/i_tv80_core/n678 ) );
  NOR4xp25_ASAP7_75t_L \z80_core/i_tv80_core/U418  ( .A(
        \z80_core/i_tv80_core/n872 ), .B(\z80_core/i_tv80_core/n28 ), .C(
        \z80_core/i_tv80_core/Set_Addr_To [0]), .D(
        \z80_core/i_tv80_core/Set_Addr_To [1]), .Y(\z80_core/i_tv80_core/n31 )
         );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U417  ( .A(
        \z80_core/i_tv80_core/n242 ), .B(\z80_core/i_tv80_core/n769 ), .Y(
        \z80_core/i_tv80_core/n241 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/U416  ( .A(
        \z80_core/i_tv80_core/n21 ), .Y(\z80_core/i_tv80_core/n99 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/U415  ( .A(
        \z80_core/i_tv80_core/n153 ), .Y(\z80_core/i_tv80_core/n216 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/U414  ( .A(
        \z80_core/i_tv80_core/n153 ), .Y(\z80_core/i_tv80_core/n215 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/U413  ( .A(
        \z80_core/i_tv80_core/n152 ), .Y(\z80_core/i_tv80_core/n208 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/U411  ( .A(
        \z80_core/i_tv80_core/n152 ), .Y(\z80_core/i_tv80_core/n211 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/U410  ( .A(
        \z80_core/i_tv80_core/n152 ), .Y(\z80_core/i_tv80_core/n209 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U409  ( .A(
        \z80_core/i_tv80_core/n966 ), .B(\z80_core/i_tv80_core/n976 ), .Y(
        \z80_core/i_tv80_core/n462 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U408  ( .A(
        \z80_core/i_tv80_core/n119 ), .Y(\z80_core/i_tv80_core/n112 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U407  ( .A(
        \z80_core/i_tv80_core/I_RRD ), .B(\z80_core/i_tv80_core/I_RLD ), .Y(
        \z80_core/i_tv80_core/n55 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U406  ( .A(
        \z80_core/i_tv80_core/n983 ), .B(\z80_core/i_tv80_core/n47 ), .Y(
        \z80_core/i_tv80_core/n48 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U404  ( .A(
        \z80_core/i_tv80_core/I_RRD ), .Y(\z80_core/i_tv80_core/n903 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U403  ( .A(
        \z80_core/i_tv80_core/n119 ), .Y(\z80_core/i_tv80_core/n116 ) );
  AOI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U401  ( .A1(
        \z80_core/i_tv80_core/n987 ), .A2(\z80_core/i_tv80_core/RstP ), .B(
        \z80_core/i_tv80_core/n966 ), .Y(\z80_core/i_tv80_core/n436 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U400  ( .A(
        \z80_core/i_tv80_core/n696 ), .B(\z80_core/i_tv80_core/n29 ), .Y(
        \z80_core/i_tv80_core/n35 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U399  ( .A(
        \z80_core/i_tv80_core/n122 ), .Y(\z80_core/i_tv80_core/n40 ) );
  AOI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U397  ( .A1(
        \z80_core/i_tv80_core/IMode [0]), .A2(\z80_core/i_tv80_core/IMode [1]), 
        .B(\z80_core/i_tv80_core/n29 ), .Y(\z80_core/i_tv80_core/n704 ) );
  NOR3xp33_ASAP7_75t_L \z80_core/i_tv80_core/U396  ( .A(
        \z80_core/i_tv80_core/n41 ), .B(\z80_core/i_tv80_core/n90 ), .C(
        \z80_core/i_tv80_core/n888 ), .Y(\z80_core/i_tv80_core/n253 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U394  ( .A(
        \z80_core/i_tv80_core/n816 ), .B(\z80_core/i_tv80_core/n784 ), .Y(
        \z80_core/i_tv80_core/n790 ) );
  NOR4xp25_ASAP7_75t_L \z80_core/i_tv80_core/U393  ( .A(
        \z80_core/i_tv80_core/n788 ), .B(\z80_core/i_tv80_core/n880 ), .C(
        \z80_core/i_tv80_core/N983 ), .D(\z80_core/i_tv80_core/Set_BusB_To [0]), .Y(\z80_core/i_tv80_core/n744 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U391  ( .A(
        \z80_core/i_tv80_core/n488 ), .B(\z80_core/i_tv80_core/n941 ), .Y(
        \z80_core/i_tv80_core/n292 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U389  ( .A(
        \z80_core/i_tv80_core/n941 ), .B(\z80_core/i_tv80_core/n420 ), .Y(
        \z80_core/i_tv80_core/n155 ) );
  AOI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U388  ( .A1(
        \z80_core/i_tv80_core/n494 ), .A2(\z80_core/i_tv80_core/n783 ), .B(
        \z80_core/i_tv80_core/n784 ), .Y(\z80_core/i_tv80_core/n780 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/U386  ( .A(
        \z80_core/i_tv80_core/Set_BusA_To [0]), .B(
        \z80_core/i_tv80_core/Set_BusA_To [3]), .C(\z80_core/i_tv80_core/n890 ), .D(\z80_core/i_tv80_core/n876 ), .Y(\z80_core/i_tv80_core/n129 ) );
  NOR4xp25_ASAP7_75t_L \z80_core/i_tv80_core/U385  ( .A(
        \z80_core/i_tv80_core/n882 ), .B(\z80_core/i_tv80_core/N978 ), .C(
        \z80_core/i_tv80_core/Set_BusA_To [0]), .D(
        \z80_core/i_tv80_core/Set_BusA_To [1]), .Y(\z80_core/i_tv80_core/n137 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U383  ( .A(
        \z80_core/i_tv80_core/n788 ), .B(\z80_core/i_tv80_core/Set_BusB_To [1]), .Y(\z80_core/i_tv80_core/n742 ) );
  NOR4xp25_ASAP7_75t_L \z80_core/i_tv80_core/U381  ( .A(
        \z80_core/i_tv80_core/n788 ), .B(\z80_core/i_tv80_core/n759 ), .C(
        \z80_core/i_tv80_core/n880 ), .D(\z80_core/i_tv80_core/N983 ), .Y(
        \z80_core/i_tv80_core/n75 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U380  ( .A(
        \z80_core/i_tv80_core/n461 ), .B(\z80_core/i_tv80_core/n968 ), .Y(
        \z80_core/i_tv80_core/n440 ) );
  NOR3xp33_ASAP7_75t_L \z80_core/i_tv80_core/U378  ( .A(
        \z80_core/i_tv80_core/Set_BusB_To [0]), .B(
        \z80_core/i_tv80_core/Set_BusB_To [3]), .C(\z80_core/i_tv80_core/n746 ), .Y(\z80_core/i_tv80_core/n83 ) );
  NOR3xp33_ASAP7_75t_L \z80_core/i_tv80_core/U377  ( .A(
        \z80_core/i_tv80_core/n746 ), .B(\z80_core/i_tv80_core/Set_BusB_To [3]), .C(\z80_core/i_tv80_core/n759 ), .Y(\z80_core/i_tv80_core/n84 ) );
  NOR3xp33_ASAP7_75t_L \z80_core/i_tv80_core/U376  ( .A(
        \z80_core/i_tv80_core/Set_BusA_To [0]), .B(
        \z80_core/i_tv80_core/Set_BusA_To [3]), .C(\z80_core/i_tv80_core/n414 ), .Y(\z80_core/i_tv80_core/n136 ) );
  NOR4xp25_ASAP7_75t_L \z80_core/i_tv80_core/U374  ( .A(
        \z80_core/i_tv80_core/n772 ), .B(\z80_core/i_tv80_core/n872 ), .C(
        \z80_core/i_tv80_core/Inc_WZ ), .D(
        \z80_core/i_tv80_core/Set_Addr_To [0]), .Y(\z80_core/i_tv80_core/n34 )
         );
  AOI31xp33_ASAP7_75t_L \z80_core/i_tv80_core/U369  ( .A1(
        \z80_core/i_tv80_core/n117 ), .A2(\z80_core/i_tv80_core/n113 ), .A3(
        \z80_core/i_tv80_core/n763 ), .B(\z80_core/i_tv80_core/n29 ), .Y(
        \z80_core/i_tv80_core/n108 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U368  ( .A(
        \z80_core/i_tv80_core/n544 ), .B(\z80_core/i_tv80_core/n662 ), .Y(
        \z80_core/i_tv80_core/n516 ) );
  NOR3xp33_ASAP7_75t_L \z80_core/i_tv80_core/U366  ( .A(
        \z80_core/i_tv80_core/Set_Addr_To [0]), .B(
        \z80_core/i_tv80_core/Set_Addr_To [2]), .C(\z80_core/i_tv80_core/n772 ), .Y(\z80_core/i_tv80_core/n240 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U364  ( .A(
        \z80_core/i_tv80_core/n760 ), .B(\z80_core/i_tv80_core/n547 ), .Y(
        \z80_core/i_tv80_core/n550 ) );
  AOI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/U361  ( .A1(
        \z80_core/i_tv80_core/n856 ), .A2(\z80_core/i_tv80_core/n987 ), .B(
        \z80_core/i_tv80_core/n678 ), .C(\z80_core/i_tv80_core/n976 ), .Y(
        \z80_core/i_tv80_core/n86 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U359  ( .A(
        \z80_core/i_tv80_core/n720 ), .B(\z80_core/i_tv80_core/n896 ), .Y(
        \z80_core/i_tv80_core/n728 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/U357  ( .A(
        \z80_core/i_tv80_core/Set_Addr_To [2]), .B(
        \z80_core/i_tv80_core/Set_Addr_To [0]), .C(\z80_core/i_tv80_core/n729 ), .D(\z80_core/i_tv80_core/n772 ), .Y(\z80_core/i_tv80_core/n16 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U355  ( .A(
        \z80_core/i_tv80_core/n39 ), .Y(\z80_core/i_tv80_core/n727 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U354  ( .A(
        \z80_core/i_tv80_core/n29 ), .B(\z80_core/i_tv80_core/n575 ), .Y(
        \z80_core/i_tv80_core/n26 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U353  ( .A(
        \z80_core/i_tv80_core/n819 ), .Y(\z80_core/i_tv80_core/n933 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/U350  ( .A(
        \z80_core/i_tv80_core/n208 ), .Y(\z80_core/i_tv80_core/n204 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/U349  ( .A(
        \z80_core/i_tv80_core/n216 ), .Y(\z80_core/i_tv80_core/n160 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/U347  ( .A(
        \z80_core/i_tv80_core/n216 ), .Y(\z80_core/i_tv80_core/n159 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/U343  ( .A(
        \z80_core/i_tv80_core/n211 ), .Y(\z80_core/i_tv80_core/n190 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/U339  ( .A(
        \z80_core/i_tv80_core/n215 ), .Y(\z80_core/i_tv80_core/n166 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/U337  ( .A(
        \z80_core/i_tv80_core/n215 ), .Y(\z80_core/i_tv80_core/n172 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/U336  ( .A(
        \z80_core/i_tv80_core/n215 ), .Y(\z80_core/i_tv80_core/n178 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/U335  ( .A(
        \z80_core/i_tv80_core/n211 ), .Y(\z80_core/i_tv80_core/n184 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/U332  ( .A(
        \z80_core/i_tv80_core/n211 ), .Y(\z80_core/i_tv80_core/n194 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/U328  ( .A(
        \z80_core/i_tv80_core/n209 ), .Y(\z80_core/i_tv80_core/n195 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/U326  ( .A(
        \z80_core/i_tv80_core/n209 ), .Y(\z80_core/i_tv80_core/n196 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/U325  ( .A(
        \z80_core/i_tv80_core/n208 ), .Y(\z80_core/i_tv80_core/n202 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/U324  ( .A(
        \z80_core/i_tv80_core/n208 ), .Y(\z80_core/i_tv80_core/n201 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/U322  ( .A(
        \z80_core/i_tv80_core/n209 ), .Y(\z80_core/i_tv80_core/n197 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U321  ( .A(
        \z80_core/i_tv80_core/n40 ), .Y(\z80_core/i_tv80_core/n36 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U320  ( .A(
        \z80_core/i_tv80_core/I_BC ), .B(\z80_core/i_tv80_core/I_BT ), .Y(
        \z80_core/i_tv80_core/n358 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U319  ( .A(
        \z80_core/i_tv80_core/I_SCF ), .B(\z80_core/i_tv80_core/I_CCF ), .Y(
        \z80_core/i_tv80_core/n120 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U318  ( .A(
        \z80_core/i_tv80_core/n35 ), .Y(\z80_core/i_tv80_core/n731 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U316  ( .A(
        \z80_core/i_tv80_core/n40 ), .Y(\z80_core/i_tv80_core/n29 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/U315  ( .A(
        \z80_core/i_tv80_core/n935 ), .B(\z80_core/i_tv80_core/n816 ), .Y(
        \z80_core/i_tv80_core/n791 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U313  ( .A(
        \z80_core/i_tv80_core/n880 ), .B(\z80_core/i_tv80_core/n835 ), .Y(
        \z80_core/i_tv80_core/n746 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U312  ( .A(
        \z80_core/i_tv80_core/JumpE ), .Y(\z80_core/i_tv80_core/n909 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U310  ( .A(
        \z80_core/i_tv80_core/n26 ), .Y(\z80_core/i_tv80_core/n725 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U309  ( .A(
        \z80_core/i_tv80_core/n143 ), .Y(\z80_core/i_tv80_core/n724 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U306  ( .A(
        \z80_core/i_tv80_core/n823 ), .Y(\z80_core/i_tv80_core/n817 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U301  ( .A(
        \z80_core/i_tv80_core/LDSPHL ), .B(\z80_core/i_tv80_core/JumpXY ), .Y(
        \z80_core/i_tv80_core/n614 ) );
  AOI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U297  ( .A1(
        \z80_core/i_tv80_core/n764 ), .A2(\z80_core/i_tv80_core/n920 ), .B(
        \z80_core/i_tv80_core/n29 ), .Y(\z80_core/i_tv80_core/n679 ) );
  INVxp33_ASAP7_75t_L \z80_core/i_tv80_core/U286  ( .A(
        \z80_core/i_tv80_core/NMICycle ), .Y(\z80_core/i_tv80_core/n862 ) );
  INVxp33_ASAP7_75t_L \z80_core/i_tv80_core/U284  ( .A(
        \z80_core/i_tv80_core/IntCycle ), .Y(\z80_core/intcycle_n ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U282  ( .A(
        \z80_core/i_tv80_core/mc[5] ), .B(\z80_core/i_tv80_core/ts[3] ), .Y(
        \z80_core/i_tv80_core/n431 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/U281  ( .A1(
        \z80_core/i_tv80_core/n700 ), .A2(\z80_core/i_tv80_core/ISet [0]), 
        .B1(\z80_core/i_tv80_core/n639 ), .B2(\z80_core/i_tv80_core/Prefix [0]), .Y(\z80_core/i_tv80_core/n1143 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/U280  ( .A1(
        \z80_core/i_tv80_core/n700 ), .A2(\z80_core/i_tv80_core/ISet [1]), 
        .B1(\z80_core/i_tv80_core/n639 ), .B2(\z80_core/i_tv80_core/Prefix [1]), .Y(\z80_core/i_tv80_core/n1145 ) );
  INVxp33_ASAP7_75t_L \z80_core/i_tv80_core/U274  ( .A(
        \z80_core/i_tv80_core/mc[3] ), .Y(\z80_core/i_tv80_core/n1030 ) );
  AOI21xp33_ASAP7_75t_L \z80_core/i_tv80_core/U272  ( .A1(
        \z80_core/i_tv80_core/n1106 ), .A2(\z80_core/i_tv80_core/n948 ), .B(
        \z80_core/i_tv80_core/F [6]), .Y(\z80_core/i_tv80_core/n676 ) );
  OAI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/U271  ( .A1(
        \z80_core/i_tv80_core/Fp [6]), .A2(\z80_core/i_tv80_core/n35 ), .B1(
        \z80_core/i_tv80_core/F [6]), .B2(\z80_core/i_tv80_core/n731 ), .Y(
        \z80_core/i_tv80_core/n1117 ) );
  OAI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/U269  ( .A1(
        \z80_core/i_tv80_core/Fp [2]), .A2(\z80_core/i_tv80_core/n35 ), .B1(
        \z80_core/i_tv80_core/F [2]), .B2(\z80_core/i_tv80_core/n731 ), .Y(
        \z80_core/i_tv80_core/n954 ) );
  INVxp33_ASAP7_75t_L \z80_core/i_tv80_core/U267  ( .A(
        \z80_core/i_tv80_core/ISet [1]), .Y(\z80_core/i_tv80_core/n971 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U266  ( .A(
        \z80_core/i_tv80_core/I_BT ), .B(\z80_core/tstate [1]), .Y(
        \z80_core/i_tv80_core/n114 ) );
  OA21x2_ASAP7_75t_L \z80_core/i_tv80_core/U263  ( .A1(
        \z80_core/i_tv80_core/n1177 ), .A2(\z80_core/i_tv80_core/n73 ), .B(
        \z80_core/i_tv80_core/n112 ), .Y(\z80_core/i_tv80_core/n22 ) );
  AOI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U258  ( .A1(
        \z80_core/i_tv80_core/n74 ), .A2(\z80_core/i_tv80_core/SP [7]), .B1(
        \z80_core/i_tv80_core/n75 ), .B2(\z80_core/i_tv80_core/F [7]), .C1(
        \z80_core/i_tv80_core/ACC [7]), .C2(\z80_core/i_tv80_core/n76 ), .Y(
        \z80_core/i_tv80_core/n19 ) );
  OA221x2_ASAP7_75t_L \z80_core/i_tv80_core/U254  ( .A1(
        \z80_core/i_tv80_core/n1164 ), .A2(\z80_core/i_tv80_core/n77 ), .B1(
        \z80_core/i_tv80_core/n1152 ), .B2(\z80_core/i_tv80_core/n79 ), .C(
        \z80_core/i_tv80_core/n734 ), .Y(\z80_core/i_tv80_core/n18 ) );
  AO32x1_ASAP7_75t_L \z80_core/i_tv80_core/U253  ( .A1(
        \z80_core/i_tv80_core/n18 ), .A2(\z80_core/i_tv80_core/n19 ), .A3(
        \z80_core/i_tv80_core/n22 ), .B1(\z80_core/i_tv80_core/n745 ), .B2(
        \z80_core/i_tv80_core/n123 ), .Y(\z80_core/i_tv80_core/n1194 ) );
  OA21x2_ASAP7_75t_L \z80_core/i_tv80_core/U252  ( .A1(
        \z80_core/i_tv80_core/n1189 ), .A2(\z80_core/i_tv80_core/n73 ), .B(
        \z80_core/i_tv80_core/n112 ), .Y(\z80_core/i_tv80_core/n17 ) );
  AOI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U246  ( .A1(
        \z80_core/i_tv80_core/n74 ), .A2(\z80_core/i_tv80_core/SP [2]), .B1(
        \z80_core/i_tv80_core/n75 ), .B2(\z80_core/i_tv80_core/F [2]), .C1(
        \z80_core/i_tv80_core/n76 ), .C2(\z80_core/i_tv80_core/ACC [2]), .Y(
        \z80_core/i_tv80_core/n15 ) );
  OA221x2_ASAP7_75t_L \z80_core/i_tv80_core/U245  ( .A1(
        \z80_core/i_tv80_core/n77 ), .A2(\z80_core/i_tv80_core/n1104 ), .B1(
        \z80_core/i_tv80_core/n79 ), .B2(\z80_core/i_tv80_core/n1085 ), .C(
        \z80_core/i_tv80_core/n389 ), .Y(\z80_core/i_tv80_core/n13 ) );
  AO32x1_ASAP7_75t_L \z80_core/i_tv80_core/U244  ( .A1(
        \z80_core/i_tv80_core/n13 ), .A2(\z80_core/i_tv80_core/n15 ), .A3(
        \z80_core/i_tv80_core/n17 ), .B1(\z80_core/i_tv80_core/n9 ), .B2(
        \z80_core/i_tv80_core/n123 ), .Y(\z80_core/i_tv80_core/n969 ) );
  OA21x2_ASAP7_75t_L \z80_core/i_tv80_core/U243  ( .A1(
        \z80_core/i_tv80_core/n1179 ), .A2(\z80_core/i_tv80_core/n73 ), .B(
        \z80_core/i_tv80_core/n112 ), .Y(\z80_core/i_tv80_core/n8 ) );
  AOI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U242  ( .A1(
        \z80_core/i_tv80_core/n74 ), .A2(\z80_core/i_tv80_core/SP [6]), .B1(
        \z80_core/i_tv80_core/n75 ), .B2(\z80_core/i_tv80_core/F [6]), .C1(
        \z80_core/i_tv80_core/n76 ), .C2(\z80_core/i_tv80_core/ACC [6]), .Y(
        \z80_core/i_tv80_core/n7 ) );
  OA221x2_ASAP7_75t_L \z80_core/i_tv80_core/U241  ( .A1(
        \z80_core/i_tv80_core/n77 ), .A2(\z80_core/i_tv80_core/n1162 ), .B1(
        \z80_core/i_tv80_core/n79 ), .B2(\z80_core/i_tv80_core/n1148 ), .C(
        \z80_core/i_tv80_core/n81 ), .Y(\z80_core/i_tv80_core/n6 ) );
  AO32x1_ASAP7_75t_L \z80_core/i_tv80_core/U240  ( .A1(
        \z80_core/i_tv80_core/n6 ), .A2(\z80_core/i_tv80_core/n7 ), .A3(
        \z80_core/i_tv80_core/n8 ), .B1(\z80_core/i_tv80_core/n1166 ), .B2(
        \z80_core/i_tv80_core/n123 ), .Y(\z80_core/i_tv80_core/n850 ) );
  OAI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/U236  ( .A1(
        \z80_core/i_tv80_core/n591 ), .A2(\z80_core/i_tv80_core/n151 ), .B1(
        \z80_core/i_tv80_core/Auto_Wait_t2 ), .B2(\z80_core/i_tv80_core/n892 ), 
        .Y(\z80_core/i_tv80_core/n588 ) );
  OAI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/U235  ( .A1(
        \z80_core/i_tv80_core/RegBusA_r [2]), .A2(\z80_core/i_tv80_core/n40 ), 
        .B1(\z80_core/i_tv80_core/RegBusA [2]), .B2(\z80_core/i_tv80_core/n29 ), .Y(\z80_core/i_tv80_core/n1200 ) );
  OAI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/U233  ( .A1(
        \z80_core/i_tv80_core/RegBusA_r [3]), .A2(\z80_core/i_tv80_core/n40 ), 
        .B1(\z80_core/i_tv80_core/RegBusA [3]), .B2(\z80_core/i_tv80_core/n29 ), .Y(\z80_core/i_tv80_core/n1199 ) );
  OAI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/U232  ( .A1(
        \z80_core/i_tv80_core/RegBusA_r [4]), .A2(\z80_core/i_tv80_core/n40 ), 
        .B1(\z80_core/i_tv80_core/RegBusA [4]), .B2(\z80_core/i_tv80_core/n29 ), .Y(\z80_core/i_tv80_core/n1198 ) );
  OAI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/U230  ( .A1(
        \z80_core/i_tv80_core/RegBusA_r [5]), .A2(\z80_core/i_tv80_core/n40 ), 
        .B1(\z80_core/i_tv80_core/RegBusA [5]), .B2(\z80_core/i_tv80_core/n29 ), .Y(\z80_core/i_tv80_core/n1197 ) );
  OAI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/U229  ( .A1(
        \z80_core/i_tv80_core/RegBusA_r [6]), .A2(\z80_core/i_tv80_core/n40 ), 
        .B1(\z80_core/i_tv80_core/RegBusA [6]), .B2(\z80_core/i_tv80_core/n29 ), .Y(\z80_core/i_tv80_core/n1196 ) );
  OAI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/U227  ( .A1(
        \z80_core/i_tv80_core/RegBusA_r [7]), .A2(\z80_core/i_tv80_core/n40 ), 
        .B1(\z80_core/i_tv80_core/RegBusA [7]), .B2(\z80_core/i_tv80_core/n29 ), .Y(\z80_core/i_tv80_core/n1195 ) );
  OAI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/U226  ( .A1(
        \z80_core/i_tv80_core/NMICycle ), .A2(\z80_core/i_tv80_core/n663 ), 
        .B1(\z80_core/i_tv80_core/n864 ), .B2(\z80_core/i_tv80_core/n660 ), 
        .Y(\z80_core/i_tv80_core/n1163 ) );
  OAI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/U225  ( .A1(
        \z80_core/i_tv80_core/F [6]), .A2(\z80_core/i_tv80_core/n679 ), .B1(
        \z80_core/i_tv80_core/n732 ), .B2(\z80_core/i_tv80_core/n681 ), .Y(
        \z80_core/i_tv80_core/n1167 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/U218  ( .A1(
        \z80_core/i_tv80_core/n656 ), .A2(\z80_core/i_tv80_core/ts[3] ), .B1(
        \z80_core/i_tv80_core/n651 ), .B2(\z80_core/i_tv80_core/ts[4] ), .Y(
        \z80_core/i_tv80_core/n1111 ) );
  AOI21xp33_ASAP7_75t_L \z80_core/i_tv80_core/U217  ( .A1(
        \z80_core/i_tv80_core/n666 ), .A2(\z80_core/i_tv80_core/NMICycle ), 
        .B(\z80_core/i_tv80_core/n841 ), .Y(\z80_core/i_tv80_core/n250 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U216  ( .A(
        \z80_core/i_tv80_core/IntCycle ), .B(\z80_core/i_tv80_core/n843 ), .Y(
        \z80_core/i_tv80_core/n247 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U214  ( .A(
        \z80_core/i_tv80_core/ExchangeDH ), .B(\z80_core/i_tv80_core/ts[4] ), 
        .Y(\z80_core/i_tv80_core/n828 ) );
  INVx2_ASAP7_75t_L \z80_core/i_tv80_core/U213  ( .A(
        \z80_core/i_tv80_core/n49 ), .Y(\z80_core/i_tv80_core/n51 ) );
  INVx2_ASAP7_75t_L \z80_core/i_tv80_core/U212  ( .A(
        \z80_core/i_tv80_core/n1221 ), .Y(\z80_core/i_tv80_core/n151 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/U210  ( .A(
        \z80_core/i_tv80_core/n106 ), .Y(\z80_core/i_tv80_core/n119 ) );
  INVxp33_ASAP7_75t_L \z80_core/i_tv80_core/U209  ( .A(
        \z80_core/i_tv80_core/RegBusA [2]), .Y(\z80_core/i_tv80_core/n597 ) );
  INVxp33_ASAP7_75t_L \z80_core/i_tv80_core/U207  ( .A(
        \z80_core/i_tv80_core/RegBusA [3]), .Y(\z80_core/i_tv80_core/n590 ) );
  INVxp33_ASAP7_75t_L \z80_core/i_tv80_core/U205  ( .A(
        \z80_core/i_tv80_core/RegBusA [4]), .Y(\z80_core/i_tv80_core/n585 ) );
  INVxp33_ASAP7_75t_L \z80_core/i_tv80_core/U204  ( .A(
        \z80_core/i_tv80_core/RegBusA [6]), .Y(\z80_core/i_tv80_core/n572 ) );
  INVxp33_ASAP7_75t_L \z80_core/i_tv80_core/U201  ( .A(
        \z80_core/i_tv80_core/RegBusA [7]), .Y(\z80_core/i_tv80_core/n565 ) );
  INVxp33_ASAP7_75t_L \z80_core/i_tv80_core/U196  ( .A(
        \z80_core/i_tv80_core/RegBusA [5]), .Y(\z80_core/i_tv80_core/n581 ) );
  OAI21xp33_ASAP7_75t_L \z80_core/i_tv80_core/U191  ( .A1(
        \z80_core/i_tv80_core/n41 ), .A2(\z80_core/i_tv80_core/n1179 ), .B(
        \z80_core/i_tv80_core/n778 ), .Y(\z80_core/i_tv80_core/SP16_B [6]) );
  OAI21xp33_ASAP7_75t_L \z80_core/i_tv80_core/U189  ( .A1(
        \z80_core/i_tv80_core/n41 ), .A2(\z80_core/i_tv80_core/n1183 ), .B(
        \z80_core/i_tv80_core/n778 ), .Y(\z80_core/i_tv80_core/SP16_B [5]) );
  OAI21xp33_ASAP7_75t_L \z80_core/i_tv80_core/U183  ( .A1(
        \z80_core/i_tv80_core/n41 ), .A2(\z80_core/i_tv80_core/n1185 ), .B(
        \z80_core/i_tv80_core/n778 ), .Y(\z80_core/i_tv80_core/SP16_B [4]) );
  OAI21xp33_ASAP7_75t_L \z80_core/i_tv80_core/U181  ( .A1(
        \z80_core/i_tv80_core/n41 ), .A2(\z80_core/i_tv80_core/n1187 ), .B(
        \z80_core/i_tv80_core/n778 ), .Y(\z80_core/i_tv80_core/SP16_B [3]) );
  OAI21xp33_ASAP7_75t_L \z80_core/i_tv80_core/U179  ( .A1(
        \z80_core/i_tv80_core/n41 ), .A2(\z80_core/i_tv80_core/n1189 ), .B(
        \z80_core/i_tv80_core/n778 ), .Y(\z80_core/i_tv80_core/SP16_B [2]) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/U177  ( .A(
        \z80_core/i_tv80_core/n828 ), .B(\z80_core/i_tv80_core/n819 ), .Y(
        \z80_core/i_tv80_core/n784 ) );
  INVx2_ASAP7_75t_L \z80_core/i_tv80_core/U176  ( .A(
        \z80_core/i_tv80_core/n274 ), .Y(\z80_core/i_tv80_core/n314 ) );
  INVx2_ASAP7_75t_L \z80_core/i_tv80_core/U175  ( .A(
        \z80_core/i_tv80_core/n225 ), .Y(\z80_core/i_tv80_core/n284 ) );
  INVx2_ASAP7_75t_L \z80_core/i_tv80_core/U172  ( .A(
        \z80_core/i_tv80_core/n223 ), .Y(\z80_core/i_tv80_core/n280 ) );
  INVx2_ASAP7_75t_L \z80_core/i_tv80_core/U171  ( .A(
        \z80_core/i_tv80_core/n230 ), .Y(\z80_core/i_tv80_core/n285 ) );
  INVx2_ASAP7_75t_L \z80_core/i_tv80_core/U167  ( .A(
        \z80_core/i_tv80_core/n235 ), .Y(\z80_core/i_tv80_core/n286 ) );
  INVx2_ASAP7_75t_L \z80_core/i_tv80_core/U166  ( .A(
        \z80_core/i_tv80_core/n238 ), .Y(\z80_core/i_tv80_core/n291 ) );
  INVx2_ASAP7_75t_L \z80_core/i_tv80_core/U164  ( .A(
        \z80_core/i_tv80_core/n243 ), .Y(\z80_core/i_tv80_core/n296 ) );
  INVx2_ASAP7_75t_L \z80_core/i_tv80_core/U163  ( .A(
        \z80_core/i_tv80_core/n248 ), .Y(\z80_core/i_tv80_core/n299 ) );
  INVx2_ASAP7_75t_L \z80_core/i_tv80_core/U161  ( .A(
        \z80_core/i_tv80_core/n251 ), .Y(\z80_core/i_tv80_core/n301 ) );
  INVx2_ASAP7_75t_L \z80_core/i_tv80_core/U160  ( .A(
        \z80_core/i_tv80_core/n271 ), .Y(\z80_core/i_tv80_core/n312 ) );
  INVx2_ASAP7_75t_L \z80_core/i_tv80_core/U159  ( .A(
        \z80_core/i_tv80_core/n258 ), .Y(\z80_core/i_tv80_core/n303 ) );
  INVx2_ASAP7_75t_L \z80_core/i_tv80_core/U155  ( .A(
        \z80_core/i_tv80_core/n265 ), .Y(\z80_core/i_tv80_core/n311 ) );
  INVx2_ASAP7_75t_L \z80_core/i_tv80_core/U154  ( .A(
        \z80_core/i_tv80_core/n262 ), .Y(\z80_core/i_tv80_core/n308 ) );
  INVxp67_ASAP7_75t_L \z80_core/i_tv80_core/U152  ( .A(
        \z80_core/i_tv80_core/n249 ), .Y(\z80_core/i_tv80_core/ID16 [9]) );
  INVxp67_ASAP7_75t_L \z80_core/i_tv80_core/U149  ( .A(
        \z80_core/i_tv80_core/n257 ), .Y(\z80_core/i_tv80_core/ID16 [10]) );
  INVxp67_ASAP7_75t_L \z80_core/i_tv80_core/U148  ( .A(
        \z80_core/i_tv80_core/n259 ), .Y(\z80_core/i_tv80_core/ID16 [11]) );
  INVxp67_ASAP7_75t_L \z80_core/i_tv80_core/U145  ( .A(
        \z80_core/i_tv80_core/n263 ), .Y(\z80_core/i_tv80_core/ID16 [12]) );
  INVxp67_ASAP7_75t_L \z80_core/i_tv80_core/U142  ( .A(
        \z80_core/i_tv80_core/n270 ), .Y(\z80_core/i_tv80_core/ID16 [13]) );
  INVxp33_ASAP7_75t_L \z80_core/i_tv80_core/U141  ( .A(
        \z80_core/i_tv80_core/IncDec_16 [1]), .Y(\z80_core/i_tv80_core/n824 )
         );
  INVxp67_ASAP7_75t_L \z80_core/i_tv80_core/U140  ( .A(
        \z80_core/i_tv80_core/n272 ), .Y(\z80_core/i_tv80_core/ID16 [14]) );
  INVxp33_ASAP7_75t_L \z80_core/i_tv80_core/U136  ( .A(
        \z80_core/i_tv80_core/I_BTR ), .Y(\z80_core/i_tv80_core/n951 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U132  ( .A(
        \z80_core/i_tv80_core/BusB [2]), .Y(\z80_core/i_tv80_core/n9 ) );
  AO221x1_ASAP7_75t_L \z80_core/i_tv80_core/U129  ( .A1(
        \z80_core/i_tv80_core/n787 ), .A2(\z80_core/i_tv80_core/RegBusA_r [0]), 
        .B1(\z80_core/i_tv80_core/RegBusB [0]), .B2(
        \z80_core/i_tv80_core/n933 ), .C(\z80_core/i_tv80_core/n798 ), .Y(
        \z80_core/i_tv80_core/RegDIL [0]) );
  AO221x1_ASAP7_75t_L \z80_core/i_tv80_core/U126  ( .A1(
        \z80_core/i_tv80_core/n787 ), .A2(\z80_core/i_tv80_core/RegBusA_r [1]), 
        .B1(\z80_core/i_tv80_core/RegBusB [1]), .B2(
        \z80_core/i_tv80_core/n933 ), .C(\z80_core/i_tv80_core/n797 ), .Y(
        \z80_core/i_tv80_core/RegDIL [1]) );
  AO221x1_ASAP7_75t_L \z80_core/i_tv80_core/U123  ( .A1(
        \z80_core/i_tv80_core/n787 ), .A2(\z80_core/i_tv80_core/RegBusA_r [2]), 
        .B1(\z80_core/i_tv80_core/RegBusB [2]), .B2(
        \z80_core/i_tv80_core/n933 ), .C(\z80_core/i_tv80_core/n796 ), .Y(
        \z80_core/i_tv80_core/RegDIL [2]) );
  AO221x1_ASAP7_75t_L \z80_core/i_tv80_core/U120  ( .A1(
        \z80_core/i_tv80_core/n787 ), .A2(\z80_core/i_tv80_core/RegBusA_r [3]), 
        .B1(\z80_core/i_tv80_core/RegBusB [3]), .B2(
        \z80_core/i_tv80_core/n933 ), .C(\z80_core/i_tv80_core/n795 ), .Y(
        \z80_core/i_tv80_core/RegDIL [3]) );
  AO221x1_ASAP7_75t_L \z80_core/i_tv80_core/U116  ( .A1(
        \z80_core/i_tv80_core/n787 ), .A2(\z80_core/i_tv80_core/RegBusA_r [4]), 
        .B1(\z80_core/i_tv80_core/RegBusB [4]), .B2(
        \z80_core/i_tv80_core/n933 ), .C(\z80_core/i_tv80_core/n794 ), .Y(
        \z80_core/i_tv80_core/RegDIL [4]) );
  AO221x1_ASAP7_75t_L \z80_core/i_tv80_core/U111  ( .A1(
        \z80_core/i_tv80_core/n787 ), .A2(\z80_core/i_tv80_core/RegBusA_r [5]), 
        .B1(\z80_core/i_tv80_core/RegBusB [5]), .B2(
        \z80_core/i_tv80_core/n933 ), .C(\z80_core/i_tv80_core/n793 ), .Y(
        \z80_core/i_tv80_core/RegDIL [5]) );
  AO221x1_ASAP7_75t_L \z80_core/i_tv80_core/U106  ( .A1(
        \z80_core/i_tv80_core/n787 ), .A2(\z80_core/i_tv80_core/RegBusA_r [6]), 
        .B1(\z80_core/i_tv80_core/RegBusB [6]), .B2(
        \z80_core/i_tv80_core/n933 ), .C(\z80_core/i_tv80_core/n792 ), .Y(
        \z80_core/i_tv80_core/RegDIL [6]) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/U101  ( .A(
        \z80_core/i_tv80_core/n1223 ), .Y(\z80_core/i_tv80_core/ts[3] ) );
  AO221x1_ASAP7_75t_L \z80_core/i_tv80_core/U96  ( .A1(
        \z80_core/i_tv80_core/n787 ), .A2(\z80_core/i_tv80_core/RegBusA_r [7]), 
        .B1(\z80_core/i_tv80_core/RegBusB [7]), .B2(
        \z80_core/i_tv80_core/n933 ), .C(\z80_core/i_tv80_core/n789 ), .Y(
        \z80_core/i_tv80_core/RegDIL [7]) );
  AO221x1_ASAP7_75t_L \z80_core/i_tv80_core/U91  ( .A1(
        \z80_core/i_tv80_core/n787 ), .A2(\z80_core/i_tv80_core/RegBusA_r [8]), 
        .B1(\z80_core/i_tv80_core/RegBusB [8]), .B2(
        \z80_core/i_tv80_core/n933 ), .C(\z80_core/i_tv80_core/n814 ), .Y(
        \z80_core/i_tv80_core/RegDIH [0]) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U90  ( .A1(
        \z80_core/i_tv80_core/n155 ), .A2(\z80_core/i_tv80_core/RegBusC [14]), 
        .B1(\z80_core/i_tv80_core/SP [14]), .B2(\z80_core/i_tv80_core/n156 ), 
        .C(\z80_core/i_tv80_core/n261 ), .Y(\z80_core/i_tv80_core/n898 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U88  ( .A(
        \z80_core/i_tv80_core/n492 ), .Y(\z80_core/i_tv80_core/n535 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U87  ( .A(
        \z80_core/i_tv80_core/n487 ), .Y(\z80_core/i_tv80_core/n532 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U86  ( .A(
        \z80_core/i_tv80_core/n483 ), .Y(\z80_core/i_tv80_core/n519 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U83  ( .A(
        \z80_core/i_tv80_core/n479 ), .Y(\z80_core/i_tv80_core/n518 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U80  ( .A(
        \z80_core/i_tv80_core/n475 ), .Y(\z80_core/i_tv80_core/n515 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U78  ( .A(
        \z80_core/i_tv80_core/n472 ), .Y(\z80_core/i_tv80_core/n513 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U76  ( .A(
        \z80_core/i_tv80_core/n466 ), .Y(\z80_core/i_tv80_core/n512 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U75  ( .A(
        \z80_core/i_tv80_core/n456 ), .Y(\z80_core/i_tv80_core/n511 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U72  ( .A(
        \z80_core/i_tv80_core/n433 ), .Y(\z80_core/i_tv80_core/n501 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/U67  ( .A(
        \z80_core/i_tv80_core/n448 ), .Y(\z80_core/i_tv80_core/n507 ) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/U57  ( .A(
        \z80_core/i_tv80_core/n829 ), .B(\z80_core/i_tv80_core/n65 ), .C(
        \z80_core/i_tv80_core/IncDec_16 [1]), .Y(\z80_core/i_tv80_core/n823 )
         );
  INVx4_ASAP7_75t_L \z80_core/i_tv80_core/U56  ( .A(
        \z80_core/i_tv80_core/n151 ), .Y(\z80_core/mcycle[0] ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U48  ( .A(
        \z80_core/i_tv80_core/IncDec_16 [2]), .B(\z80_core/i_tv80_core/n4 ), 
        .Y(\z80_core/i_tv80_core/n818 ) );
  OR2x2_ASAP7_75t_L \z80_core/i_tv80_core/U47  ( .A(
        \z80_core/i_tv80_core/RegAddrB_r [0]), .B(\z80_core/i_tv80_core/n933 ), 
        .Y(\z80_core/i_tv80_core/RegAddrB [0]) );
  AO221x1_ASAP7_75t_L \z80_core/i_tv80_core/U43  ( .A1(
        \z80_core/i_tv80_core/n787 ), .A2(\z80_core/i_tv80_core/RegBusA_r [9]), 
        .B1(\z80_core/i_tv80_core/RegBusB [9]), .B2(
        \z80_core/i_tv80_core/n933 ), .C(\z80_core/i_tv80_core/n813 ), .Y(
        \z80_core/i_tv80_core/RegDIH [1]) );
  AO221x1_ASAP7_75t_L \z80_core/i_tv80_core/U41  ( .A1(
        \z80_core/i_tv80_core/n787 ), .A2(\z80_core/i_tv80_core/RegBusA_r [10]), .B1(\z80_core/i_tv80_core/RegBusB [10]), .B2(\z80_core/i_tv80_core/n933 ), 
        .C(\z80_core/i_tv80_core/n811 ), .Y(\z80_core/i_tv80_core/RegDIH [2])
         );
  AO221x1_ASAP7_75t_L \z80_core/i_tv80_core/U40  ( .A1(
        \z80_core/i_tv80_core/n787 ), .A2(\z80_core/i_tv80_core/RegBusA_r [11]), .B1(\z80_core/i_tv80_core/RegBusB [11]), .B2(\z80_core/i_tv80_core/n933 ), 
        .C(\z80_core/i_tv80_core/n810 ), .Y(\z80_core/i_tv80_core/RegDIH [3])
         );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U39  ( .A(
        \z80_core/i_tv80_core/ExchangeDH ), .B(\z80_core/i_tv80_core/ts[3] ), 
        .Y(\z80_core/i_tv80_core/n819 ) );
  NOR2x1_ASAP7_75t_L \z80_core/i_tv80_core/U38  ( .A(
        \z80_core/i_tv80_core/n828 ), .B(\z80_core/i_tv80_core/n933 ), .Y(
        \z80_core/i_tv80_core/n787 ) );
  INVx2_ASAP7_75t_L \z80_core/i_tv80_core/U36  ( .A(
        \z80_core/i_tv80_core/n218 ), .Y(\z80_core/i_tv80_core/n279 ) );
  XOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U35  ( .A(
        \z80_core/i_tv80_core/PC16_B [0]), .B(\z80_core/i_tv80_core/PC [0]), 
        .Y(\z80_core/i_tv80_core/n5 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/U34  ( .A(
        \z80_core/i_tv80_core/ts[3] ), .B(\z80_core/mcycle[0] ), .Y(
        \z80_core/i_tv80_core/n4 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/U32  ( .A(
        \z80_core/i_tv80_core/PC [0]), .B(\z80_core/i_tv80_core/PC16_B [0]), 
        .Y(\z80_core/i_tv80_core/n3 ) );
  BUFx3_ASAP7_75t_L \z80_core/i_tv80_core/U31  ( .A(
        \z80_core/i_tv80_core/n1219 ), .Y(\z80_core/i_tv80_core/n67 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/U29  ( .A(
        \z80_core/i_tv80_core/SP16_A [0]), .B(\z80_core/i_tv80_core/SP16_B [0]), .Y(\z80_core/i_tv80_core/n2 ) );
  OAI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/U27  ( .A1(
        \z80_core/i_tv80_core/RegBusA_r [1]), .A2(\z80_core/i_tv80_core/n40 ), 
        .B1(\z80_core/i_tv80_core/RegBusA [1]), .B2(\z80_core/i_tv80_core/n29 ), .Y(\z80_core/i_tv80_core/n1201 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U26  ( .A1(
        \z80_core/i_tv80_core/n155 ), .A2(\z80_core/i_tv80_core/RegBusC [15]), 
        .B1(\z80_core/i_tv80_core/SP [15]), .B2(\z80_core/i_tv80_core/n156 ), 
        .C(\z80_core/i_tv80_core/n157 ), .Y(\z80_core/i_tv80_core/n871 ) );
  AO221x1_ASAP7_75t_L \z80_core/i_tv80_core/U24  ( .A1(
        \z80_core/i_tv80_core/n787 ), .A2(\z80_core/i_tv80_core/RegBusA_r [14]), .B1(\z80_core/i_tv80_core/RegBusB [14]), .B2(\z80_core/i_tv80_core/n933 ), 
        .C(\z80_core/i_tv80_core/n804 ), .Y(\z80_core/i_tv80_core/RegDIH [6])
         );
  AO221x1_ASAP7_75t_L \z80_core/i_tv80_core/U23  ( .A1(
        \z80_core/i_tv80_core/n787 ), .A2(\z80_core/i_tv80_core/RegBusA_r [13]), .B1(\z80_core/i_tv80_core/RegBusB [13]), .B2(\z80_core/i_tv80_core/n933 ), 
        .C(\z80_core/i_tv80_core/n806 ), .Y(\z80_core/i_tv80_core/RegDIH [5])
         );
  AO221x1_ASAP7_75t_L \z80_core/i_tv80_core/U20  ( .A1(
        \z80_core/i_tv80_core/n787 ), .A2(\z80_core/i_tv80_core/RegBusA_r [12]), .B1(\z80_core/i_tv80_core/RegBusB [12]), .B2(\z80_core/i_tv80_core/n933 ), 
        .C(\z80_core/i_tv80_core/n808 ), .Y(\z80_core/i_tv80_core/RegDIH [4])
         );
  BUFx2_ASAP7_75t_L \z80_core/i_tv80_core/U17  ( .A(
        \z80_core/i_tv80_core/IncDec_16 [3]), .Y(\z80_core/i_tv80_core/n78 )
         );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U16  ( .A(
        \z80_core/i_tv80_core/n985 ), .B(\z80_core/i_tv80_core/n818 ), .Y(
        \z80_core/i_tv80_core/n829 ) );
  BUFx3_ASAP7_75t_L \z80_core/i_tv80_core/U15  ( .A(
        \z80_core/i_tv80_core/IR [1]), .Y(\z80_core/i_tv80_core/n1 ) );
  OAI21x1_ASAP7_75t_L \z80_core/i_tv80_core/U14  ( .A1(
        \z80_core/i_tv80_core/n833 ), .A2(\z80_core/i_tv80_core/n821 ), .B(
        \z80_core/i_tv80_core/n822 ), .Y(\z80_core/i_tv80_core/RegAddrA [2])
         );
  BUFx6f_ASAP7_75t_L \z80_core/i_tv80_core/U13  ( .A(
        \z80_core/i_tv80_core/IR [5]), .Y(\z80_core/i_tv80_core/n63 ) );
  AO221x2_ASAP7_75t_L \z80_core/i_tv80_core/U12  ( .A1(
        \z80_core/i_tv80_core/n787 ), .A2(\z80_core/i_tv80_core/RegBusA_r [15]), .B1(\z80_core/i_tv80_core/RegBusB [15]), .B2(\z80_core/i_tv80_core/n933 ), 
        .C(\z80_core/i_tv80_core/n799 ), .Y(\z80_core/i_tv80_core/RegDIH [7])
         );
  INVx2_ASAP7_75t_L \z80_core/i_tv80_core/U7  ( .A(\z80_core/i_tv80_core/n825 ), .Y(\z80_core/i_tv80_core/n833 ) );
  TIEHIx1_ASAP7_75t_L \z80_core/i_tv80_core/U3  ( .H(
        \z80_core/i_tv80_core/*Logic1* ) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/SP_reg[15]  ( .D(
        \z80_core/i_tv80_core/n871 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n202 ), 
        .QN(\z80_core/i_tv80_core/SP [15]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/SP_reg[14]  ( .D(
        \z80_core/i_tv80_core/n898 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n202 ), 
        .QN(\z80_core/i_tv80_core/SP [14]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/ACC_reg[0]  ( .D(
        \z80_core/i_tv80_core/n1054 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n197 ), 
        .QN(\z80_core/i_tv80_core/ACC [0]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/ACC_reg[1]  ( .D(
        \z80_core/i_tv80_core/n1060 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n202 ), 
        .QN(\z80_core/i_tv80_core/ACC [1]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/ACC_reg[2]  ( .D(
        \z80_core/i_tv80_core/n965 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n197 ), 
        .QN(\z80_core/i_tv80_core/ACC [2]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/ACC_reg[3]  ( .D(
        \z80_core/i_tv80_core/n945 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n202 ), 
        .QN(\z80_core/i_tv80_core/ACC [3]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/ACC_reg[4]  ( .D(
        \z80_core/i_tv80_core/n917 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n201 ), 
        .QN(\z80_core/i_tv80_core/ACC [4]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/ACC_reg[5]  ( .D(
        \z80_core/i_tv80_core/n868 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n204 ), 
        .QN(\z80_core/i_tv80_core/ACC [5]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/ACC_reg[6]  ( .D(
        \z80_core/i_tv80_core/n1066 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n201 ), 
        .QN(\z80_core/i_tv80_core/ACC [6]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/ACC_reg[7]  ( .D(
        \z80_core/i_tv80_core/n1192 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n202 ), 
        .QN(\z80_core/i_tv80_core/ACC [7]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/SP_reg[13]  ( .D(
        \z80_core/i_tv80_core/n902 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n202 ), 
        .QN(\z80_core/i_tv80_core/SP [13]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/SP_reg[12]  ( .D(
        \z80_core/i_tv80_core/n926 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n201 ), 
        .QN(\z80_core/i_tv80_core/SP [12]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/SP_reg[11]  ( .D(
        \z80_core/i_tv80_core/n950 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n201 ), 
        .QN(\z80_core/i_tv80_core/SP [11]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/SP_reg[10]  ( .D(
        \z80_core/i_tv80_core/n970 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n201 ), 
        .QN(\z80_core/i_tv80_core/SP [10]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/SP_reg[9]  ( .D(
        \z80_core/i_tv80_core/n975 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n197 ), 
        .QN(\z80_core/i_tv80_core/SP [9]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/tstate_reg[0]  ( .D(
        \z80_core/i_tv80_core/n1092 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n202 ), 
        .QN(\z80_core/i_tv80_core/ts[0] ) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/F_reg[2]  ( .D(
        \z80_core/i_tv80_core/n956 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n201 ), 
        .QN(\z80_core/i_tv80_core/F [2]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/F_reg[1]  ( .D(
        \z80_core/i_tv80_core/n1169 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n202 ), 
        .QN(\z80_core/i_tv80_core/F [1]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/F_reg[6]  ( .D(
        \z80_core/i_tv80_core/n1167 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n202 ), 
        .QN(\z80_core/i_tv80_core/F [6]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/F_reg[4]  ( .D(
        \z80_core/i_tv80_core/n908 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n202 ), 
        .QN(\z80_core/i_tv80_core/F [4]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/mcycle_reg[0]  ( .D(
        \z80_core/i_tv80_core/n1125 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n201 ), 
        .QN(\z80_core/i_tv80_core/n1221 ) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/SP_reg[8]  ( .D(
        \z80_core/i_tv80_core/n982 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n197 ), 
        .QN(\z80_core/i_tv80_core/SP [8]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/F_reg[7]  ( .D(
        \z80_core/i_tv80_core/n1188 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n202 ), 
        .QN(\z80_core/i_tv80_core/F [7]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/m1_n_reg  ( .D(
        \z80_core/i_tv80_core/n1041 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n197 ), 
        .QN(m1_n) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/F_reg[3]  ( .D(
        \z80_core/i_tv80_core/n936 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n202 ), 
        .QN(\z80_core/i_tv80_core/F [3]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/F_reg[5]  ( .D(
        \z80_core/i_tv80_core/n861 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n202 ), 
        .QN(\z80_core/i_tv80_core/F [5]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/SP_reg[7]  ( .D(
        \z80_core/i_tv80_core/n992 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n197 ), 
        .QN(\z80_core/i_tv80_core/SP [7]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/SP_reg[6]  ( .D(
        \z80_core/i_tv80_core/n998 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n201 ), 
        .QN(\z80_core/i_tv80_core/SP [6]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/F_reg[0]  ( .D(
        \z80_core/i_tv80_core/n1048 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n197 ), 
        .QN(\z80_core/i_tv80_core/F [0]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/SP_reg[5]  ( .D(
        \z80_core/i_tv80_core/n1022 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n197 ), 
        .QN(\z80_core/i_tv80_core/SP [5]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/SP_reg[4]  ( .D(
        \z80_core/i_tv80_core/n919 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n201 ), 
        .QN(\z80_core/i_tv80_core/SP [4]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/SP_reg[3]  ( .D(
        \z80_core/i_tv80_core/n947 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n201 ), 
        .QN(\z80_core/i_tv80_core/SP [3]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/SP_reg[2]  ( .D(
        \z80_core/i_tv80_core/n967 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n197 ), 
        .QN(\z80_core/i_tv80_core/SP [2]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/SP_reg[0]  ( .D(
        \z80_core/i_tv80_core/n1020 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n197 ), 
        .QN(\z80_core/i_tv80_core/SP [0]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/SP_reg[1]  ( .D(
        \z80_core/i_tv80_core/n1018 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n202 ), 
        .QN(\z80_core/i_tv80_core/SP [1]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/Fp_reg[0]  ( .D(
        \z80_core/i_tv80_core/n1046 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n197 ), 
        .QN(\z80_core/i_tv80_core/Fp [0]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/Fp_reg[2]  ( .D(
        \z80_core/i_tv80_core/n954 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n202 ), 
        .QN(\z80_core/i_tv80_core/Fp [2]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/Fp_reg[6]  ( .D(
        \z80_core/i_tv80_core/n1117 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n201 ), 
        .QN(\z80_core/i_tv80_core/Fp [6]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/Fp_reg[7]  ( .D(
        \z80_core/i_tv80_core/n836 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n204 ), 
        .QN(\z80_core/i_tv80_core/Fp [7]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/Ap_reg[0]  ( .D(
        \z80_core/i_tv80_core/n1052 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n201 ), 
        .QN(\z80_core/i_tv80_core/Ap [0]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/Ap_reg[1]  ( .D(
        \z80_core/i_tv80_core/n1058 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n201 ), 
        .QN(\z80_core/i_tv80_core/Ap [1]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/Ap_reg[2]  ( .D(
        \z80_core/i_tv80_core/n962 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n201 ), 
        .QN(\z80_core/i_tv80_core/Ap [2]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/Ap_reg[3]  ( .D(
        \z80_core/i_tv80_core/n942 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n201 ), 
        .QN(\z80_core/i_tv80_core/Ap [3]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/Ap_reg[4]  ( .D(
        \z80_core/i_tv80_core/n914 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n202 ), 
        .QN(\z80_core/i_tv80_core/Ap [4]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/Ap_reg[5]  ( .D(
        \z80_core/i_tv80_core/n865 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n202 ), 
        .QN(\z80_core/i_tv80_core/Ap [5]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/Ap_reg[6]  ( .D(
        \z80_core/i_tv80_core/n1064 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n201 ), 
        .QN(\z80_core/i_tv80_core/Ap [6]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/Ap_reg[7]  ( .D(
        \z80_core/i_tv80_core/n1115 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n204 ), 
        .QN(\z80_core/i_tv80_core/Ap [7]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/Fp_reg[1]  ( .D(
        \z80_core/i_tv80_core/n844 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n204 ), 
        .QN(\z80_core/i_tv80_core/Fp [1]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/Fp_reg[3]  ( .D(
        \z80_core/i_tv80_core/n934 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n201 ), 
        .QN(\z80_core/i_tv80_core/Fp [3]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/Fp_reg[4]  ( .D(
        \z80_core/i_tv80_core/n906 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n201 ), 
        .QN(\z80_core/i_tv80_core/Fp [4]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/Fp_reg[5]  ( .D(
        \z80_core/i_tv80_core/n859 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/*Logic1* ), .RESETN(\z80_core/i_tv80_core/n202 ), 
        .QN(\z80_core/i_tv80_core/Fp [5]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/TmpAddr_reg[15]  ( .D(
        \z80_core/i_tv80_core/n895 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n196 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/TmpAddr [15]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/A_reg[0]  ( .D(
        \z80_core/i_tv80_core/n832 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n159 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(wbm_adr_o[0]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/A_reg[3]  ( .D(
        \z80_core/i_tv80_core/n891 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n196 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(wbm_adr_o[3]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/A_reg[4]  ( .D(
        \z80_core/i_tv80_core/n889 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n196 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(wbm_adr_o[4]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/A_reg[7]  ( .D(
        \z80_core/i_tv80_core/n883 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n195 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(wbm_adr_o[7]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/A_reg[8]  ( .D(
        \z80_core/i_tv80_core/n881 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n196 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(wbm_adr_o[8]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/A_reg[9]  ( .D(
        \z80_core/i_tv80_core/n879 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n196 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(wbm_adr_o[9]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/A_reg[10]  ( .D(
        \z80_core/i_tv80_core/n877 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n194 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(wbm_adr_o[10]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/A_reg[11]  ( .D(
        \z80_core/i_tv80_core/n875 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n196 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(wbm_adr_o[11]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/A_reg[12]  ( .D(
        \z80_core/i_tv80_core/n873 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n196 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(wbm_adr_o[12]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/A_reg[13]  ( .D(
        \z80_core/i_tv80_core/n857 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n196 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(wbm_adr_o[13]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/A_reg[14]  ( .D(
        \z80_core/i_tv80_core/n853 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n197 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(wbm_adr_o[14]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/A_reg[15]  ( .D(
        \z80_core/i_tv80_core/n834 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n190 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(wbm_adr_o[15]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/A_reg[1]  ( .D(
        \z80_core/i_tv80_core/n838 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n197 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(wbm_adr_o[1]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/A_reg[2]  ( .D(
        \z80_core/i_tv80_core/n893 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n194 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(wbm_adr_o[2]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/A_reg[5]  ( .D(
        \z80_core/i_tv80_core/n887 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n196 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(wbm_adr_o[5]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/A_reg[6]  ( .D(
        \z80_core/i_tv80_core/n885 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n194 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(wbm_adr_o[6]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/PC_reg[15]  ( .D(
        \z80_core/i_tv80_core/n851 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n197 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/PC [15]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/TmpAddr_reg[14]  ( .D(
        \z80_core/i_tv80_core/n900 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n196 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/TmpAddr [14]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/PC_reg[14]  ( .D(
        \z80_core/i_tv80_core/n855 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n195 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/PC [14]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/TmpAddr_reg[13]  ( .D(
        \z80_core/i_tv80_core/n904 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n196 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/TmpAddr [13]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/PC_reg[13]  ( .D(
        \z80_core/i_tv80_core/n1025 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n184 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/PC [13]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/TmpAddr_reg[12]  ( .D(
        \z80_core/i_tv80_core/n928 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n195 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/TmpAddr [12]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/PC_reg[12]  ( .D(
        \z80_core/i_tv80_core/n910 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n196 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/PC [12]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/TmpAddr_reg[11]  ( .D(
        \z80_core/i_tv80_core/n952 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n194 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/TmpAddr [11]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/PC_reg[1]  ( .D(
        \z80_core/i_tv80_core/n1172 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n160 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/PC [1]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/PC_reg[2]  ( .D(
        \z80_core/i_tv80_core/n1012 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n184 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/PC [2]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/PC_reg[5]  ( .D(
        \z80_core/i_tv80_core/n1000 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n190 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/PC [5]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/PC_reg[6]  ( .D(
        \z80_core/i_tv80_core/n994 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n190 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/PC [6]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/PC_reg[0]  ( .D(
        \z80_core/i_tv80_core/n1212 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n159 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/PC [0]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/PC_reg[3]  ( .D(
        \z80_core/i_tv80_core/n1008 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n190 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/PC [3]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/PC_reg[4]  ( .D(
        \z80_core/i_tv80_core/n1004 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n190 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/PC [4]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/PC_reg[7]  ( .D(
        \z80_core/i_tv80_core/n988 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n190 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/PC [7]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/PC_reg[11]  ( .D(
        \z80_core/i_tv80_core/n938 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n195 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/PC [11]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/mcycle_reg[5]  ( .D(
        \z80_core/i_tv80_core/n1147 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n166 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/mc[5] ) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/TmpAddr_reg[10]  ( .D(
        \z80_core/i_tv80_core/n972 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n194 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/TmpAddr [10]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/BTR_r_reg  ( .D(
        \z80_core/i_tv80_core/n1027 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n184 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/BTR_r ) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/mcycle_reg[2]  ( .D(
        \z80_core/i_tv80_core/n1035 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n184 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/mc[2] ) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/mcycle_reg[4]  ( .D(
        \z80_core/i_tv80_core/n1149 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n160 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/mc[4] ) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/mcycle_reg[6]  ( .D(
        \z80_core/i_tv80_core/n1043 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n184 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/mc[6] ) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/tstate_reg[4]  ( .D(
        \z80_core/i_tv80_core/n1111 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n172 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/ts[4] ) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/mcycle_reg[1]  ( .D(
        \z80_core/i_tv80_core/n1153 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n160 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/n1219 ) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/mcycle_reg[3]  ( .D(
        \z80_core/i_tv80_core/n1031 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n184 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/mc[3] ) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/tstate_reg[3]  ( .D(
        \z80_core/i_tv80_core/n1119 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n172 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/n1223 ) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/tstate_reg[2]  ( .D(
        \z80_core/i_tv80_core/n1121 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n172 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/n1225 ) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/tstate_reg[5]  ( .D(
        \z80_core/i_tv80_core/n1109 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n172 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/ts[5] ) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/tstate_reg[6]  ( .D(
        \z80_core/i_tv80_core/n1107 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n172 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/ts[6] ) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/PC_reg[8]  ( .D(
        \z80_core/i_tv80_core/n984 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n194 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/PC [8]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/PC_reg[9]  ( .D(
        \z80_core/i_tv80_core/n977 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n194 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/PC [9]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/PC_reg[10]  ( .D(
        \z80_core/i_tv80_core/n958 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n194 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/PC [10]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/Pre_XY_F_M_reg[2]  ( .D(
        \z80_core/i_tv80_core/n1029 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n184 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/Pre_XY_F_M [2]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/tstate_reg[1]  ( .D(
        \z80_core/i_tv80_core/n1123 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n166 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/tstate [1]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/TmpAddr_reg[9]  ( .D(
        \z80_core/i_tv80_core/n979 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n194 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/TmpAddr [9]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/Pre_XY_F_M_reg[1]  ( .D(
        \z80_core/i_tv80_core/n1151 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n160 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/Pre_XY_F_M [1]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/Pre_XY_F_M_reg[0]  ( .D(
        \z80_core/i_tv80_core/n1127 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n166 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/Pre_XY_F_M [0]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/NMICycle_reg  ( .D(
        \z80_core/i_tv80_core/n1163 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n160 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/NMICycle ) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/IntCycle_reg  ( .D(
        \z80_core/i_tv80_core/n1159 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n190 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/IntCycle ) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/TmpAddr_reg[8]  ( .D(
        \z80_core/i_tv80_core/n986 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n194 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/TmpAddr [8]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/IntE_FF2_reg  ( .D(
        \z80_core/i_tv80_core/n1037 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n184 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/IntE_FF2 ) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/IntE_FF1_reg  ( .D(
        \z80_core/i_tv80_core/n1039 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n184 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/IntE ) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/Halt_FF_reg  ( .D(
        \z80_core/i_tv80_core/n1157 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n160 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/Halt_FF ) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/TmpAddr_reg[7]  ( .D(
        \z80_core/i_tv80_core/n990 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n190 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/TmpAddr [7]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/BusAck_reg  ( .D(
        \z80_core/i_tv80_core/n644 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n159 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/BusAck ) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/ALU_Op_r_reg[0]  ( .D(
        \z80_core/i_tv80_core/n1072 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n178 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/ALU_Op_r [0]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/ALU_Op_r_reg[1]  ( .D(
        \z80_core/i_tv80_core/n1078 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n178 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/ALU_Op_r [1]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/ALU_Op_r_reg[2]  ( .D(
        \z80_core/i_tv80_core/n1076 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n178 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/ALU_Op_r [2]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/ALU_Op_r_reg[3]  ( .D(
        \z80_core/i_tv80_core/n1074 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n178 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/ALU_Op_r [3]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/Save_ALU_r_reg  ( .D(
        \z80_core/i_tv80_core/n1080 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n178 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/Save_ALU_r ) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/Read_To_Reg_r_reg[0]  ( .D(
        \z80_core/i_tv80_core/n1082 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n178 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/Read_To_Reg_r [0]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/Read_To_Reg_r_reg[1]  ( .D(
        \z80_core/i_tv80_core/n1084 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n178 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/Read_To_Reg_r [1]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/Read_To_Reg_r_reg[2]  ( .D(
        \z80_core/i_tv80_core/n1086 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n172 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/Read_To_Reg_r [2]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/Read_To_Reg_r_reg[4]  ( .D(
        \z80_core/i_tv80_core/n1088 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n172 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/Read_To_Reg_r [4]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/TmpAddr_reg[6]  ( .D(
        \z80_core/i_tv80_core/n996 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n190 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/TmpAddr [6]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/Read_To_Reg_r_reg[3]  ( .D(
        \z80_core/i_tv80_core/n1090 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n172 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/Read_To_Reg_r [3]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/TmpAddr_reg[5]  ( .D(
        \z80_core/i_tv80_core/n1002 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n190 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/TmpAddr [5]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/Auto_Wait_t2_reg  ( .D(
        \z80_core/i_tv80_core/n1068 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n178 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/Auto_Wait_t2 ) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/Auto_Wait_t1_reg  ( .D(
        \z80_core/i_tv80_core/n1070 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n178 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/Auto_Wait_t1 ) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/dout_reg[6]  ( .D(
        \z80_core/i_tv80_core/n846 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n197 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(wbm_dat_o[6]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/dout_reg[7]  ( .D(
        \z80_core/i_tv80_core/n932 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n195 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(wbm_dat_o[7]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/TmpAddr_reg[4]  ( .D(
        \z80_core/i_tv80_core/n1006 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n190 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/TmpAddr [4]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/dout_reg[4]  ( .D(
        \z80_core/i_tv80_core/n921 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n194 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(wbm_dat_o[4]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/dout_reg[5]  ( .D(
        \z80_core/i_tv80_core/n842 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n195 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(wbm_dat_o[5]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/TmpAddr_reg[3]  ( .D(
        \z80_core/i_tv80_core/n1010 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n190 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/TmpAddr [3]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/TmpAddr_reg[0]  ( .D(
        \z80_core/i_tv80_core/n1214 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n159 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/TmpAddr [0]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/TmpAddr_reg[1]  ( .D(
        \z80_core/i_tv80_core/n1016 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n184 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/TmpAddr [1]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/TmpAddr_reg[2]  ( .D(
        \z80_core/i_tv80_core/n1014 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n184 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/TmpAddr [2]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/dout_reg[3]  ( .D(
        \z80_core/i_tv80_core/n930 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n195 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(wbm_dat_o[3]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/dout_reg[2]  ( .D(
        \z80_core/i_tv80_core/n848 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n195 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(wbm_dat_o[2]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/Z16_r_reg  ( .D(
        \z80_core/i_tv80_core/n1033 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n184 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/Z16_r ) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/mcycles_reg[0]  ( .D(
        \z80_core/i_tv80_core/n1178 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n159 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/mcycles [0]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/dout_reg[1]  ( .D(
        \z80_core/i_tv80_core/n840 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n197 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(wbm_dat_o[1]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/dout_reg[0]  ( .D(
        \z80_core/i_tv80_core/n923 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n195 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(wbm_dat_o[0]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/IStatus_reg[1]  ( .D(
        \z80_core/i_tv80_core/n1216 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n159 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/IStatus [1]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/IStatus_reg[0]  ( .D(
        \z80_core/i_tv80_core/n1186 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n159 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/IStatus [0]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/mcycles_reg[1]  ( .D(
        \z80_core/i_tv80_core/n1176 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n160 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/mcycles [1]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/mcycles_reg[2]  ( .D(
        \z80_core/i_tv80_core/n1174 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n160 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/mcycles [2]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/I_reg[0]  ( .D(
        \z80_core/i_tv80_core/n1050 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n178 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/I [0]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/I_reg[1]  ( .D(
        \z80_core/i_tv80_core/n1056 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n178 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/I [1]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/I_reg[2]  ( .D(
        \z80_core/i_tv80_core/n960 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n194 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/I [2]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/I_reg[3]  ( .D(
        \z80_core/i_tv80_core/n940 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n195 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/I [3]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/I_reg[4]  ( .D(
        \z80_core/i_tv80_core/n912 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n195 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/I [4]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/I_reg[5]  ( .D(
        \z80_core/i_tv80_core/n863 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n195 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/I [5]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/I_reg[6]  ( .D(
        \z80_core/i_tv80_core/n1062 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n178 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/I [6]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/I_reg[7]  ( .D(
        \z80_core/i_tv80_core/n1190 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n159 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/I [7]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/IR_reg[0]  ( .D(
        \z80_core/i_tv80_core/n1129 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n166 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/IR [0]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/IR_reg[1]  ( .D(
        \z80_core/i_tv80_core/n1141 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n166 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/IR [1]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/IR_reg[2]  ( .D(
        \z80_core/i_tv80_core/n1139 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n166 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/IR [2]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/IR_reg[3]  ( .D(
        \z80_core/i_tv80_core/n1137 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n166 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/IR [3]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/IR_reg[4]  ( .D(
        \z80_core/i_tv80_core/n1135 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n166 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/IR [4]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/IR_reg[5]  ( .D(
        \z80_core/i_tv80_core/n1133 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n166 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/IR [5]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/IR_reg[6]  ( .D(
        \z80_core/i_tv80_core/n1131 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n166 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/IR [6]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/IR_reg[7]  ( .D(
        \z80_core/i_tv80_core/n1155 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n160 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/IR [7]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/ISet_reg[1]  ( .D(
        \z80_core/i_tv80_core/n1145 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n166 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/ISet [1]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/ISet_reg[0]  ( .D(
        \z80_core/i_tv80_core/n1143 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n166 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/ISet [0]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/No_BTR_reg  ( .D(
        \z80_core/i_tv80_core/n1165 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n160 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/No_BTR ) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/XY_State_reg[0]  ( .D(
        \z80_core/i_tv80_core/n1105 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n172 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/XY_State [0]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/XY_State_reg[1]  ( .D(
        \z80_core/i_tv80_core/n1103 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n172 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/XY_State [1]) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/XY_Ind_reg  ( .D(
        \z80_core/i_tv80_core/n1098 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n172 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/XY_Ind ) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/Arith16_r_reg  ( .D(
        \z80_core/i_tv80_core/n1184 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n159 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/Arith16_r ) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/PreserveC_r_reg  ( .D(
        \z80_core/i_tv80_core/n1182 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n159 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/PreserveC_r ) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/Alternate_reg  ( .D(
        \z80_core/i_tv80_core/n1113 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n172 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/Alternate ) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/NMI_s_reg  ( .D(
        \z80_core/i_tv80_core/n1161 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n160 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/NMI_s ) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/BusReq_s_reg  ( .D(
        \z80_core/i_tv80_core/n1224 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n160 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/BusReq_s ) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/INT_s_reg  ( .D(
        \z80_core/i_tv80_core/n1222 ), .CLK(clk_i), .SETN(
        \z80_core/i_tv80_core/n159 ), .RESETN(\z80_core/i_tv80_core/*Logic1* ), 
        .QN(\z80_core/i_tv80_core/INT_s ) );
  DFFASRHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/Oldnmi_n_reg  ( .D(
        \z80_core/i_tv80_core/n1220 ), .CLK(clk_i), .SETN(\z80_core/n3 ), 
        .RESETN(\z80_core/i_tv80_core/*Logic1* ), .QN(
        \z80_core/i_tv80_core/Oldnmi_n ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1370/U1_15  ( .A(
        \z80_core/i_tv80_core/RegBusA [15]), .B(\z80_core/i_tv80_core/n78 ), 
        .CI(\z80_core/i_tv80_core/n314 ), .SN(\z80_core/i_tv80_core/n277 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1370/U1_14  ( .A(
        \z80_core/i_tv80_core/RegBusA [14]), .B(\z80_core/i_tv80_core/n78 ), 
        .CI(\z80_core/i_tv80_core/n312 ), .CON(\z80_core/i_tv80_core/n274 ), 
        .SN(\z80_core/i_tv80_core/n272 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1370/U1_13  ( .A(
        \z80_core/i_tv80_core/RegBusA [13]), .B(\z80_core/i_tv80_core/n78 ), 
        .CI(\z80_core/i_tv80_core/n311 ), .CON(\z80_core/i_tv80_core/n271 ), 
        .SN(\z80_core/i_tv80_core/n270 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1370/U1_12  ( .A(
        \z80_core/i_tv80_core/RegBusA [12]), .B(\z80_core/i_tv80_core/n78 ), 
        .CI(\z80_core/i_tv80_core/n308 ), .CON(\z80_core/i_tv80_core/n265 ), 
        .SN(\z80_core/i_tv80_core/n263 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1370/U1_11  ( .A(
        \z80_core/i_tv80_core/RegBusA [11]), .B(\z80_core/i_tv80_core/n78 ), 
        .CI(\z80_core/i_tv80_core/n303 ), .CON(\z80_core/i_tv80_core/n262 ), 
        .SN(\z80_core/i_tv80_core/n259 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1370/U1_10  ( .A(
        \z80_core/i_tv80_core/RegBusA [10]), .B(\z80_core/i_tv80_core/n78 ), 
        .CI(\z80_core/i_tv80_core/n301 ), .CON(\z80_core/i_tv80_core/n258 ), 
        .SN(\z80_core/i_tv80_core/n257 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1370/U1_9  ( .A(
        \z80_core/i_tv80_core/RegBusA [9]), .B(\z80_core/i_tv80_core/n78 ), 
        .CI(\z80_core/i_tv80_core/n299 ), .CON(\z80_core/i_tv80_core/n251 ), 
        .SN(\z80_core/i_tv80_core/n249 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1370/U1_8  ( .A(
        \z80_core/i_tv80_core/RegBusA [8]), .B(\z80_core/i_tv80_core/n78 ), 
        .CI(\z80_core/i_tv80_core/n296 ), .CON(\z80_core/i_tv80_core/n248 ), 
        .SN(\z80_core/i_tv80_core/n245 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1370/U1_7  ( .A(
        \z80_core/i_tv80_core/RegBusA [7]), .B(\z80_core/i_tv80_core/n78 ), 
        .CI(\z80_core/i_tv80_core/n291 ), .CON(\z80_core/i_tv80_core/n243 ), 
        .SN(\z80_core/i_tv80_core/n239 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1370/U1_6  ( .A(
        \z80_core/i_tv80_core/RegBusA [6]), .B(\z80_core/i_tv80_core/n78 ), 
        .CI(\z80_core/i_tv80_core/n286 ), .CON(\z80_core/i_tv80_core/n238 ), 
        .SN(\z80_core/i_tv80_core/n237 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1370/U1_5  ( .A(
        \z80_core/i_tv80_core/RegBusA [5]), .B(\z80_core/i_tv80_core/n78 ), 
        .CI(\z80_core/i_tv80_core/n285 ), .CON(\z80_core/i_tv80_core/n235 ), 
        .SN(\z80_core/i_tv80_core/n234 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1370/U1_4  ( .A(
        \z80_core/i_tv80_core/RegBusA [4]), .B(\z80_core/i_tv80_core/n78 ), 
        .CI(\z80_core/i_tv80_core/n284 ), .CON(\z80_core/i_tv80_core/n230 ), 
        .SN(\z80_core/i_tv80_core/n229 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1370/U1_3  ( .A(
        \z80_core/i_tv80_core/RegBusA [3]), .B(\z80_core/i_tv80_core/n78 ), 
        .CI(\z80_core/i_tv80_core/n280 ), .CON(\z80_core/i_tv80_core/n225 ), 
        .SN(\z80_core/i_tv80_core/n224 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1370/U1_2  ( .A(
        \z80_core/i_tv80_core/RegBusA [2]), .B(\z80_core/i_tv80_core/n78 ), 
        .CI(\z80_core/i_tv80_core/n279 ), .CON(\z80_core/i_tv80_core/n223 ), 
        .SN(\z80_core/i_tv80_core/n222 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1370/U1_1  ( .A(
        \z80_core/i_tv80_core/RegBusA [1]), .B(\z80_core/i_tv80_core/n78 ), 
        .CI(\z80_core/i_tv80_core/RegBusA [0]), .CON(
        \z80_core/i_tv80_core/n218 ), .SN(\z80_core/i_tv80_core/n217 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1371/U1_15  ( .A(
        \z80_core/i_tv80_core/PC [15]), .B(\z80_core/i_tv80_core/n80 ), .CI(
        \z80_core/i_tv80_core/n416 ), .SN(\z80_core/i_tv80_core/n391 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1371/U1_14  ( .A(
        \z80_core/i_tv80_core/PC [14]), .B(\z80_core/i_tv80_core/n80 ), .CI(
        \z80_core/i_tv80_core/n413 ), .CON(\z80_core/i_tv80_core/n388 ), .SN(
        \z80_core/i_tv80_core/n387 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1371/U1_13  ( .A(
        \z80_core/i_tv80_core/PC [13]), .B(\z80_core/i_tv80_core/n80 ), .CI(
        \z80_core/i_tv80_core/n411 ), .CON(\z80_core/i_tv80_core/n386 ), .SN(
        \z80_core/i_tv80_core/n385 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1371/U1_12  ( .A(
        \z80_core/i_tv80_core/PC [12]), .B(\z80_core/i_tv80_core/n80 ), .CI(
        \z80_core/i_tv80_core/n410 ), .CON(\z80_core/i_tv80_core/n384 ), .SN(
        \z80_core/i_tv80_core/n383 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1371/U1_11  ( .A(
        \z80_core/i_tv80_core/PC [11]), .B(\z80_core/i_tv80_core/n80 ), .CI(
        \z80_core/i_tv80_core/n409 ), .CON(\z80_core/i_tv80_core/n381 ), .SN(
        \z80_core/i_tv80_core/n377 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1371/U1_10  ( .A(
        \z80_core/i_tv80_core/PC [10]), .B(\z80_core/i_tv80_core/n80 ), .CI(
        \z80_core/i_tv80_core/n408 ), .CON(\z80_core/i_tv80_core/n376 ), .SN(
        \z80_core/i_tv80_core/n375 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1371/U1_9  ( .A(
        \z80_core/i_tv80_core/PC [9]), .B(\z80_core/i_tv80_core/n80 ), .CI(
        \z80_core/i_tv80_core/n407 ), .CON(\z80_core/i_tv80_core/n371 ), .SN(
        \z80_core/i_tv80_core/n370 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1371/U1_8  ( .A(
        \z80_core/i_tv80_core/PC [8]), .B(\z80_core/i_tv80_core/n80 ), .CI(
        \z80_core/i_tv80_core/n406 ), .CON(\z80_core/i_tv80_core/n369 ), .SN(
        \z80_core/i_tv80_core/n363 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1371/U1_7  ( .A(
        \z80_core/i_tv80_core/PC [7]), .B(\z80_core/i_tv80_core/n80 ), .CI(
        \z80_core/i_tv80_core/n402 ), .CON(\z80_core/i_tv80_core/n362 ), .SN(
        \z80_core/i_tv80_core/n353 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1371/U1_6  ( .A(
        \z80_core/i_tv80_core/PC [6]), .B(\z80_core/i_tv80_core/PC16_B [6]), 
        .CI(\z80_core/i_tv80_core/n401 ), .CON(\z80_core/i_tv80_core/n350 ), 
        .SN(\z80_core/i_tv80_core/n346 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1371/U1_5  ( .A(
        \z80_core/i_tv80_core/PC [5]), .B(\z80_core/i_tv80_core/PC16_B [5]), 
        .CI(\z80_core/i_tv80_core/n399 ), .CON(\z80_core/i_tv80_core/n344 ), 
        .SN(\z80_core/i_tv80_core/n340 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1371/U1_4  ( .A(
        \z80_core/i_tv80_core/PC [4]), .B(\z80_core/i_tv80_core/PC16_B [4]), 
        .CI(\z80_core/i_tv80_core/n396 ), .CON(\z80_core/i_tv80_core/n339 ), 
        .SN(\z80_core/i_tv80_core/n335 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1371/U1_3  ( .A(
        \z80_core/i_tv80_core/PC [3]), .B(\z80_core/i_tv80_core/PC16_B [3]), 
        .CI(\z80_core/i_tv80_core/n395 ), .CON(\z80_core/i_tv80_core/n334 ), 
        .SN(\z80_core/i_tv80_core/n333 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1371/U1_2  ( .A(
        \z80_core/i_tv80_core/PC [2]), .B(\z80_core/i_tv80_core/PC16_B [2]), 
        .CI(\z80_core/i_tv80_core/n394 ), .CON(\z80_core/i_tv80_core/n332 ), 
        .SN(\z80_core/i_tv80_core/n331 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1371/U1_1  ( .A(
        \z80_core/i_tv80_core/PC [1]), .B(\z80_core/i_tv80_core/PC16_B [1]), 
        .CI(\z80_core/i_tv80_core/n3 ), .CON(\z80_core/i_tv80_core/n322 ), 
        .SN(\z80_core/i_tv80_core/n318 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1372/U1_15  ( .A(
        \z80_core/i_tv80_core/SP16_A [15]), .B(\z80_core/i_tv80_core/n82 ), 
        .CI(\z80_core/i_tv80_core/n535 ), .SN(\z80_core/i_tv80_core/n493 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1372/U1_14  ( .A(
        \z80_core/i_tv80_core/SP16_A [14]), .B(\z80_core/i_tv80_core/n82 ), 
        .CI(\z80_core/i_tv80_core/n532 ), .CON(\z80_core/i_tv80_core/n492 ), 
        .SN(\z80_core/i_tv80_core/n491 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1372/U1_13  ( .A(
        \z80_core/i_tv80_core/SP16_A [13]), .B(\z80_core/i_tv80_core/n82 ), 
        .CI(\z80_core/i_tv80_core/n519 ), .CON(\z80_core/i_tv80_core/n487 ), 
        .SN(\z80_core/i_tv80_core/n485 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1372/U1_12  ( .A(
        \z80_core/i_tv80_core/SP16_A [12]), .B(\z80_core/i_tv80_core/n82 ), 
        .CI(\z80_core/i_tv80_core/n518 ), .CON(\z80_core/i_tv80_core/n483 ), 
        .SN(\z80_core/i_tv80_core/n481 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1372/U1_11  ( .A(
        \z80_core/i_tv80_core/SP16_A [11]), .B(\z80_core/i_tv80_core/n82 ), 
        .CI(\z80_core/i_tv80_core/n515 ), .CON(\z80_core/i_tv80_core/n479 ), 
        .SN(\z80_core/i_tv80_core/n478 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1372/U1_10  ( .A(
        \z80_core/i_tv80_core/SP16_A [10]), .B(\z80_core/i_tv80_core/n82 ), 
        .CI(\z80_core/i_tv80_core/n513 ), .CON(\z80_core/i_tv80_core/n475 ), 
        .SN(\z80_core/i_tv80_core/n473 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1372/U1_9  ( .A(
        \z80_core/i_tv80_core/SP16_A [9]), .B(\z80_core/i_tv80_core/n82 ), 
        .CI(\z80_core/i_tv80_core/n512 ), .CON(\z80_core/i_tv80_core/n472 ), 
        .SN(\z80_core/i_tv80_core/n470 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1372/U1_8  ( .A(
        \z80_core/i_tv80_core/SP16_A [8]), .B(\z80_core/i_tv80_core/n82 ), 
        .CI(\z80_core/i_tv80_core/n511 ), .CON(\z80_core/i_tv80_core/n466 ), 
        .SN(\z80_core/i_tv80_core/n459 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1372/U1_7  ( .A(
        \z80_core/i_tv80_core/SP16_A [7]), .B(\z80_core/i_tv80_core/n82 ), 
        .CI(\z80_core/i_tv80_core/n510 ), .CON(\z80_core/i_tv80_core/n456 ), 
        .SN(\z80_core/i_tv80_core/n455 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1372/U1_6  ( .A(
        \z80_core/i_tv80_core/SP16_A [6]), .B(\z80_core/i_tv80_core/SP16_B [6]), .CI(\z80_core/i_tv80_core/n507 ), .CON(\z80_core/i_tv80_core/n454 ), .SN(
        \z80_core/i_tv80_core/n452 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1372/U1_5  ( .A(
        \z80_core/i_tv80_core/SP16_A [5]), .B(\z80_core/i_tv80_core/SP16_B [5]), .CI(\z80_core/i_tv80_core/n504 ), .CON(\z80_core/i_tv80_core/n448 ), .SN(
        \z80_core/i_tv80_core/n446 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1372/U1_4  ( .A(
        \z80_core/i_tv80_core/SP16_A [4]), .B(\z80_core/i_tv80_core/SP16_B [4]), .CI(\z80_core/i_tv80_core/n501 ), .CON(\z80_core/i_tv80_core/n435 ), .SN(
        \z80_core/i_tv80_core/n434 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1372/U1_3  ( .A(
        \z80_core/i_tv80_core/SP16_A [3]), .B(\z80_core/i_tv80_core/SP16_B [3]), .CI(\z80_core/i_tv80_core/n499 ), .CON(\z80_core/i_tv80_core/n433 ), .SN(
        \z80_core/i_tv80_core/n432 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1372/U1_2  ( .A(
        \z80_core/i_tv80_core/SP16_A [2]), .B(\z80_core/i_tv80_core/SP16_B [2]), .CI(\z80_core/i_tv80_core/n498 ), .CON(\z80_core/i_tv80_core/n429 ), .SN(
        \z80_core/i_tv80_core/n428 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/add_1372/U1_1  ( .A(
        \z80_core/i_tv80_core/SP16_A [1]), .B(\z80_core/i_tv80_core/SP16_B [1]), .CI(\z80_core/i_tv80_core/n2 ), .CON(\z80_core/i_tv80_core/n427 ), .SN(
        \z80_core/i_tv80_core/n421 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U1105  ( .A1(
        \z80_core/i_tv80_core/n1175 ), .A2(\z80_core/i_tv80_core/n909 ), .B1(
        \z80_core/i_tv80_core/JumpE ), .B2(\z80_core/i_tv80_core/BTR_r ), .Y(
        \z80_core/i_tv80_core/PC16_B [0]) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U1103  ( .A(
        \z80_core/i_tv80_core/BTR_r ), .B(\z80_core/i_tv80_core/n909 ), .Y(
        \z80_core/i_tv80_core/n831 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U1102  ( .A1(
        \z80_core/i_tv80_core/n1191 ), .A2(\z80_core/i_tv80_core/n909 ), .B(
        \z80_core/i_tv80_core/n831 ), .Y(\z80_core/i_tv80_core/PC16_B [1]) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U1100  ( .A1(
        \z80_core/i_tv80_core/n1189 ), .A2(\z80_core/i_tv80_core/n909 ), .B(
        \z80_core/i_tv80_core/n831 ), .Y(\z80_core/i_tv80_core/PC16_B [2]) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U1098  ( .A1(
        \z80_core/i_tv80_core/n1187 ), .A2(\z80_core/i_tv80_core/n909 ), .B(
        \z80_core/i_tv80_core/n831 ), .Y(\z80_core/i_tv80_core/PC16_B [3]) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U1096  ( .A1(
        \z80_core/i_tv80_core/n1185 ), .A2(\z80_core/i_tv80_core/n909 ), .B(
        \z80_core/i_tv80_core/n831 ), .Y(\z80_core/i_tv80_core/PC16_B [4]) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U1094  ( .A1(
        \z80_core/i_tv80_core/n1183 ), .A2(\z80_core/i_tv80_core/n909 ), .B(
        \z80_core/i_tv80_core/n831 ), .Y(\z80_core/i_tv80_core/PC16_B [5]) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U1092  ( .A1(
        \z80_core/i_tv80_core/n1179 ), .A2(\z80_core/i_tv80_core/n909 ), .B(
        \z80_core/i_tv80_core/n831 ), .Y(\z80_core/i_tv80_core/PC16_B [6]) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U1090  ( .A1(
        \z80_core/i_tv80_core/n1177 ), .A2(\z80_core/i_tv80_core/n909 ), .B(
        \z80_core/i_tv80_core/n831 ), .Y(\z80_core/i_tv80_core/PC16_B [9]) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U1084  ( .A(
        \z80_core/i_tv80_core/n236 ), .B(\z80_core/i_tv80_core/n829 ), .Y(
        \z80_core/i_tv80_core/n825 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U1036  ( .A1(\z80_core/di_reg [4]), .A2(\z80_core/i_tv80_core/n802 ), .B1(\z80_core/i_tv80_core/ALU_Q [4]), .B2(
        \z80_core/i_tv80_core/n803 ), .Y(\z80_core/i_tv80_core/n809 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U1035  ( .A1(
        \z80_core/i_tv80_core/n905 ), .A2(\z80_core/i_tv80_core/n1130 ), .B(
        \z80_core/i_tv80_core/n809 ), .Y(\z80_core/i_tv80_core/n288 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U1031  ( .A1(\z80_core/di_reg [5]), .A2(\z80_core/i_tv80_core/n802 ), .B1(\z80_core/i_tv80_core/ALU_Q [5]), .B2(
        \z80_core/i_tv80_core/n803 ), .Y(\z80_core/i_tv80_core/n807 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U1030  ( .A1(
        \z80_core/i_tv80_core/n905 ), .A2(\z80_core/i_tv80_core/n1034 ), .B(
        \z80_core/i_tv80_core/n807 ), .Y(\z80_core/i_tv80_core/n57 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U1026  ( .A1(\z80_core/di_reg [6]), .A2(\z80_core/i_tv80_core/n802 ), .B1(\z80_core/i_tv80_core/ALU_Q [6]), .B2(
        \z80_core/i_tv80_core/n803 ), .Y(\z80_core/i_tv80_core/n805 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U1025  ( .A1(
        \z80_core/i_tv80_core/n905 ), .A2(\z80_core/i_tv80_core/n1166 ), .B(
        \z80_core/i_tv80_core/n805 ), .Y(\z80_core/i_tv80_core/n61 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U1021  ( .A1(
        \z80_core/i_tv80_core/n802 ), .A2(\z80_core/di_reg [7]), .B1(
        \z80_core/i_tv80_core/ALU_Q [7]), .B2(\z80_core/i_tv80_core/n803 ), 
        .Y(\z80_core/i_tv80_core/n801 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U1020  ( .A1(
        \z80_core/i_tv80_core/n905 ), .A2(\z80_core/i_tv80_core/n745 ), .B(
        \z80_core/i_tv80_core/n801 ), .Y(\z80_core/i_tv80_core/n316 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U999  ( .A(
        \z80_core/i_tv80_core/n997 ), .B(\z80_core/i_tv80_core/n993 ), .Y(
        \z80_core/i_tv80_core/n782 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U998  ( .A(
        \z80_core/i_tv80_core/Read_To_Reg_r [2]), .B(
        \z80_core/i_tv80_core/Read_To_Reg_r [1]), .Y(
        \z80_core/i_tv80_core/n781 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U989  ( .A(wait_n), .B(
        \z80_core/tstate [2]), .Y(\z80_core/i_tv80_core/n554 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U983  ( .A(
        \z80_core/i_tv80_core/n781 ), .B(\z80_core/i_tv80_core/n993 ), .Y(
        \z80_core/i_tv80_core/n779 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U979  ( .A1(
        \z80_core/i_tv80_core/ts[3] ), .A2(\z80_core/i_tv80_core/n1038 ), .B1(
        \z80_core/i_tv80_core/n41 ), .B2(\z80_core/i_tv80_core/n606 ), .Y(
        \z80_core/i_tv80_core/SP16_A [0]) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U970  ( .A1(
        \z80_core/i_tv80_core/ts[3] ), .A2(\z80_core/i_tv80_core/n1040 ), .B1(
        \z80_core/i_tv80_core/n41 ), .B2(\z80_core/i_tv80_core/n604 ), .Y(
        \z80_core/i_tv80_core/SP16_A [1]) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U967  ( .A1(
        \z80_core/i_tv80_core/ts[3] ), .A2(\z80_core/i_tv80_core/n1087 ), .B1(
        \z80_core/i_tv80_core/n41 ), .B2(\z80_core/i_tv80_core/n598 ), .Y(
        \z80_core/i_tv80_core/SP16_A [2]) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U964  ( .A1(
        \z80_core/i_tv80_core/ts[3] ), .A2(\z80_core/i_tv80_core/n1112 ), .B1(
        \z80_core/i_tv80_core/n41 ), .B2(\z80_core/i_tv80_core/n592 ), .Y(
        \z80_core/i_tv80_core/SP16_A [3]) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U961  ( .A1(
        \z80_core/i_tv80_core/ts[3] ), .A2(\z80_core/i_tv80_core/n1132 ), .B1(
        \z80_core/i_tv80_core/n41 ), .B2(\z80_core/i_tv80_core/n586 ), .Y(
        \z80_core/i_tv80_core/SP16_A [4]) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U958  ( .A1(
        \z80_core/i_tv80_core/ts[3] ), .A2(\z80_core/i_tv80_core/n1036 ), .B1(
        \z80_core/i_tv80_core/n41 ), .B2(\z80_core/i_tv80_core/n584 ), .Y(
        \z80_core/i_tv80_core/SP16_A [5]) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U955  ( .A1(
        \z80_core/i_tv80_core/ts[3] ), .A2(\z80_core/i_tv80_core/n1057 ), .B1(
        \z80_core/i_tv80_core/n41 ), .B2(\z80_core/i_tv80_core/n578 ), .Y(
        \z80_core/i_tv80_core/SP16_A [6]) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U952  ( .A1(
        \z80_core/i_tv80_core/ts[3] ), .A2(\z80_core/i_tv80_core/n1063 ), .B1(
        \z80_core/i_tv80_core/n41 ), .B2(\z80_core/i_tv80_core/n570 ), .Y(
        \z80_core/i_tv80_core/SP16_A [7]) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U949  ( .A(
        \z80_core/i_tv80_core/ts[3] ), .B(\z80_core/i_tv80_core/n1175 ), .Y(
        \z80_core/i_tv80_core/SP16_B [0]) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U948  ( .A(
        \z80_core/i_tv80_core/n78 ), .B(\z80_core/i_tv80_core/n41 ), .Y(
        \z80_core/i_tv80_core/n778 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U947  ( .A1(
        \z80_core/i_tv80_core/n41 ), .A2(\z80_core/i_tv80_core/n1191 ), .B(
        \z80_core/i_tv80_core/n778 ), .Y(\z80_core/i_tv80_core/SP16_B [1]) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U941  ( .A1(
        \z80_core/i_tv80_core/n41 ), .A2(\z80_core/i_tv80_core/n1177 ), .B(
        \z80_core/i_tv80_core/n778 ), .Y(\z80_core/i_tv80_core/SP16_B [9]) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U939  ( .A(\z80_core/rfsh_n ), 
        .B(busak_n), .Y(\z80_core/i_tv80_core/n127 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U931  ( .A1(
        \z80_core/i_tv80_core/n1218 ), .A2(\z80_core/i_tv80_core/n1173 ), .B1(
        \z80_core/i_tv80_core/INT_s ), .B2(\z80_core/rfsh_n ), .Y(
        \z80_core/i_tv80_core/n1222 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U930  ( .A1(n11), .A2(
        \z80_core/i_tv80_core/n1173 ), .B1(\z80_core/rfsh_n ), .B2(
        \z80_core/i_tv80_core/Oldnmi_n ), .Y(\z80_core/i_tv80_core/n1220 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U929  ( .A1(
        \z80_core/i_tv80_core/BusReq_s ), .A2(\z80_core/i_tv80_core/n1173 ), 
        .B(\z80_core/i_tv80_core/n29 ), .Y(\z80_core/i_tv80_core/n531 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U918  ( .A(
        \z80_core/i_tv80_core/n550 ), .B(\z80_core/i_tv80_core/n531 ), .Y(
        \z80_core/i_tv80_core/n658 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U917  ( .A1(
        \z80_core/i_tv80_core/n531 ), .A2(busak_n), .B1(
        \z80_core/i_tv80_core/n648 ), .B2(\z80_core/i_tv80_core/n658 ), .Y(
        \z80_core/i_tv80_core/n770 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U913  ( .A1(
        \z80_core/i_tv80_core/IMode [1]), .A2(\z80_core/i_tv80_core/n721 ), 
        .B1(\z80_core/i_tv80_core/IStatus [1]), .B2(
        \z80_core/i_tv80_core/n704 ), .Y(\z80_core/i_tv80_core/n1216 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U901  ( .A(
        \z80_core/i_tv80_core/n116 ), .B(\z80_core/i_tv80_core/n89 ), .Y(
        \z80_core/i_tv80_core/n609 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U899  ( .A1(
        \z80_core/i_tv80_core/n41 ), .A2(\z80_core/i_tv80_core/n858 ), .B(
        \z80_core/i_tv80_core/n443 ), .Y(\z80_core/i_tv80_core/n461 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U892  ( .A1(
        \z80_core/i_tv80_core/n740 ), .A2(\z80_core/i_tv80_core/n443 ), .B1(
        \z80_core/i_tv80_core/n1175 ), .B2(\z80_core/i_tv80_core/n444 ), .Y(
        \z80_core/i_tv80_core/n767 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U888  ( .A(
        \z80_core/i_tv80_core/n987 ), .B(\z80_core/i_tv80_core/n856 ), .Y(
        \z80_core/i_tv80_core/n752 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U878  ( .A1(
        \z80_core/i_tv80_core/n847 ), .A2(\z80_core/i_tv80_core/n1023 ), .B1(
        \z80_core/i_tv80_core/mcycles [0]), .B2(\z80_core/i_tv80_core/n963 ), 
        .Y(\z80_core/i_tv80_core/n765 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U856  ( .A(
        \z80_core/i_tv80_core/n86 ), .B(\z80_core/i_tv80_core/n93 ), .Y(
        \z80_core/i_tv80_core/n438 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U855  ( .A(
        \z80_core/i_tv80_core/n86 ), .B(\z80_core/i_tv80_core/n232 ), .Y(
        \z80_core/i_tv80_core/n439 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U854  ( .A1(
        \z80_core/i_tv80_core/n606 ), .A2(\z80_core/i_tv80_core/n438 ), .B1(
        \z80_core/i_tv80_core/n740 ), .B2(\z80_core/i_tv80_core/n439 ), .Y(
        \z80_core/i_tv80_core/n748 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U828  ( .A1(
        \z80_core/i_tv80_core/RegBusA_r [8]), .A2(\z80_core/i_tv80_core/n40 ), 
        .B1(\z80_core/i_tv80_core/RegBusA [8]), .B2(\z80_core/i_tv80_core/n29 ), .Y(\z80_core/i_tv80_core/n1210 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U827  ( .A1(
        \z80_core/i_tv80_core/RegBusA_r [9]), .A2(\z80_core/i_tv80_core/n40 ), 
        .B1(\z80_core/i_tv80_core/RegBusA [9]), .B2(\z80_core/i_tv80_core/n29 ), .Y(\z80_core/i_tv80_core/n1209 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U826  ( .A1(
        \z80_core/i_tv80_core/RegBusA_r [10]), .A2(\z80_core/i_tv80_core/n40 ), 
        .B1(\z80_core/i_tv80_core/RegBusA [10]), .B2(
        \z80_core/i_tv80_core/n29 ), .Y(\z80_core/i_tv80_core/n1208 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U825  ( .A1(
        \z80_core/i_tv80_core/RegBusA_r [11]), .A2(\z80_core/i_tv80_core/n40 ), 
        .B1(\z80_core/i_tv80_core/RegBusA [11]), .B2(
        \z80_core/i_tv80_core/n29 ), .Y(\z80_core/i_tv80_core/n1207 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U824  ( .A1(
        \z80_core/i_tv80_core/RegBusA_r [12]), .A2(\z80_core/i_tv80_core/n40 ), 
        .B1(\z80_core/i_tv80_core/RegBusA [12]), .B2(
        \z80_core/i_tv80_core/n29 ), .Y(\z80_core/i_tv80_core/n1206 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U823  ( .A1(
        \z80_core/i_tv80_core/RegBusA_r [13]), .A2(\z80_core/i_tv80_core/n40 ), 
        .B1(\z80_core/i_tv80_core/RegBusA [13]), .B2(
        \z80_core/i_tv80_core/n29 ), .Y(\z80_core/i_tv80_core/n1205 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U822  ( .A1(
        \z80_core/i_tv80_core/RegBusA_r [14]), .A2(\z80_core/i_tv80_core/n40 ), 
        .B1(\z80_core/i_tv80_core/RegBusA [14]), .B2(
        \z80_core/i_tv80_core/n29 ), .Y(\z80_core/i_tv80_core/n1204 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U821  ( .A1(
        \z80_core/i_tv80_core/RegBusA_r [15]), .A2(\z80_core/i_tv80_core/n40 ), 
        .B1(\z80_core/i_tv80_core/RegBusA [15]), .B2(
        \z80_core/i_tv80_core/n29 ), .Y(\z80_core/i_tv80_core/n1203 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U798  ( .A(
        \z80_core/i_tv80_core/n629 ), .B(\z80_core/i_tv80_core/n89 ), .Y(
        \z80_core/i_tv80_core/n575 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U794  ( .A(
        \z80_core/i_tv80_core/ExchangeAF ), .B(\z80_core/i_tv80_core/n89 ), 
        .Y(\z80_core/i_tv80_core/n696 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U779  ( .A(
        \z80_core/i_tv80_core/n321 ), .B(\z80_core/i_tv80_core/n326 ), .Y(
        \z80_core/i_tv80_core/n139 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U778  ( .A(
        \z80_core/i_tv80_core/ExchangeAF ), .B(\z80_core/i_tv80_core/n275 ), 
        .Y(\z80_core/i_tv80_core/n146 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U775  ( .A(
        \z80_core/i_tv80_core/n275 ), .B(\z80_core/i_tv80_core/n915 ), .Y(
        \z80_core/i_tv80_core/n148 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U774  ( .A1(
        \z80_core/i_tv80_core/n146 ), .A2(\z80_core/i_tv80_core/n989 ), .B1(
        \z80_core/i_tv80_core/ACC [7]), .B2(\z80_core/i_tv80_core/n148 ), .Y(
        \z80_core/i_tv80_core/n718 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U771  ( .A(
        \z80_core/i_tv80_core/n896 ), .B(\z80_core/i_tv80_core/n894 ), .Y(
        \z80_core/i_tv80_core/n145 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U765  ( .A1(
        \z80_core/i_tv80_core/I [7]), .A2(\z80_core/i_tv80_core/n711 ), .B1(
        \z80_core/i_tv80_core/ACC [7]), .B2(\z80_core/i_tv80_core/n125 ), .Y(
        \z80_core/i_tv80_core/n1190 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U762  ( .A1(
        \z80_core/i_tv80_core/stop ), .A2(\z80_core/i_tv80_core/n999 ), .B(
        \z80_core/i_tv80_core/n714 ), .Y(\z80_core/i_tv80_core/n115 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U760  ( .A(
        \z80_core/i_tv80_core/I_INRC ), .B(\z80_core/i_tv80_core/n629 ), .Y(
        \z80_core/i_tv80_core/n278 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U758  ( .A(
        \z80_core/i_tv80_core/n710 ), .B(\z80_core/i_tv80_core/n275 ), .Y(
        \z80_core/i_tv80_core/n708 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U755  ( .A(
        \z80_core/i_tv80_core/n113 ), .B(\z80_core/i_tv80_core/n696 ), .Y(
        \z80_core/i_tv80_core/n573 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U748  ( .A(
        \z80_core/i_tv80_core/n710 ), .B(\z80_core/i_tv80_core/n896 ), .Y(
        \z80_core/i_tv80_core/n688 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U744  ( .A1(
        \z80_core/i_tv80_core/n1177 ), .A2(\z80_core/i_tv80_core/n278 ), .B1(
        \z80_core/i_tv80_core/n708 ), .B2(\z80_core/i_tv80_core/n1170 ), .Y(
        \z80_core/i_tv80_core/n707 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U742  ( .A1(
        \z80_core/i_tv80_core/n553 ), .A2(\z80_core/i_tv80_core/n113 ), .B1(
        \z80_core/i_tv80_core/n111 ), .B2(\z80_core/i_tv80_core/n706 ), .Y(
        \z80_core/i_tv80_core/n705 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U741  ( .A1(
        \z80_core/i_tv80_core/F [7]), .A2(\z80_core/i_tv80_core/n679 ), .B1(
        \z80_core/i_tv80_core/n732 ), .B2(\z80_core/i_tv80_core/n705 ), .Y(
        \z80_core/i_tv80_core/n1188 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U740  ( .A1(
        \z80_core/i_tv80_core/IMode [0]), .A2(\z80_core/i_tv80_core/n721 ), 
        .B1(\z80_core/i_tv80_core/IStatus [0]), .B2(
        \z80_core/i_tv80_core/n704 ), .Y(\z80_core/i_tv80_core/n1186 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U739  ( .A1(
        \z80_core/i_tv80_core/Arith16_r ), .A2(\z80_core/i_tv80_core/n40 ), 
        .B1(\z80_core/i_tv80_core/Arith16 ), .B2(\z80_core/i_tv80_core/n29 ), 
        .Y(\z80_core/i_tv80_core/n1184 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U738  ( .A1(
        \z80_core/i_tv80_core/PreserveC_r ), .A2(\z80_core/i_tv80_core/n40 ), 
        .B1(\z80_core/i_tv80_core/PreserveC ), .B2(\z80_core/i_tv80_core/n29 ), 
        .Y(\z80_core/i_tv80_core/n1182 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U737  ( .A1(
        \z80_core/i_tv80_core/RegAddrB_r [1]), .A2(\z80_core/i_tv80_core/n40 ), 
        .B1(\z80_core/i_tv80_core/N983 ), .B2(\z80_core/i_tv80_core/n29 ), .Y(
        \z80_core/i_tv80_core/n1181 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U736  ( .A1(
        \z80_core/i_tv80_core/RegAddrA_r [1]), .A2(\z80_core/i_tv80_core/n40 ), 
        .B1(\z80_core/i_tv80_core/N978 ), .B2(\z80_core/i_tv80_core/n29 ), .Y(
        \z80_core/i_tv80_core/n1180 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U735  ( .A1(
        \z80_core/i_tv80_core/mcycles [0]), .A2(\z80_core/i_tv80_core/n112 ), 
        .B1(\z80_core/i_tv80_core/mcycles_d [0]), .B2(
        \z80_core/i_tv80_core/n29 ), .Y(\z80_core/i_tv80_core/n1178 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U734  ( .A1(
        \z80_core/i_tv80_core/mcycles [1]), .A2(\z80_core/i_tv80_core/n112 ), 
        .B1(\z80_core/i_tv80_core/mcycles_d [1]), .B2(
        \z80_core/i_tv80_core/n29 ), .Y(\z80_core/i_tv80_core/n1176 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U733  ( .A1(
        \z80_core/i_tv80_core/mcycles [2]), .A2(\z80_core/i_tv80_core/n112 ), 
        .B1(\z80_core/i_tv80_core/mcycles_d [2]), .B2(
        \z80_core/i_tv80_core/n29 ), .Y(\z80_core/i_tv80_core/n1174 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U731  ( .A(
        \z80_core/i_tv80_core/n86 ), .B(\z80_core/i_tv80_core/n246 ), .Y(
        \z80_core/i_tv80_core/n449 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U723  ( .A1(
        \z80_core/i_tv80_core/n1191 ), .A2(\z80_core/i_tv80_core/n73 ), .B(
        \z80_core/i_tv80_core/n112 ), .Y(\z80_core/i_tv80_core/n699 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U714  ( .A(
        \z80_core/i_tv80_core/n120 ), .B(\z80_core/i_tv80_core/n915 ), .Y(
        \z80_core/i_tv80_core/n121 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U713  ( .A1(
        \z80_core/i_tv80_core/n915 ), .A2(\z80_core/i_tv80_core/n1168 ), .B(
        \z80_core/i_tv80_core/n121 ), .Y(\z80_core/i_tv80_core/n691 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U712  ( .A1(
        \z80_core/i_tv80_core/n764 ), .A2(\z80_core/i_tv80_core/n691 ), .B1(
        \z80_core/i_tv80_core/F_Out [1]), .B2(\z80_core/i_tv80_core/n364 ), 
        .Y(\z80_core/i_tv80_core/n690 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U709  ( .A1(
        \z80_core/i_tv80_core/F [1]), .A2(\z80_core/i_tv80_core/n266 ), .B(
        \z80_core/i_tv80_core/n689 ), .Y(\z80_core/i_tv80_core/n1169 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U696  ( .A1(
        \z80_core/i_tv80_core/n555 ), .A2(\z80_core/i_tv80_core/n113 ), .B(
        \z80_core/i_tv80_core/n682 ), .Y(\z80_core/i_tv80_core/n681 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U685  ( .A1(\z80_core/rfsh_n ), 
        .A2(\z80_core/i_tv80_core/No_BTR ), .B1(\z80_core/i_tv80_core/n673 ), 
        .B2(\z80_core/i_tv80_core/n1173 ), .Y(\z80_core/i_tv80_core/n1165 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U678  ( .A1(
        \z80_core/i_tv80_core/n668 ), .A2(\z80_core/i_tv80_core/n669 ), .B(
        \z80_core/i_tv80_core/n506 ), .Y(\z80_core/i_tv80_core/n667 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U669  ( .A(
        \z80_core/i_tv80_core/n552 ), .B(\z80_core/i_tv80_core/n647 ), .Y(
        \z80_core/i_tv80_core/n660 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U658  ( .A1(
        \z80_core/i_tv80_core/NMI_s ), .A2(\z80_core/i_tv80_core/n672 ), .B1(
        \z80_core/i_tv80_core/n862 ), .B2(\z80_core/i_tv80_core/n664 ), .Y(
        \z80_core/i_tv80_core/n1161 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U655  ( .A(
        \z80_core/i_tv80_core/n660 ), .B(\z80_core/intcycle_n ), .Y(
        \z80_core/i_tv80_core/n661 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U653  ( .A1(
        \z80_core/i_tv80_core/n658 ), .A2(\z80_core/i_tv80_core/n907 ), .B1(
        \z80_core/i_tv80_core/n591 ), .B2(\z80_core/i_tv80_core/n1173 ), .Y(
        \z80_core/i_tv80_core/n655 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U650  ( .A1(
        \z80_core/i_tv80_core/Halt_FF ), .A2(\z80_core/i_tv80_core/n655 ), 
        .B1(\z80_core/i_tv80_core/n671 ), .B2(\z80_core/i_tv80_core/n657 ), 
        .Y(\z80_core/i_tv80_core/n1157 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U642  ( .A(
        \z80_core/i_tv80_core/Pre_XY_F_M [1]), .B(
        \z80_core/i_tv80_core/Pre_XY_F_M [0]), .Y(\z80_core/i_tv80_core/n650 )
         );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U635  ( .A(
        \z80_core/i_tv80_core/n647 ), .B(\z80_core/i_tv80_core/n771 ), .Y(
        \z80_core/i_tv80_core/n505 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U629  ( .A1(
        \z80_core/i_tv80_core/Pre_XY_F_M [1]), .A2(\z80_core/i_tv80_core/n665 ), .B(\z80_core/i_tv80_core/n645 ), .Y(\z80_core/i_tv80_core/n1151 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U620  ( .A(
        \z80_core/i_tv80_core/mc[5] ), .B(\z80_core/i_tv80_core/n937 ), .Y(
        \z80_core/i_tv80_core/n641 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U617  ( .A(
        \z80_core/i_tv80_core/Prefix [1]), .B(\z80_core/i_tv80_core/Prefix [0]), .Y(\z80_core/i_tv80_core/n620 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U604  ( .A1(
        \z80_core/i_tv80_core/n633 ), .A2(\z80_core/i_tv80_core/mc[5] ), .B(
        \z80_core/i_tv80_core/n509 ), .Y(\z80_core/i_tv80_core/n632 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U598  ( .A(
        \z80_core/i_tv80_core/n662 ), .B(\z80_core/i_tv80_core/n627 ), .Y(
        \z80_core/i_tv80_core/n625 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U597  ( .A(
        \z80_core/i_tv80_core/n760 ), .B(\z80_core/i_tv80_core/n625 ), .Y(
        \z80_core/i_tv80_core/n626 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U596  ( .A1(\z80_core/tstate [1]), 
        .A2(\z80_core/i_tv80_core/n625 ), .B1(\z80_core/i_tv80_core/ts[0] ), 
        .B2(\z80_core/i_tv80_core/n626 ), .Y(\z80_core/i_tv80_core/n1123 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U593  ( .A1(
        \z80_core/i_tv80_core/n656 ), .A2(\z80_core/tstate [1]), .B1(
        \z80_core/i_tv80_core/n651 ), .B2(\z80_core/tstate [2]), .Y(
        \z80_core/i_tv80_core/n1121 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U592  ( .A1(
        \z80_core/i_tv80_core/n656 ), .A2(\z80_core/tstate [2]), .B1(
        \z80_core/i_tv80_core/n651 ), .B2(\z80_core/i_tv80_core/ts[3] ), .Y(
        \z80_core/i_tv80_core/n1119 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U590  ( .A1(
        \z80_core/i_tv80_core/Ap [7]), .A2(\z80_core/i_tv80_core/n35 ), .B1(
        \z80_core/i_tv80_core/ACC [7]), .B2(\z80_core/i_tv80_core/n731 ), .Y(
        \z80_core/i_tv80_core/n1115 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U588  ( .A(
        \z80_core/i_tv80_core/ExchangeRS ), .B(\z80_core/i_tv80_core/n709 ), 
        .Y(\z80_core/i_tv80_core/n624 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U585  ( .A1(
        \z80_core/i_tv80_core/n656 ), .A2(\z80_core/i_tv80_core/ts[4] ), .B1(
        \z80_core/i_tv80_core/n651 ), .B2(\z80_core/i_tv80_core/ts[5] ), .Y(
        \z80_core/i_tv80_core/n1109 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U584  ( .A1(
        \z80_core/i_tv80_core/n656 ), .A2(\z80_core/i_tv80_core/ts[5] ), .B1(
        \z80_core/i_tv80_core/n651 ), .B2(\z80_core/i_tv80_core/ts[6] ), .Y(
        \z80_core/i_tv80_core/n1107 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U583  ( .A1(
        \z80_core/i_tv80_core/Prefix [1]), .A2(\z80_core/i_tv80_core/n939 ), 
        .B(\z80_core/i_tv80_core/n680 ), .Y(\z80_core/i_tv80_core/n618 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U580  ( .A1(
        \z80_core/i_tv80_core/XY_State [0]), .A2(\z80_core/i_tv80_core/n674 ), 
        .B1(\z80_core/i_tv80_core/n621 ), .B2(\z80_core/i_tv80_core/n618 ), 
        .Y(\z80_core/i_tv80_core/n1105 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U578  ( .A1(
        \z80_core/i_tv80_core/XY_State [1]), .A2(\z80_core/i_tv80_core/n674 ), 
        .B1(\z80_core/i_tv80_core/n617 ), .B2(\z80_core/i_tv80_core/n618 ), 
        .Y(\z80_core/i_tv80_core/n1103 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U576  ( .A1(
        \z80_core/i_tv80_core/n236 ), .A2(\z80_core/i_tv80_core/n614 ), .B(
        \z80_core/i_tv80_core/n963 ), .Y(\z80_core/i_tv80_core/n612 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U572  ( .A(
        \z80_core/i_tv80_core/n614 ), .B(\z80_core/i_tv80_core/n929 ), .Y(
        \z80_core/i_tv80_core/n613 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U567  ( .A1(
        \z80_core/i_tv80_core/n963 ), .A2(\z80_core/i_tv80_core/n609 ), .B1(
        \z80_core/i_tv80_core/Prefix [0]), .B2(\z80_core/i_tv80_core/n610 ), 
        .Y(\z80_core/i_tv80_core/n608 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U565  ( .A1(
        \z80_core/i_tv80_core/n703 ), .A2(\z80_core/i_tv80_core/n89 ), .B1(
        \z80_core/i_tv80_core/XY_Ind ), .B2(\z80_core/i_tv80_core/n608 ), .Y(
        \z80_core/i_tv80_core/n1098 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U555  ( .A1(
        \z80_core/i_tv80_core/n651 ), .A2(\z80_core/i_tv80_core/ts[0] ), .B1(
        \z80_core/i_tv80_core/n656 ), .B2(\z80_core/i_tv80_core/ts[6] ), .Y(
        \z80_core/i_tv80_core/n1092 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U553  ( .A1(
        \z80_core/i_tv80_core/Read_To_Acc ), .A2(\z80_core/i_tv80_core/n882 ), 
        .B(\z80_core/i_tv80_core/n112 ), .Y(\z80_core/i_tv80_core/n596 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U552  ( .A(
        \z80_core/i_tv80_core/n760 ), .B(\z80_core/i_tv80_core/n112 ), .Y(
        \z80_core/i_tv80_core/n595 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U545  ( .A(
        \z80_core/i_tv80_core/n112 ), .B(\z80_core/i_tv80_core/n575 ), .Y(
        \z80_core/i_tv80_core/n593 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U537  ( .A(
        \z80_core/i_tv80_core/n1003 ), .B(\z80_core/i_tv80_core/n1173 ), .Y(
        \z80_core/i_tv80_core/n589 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U532  ( .A1(
        \z80_core/i_tv80_core/n146 ), .A2(\z80_core/i_tv80_core/n1007 ), .B1(
        \z80_core/i_tv80_core/ACC [6]), .B2(\z80_core/i_tv80_core/n148 ), .Y(
        \z80_core/i_tv80_core/n582 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U529  ( .A1(
        \z80_core/i_tv80_core/Ap [6]), .A2(\z80_core/i_tv80_core/n35 ), .B1(
        \z80_core/i_tv80_core/ACC [6]), .B2(\z80_core/i_tv80_core/n731 ), .Y(
        \z80_core/i_tv80_core/n1064 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U528  ( .A1(
        \z80_core/i_tv80_core/I [6]), .A2(\z80_core/i_tv80_core/n711 ), .B1(
        \z80_core/i_tv80_core/ACC [6]), .B2(\z80_core/i_tv80_core/n125 ), .Y(
        \z80_core/i_tv80_core/n1062 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U526  ( .A1(
        \z80_core/i_tv80_core/n146 ), .A2(\z80_core/i_tv80_core/n1013 ), .B1(
        \z80_core/i_tv80_core/ACC [1]), .B2(\z80_core/i_tv80_core/n148 ), .Y(
        \z80_core/i_tv80_core/n579 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U522  ( .A1(
        \z80_core/i_tv80_core/Ap [1]), .A2(\z80_core/i_tv80_core/n35 ), .B1(
        \z80_core/i_tv80_core/ACC [1]), .B2(\z80_core/i_tv80_core/n731 ), .Y(
        \z80_core/i_tv80_core/n1058 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U521  ( .A1(
        \z80_core/i_tv80_core/I [1]), .A2(\z80_core/i_tv80_core/n711 ), .B1(
        \z80_core/i_tv80_core/ACC [1]), .B2(\z80_core/i_tv80_core/n125 ), .Y(
        \z80_core/i_tv80_core/n1056 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U519  ( .A1(
        \z80_core/i_tv80_core/n146 ), .A2(\z80_core/i_tv80_core/n1019 ), .B1(
        \z80_core/i_tv80_core/ACC [0]), .B2(\z80_core/i_tv80_core/n148 ), .Y(
        \z80_core/i_tv80_core/n576 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U515  ( .A1(
        \z80_core/i_tv80_core/Ap [0]), .A2(\z80_core/i_tv80_core/n35 ), .B1(
        \z80_core/i_tv80_core/ACC [0]), .B2(\z80_core/i_tv80_core/n731 ), .Y(
        \z80_core/i_tv80_core/n1052 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U514  ( .A1(
        \z80_core/i_tv80_core/I [0]), .A2(\z80_core/i_tv80_core/n711 ), .B1(
        \z80_core/i_tv80_core/ACC [0]), .B2(\z80_core/i_tv80_core/n125 ), .Y(
        \z80_core/i_tv80_core/n1050 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U513  ( .A1(
        \z80_core/i_tv80_core/PreserveC_r ), .A2(\z80_core/i_tv80_core/n913 ), 
        .B1(\z80_core/i_tv80_core/n120 ), .B2(\z80_core/i_tv80_core/n575 ), 
        .Y(\z80_core/i_tv80_core/n574 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U512  ( .A1(
        \z80_core/i_tv80_core/n573 ), .A2(\z80_core/i_tv80_core/n574 ), .B(
        \z80_core/i_tv80_core/n112 ), .Y(\z80_core/i_tv80_core/n566 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U495  ( .A1(
        \z80_core/i_tv80_core/N997 ), .A2(\z80_core/i_tv80_core/n800 ), .B1(
        \z80_core/i_tv80_core/n560 ), .B2(\z80_core/i_tv80_core/n551 ), .Y(
        \z80_core/i_tv80_core/n557 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U494  ( .A1(
        \z80_core/i_tv80_core/IncDecZ ), .A2(\z80_core/i_tv80_core/n715 ), 
        .B1(\z80_core/i_tv80_core/n557 ), .B2(\z80_core/i_tv80_core/n558 ), 
        .Y(\z80_core/i_tv80_core/n1045 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U486  ( .A1(
        \z80_core/i_tv80_core/n536 ), .A2(\z80_core/i_tv80_core/ts[0] ), .B(
        \z80_core/i_tv80_core/n638 ), .Y(\z80_core/i_tv80_core/n543 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U485  ( .A1(m1_n), .A2(
        \z80_core/i_tv80_core/n638 ), .B(\z80_core/i_tv80_core/n543 ), .Y(
        \z80_core/i_tv80_core/n1041 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U476  ( .A1(
        \z80_core/i_tv80_core/IntE ), .A2(\z80_core/i_tv80_core/n642 ), .B1(
        \z80_core/i_tv80_core/n533 ), .B2(\z80_core/i_tv80_core/n534 ), .Y(
        \z80_core/i_tv80_core/n1039 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U473  ( .A(
        \z80_core/i_tv80_core/n527 ), .B(\z80_core/i_tv80_core/n528 ), .Y(
        \z80_core/i_tv80_core/n523 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U472  ( .A1(
        \z80_core/i_tv80_core/n525 ), .A2(\z80_core/i_tv80_core/n526 ), .B(
        \z80_core/i_tv80_core/n523 ), .Y(\z80_core/i_tv80_core/n524 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U471  ( .A1(
        \z80_core/i_tv80_core/IntE_FF2 ), .A2(\z80_core/i_tv80_core/n523 ), 
        .B(\z80_core/i_tv80_core/n524 ), .Y(\z80_core/i_tv80_core/n1037 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U465  ( .A1(
        \z80_core/i_tv80_core/Z16_r ), .A2(\z80_core/i_tv80_core/n112 ), .B1(
        \z80_core/i_tv80_core/n517 ), .B2(\z80_core/i_tv80_core/n29 ), .Y(
        \z80_core/i_tv80_core/n1033 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U460  ( .A1(
        \z80_core/i_tv80_core/BTR_r ), .A2(\z80_core/i_tv80_core/n26 ), .B1(
        \z80_core/i_tv80_core/n503 ), .B2(\z80_core/i_tv80_core/n725 ), .Y(
        \z80_core/i_tv80_core/n1027 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U458  ( .A1(
        \z80_core/i_tv80_core/RegBusC [13]), .A2(\z80_core/i_tv80_core/n93 ), 
        .B1(\z80_core/di_reg [5]), .B2(\z80_core/i_tv80_core/n72 ), .Y(
        \z80_core/i_tv80_core/n502 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U450  ( .A1(
        \z80_core/i_tv80_core/n1183 ), .A2(\z80_core/i_tv80_core/n73 ), .B(
        \z80_core/i_tv80_core/n112 ), .Y(\z80_core/i_tv80_core/n497 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U447  ( .A1(
        \z80_core/i_tv80_core/ts[4] ), .A2(\z80_core/i_tv80_core/n987 ), .B(
        \z80_core/i_tv80_core/n494 ), .Y(\z80_core/i_tv80_core/n490 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U436  ( .A(
        \z80_core/i_tv80_core/n486 ), .B(\z80_core/i_tv80_core/n716 ), .Y(
        \z80_core/i_tv80_core/n297 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U435  ( .A1(
        \z80_core/i_tv80_core/n295 ), .A2(\z80_core/i_tv80_core/n446 ), .B1(
        \z80_core/i_tv80_core/n556 ), .B2(\z80_core/i_tv80_core/n297 ), .Y(
        \z80_core/i_tv80_core/n484 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U432  ( .A1(
        \z80_core/i_tv80_core/n295 ), .A2(\z80_core/i_tv80_core/n419 ), .B1(
        \z80_core/i_tv80_core/n417 ), .B2(\z80_core/i_tv80_core/n297 ), .Y(
        \z80_core/i_tv80_core/n482 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U429  ( .A1(
        \z80_core/i_tv80_core/n295 ), .A2(\z80_core/i_tv80_core/n421 ), .B1(
        \z80_core/i_tv80_core/n400 ), .B2(\z80_core/i_tv80_core/n297 ), .Y(
        \z80_core/i_tv80_core/n480 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U427  ( .A1(
        \z80_core/i_tv80_core/n1042 ), .A2(\z80_core/i_tv80_core/n443 ), .B1(
        \z80_core/i_tv80_core/n1191 ), .B2(\z80_core/i_tv80_core/n444 ), .Y(
        \z80_core/i_tv80_core/n477 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U424  ( .A1(
        \z80_core/i_tv80_core/n1044 ), .A2(\z80_core/i_tv80_core/n443 ), .B1(
        \z80_core/i_tv80_core/n1189 ), .B2(\z80_core/i_tv80_core/n444 ), .Y(
        \z80_core/i_tv80_core/n476 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U412  ( .A1(
        \z80_core/i_tv80_core/n592 ), .A2(\z80_core/i_tv80_core/n438 ), .B1(
        \z80_core/i_tv80_core/n1049 ), .B2(\z80_core/i_tv80_core/n439 ), .Y(
        \z80_core/i_tv80_core/n468 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U405  ( .A1(
        \z80_core/i_tv80_core/n586 ), .A2(\z80_core/i_tv80_core/n438 ), .B1(
        \z80_core/i_tv80_core/n1051 ), .B2(\z80_core/i_tv80_core/n439 ), .Y(
        \z80_core/i_tv80_core/n464 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U402  ( .A1(
        \z80_core/i_tv80_core/n462 ), .A2(\z80_core/i_tv80_core/n71 ), .B1(
        \z80_core/i_tv80_core/SP16 [5]), .B2(\z80_core/i_tv80_core/n463 ), .Y(
        \z80_core/i_tv80_core/n460 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U395  ( .A1(
        \z80_core/i_tv80_core/n295 ), .A2(\z80_core/i_tv80_core/n452 ), .B1(
        \z80_core/i_tv80_core/n555 ), .B2(\z80_core/i_tv80_core/n297 ), .Y(
        \z80_core/i_tv80_core/n451 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U392  ( .A1(
        \z80_core/i_tv80_core/n1059 ), .A2(\z80_core/i_tv80_core/n443 ), .B1(
        \z80_core/i_tv80_core/n1179 ), .B2(\z80_core/i_tv80_core/n444 ), .Y(
        \z80_core/i_tv80_core/n450 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U387  ( .A1(
        \z80_core/i_tv80_core/n295 ), .A2(\z80_core/i_tv80_core/n455 ), .B1(
        \z80_core/i_tv80_core/n553 ), .B2(\z80_core/i_tv80_core/n297 ), .Y(
        \z80_core/i_tv80_core/n445 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U384  ( .A1(
        \z80_core/i_tv80_core/n1065 ), .A2(\z80_core/i_tv80_core/n443 ), .B1(
        \z80_core/i_tv80_core/n1177 ), .B2(\z80_core/i_tv80_core/n444 ), .Y(
        \z80_core/i_tv80_core/n442 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U382  ( .A1(
        \z80_core/i_tv80_core/n570 ), .A2(\z80_core/i_tv80_core/n438 ), .B1(
        \z80_core/i_tv80_core/n1065 ), .B2(\z80_core/i_tv80_core/n439 ), .Y(
        \z80_core/i_tv80_core/n437 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U373  ( .A1(
        \z80_core/i_tv80_core/RegBusC [8]), .A2(\z80_core/i_tv80_core/n93 ), 
        .B1(\z80_core/i_tv80_core/n72 ), .B2(\z80_core/di_reg [0]), .Y(
        \z80_core/i_tv80_core/n430 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U363  ( .A(
        \z80_core/i_tv80_core/n418 ), .B(\z80_core/i_tv80_core/n717 ), .Y(
        \z80_core/i_tv80_core/n161 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U362  ( .A1(
        \z80_core/i_tv80_core/n158 ), .A2(\z80_core/i_tv80_core/n459 ), .B1(
        \z80_core/i_tv80_core/n417 ), .B2(\z80_core/i_tv80_core/n161 ), .Y(
        \z80_core/i_tv80_core/n415 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U360  ( .A(
        \z80_core/i_tv80_core/Set_BusA_To [1]), .B(\z80_core/i_tv80_core/N978 ), .Y(\z80_core/i_tv80_core/n414 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U352  ( .A1(
        \z80_core/i_tv80_core/n136 ), .A2(\z80_core/di_reg [0]), .B1(
        \z80_core/i_tv80_core/n137 ), .B2(\z80_core/i_tv80_core/SP [0]), .Y(
        \z80_core/i_tv80_core/n412 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U346  ( .A1(
        \z80_core/i_tv80_core/n129 ), .A2(\z80_core/i_tv80_core/n1071 ), .B1(
        \z80_core/i_tv80_core/n130 ), .B2(\z80_core/i_tv80_core/n634 ), .Y(
        \z80_core/i_tv80_core/n405 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U342  ( .A1(
        \z80_core/i_tv80_core/RegBusC [9]), .A2(\z80_core/i_tv80_core/n93 ), 
        .B1(\z80_core/di_reg [1]), .B2(\z80_core/i_tv80_core/n72 ), .Y(
        \z80_core/i_tv80_core/n403 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U338  ( .A1(
        \z80_core/i_tv80_core/n158 ), .A2(\z80_core/i_tv80_core/n470 ), .B1(
        \z80_core/i_tv80_core/n400 ), .B2(\z80_core/i_tv80_core/n161 ), .Y(
        \z80_core/i_tv80_core/n398 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U334  ( .A1(
        \z80_core/i_tv80_core/n136 ), .A2(\z80_core/di_reg [1]), .B1(
        \z80_core/i_tv80_core/n137 ), .B2(\z80_core/i_tv80_core/SP [1]), .Y(
        \z80_core/i_tv80_core/n397 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U331  ( .A1(
        \z80_core/i_tv80_core/n129 ), .A2(\z80_core/i_tv80_core/n1079 ), .B1(
        \z80_core/i_tv80_core/n130 ), .B2(\z80_core/i_tv80_core/n631 ), .Y(
        \z80_core/i_tv80_core/n393 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U327  ( .A1(
        \z80_core/i_tv80_core/n158 ), .A2(\z80_core/i_tv80_core/n473 ), .B1(
        \z80_core/i_tv80_core/n356 ), .B2(\z80_core/i_tv80_core/n161 ), .Y(
        \z80_core/i_tv80_core/n390 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U317  ( .A1(
        \z80_core/i_tv80_core/n295 ), .A2(\z80_core/i_tv80_core/n428 ), .B1(
        \z80_core/i_tv80_core/n356 ), .B2(\z80_core/i_tv80_core/n297 ), .Y(
        \z80_core/i_tv80_core/n382 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U314  ( .A1(
        \z80_core/i_tv80_core/n146 ), .A2(\z80_core/i_tv80_core/n1093 ), .B1(
        \z80_core/i_tv80_core/ACC [2]), .B2(\z80_core/i_tv80_core/n148 ), .Y(
        \z80_core/i_tv80_core/n379 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U308  ( .A1(
        \z80_core/i_tv80_core/n136 ), .A2(\z80_core/di_reg [2]), .B1(
        \z80_core/i_tv80_core/SP [2]), .B2(\z80_core/i_tv80_core/n137 ), .Y(
        \z80_core/i_tv80_core/n378 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U305  ( .A1(
        \z80_core/i_tv80_core/n129 ), .A2(\z80_core/i_tv80_core/n1085 ), .B1(
        \z80_core/i_tv80_core/n130 ), .B2(\z80_core/i_tv80_core/n623 ), .Y(
        \z80_core/i_tv80_core/n374 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U303  ( .A1(
        \z80_core/i_tv80_core/Ap [2]), .A2(\z80_core/i_tv80_core/n35 ), .B1(
        \z80_core/i_tv80_core/ACC [2]), .B2(\z80_core/i_tv80_core/n731 ), .Y(
        \z80_core/i_tv80_core/n962 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U302  ( .A1(
        \z80_core/i_tv80_core/I [2]), .A2(\z80_core/i_tv80_core/n711 ), .B1(
        \z80_core/i_tv80_core/ACC [2]), .B2(\z80_core/i_tv80_core/n125 ), .Y(
        \z80_core/i_tv80_core/n960 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U300  ( .A1(
        \z80_core/i_tv80_core/RegBusC [10]), .A2(\z80_core/i_tv80_core/n93 ), 
        .B1(\z80_core/di_reg [2]), .B2(\z80_core/i_tv80_core/n72 ), .Y(
        \z80_core/i_tv80_core/n372 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U287  ( .A1(
        \z80_core/i_tv80_core/F [2]), .A2(\z80_core/i_tv80_core/n354 ), .B(
        \z80_core/i_tv80_core/n355 ), .Y(\z80_core/i_tv80_core/n956 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U283  ( .A1(
        \z80_core/i_tv80_core/n158 ), .A2(\z80_core/i_tv80_core/n478 ), .B1(
        \z80_core/i_tv80_core/n329 ), .B2(\z80_core/i_tv80_core/n161 ), .Y(
        \z80_core/i_tv80_core/n352 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U276  ( .A1(
        \z80_core/i_tv80_core/n73 ), .A2(\z80_core/i_tv80_core/n1187 ), .B(
        \z80_core/i_tv80_core/n112 ), .Y(\z80_core/i_tv80_core/n349 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U273  ( .A1(
        \z80_core/i_tv80_core/n295 ), .A2(\z80_core/i_tv80_core/n432 ), .B1(
        \z80_core/i_tv80_core/n329 ), .B2(\z80_core/i_tv80_core/n297 ), .Y(
        \z80_core/i_tv80_core/n345 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U270  ( .A1(
        \z80_core/i_tv80_core/n146 ), .A2(\z80_core/i_tv80_core/n1118 ), .B1(
        \z80_core/i_tv80_core/ACC [3]), .B2(\z80_core/i_tv80_core/n148 ), .Y(
        \z80_core/i_tv80_core/n342 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U265  ( .A1(\z80_core/di_reg [3]), 
        .A2(\z80_core/i_tv80_core/n136 ), .B1(\z80_core/i_tv80_core/SP [3]), 
        .B2(\z80_core/i_tv80_core/n137 ), .Y(\z80_core/i_tv80_core/n341 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U262  ( .A1(
        \z80_core/i_tv80_core/n129 ), .A2(\z80_core/i_tv80_core/n1110 ), .B1(
        \z80_core/i_tv80_core/n130 ), .B2(\z80_core/i_tv80_core/n622 ), .Y(
        \z80_core/i_tv80_core/n338 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U260  ( .A1(
        \z80_core/i_tv80_core/Ap [3]), .A2(\z80_core/i_tv80_core/n35 ), .B1(
        \z80_core/i_tv80_core/ACC [3]), .B2(\z80_core/i_tv80_core/n731 ), .Y(
        \z80_core/i_tv80_core/n942 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U259  ( .A1(
        \z80_core/i_tv80_core/I [3]), .A2(\z80_core/i_tv80_core/n711 ), .B1(
        \z80_core/i_tv80_core/ACC [3]), .B2(\z80_core/i_tv80_core/n125 ), .Y(
        \z80_core/i_tv80_core/n940 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U257  ( .A1(
        \z80_core/i_tv80_core/RegBusC [11]), .A2(\z80_core/i_tv80_core/n93 ), 
        .B1(\z80_core/di_reg [3]), .B2(\z80_core/i_tv80_core/n72 ), .Y(
        \z80_core/i_tv80_core/n336 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U248  ( .A1(
        \z80_core/i_tv80_core/F [3]), .A2(\z80_core/i_tv80_core/n108 ), .B(
        \z80_core/i_tv80_core/n327 ), .Y(\z80_core/i_tv80_core/n936 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U247  ( .A1(
        \z80_core/i_tv80_core/Fp [3]), .A2(\z80_core/i_tv80_core/n35 ), .B1(
        \z80_core/i_tv80_core/F [3]), .B2(\z80_core/i_tv80_core/n731 ), .Y(
        \z80_core/i_tv80_core/n934 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U238  ( .A1(
        \z80_core/i_tv80_core/BusB [7]), .A2(\z80_core/i_tv80_core/n55 ), .B1(
        \z80_core/i_tv80_core/BusB [3]), .B2(\z80_core/i_tv80_core/n56 ), .Y(
        \z80_core/i_tv80_core/n319 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U234  ( .A1(
        \z80_core/i_tv80_core/BusB [3]), .A2(\z80_core/i_tv80_core/n55 ), .B1(
        \z80_core/i_tv80_core/BusA [3]), .B2(\z80_core/i_tv80_core/n56 ), .Y(
        \z80_core/i_tv80_core/n315 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U228  ( .A1(
        \z80_core/i_tv80_core/n158 ), .A2(\z80_core/i_tv80_core/n481 ), .B1(
        \z80_core/i_tv80_core/n559 ), .B2(\z80_core/i_tv80_core/n161 ), .Y(
        \z80_core/i_tv80_core/n310 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U221  ( .A1(
        \z80_core/i_tv80_core/n73 ), .A2(\z80_core/i_tv80_core/n1185 ), .B(
        \z80_core/i_tv80_core/n112 ), .Y(\z80_core/i_tv80_core/n307 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U219  ( .A1(
        \z80_core/i_tv80_core/BusB [0]), .A2(\z80_core/i_tv80_core/n55 ), .B1(
        \z80_core/i_tv80_core/BusA [0]), .B2(\z80_core/i_tv80_core/n56 ), .Y(
        \z80_core/i_tv80_core/n304 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U215  ( .A1(
        \z80_core/i_tv80_core/BusB [4]), .A2(\z80_core/i_tv80_core/n55 ), .B1(
        \z80_core/i_tv80_core/BusB [0]), .B2(\z80_core/i_tv80_core/n56 ), .Y(
        \z80_core/i_tv80_core/n300 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U211  ( .A1(
        \z80_core/i_tv80_core/n295 ), .A2(\z80_core/i_tv80_core/n434 ), .B1(
        \z80_core/i_tv80_core/n559 ), .B2(\z80_core/i_tv80_core/n297 ), .Y(
        \z80_core/i_tv80_core/n294 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U208  ( .A1(
        \z80_core/i_tv80_core/n146 ), .A2(\z80_core/i_tv80_core/n1136 ), .B1(
        \z80_core/i_tv80_core/ACC [4]), .B2(\z80_core/i_tv80_core/n148 ), .Y(
        \z80_core/i_tv80_core/n289 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U203  ( .A1(\z80_core/di_reg [4]), 
        .A2(\z80_core/i_tv80_core/n136 ), .B1(\z80_core/i_tv80_core/SP [4]), 
        .B2(\z80_core/i_tv80_core/n137 ), .Y(\z80_core/i_tv80_core/n287 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U200  ( .A1(
        \z80_core/i_tv80_core/n129 ), .A2(\z80_core/i_tv80_core/n1128 ), .B1(
        \z80_core/i_tv80_core/n130 ), .B2(\z80_core/i_tv80_core/n619 ), .Y(
        \z80_core/i_tv80_core/n283 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U198  ( .A1(
        \z80_core/i_tv80_core/Ap [4]), .A2(\z80_core/i_tv80_core/n35 ), .B1(
        \z80_core/i_tv80_core/ACC [4]), .B2(\z80_core/i_tv80_core/n731 ), .Y(
        \z80_core/i_tv80_core/n914 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U197  ( .A1(
        \z80_core/i_tv80_core/I [4]), .A2(\z80_core/i_tv80_core/n711 ), .B1(
        \z80_core/i_tv80_core/ACC [4]), .B2(\z80_core/i_tv80_core/n125 ), .Y(
        \z80_core/i_tv80_core/n912 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U195  ( .A1(
        \z80_core/i_tv80_core/RegBusC [12]), .A2(\z80_core/i_tv80_core/n93 ), 
        .B1(\z80_core/di_reg [4]), .B2(\z80_core/i_tv80_core/n72 ), .Y(
        \z80_core/i_tv80_core/n281 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U188  ( .A1(
        \z80_core/i_tv80_core/F_Out [4]), .A2(\z80_core/i_tv80_core/n913 ), 
        .B1(\z80_core/i_tv80_core/n899 ), .B2(\z80_core/i_tv80_core/n115 ), 
        .Y(\z80_core/i_tv80_core/n269 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U186  ( .A1(
        \z80_core/i_tv80_core/F [4]), .A2(\z80_core/i_tv80_core/n266 ), .B(
        \z80_core/i_tv80_core/n267 ), .Y(\z80_core/i_tv80_core/n908 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U185  ( .A1(
        \z80_core/i_tv80_core/Fp [4]), .A2(\z80_core/i_tv80_core/n35 ), .B1(
        \z80_core/i_tv80_core/F [4]), .B2(\z80_core/i_tv80_core/n731 ), .Y(
        \z80_core/i_tv80_core/n906 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U182  ( .A1(
        \z80_core/i_tv80_core/n158 ), .A2(\z80_core/i_tv80_core/n485 ), .B1(
        \z80_core/i_tv80_core/n556 ), .B2(\z80_core/i_tv80_core/n161 ), .Y(
        \z80_core/i_tv80_core/n264 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U178  ( .A1(
        \z80_core/i_tv80_core/n158 ), .A2(\z80_core/i_tv80_core/n491 ), .B1(
        \z80_core/i_tv80_core/n555 ), .B2(\z80_core/i_tv80_core/n161 ), .Y(
        \z80_core/i_tv80_core/n261 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U174  ( .A1(
        \z80_core/i_tv80_core/n136 ), .A2(\z80_core/di_reg [6]), .B1(
        \z80_core/i_tv80_core/n137 ), .B2(\z80_core/i_tv80_core/SP [6]), .Y(
        \z80_core/i_tv80_core/n260 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U170  ( .A1(
        \z80_core/i_tv80_core/n1148 ), .A2(\z80_core/i_tv80_core/n129 ), .B1(
        \z80_core/i_tv80_core/n130 ), .B2(\z80_core/i_tv80_core/n611 ), .Y(
        \z80_core/i_tv80_core/n256 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U162  ( .A(
        \z80_core/i_tv80_core/n246 ), .B(\z80_core/i_tv80_core/n26 ), .Y(
        \z80_core/i_tv80_core/n45 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U157  ( .A1(\z80_core/di_reg [2]), 
        .A2(\z80_core/i_tv80_core/n31 ), .B1(\z80_core/i_tv80_core/N303 ), 
        .B2(\z80_core/i_tv80_core/n99 ), .Y(\z80_core/i_tv80_core/n244 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U150  ( .A1(
        \z80_core/i_tv80_core/n26 ), .A2(\z80_core/i_tv80_core/n93 ), .B1(
        \z80_core/i_tv80_core/n33 ), .B2(\z80_core/i_tv80_core/n729 ), .Y(
        \z80_core/i_tv80_core/n14 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U146  ( .A1(
        \z80_core/i_tv80_core/n232 ), .A2(\z80_core/i_tv80_core/n26 ), .B1(
        \z80_core/i_tv80_core/n233 ), .B2(\z80_core/i_tv80_core/n729 ), .Y(
        \z80_core/i_tv80_core/n12 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U144  ( .A1(
        \z80_core/i_tv80_core/TmpAddr [2]), .A2(\z80_core/i_tv80_core/n726 ), 
        .B1(wbm_adr_o[2]), .B2(\z80_core/i_tv80_core/n725 ), .Y(
        \z80_core/i_tv80_core/n231 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U139  ( .A1(
        \z80_core/i_tv80_core/N304 ), .A2(\z80_core/i_tv80_core/n99 ), .B1(
        \z80_core/i_tv80_core/PC [3]), .B2(\z80_core/i_tv80_core/n727 ), .Y(
        \z80_core/i_tv80_core/n226 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U137  ( .A1(
        \z80_core/i_tv80_core/n12 ), .A2(\z80_core/i_tv80_core/n1049 ), .B1(
        \z80_core/i_tv80_core/n14 ), .B2(\z80_core/i_tv80_core/n592 ), .Y(
        \z80_core/i_tv80_core/n221 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U135  ( .A1(
        \z80_core/i_tv80_core/N305 ), .A2(\z80_core/i_tv80_core/n99 ), .B1(
        \z80_core/i_tv80_core/PC [4]), .B2(\z80_core/i_tv80_core/n727 ), .Y(
        \z80_core/i_tv80_core/n219 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U133  ( .A1(
        \z80_core/i_tv80_core/n12 ), .A2(\z80_core/i_tv80_core/n1051 ), .B1(
        \z80_core/i_tv80_core/n14 ), .B2(\z80_core/i_tv80_core/n586 ), .Y(
        \z80_core/i_tv80_core/n214 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U131  ( .A1(\z80_core/di_reg [5]), 
        .A2(\z80_core/i_tv80_core/n31 ), .B1(\z80_core/i_tv80_core/N306 ), 
        .B2(\z80_core/i_tv80_core/n99 ), .Y(\z80_core/i_tv80_core/n212 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U128  ( .A1(
        \z80_core/i_tv80_core/TmpAddr [5]), .A2(\z80_core/i_tv80_core/n726 ), 
        .B1(wbm_adr_o[5]), .B2(\z80_core/i_tv80_core/n725 ), .Y(
        \z80_core/i_tv80_core/n210 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U125  ( .A1(\z80_core/di_reg [6]), 
        .A2(\z80_core/i_tv80_core/n31 ), .B1(\z80_core/i_tv80_core/N307 ), 
        .B2(\z80_core/i_tv80_core/n99 ), .Y(\z80_core/i_tv80_core/n205 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U122  ( .A1(
        \z80_core/i_tv80_core/TmpAddr [6]), .A2(\z80_core/i_tv80_core/n726 ), 
        .B1(wbm_adr_o[6]), .B2(\z80_core/i_tv80_core/n725 ), .Y(
        \z80_core/i_tv80_core/n203 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U119  ( .A1(
        \z80_core/i_tv80_core/N308 ), .A2(\z80_core/i_tv80_core/n99 ), .B1(
        \z80_core/i_tv80_core/PC [7]), .B2(\z80_core/i_tv80_core/n727 ), .Y(
        \z80_core/i_tv80_core/n198 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U117  ( .A1(
        \z80_core/i_tv80_core/n12 ), .A2(\z80_core/i_tv80_core/n1065 ), .B1(
        \z80_core/i_tv80_core/n14 ), .B2(\z80_core/i_tv80_core/n570 ), .Y(
        \z80_core/i_tv80_core/n193 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U114  ( .A1(
        \z80_core/i_tv80_core/ACC [0]), .A2(\z80_core/i_tv80_core/n31 ), .B1(
        \z80_core/i_tv80_core/N309 ), .B2(\z80_core/i_tv80_core/n99 ), .Y(
        \z80_core/i_tv80_core/n191 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U109  ( .A1(
        \z80_core/i_tv80_core/ACC [1]), .A2(\z80_core/i_tv80_core/n31 ), .B1(
        \z80_core/i_tv80_core/N310 ), .B2(\z80_core/i_tv80_core/n99 ), .Y(
        \z80_core/i_tv80_core/n185 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U104  ( .A1(
        \z80_core/i_tv80_core/ACC [2]), .A2(\z80_core/i_tv80_core/n31 ), .B1(
        \z80_core/i_tv80_core/N311 ), .B2(\z80_core/i_tv80_core/n99 ), .Y(
        \z80_core/i_tv80_core/n179 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U99  ( .A1(
        \z80_core/i_tv80_core/ACC [3]), .A2(\z80_core/i_tv80_core/n31 ), .B1(
        \z80_core/i_tv80_core/N312 ), .B2(\z80_core/i_tv80_core/n99 ), .Y(
        \z80_core/i_tv80_core/n173 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U94  ( .A1(
        \z80_core/i_tv80_core/ACC [4]), .A2(\z80_core/i_tv80_core/n31 ), .B1(
        \z80_core/i_tv80_core/N313 ), .B2(\z80_core/i_tv80_core/n99 ), .Y(
        \z80_core/i_tv80_core/n167 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U89  ( .A1(
        \z80_core/i_tv80_core/n158 ), .A2(\z80_core/i_tv80_core/n493 ), .B1(
        \z80_core/i_tv80_core/n553 ), .B2(\z80_core/i_tv80_core/n161 ), .Y(
        \z80_core/i_tv80_core/n157 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U85  ( .A1(
        \z80_core/i_tv80_core/n136 ), .A2(\z80_core/di_reg [7]), .B1(
        \z80_core/i_tv80_core/SP [7]), .B2(\z80_core/i_tv80_core/n137 ), .Y(
        \z80_core/i_tv80_core/n154 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U82  ( .A1(
        \z80_core/i_tv80_core/n1152 ), .A2(\z80_core/i_tv80_core/n129 ), .B1(
        \z80_core/i_tv80_core/n130 ), .B2(\z80_core/i_tv80_core/n607 ), .Y(
        \z80_core/i_tv80_core/n150 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U79  ( .A1(
        \z80_core/i_tv80_core/n146 ), .A2(\z80_core/i_tv80_core/n1156 ), .B1(
        \z80_core/i_tv80_core/ACC [5]), .B2(\z80_core/i_tv80_core/n148 ), .Y(
        \z80_core/i_tv80_core/n140 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U74  ( .A1(
        \z80_core/i_tv80_core/n136 ), .A2(\z80_core/di_reg [5]), .B1(
        \z80_core/i_tv80_core/SP [5]), .B2(\z80_core/i_tv80_core/n137 ), .Y(
        \z80_core/i_tv80_core/n135 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U71  ( .A1(
        \z80_core/i_tv80_core/n1144 ), .A2(\z80_core/i_tv80_core/n129 ), .B1(
        \z80_core/i_tv80_core/n130 ), .B2(\z80_core/i_tv80_core/n616 ), .Y(
        \z80_core/i_tv80_core/n128 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U69  ( .A1(
        \z80_core/i_tv80_core/Ap [5]), .A2(\z80_core/i_tv80_core/n35 ), .B1(
        \z80_core/i_tv80_core/ACC [5]), .B2(\z80_core/i_tv80_core/n731 ), .Y(
        \z80_core/i_tv80_core/n865 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U68  ( .A1(
        \z80_core/i_tv80_core/I [5]), .A2(\z80_core/i_tv80_core/n711 ), .B1(
        \z80_core/i_tv80_core/ACC [5]), .B2(\z80_core/i_tv80_core/n125 ), .Y(
        \z80_core/i_tv80_core/n863 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/U63  ( .A1(
        \z80_core/i_tv80_core/F [5]), .A2(\z80_core/i_tv80_core/n108 ), .B(
        \z80_core/i_tv80_core/n109 ), .Y(\z80_core/i_tv80_core/n861 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U62  ( .A1(
        \z80_core/i_tv80_core/Fp [5]), .A2(\z80_core/i_tv80_core/n35 ), .B1(
        \z80_core/i_tv80_core/F [5]), .B2(\z80_core/i_tv80_core/n731 ), .Y(
        \z80_core/i_tv80_core/n859 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U60  ( .A1(
        \z80_core/i_tv80_core/ACC [5]), .A2(\z80_core/i_tv80_core/n31 ), .B1(
        \z80_core/i_tv80_core/N314 ), .B2(\z80_core/i_tv80_core/n99 ), .Y(
        \z80_core/i_tv80_core/n107 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U55  ( .A1(
        \z80_core/i_tv80_core/RegBusC [14]), .A2(\z80_core/i_tv80_core/n93 ), 
        .B1(\z80_core/di_reg [6]), .B2(\z80_core/i_tv80_core/n72 ), .Y(
        \z80_core/i_tv80_core/n101 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U51  ( .A1(
        \z80_core/i_tv80_core/ACC [6]), .A2(\z80_core/i_tv80_core/n31 ), .B1(
        \z80_core/i_tv80_core/N315 ), .B2(\z80_core/i_tv80_core/n99 ), .Y(
        \z80_core/i_tv80_core/n98 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U46  ( .A1(
        \z80_core/i_tv80_core/RegBusC [15]), .A2(\z80_core/i_tv80_core/n93 ), 
        .B1(\z80_core/i_tv80_core/n72 ), .B2(\z80_core/di_reg [7]), .Y(
        \z80_core/i_tv80_core/n92 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U37  ( .A1(
        \z80_core/i_tv80_core/BusB [2]), .A2(\z80_core/i_tv80_core/n55 ), .B1(
        \z80_core/i_tv80_core/BusA [2]), .B2(\z80_core/i_tv80_core/n56 ), .Y(
        \z80_core/i_tv80_core/n68 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U33  ( .A1(
        \z80_core/i_tv80_core/BusB [6]), .A2(\z80_core/i_tv80_core/n55 ), .B1(
        \z80_core/i_tv80_core/BusB [2]), .B2(\z80_core/i_tv80_core/n56 ), .Y(
        \z80_core/i_tv80_core/n64 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U30  ( .A1(
        \z80_core/i_tv80_core/Fp [1]), .A2(\z80_core/i_tv80_core/n35 ), .B1(
        \z80_core/i_tv80_core/F [1]), .B2(\z80_core/i_tv80_core/n731 ), .Y(
        \z80_core/i_tv80_core/n844 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U28  ( .A1(
        \z80_core/i_tv80_core/BusB [5]), .A2(\z80_core/i_tv80_core/n55 ), .B1(
        \z80_core/i_tv80_core/n56 ), .B2(\z80_core/i_tv80_core/BusB [1]), .Y(
        \z80_core/i_tv80_core/n60 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U25  ( .A1(
        \z80_core/i_tv80_core/n55 ), .A2(\z80_core/i_tv80_core/BusB [1]), .B1(
        \z80_core/i_tv80_core/BusA [1]), .B2(\z80_core/i_tv80_core/n56 ), .Y(
        \z80_core/i_tv80_core/n53 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U22  ( .A1(\z80_core/di_reg [1]), 
        .A2(\z80_core/i_tv80_core/n31 ), .B1(\z80_core/i_tv80_core/N302 ), 
        .B2(\z80_core/i_tv80_core/n99 ), .Y(\z80_core/i_tv80_core/n46 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U19  ( .A1(
        \z80_core/i_tv80_core/TmpAddr [1]), .A2(\z80_core/i_tv80_core/n726 ), 
        .B1(wbm_adr_o[1]), .B2(\z80_core/i_tv80_core/n725 ), .Y(
        \z80_core/i_tv80_core/n42 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U10  ( .A1(
        \z80_core/i_tv80_core/ACC [7]), .A2(\z80_core/i_tv80_core/n31 ), .B1(
        \z80_core/i_tv80_core/N316 ), .B2(\z80_core/i_tv80_core/n99 ), .Y(
        \z80_core/i_tv80_core/n30 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U6  ( .A1(
        \z80_core/i_tv80_core/N301 ), .A2(\z80_core/i_tv80_core/n99 ), .B1(
        \z80_core/i_tv80_core/PC [0]), .B2(\z80_core/i_tv80_core/n727 ), .Y(
        \z80_core/i_tv80_core/n20 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/U4  ( .A1(
        \z80_core/i_tv80_core/n12 ), .A2(\z80_core/i_tv80_core/n740 ), .B1(
        \z80_core/i_tv80_core/n14 ), .B2(\z80_core/i_tv80_core/n606 ), .Y(
        \z80_core/i_tv80_core/n11 ) );
  AOI32xp33_ASAP7_75t_L \z80_core/i_tv80_core/U1069  ( .A1(
        \z80_core/i_tv80_core/n935 ), .A2(\z80_core/i_tv80_core/n823 ), .A3(
        \z80_core/i_tv80_core/RegAddrA_r [2]), .B1(
        \z80_core/i_tv80_core/XY_State [1]), .B2(\z80_core/i_tv80_core/n817 ), 
        .Y(\z80_core/i_tv80_core/n821 ) );
  A2O1A1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/U1068  ( .A1(
        \z80_core/i_tv80_core/n784 ), .A2(\z80_core/i_tv80_core/n823 ), .B(
        \z80_core/i_tv80_core/n833 ), .C(\z80_core/i_tv80_core/Alternate ), 
        .Y(\z80_core/i_tv80_core/n822 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/U1065  ( .A(
        \z80_core/i_tv80_core/n819 ), .B(\z80_core/i_tv80_core/RegAddrB_r [1]), 
        .Y(\z80_core/i_tv80_core/RegAddrB [1]) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/U1064  ( .A1(
        \z80_core/i_tv80_core/n819 ), .A2(\z80_core/i_tv80_core/RegAddrB_r [2]), .B1(\z80_core/i_tv80_core/Alternate ), .B2(\z80_core/i_tv80_core/n933 ), .Y(
        \z80_core/i_tv80_core/RegAddrB [2]) );
  OAI31xp33_ASAP7_75t_L \z80_core/i_tv80_core/U1062  ( .A1(
        \z80_core/i_tv80_core/n830 ), .A2(\z80_core/mcycle[0] ), .A3(
        \z80_core/i_tv80_core/n985 ), .B(\z80_core/i_tv80_core/n818 ), .Y(
        \z80_core/i_tv80_core/n816 ) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/U1056  ( .A1(
        \z80_core/i_tv80_core/n802 ), .A2(\z80_core/di_reg [0]), .B1(
        \z80_core/i_tv80_core/ALU_Q [0]), .B2(\z80_core/i_tv80_core/n803 ), 
        .Y(\z80_core/i_tv80_core/n815 ) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/U1053  ( .A1(
        \z80_core/i_tv80_core/ID16 [8]), .A2(\z80_core/i_tv80_core/n791 ), 
        .B1(\z80_core/i_tv80_core/n790 ), .B2(\z80_core/i_tv80_core/n743 ), 
        .Y(\z80_core/i_tv80_core/n814 ) );
  AOI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U1051  ( .A1(
        \z80_core/i_tv80_core/BusB [1]), .A2(\z80_core/i_tv80_core/ExchangeRp ), .B1(\z80_core/di_reg [1]), .B2(\z80_core/i_tv80_core/n802 ), .C1(
        \z80_core/i_tv80_core/n803 ), .C2(\z80_core/i_tv80_core/ALU_Q [1]), 
        .Y(\z80_core/i_tv80_core/n400 ) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/U1049  ( .A1(
        \z80_core/i_tv80_core/n790 ), .A2(\z80_core/i_tv80_core/n564 ), .B1(
        \z80_core/i_tv80_core/ID16 [9]), .B2(\z80_core/i_tv80_core/n791 ), .Y(
        \z80_core/i_tv80_core/n813 ) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/U1047  ( .A1(\z80_core/di_reg [2]), 
        .A2(\z80_core/i_tv80_core/n802 ), .B1(\z80_core/i_tv80_core/ALU_Q [2]), 
        .B2(\z80_core/i_tv80_core/n803 ), .Y(\z80_core/i_tv80_core/n812 ) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/U1044  ( .A1(
        \z80_core/i_tv80_core/n790 ), .A2(\z80_core/i_tv80_core/n563 ), .B1(
        \z80_core/i_tv80_core/ID16 [10]), .B2(\z80_core/i_tv80_core/n791 ), 
        .Y(\z80_core/i_tv80_core/n811 ) );
  AOI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U1042  ( .A1(
        \z80_core/i_tv80_core/ExchangeRp ), .A2(\z80_core/i_tv80_core/BusB [3]), .B1(\z80_core/i_tv80_core/n802 ), .B2(\z80_core/di_reg [3]), .C1(
        \z80_core/i_tv80_core/n803 ), .C2(\z80_core/i_tv80_core/ALU_Q [3]), 
        .Y(\z80_core/i_tv80_core/n329 ) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/U1040  ( .A1(
        \z80_core/i_tv80_core/n790 ), .A2(\z80_core/i_tv80_core/n561 ), .B1(
        \z80_core/i_tv80_core/ID16 [11]), .B2(\z80_core/i_tv80_core/n791 ), 
        .Y(\z80_core/i_tv80_core/n810 ) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/U1034  ( .A1(
        \z80_core/i_tv80_core/n790 ), .A2(\z80_core/i_tv80_core/n288 ), .B1(
        \z80_core/i_tv80_core/ID16 [12]), .B2(\z80_core/i_tv80_core/n791 ), 
        .Y(\z80_core/i_tv80_core/n808 ) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/U1029  ( .A1(
        \z80_core/i_tv80_core/n790 ), .A2(\z80_core/i_tv80_core/n57 ), .B1(
        \z80_core/i_tv80_core/ID16 [13]), .B2(\z80_core/i_tv80_core/n791 ), 
        .Y(\z80_core/i_tv80_core/n806 ) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/U1024  ( .A1(
        \z80_core/i_tv80_core/n790 ), .A2(\z80_core/i_tv80_core/n61 ), .B1(
        \z80_core/i_tv80_core/ID16 [14]), .B2(\z80_core/i_tv80_core/n791 ), 
        .Y(\z80_core/i_tv80_core/n804 ) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/U1019  ( .A1(
        \z80_core/i_tv80_core/n790 ), .A2(\z80_core/i_tv80_core/n316 ), .B1(
        \z80_core/i_tv80_core/ID16 [15]), .B2(\z80_core/i_tv80_core/n791 ), 
        .Y(\z80_core/i_tv80_core/n799 ) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/U1017  ( .A1(
        \z80_core/i_tv80_core/ID16 [0]), .A2(\z80_core/i_tv80_core/n791 ), 
        .B1(\z80_core/i_tv80_core/n790 ), .B2(\z80_core/i_tv80_core/n743 ), 
        .Y(\z80_core/i_tv80_core/n798 ) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/U1015  ( .A1(
        \z80_core/i_tv80_core/n790 ), .A2(\z80_core/i_tv80_core/n564 ), .B1(
        \z80_core/i_tv80_core/ID16 [1]), .B2(\z80_core/i_tv80_core/n791 ), .Y(
        \z80_core/i_tv80_core/n797 ) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/U1013  ( .A1(
        \z80_core/i_tv80_core/n790 ), .A2(\z80_core/i_tv80_core/n563 ), .B1(
        \z80_core/i_tv80_core/ID16 [2]), .B2(\z80_core/i_tv80_core/n791 ), .Y(
        \z80_core/i_tv80_core/n796 ) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/U1011  ( .A1(
        \z80_core/i_tv80_core/n790 ), .A2(\z80_core/i_tv80_core/n561 ), .B1(
        \z80_core/i_tv80_core/ID16 [3]), .B2(\z80_core/i_tv80_core/n791 ), .Y(
        \z80_core/i_tv80_core/n795 ) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/U1009  ( .A1(
        \z80_core/i_tv80_core/n790 ), .A2(\z80_core/i_tv80_core/n288 ), .B1(
        \z80_core/i_tv80_core/ID16 [4]), .B2(\z80_core/i_tv80_core/n791 ), .Y(
        \z80_core/i_tv80_core/n794 ) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/U1007  ( .A1(
        \z80_core/i_tv80_core/n790 ), .A2(\z80_core/i_tv80_core/n57 ), .B1(
        \z80_core/i_tv80_core/ID16 [5]), .B2(\z80_core/i_tv80_core/n791 ), .Y(
        \z80_core/i_tv80_core/n793 ) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/U1005  ( .A1(
        \z80_core/i_tv80_core/n790 ), .A2(\z80_core/i_tv80_core/n61 ), .B1(
        \z80_core/i_tv80_core/ID16 [6]), .B2(\z80_core/i_tv80_core/n791 ), .Y(
        \z80_core/i_tv80_core/n792 ) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/U1003  ( .A1(
        \z80_core/i_tv80_core/n790 ), .A2(\z80_core/i_tv80_core/n316 ), .B1(
        \z80_core/i_tv80_core/ID16 [7]), .B2(\z80_core/i_tv80_core/n791 ), .Y(
        \z80_core/i_tv80_core/n789 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/U995  ( .A(\z80_core/tstate [1]), 
        .B(\z80_core/i_tv80_core/n1003 ), .Y(\z80_core/i_tv80_core/n324 ) );
  A2O1A1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/U991  ( .A1(
        \z80_core/i_tv80_core/n324 ), .A2(\z80_core/i_tv80_core/n999 ), .B(
        \z80_core/i_tv80_core/n785 ), .C(
        \z80_core/i_tv80_core/Read_To_Reg_r [4]), .Y(
        \z80_core/i_tv80_core/n325 ) );
  OAI31xp33_ASAP7_75t_L \z80_core/i_tv80_core/U984  ( .A1(
        \z80_core/i_tv80_core/n782 ), .A2(\z80_core/i_tv80_core/n995 ), .A3(
        \z80_core/i_tv80_core/n325 ), .B(\z80_core/i_tv80_core/n780 ), .Y(
        \z80_core/i_tv80_core/RegWEH ) );
  OAI31xp33_ASAP7_75t_L \z80_core/i_tv80_core/U982  ( .A1(
        \z80_core/i_tv80_core/n779 ), .A2(\z80_core/i_tv80_core/n325 ), .A3(
        \z80_core/i_tv80_core/n997 ), .B(\z80_core/i_tv80_core/n780 ), .Y(
        \z80_core/i_tv80_core/RegWEL ) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/U978  ( .A1(
        \z80_core/i_tv80_core/n41 ), .A2(\z80_core/i_tv80_core/SP [10]), .B1(
        \z80_core/i_tv80_core/ts[3] ), .B2(\z80_core/i_tv80_core/RegBusC [10]), 
        .Y(\z80_core/i_tv80_core/SP16_A [10]) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/U977  ( .A1(
        \z80_core/i_tv80_core/n41 ), .A2(\z80_core/i_tv80_core/SP [11]), .B1(
        \z80_core/i_tv80_core/ts[3] ), .B2(\z80_core/i_tv80_core/RegBusC [11]), 
        .Y(\z80_core/i_tv80_core/SP16_A [11]) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/U976  ( .A1(
        \z80_core/i_tv80_core/n41 ), .A2(\z80_core/i_tv80_core/SP [12]), .B1(
        \z80_core/i_tv80_core/ts[3] ), .B2(\z80_core/i_tv80_core/RegBusC [12]), 
        .Y(\z80_core/i_tv80_core/SP16_A [12]) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/U975  ( .A1(
        \z80_core/i_tv80_core/n41 ), .A2(\z80_core/i_tv80_core/SP [13]), .B1(
        \z80_core/i_tv80_core/ts[3] ), .B2(\z80_core/i_tv80_core/RegBusC [13]), 
        .Y(\z80_core/i_tv80_core/SP16_A [13]) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/U974  ( .A1(
        \z80_core/i_tv80_core/n41 ), .A2(\z80_core/i_tv80_core/SP [14]), .B1(
        \z80_core/i_tv80_core/ts[3] ), .B2(\z80_core/i_tv80_core/RegBusC [14]), 
        .Y(\z80_core/i_tv80_core/SP16_A [14]) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/U973  ( .A1(
        \z80_core/i_tv80_core/n41 ), .A2(\z80_core/i_tv80_core/SP [15]), .B1(
        \z80_core/i_tv80_core/ts[3] ), .B2(\z80_core/i_tv80_core/RegBusC [15]), 
        .Y(\z80_core/i_tv80_core/SP16_A [15]) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/U951  ( .A1(
        \z80_core/i_tv80_core/n41 ), .A2(\z80_core/i_tv80_core/SP [8]), .B1(
        \z80_core/i_tv80_core/ts[3] ), .B2(\z80_core/i_tv80_core/RegBusC [8]), 
        .Y(\z80_core/i_tv80_core/SP16_A [8]) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/U950  ( .A1(
        \z80_core/i_tv80_core/n41 ), .A2(\z80_core/i_tv80_core/SP [9]), .B1(
        \z80_core/i_tv80_core/ts[3] ), .B2(\z80_core/i_tv80_core/RegBusC [9]), 
        .Y(\z80_core/i_tv80_core/SP16_A [9]) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/U933  ( .A1(n13), .A2(
        \z80_core/rfsh_n ), .B1(\z80_core/i_tv80_core/n648 ), .B2(
        \z80_core/i_tv80_core/n1173 ), .Y(\z80_core/i_tv80_core/n1224 ) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/U926  ( .A1(
        \z80_core/i_tv80_core/tstates [0]), .A2(\z80_core/tstate [1]), .B1(
        \z80_core/i_tv80_core/n777 ), .B2(\z80_core/i_tv80_core/ts[0] ), .Y(
        \z80_core/i_tv80_core/n776 ) );
  AOI32xp33_ASAP7_75t_L \z80_core/i_tv80_core/U925  ( .A1(
        \z80_core/i_tv80_core/tstates [1]), .A2(\z80_core/i_tv80_core/n777 ), 
        .A3(\z80_core/tstate [2]), .B1(\z80_core/i_tv80_core/n776 ), .B2(
        \z80_core/i_tv80_core/n775 ), .Y(\z80_core/i_tv80_core/n773 ) );
  AOI322xp5_ASAP7_75t_L \z80_core/i_tv80_core/U924  ( .A1(
        \z80_core/i_tv80_core/n777 ), .A2(\z80_core/i_tv80_core/n775 ), .A3(
        \z80_core/i_tv80_core/ts[4] ), .B1(\z80_core/i_tv80_core/ts[6] ), .B2(
        \z80_core/i_tv80_core/tstates [1]), .C1(\z80_core/i_tv80_core/ts[5] ), 
        .C2(\z80_core/i_tv80_core/tstates [0]), .Y(\z80_core/i_tv80_core/n774 ) );
  OAI322xp33_ASAP7_75t_L \z80_core/i_tv80_core/U922  ( .A1(
        \z80_core/i_tv80_core/n775 ), .A2(\z80_core/i_tv80_core/n41 ), .A3(
        \z80_core/i_tv80_core/n777 ), .B1(\z80_core/i_tv80_core/tstates [2]), 
        .B2(\z80_core/i_tv80_core/n773 ), .C1(\z80_core/i_tv80_core/n774 ), 
        .C2(\z80_core/i_tv80_core/n768 ), .Y(\z80_core/i_tv80_core/n629 ) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/U908  ( .A(
        \z80_core/i_tv80_core/n987 ), .B(\z80_core/i_tv80_core/n116 ), .C(
        \z80_core/i_tv80_core/n976 ), .Y(\z80_core/i_tv80_core/n610 ) );
  AOI311xp33_ASAP7_75t_L \z80_core/i_tv80_core/U905  ( .A1(
        \z80_core/i_tv80_core/IStatus [1]), .A2(\z80_core/i_tv80_core/n843 ), 
        .A3(\z80_core/i_tv80_core/IntCycle ), .B(
        \z80_core/i_tv80_core/Halt_FF ), .C(\z80_core/i_tv80_core/NMICycle ), 
        .Y(\z80_core/i_tv80_core/n653 ) );
  OAI332xp33_ASAP7_75t_L \z80_core/i_tv80_core/U900  ( .A1(
        \z80_core/i_tv80_core/n610 ), .A2(\z80_core/i_tv80_core/n652 ), .A3(
        \z80_core/i_tv80_core/n653 ), .B1(\z80_core/i_tv80_core/n858 ), .B2(
        \z80_core/i_tv80_core/n41 ), .B3(\z80_core/i_tv80_core/n36 ), .C1(
        \z80_core/i_tv80_core/n436 ), .C2(\z80_core/i_tv80_core/n609 ), .Y(
        \z80_core/i_tv80_core/n443 ) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/U893  ( .A(
        \z80_core/i_tv80_core/ts[3] ), .B(\z80_core/i_tv80_core/n443 ), .C(
        \z80_core/i_tv80_core/LDZ ), .Y(\z80_core/i_tv80_core/n444 ) );
  OAI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/U885  ( .A1(
        \z80_core/i_tv80_core/RstP ), .A2(\z80_core/i_tv80_core/Call ), .B(
        \z80_core/i_tv80_core/n839 ), .C(\z80_core/i_tv80_core/n927 ), .Y(
        \z80_core/i_tv80_core/n91 ) );
  AOI322xp5_ASAP7_75t_L \z80_core/i_tv80_core/U881  ( .A1(
        \z80_core/i_tv80_core/mcycles [0]), .A2(\z80_core/i_tv80_core/mc[2] ), 
        .A3(\z80_core/i_tv80_core/mcycles [1]), .B1(
        \z80_core/i_tv80_core/mc[1] ), .B2(\z80_core/i_tv80_core/n847 ), .C1(
        \z80_core/mcycle[0] ), .C2(\z80_core/i_tv80_core/n849 ), .Y(
        \z80_core/i_tv80_core/n761 ) );
  AOI32xp33_ASAP7_75t_L \z80_core/i_tv80_core/U877  ( .A1(
        \z80_core/i_tv80_core/mcycles [0]), .A2(\z80_core/i_tv80_core/n849 ), 
        .A3(\z80_core/i_tv80_core/mc[4] ), .B1(
        \z80_core/i_tv80_core/mcycles [1]), .B2(\z80_core/i_tv80_core/n765 ), 
        .Y(\z80_core/i_tv80_core/n762 ) );
  OAI322xp33_ASAP7_75t_L \z80_core/i_tv80_core/U875  ( .A1(
        \z80_core/i_tv80_core/n1030 ), .A2(\z80_core/i_tv80_core/mcycles [1]), 
        .A3(\z80_core/i_tv80_core/mcycles [0]), .B1(
        \z80_core/i_tv80_core/mcycles [2]), .B2(\z80_core/i_tv80_core/n761 ), 
        .C1(\z80_core/i_tv80_core/n762 ), .C2(\z80_core/i_tv80_core/n852 ), 
        .Y(\z80_core/i_tv80_core/n666 ) );
  NAND5xp2_ASAP7_75t_L \z80_core/i_tv80_core/U871  ( .A(
        \z80_core/i_tv80_core/IntCycle ), .B(\z80_core/i_tv80_core/n843 ), .C(
        \z80_core/i_tv80_core/mc[2] ), .D(\z80_core/i_tv80_core/n250 ), .E(
        \z80_core/i_tv80_core/IStatus [1]), .Y(\z80_core/i_tv80_core/n88 ) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/U870  ( .A(
        \z80_core/i_tv80_core/n91 ), .B(\z80_core/i_tv80_core/n839 ), .C(
        \z80_core/i_tv80_core/n88 ), .Y(\z80_core/i_tv80_core/n232 ) );
  AND3x1_ASAP7_75t_L \z80_core/i_tv80_core/U868  ( .A(
        \z80_core/i_tv80_core/NMICycle ), .B(\z80_core/i_tv80_core/n666 ), .C(
        \z80_core/i_tv80_core/n757 ), .Y(\z80_core/i_tv80_core/n246 ) );
  OAI31xp33_ASAP7_75t_L \z80_core/i_tv80_core/U867  ( .A1(
        \z80_core/i_tv80_core/n232 ), .A2(\z80_core/i_tv80_core/n93 ), .A3(
        \z80_core/i_tv80_core/n246 ), .B(\z80_core/i_tv80_core/n629 ), .Y(
        \z80_core/i_tv80_core/n753 ) );
  NAND5xp2_ASAP7_75t_L \z80_core/i_tv80_core/U861  ( .A(
        \z80_core/i_tv80_core/n680 ), .B(\z80_core/i_tv80_core/n924 ), .C(
        \z80_core/i_tv80_core/n591 ), .D(\z80_core/i_tv80_core/n756 ), .E(
        \z80_core/i_tv80_core/n907 ), .Y(\z80_core/i_tv80_core/n754 ) );
  A2O1A1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/U860  ( .A1(
        \z80_core/i_tv80_core/n752 ), .A2(\z80_core/i_tv80_core/n753 ), .B(
        \z80_core/i_tv80_core/n609 ), .C(\z80_core/i_tv80_core/n754 ), .Y(
        \z80_core/i_tv80_core/n751 ) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/U847  ( .A(
        \z80_core/i_tv80_core/n759 ), .B(\z80_core/i_tv80_core/n788 ), .C(
        \z80_core/i_tv80_core/n746 ), .Y(\z80_core/i_tv80_core/n73 ) );
  AND3x1_ASAP7_75t_L \z80_core/i_tv80_core/U846  ( .A(
        \z80_core/i_tv80_core/Set_BusB_To [0]), .B(\z80_core/i_tv80_core/n788 ), .C(\z80_core/i_tv80_core/n746 ), .Y(\z80_core/i_tv80_core/n76 ) );
  AND3x1_ASAP7_75t_L \z80_core/i_tv80_core/U843  ( .A(
        \z80_core/i_tv80_core/n835 ), .B(\z80_core/i_tv80_core/n759 ), .C(
        \z80_core/i_tv80_core/n742 ), .Y(\z80_core/i_tv80_core/n74 ) );
  AOI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U842  ( .A1(
        \z80_core/i_tv80_core/ACC [0]), .A2(\z80_core/i_tv80_core/n76 ), .B1(
        \z80_core/i_tv80_core/F [0]), .B2(\z80_core/i_tv80_core/n75 ), .C1(
        \z80_core/i_tv80_core/n74 ), .C2(\z80_core/i_tv80_core/SP [0]), .Y(
        \z80_core/i_tv80_core/n747 ) );
  OAI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/U841  ( .A1(
        \z80_core/i_tv80_core/n1175 ), .A2(\z80_core/i_tv80_core/n73 ), .B(
        \z80_core/i_tv80_core/n116 ), .C(\z80_core/i_tv80_core/n747 ), .Y(
        \z80_core/i_tv80_core/n736 ) );
  AO221x1_ASAP7_75t_L \z80_core/i_tv80_core/U837  ( .A1(
        \z80_core/i_tv80_core/n83 ), .A2(\z80_core/i_tv80_core/RegBusB [8]), 
        .B1(\z80_core/i_tv80_core/n84 ), .B2(\z80_core/i_tv80_core/RegBusB [0]), .C(\z80_core/i_tv80_core/n744 ), .Y(\z80_core/i_tv80_core/n737 ) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/U836  ( .A(
        \z80_core/i_tv80_core/Set_BusB_To [0]), .B(\z80_core/i_tv80_core/N983 ), .C(\z80_core/i_tv80_core/n742 ), .Y(\z80_core/i_tv80_core/n77 ) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/U833  ( .A(
        \z80_core/i_tv80_core/N983 ), .B(\z80_core/i_tv80_core/n759 ), .C(
        \z80_core/i_tv80_core/n742 ), .Y(\z80_core/i_tv80_core/n735 ) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/U832  ( .A(
        \z80_core/i_tv80_core/Set_BusB_To [0]), .B(\z80_core/i_tv80_core/n835 ), .C(\z80_core/i_tv80_core/n742 ), .Y(\z80_core/i_tv80_core/n79 ) );
  OAI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U830  ( .A1(
        \z80_core/i_tv80_core/n77 ), .A2(\z80_core/i_tv80_core/n1069 ), .B1(
        \z80_core/i_tv80_core/n741 ), .B2(\z80_core/i_tv80_core/n735 ), .C1(
        \z80_core/i_tv80_core/n79 ), .C2(\z80_core/i_tv80_core/n1071 ), .Y(
        \z80_core/i_tv80_core/n738 ) );
  OAI32xp33_ASAP7_75t_L \z80_core/i_tv80_core/U829  ( .A1(
        \z80_core/i_tv80_core/n736 ), .A2(\z80_core/i_tv80_core/n737 ), .A3(
        \z80_core/i_tv80_core/n738 ), .B1(\z80_core/i_tv80_core/BusB [0]), 
        .B2(\z80_core/i_tv80_core/n112 ), .Y(\z80_core/i_tv80_core/n1211 ) );
  AOI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U809  ( .A1(
        \z80_core/i_tv80_core/PC [7]), .A2(\z80_core/i_tv80_core/n758 ), .B1(
        \z80_core/i_tv80_core/RegBusB [15]), .B2(\z80_core/i_tv80_core/n83 ), 
        .C1(\z80_core/i_tv80_core/RegBusB [7]), .C2(\z80_core/i_tv80_core/n84 ), .Y(\z80_core/i_tv80_core/n734 ) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/U804  ( .A(
        \z80_core/i_tv80_core/n995 ), .B(\z80_core/i_tv80_core/n993 ), .C(
        \z80_core/i_tv80_core/Read_To_Reg_r [0]), .Y(
        \z80_core/i_tv80_core/n320 ) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/U801  ( .A(
        \z80_core/i_tv80_core/ts[3] ), .B(\z80_core/i_tv80_core/n901 ), .C(
        \z80_core/i_tv80_core/Special_LD [2]), .Y(\z80_core/i_tv80_core/n275 )
         );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U791  ( .A1(
        \z80_core/i_tv80_core/n728 ), .A2(\z80_core/i_tv80_core/n123 ), .B1(
        \z80_core/i_tv80_core/n725 ), .B2(\z80_core/i_tv80_core/n911 ), .C(
        \z80_core/i_tv80_core/n731 ), .Y(\z80_core/i_tv80_core/n143 ) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/U788  ( .A(
        \z80_core/i_tv80_core/n997 ), .B(\z80_core/i_tv80_core/n993 ), .C(
        \z80_core/i_tv80_core/n995 ), .Y(\z80_core/i_tv80_core/n326 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/U783  ( .A(
        \z80_core/i_tv80_core/n723 ), .B(
        \z80_core/i_tv80_core/Read_To_Reg_r [1]), .Y(
        \z80_core/i_tv80_core/n424 ) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/U781  ( .A(
        \z80_core/i_tv80_core/n320 ), .B(\z80_core/i_tv80_core/n326 ), .C(
        \z80_core/i_tv80_core/n722 ), .Y(\z80_core/i_tv80_core/n712 ) );
  AND3x1_ASAP7_75t_L \z80_core/i_tv80_core/U780  ( .A(
        \z80_core/i_tv80_core/n980 ), .B(\z80_core/i_tv80_core/n712 ), .C(
        \z80_core/i_tv80_core/n722 ), .Y(\z80_core/i_tv80_core/n321 ) );
  OR2x2_ASAP7_75t_L \z80_core/i_tv80_core/U769  ( .A(
        \z80_core/i_tv80_core/n724 ), .B(\z80_core/i_tv80_core/n720 ), .Y(
        \z80_core/i_tv80_core/n142 ) );
  OAI332xp33_ASAP7_75t_L \z80_core/i_tv80_core/U768  ( .A1(
        \z80_core/i_tv80_core/n316 ), .A2(\z80_core/i_tv80_core/n724 ), .A3(
        \z80_core/i_tv80_core/n139 ), .B1(\z80_core/i_tv80_core/n718 ), .B2(
        \z80_core/i_tv80_core/n719 ), .B3(\z80_core/i_tv80_core/n142 ), .C1(
        \z80_core/i_tv80_core/ACC [7]), .C2(\z80_core/i_tv80_core/n143 ), .Y(
        \z80_core/i_tv80_core/n1192 ) );
  NAND5xp2_ASAP7_75t_L \z80_core/i_tv80_core/U767  ( .A(
        \z80_core/i_tv80_core/ts[3] ), .B(\z80_core/i_tv80_core/n894 ), .C(
        \z80_core/i_tv80_core/n116 ), .D(\z80_core/i_tv80_core/Special_LD [2]), 
        .E(\z80_core/i_tv80_core/Special_LD [1]), .Y(
        \z80_core/i_tv80_core/n125 ) );
  OR4x1_ASAP7_75t_L \z80_core/i_tv80_core/U763  ( .A(
        \z80_core/i_tv80_core/n124 ), .B(\z80_core/i_tv80_core/n1001 ), .C(
        \z80_core/i_tv80_core/ALU_Op_r [1]), .D(
        \z80_core/i_tv80_core/ALU_Op_r [2]), .Y(\z80_core/i_tv80_core/n714 )
         );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/U759  ( .A(
        \z80_core/i_tv80_core/n913 ), .B(\z80_core/i_tv80_core/n278 ), .Y(
        \z80_core/i_tv80_core/n710 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/U746  ( .A(
        \z80_core/i_tv80_core/n278 ), .B(\z80_core/i_tv80_core/n115 ), .Y(
        \z80_core/i_tv80_core/n364 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U730  ( .A1(
        \z80_core/i_tv80_core/n1042 ), .A2(\z80_core/i_tv80_core/n439 ), .B1(
        \z80_core/i_tv80_core/n604 ), .B2(\z80_core/i_tv80_core/n438 ), .C(
        \z80_core/i_tv80_core/n449 ), .Y(\z80_core/i_tv80_core/n702 ) );
  AOI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U726  ( .A1(
        \z80_core/i_tv80_core/n758 ), .A2(\z80_core/i_tv80_core/PC [1]), .B1(
        \z80_core/i_tv80_core/RegBusB [9]), .B2(\z80_core/i_tv80_core/n83 ), 
        .C1(\z80_core/i_tv80_core/RegBusB [1]), .C2(\z80_core/i_tv80_core/n84 ), .Y(\z80_core/i_tv80_core/n701 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U725  ( .A1(
        \z80_core/i_tv80_core/n77 ), .A2(\z80_core/i_tv80_core/n1077 ), .B1(
        \z80_core/i_tv80_core/n79 ), .B2(\z80_core/i_tv80_core/n1079 ), .C(
        \z80_core/i_tv80_core/n701 ), .Y(\z80_core/i_tv80_core/n697 ) );
  AO222x2_ASAP7_75t_L \z80_core/i_tv80_core/U724  ( .A1(
        \z80_core/i_tv80_core/SP [1]), .A2(\z80_core/i_tv80_core/n74 ), .B1(
        \z80_core/i_tv80_core/n75 ), .B2(\z80_core/i_tv80_core/F [1]), .C1(
        \z80_core/i_tv80_core/n76 ), .C2(\z80_core/i_tv80_core/ACC [1]), .Y(
        \z80_core/i_tv80_core/n698 ) );
  OAI32xp33_ASAP7_75t_L \z80_core/i_tv80_core/U722  ( .A1(
        \z80_core/i_tv80_core/n697 ), .A2(\z80_core/i_tv80_core/n698 ), .A3(
        \z80_core/i_tv80_core/n699 ), .B1(\z80_core/i_tv80_core/BusB [1]), 
        .B2(\z80_core/i_tv80_core/n112 ), .Y(\z80_core/i_tv80_core/n1171 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/U720  ( .A(
        \z80_core/i_tv80_core/n114 ), .B(\z80_core/i_tv80_core/n113 ), .Y(
        \z80_core/i_tv80_core/n693 ) );
  A2O1A1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/U718  ( .A1(
        \z80_core/i_tv80_core/n120 ), .A2(\z80_core/i_tv80_core/n911 ), .B(
        \z80_core/i_tv80_core/n575 ), .C(\z80_core/i_tv80_core/n696 ), .Y(
        \z80_core/i_tv80_core/n694 ) );
  OAI321xp33_ASAP7_75t_L \z80_core/i_tv80_core/U710  ( .A1(
        \z80_core/i_tv80_core/n690 ), .A2(\z80_core/i_tv80_core/n953 ), .A3(
        \z80_core/i_tv80_core/n111 ), .B1(\z80_core/i_tv80_core/n400 ), .B2(
        \z80_core/i_tv80_core/n113 ), .C(\z80_core/i_tv80_core/n266 ), .Y(
        \z80_core/i_tv80_core/n689 ) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/U707  ( .A1(
        \z80_core/i_tv80_core/n764 ), .A2(\z80_core/i_tv80_core/Fp [6]), .B1(
        \z80_core/i_tv80_core/n364 ), .B2(\z80_core/i_tv80_core/F_Out [6]), 
        .Y(\z80_core/i_tv80_core/n683 ) );
  NAND5xp2_ASAP7_75t_L \z80_core/i_tv80_core/U702  ( .A(
        \z80_core/i_tv80_core/n1009 ), .B(\z80_core/i_tv80_core/n755 ), .C(
        \z80_core/i_tv80_core/n1158 ), .D(\z80_core/i_tv80_core/n1120 ), .E(
        \z80_core/i_tv80_core/n1138 ), .Y(\z80_core/i_tv80_core/n687 ) );
  NOR5xp2_ASAP7_75t_L \z80_core/i_tv80_core/U701  ( .A(
        \z80_core/i_tv80_core/n687 ), .B(\z80_core/i_tv80_core/I [2]), .C(
        \z80_core/i_tv80_core/I [1]), .D(\z80_core/i_tv80_core/I [0]), .E(
        \z80_core/i_tv80_core/n688 ), .Y(\z80_core/i_tv80_core/n684 ) );
  NAND5xp2_ASAP7_75t_L \z80_core/i_tv80_core/U700  ( .A(
        \z80_core/i_tv80_core/n1179 ), .B(\z80_core/i_tv80_core/n1177 ), .C(
        \z80_core/i_tv80_core/n1183 ), .D(\z80_core/i_tv80_core/n1187 ), .E(
        \z80_core/i_tv80_core/n1185 ), .Y(\z80_core/i_tv80_core/n686 ) );
  NOR5xp2_ASAP7_75t_L \z80_core/i_tv80_core/U699  ( .A(
        \z80_core/i_tv80_core/n686 ), .B(\z80_core/di_reg [2]), .C(
        \z80_core/di_reg [1]), .D(\z80_core/di_reg [0]), .E(
        \z80_core/i_tv80_core/n278 ), .Y(\z80_core/i_tv80_core/n685 ) );
  OAI31xp33_ASAP7_75t_L \z80_core/i_tv80_core/U697  ( .A1(
        \z80_core/i_tv80_core/n683 ), .A2(\z80_core/i_tv80_core/n684 ), .A3(
        \z80_core/i_tv80_core/n685 ), .B(\z80_core/i_tv80_core/n978 ), .Y(
        \z80_core/i_tv80_core/n682 ) );
  AOI32xp33_ASAP7_75t_L \z80_core/i_tv80_core/U686  ( .A1(
        \z80_core/i_tv80_core/n946 ), .A2(\z80_core/i_tv80_core/n951 ), .A3(
        \z80_core/i_tv80_core/n675 ), .B1(\z80_core/i_tv80_core/n676 ), .B2(
        \z80_core/i_tv80_core/n134 ), .Y(\z80_core/i_tv80_core/n673 ) );
  NAND5xp2_ASAP7_75t_L \z80_core/i_tv80_core/U679  ( .A(
        \z80_core/i_tv80_core/n71 ), .B(\z80_core/i_tv80_core/n134 ), .C(
        \z80_core/i_tv80_core/n51 ), .D(\z80_core/i_tv80_core/n1 ), .E(
        \z80_core/i_tv80_core/n670 ), .Y(\z80_core/i_tv80_core/n506 ) );
  A2O1A1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/U674  ( .A1(
        \z80_core/mcycle[0] ), .A2(\z80_core/i_tv80_core/n667 ), .B(
        \z80_core/i_tv80_core/n240 ), .C(\z80_core/i_tv80_core/n603 ), .Y(
        \z80_core/i_tv80_core/n242 ) );
  AOI311xp33_ASAP7_75t_L \z80_core/i_tv80_core/U672  ( .A1(
        \z80_core/i_tv80_core/stop ), .A2(\z80_core/i_tv80_core/mc[1] ), .A3(
        \z80_core/i_tv80_core/IncDecZ ), .B(\z80_core/i_tv80_core/No_BTR ), 
        .C(\z80_core/i_tv80_core/n666 ), .Y(\z80_core/i_tv80_core/n649 ) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/U665  ( .A(
        \z80_core/i_tv80_core/n939 ), .B(\z80_core/i_tv80_core/n937 ), .C(
        \z80_core/i_tv80_core/NMI_s ), .Y(\z80_core/i_tv80_core/n530 ) );
  A2O1A1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/U661  ( .A1(
        \z80_core/i_tv80_core/Oldnmi_n ), .A2(\z80_core/i_tv80_core/n1217 ), 
        .B(\z80_core/i_tv80_core/NMICycle ), .C(\z80_core/rfsh_n ), .Y(
        \z80_core/i_tv80_core/n664 ) );
  AND5x1_ASAP7_75t_L \z80_core/i_tv80_core/U656  ( .A(
        \z80_core/i_tv80_core/n937 ), .B(\z80_core/i_tv80_core/n943 ), .C(
        \z80_core/i_tv80_core/n939 ), .D(\z80_core/i_tv80_core/IntE ), .E(
        \z80_core/i_tv80_core/INT_s ), .Y(\z80_core/i_tv80_core/n526 ) );
  A2O1A1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/U654  ( .A1(
        \z80_core/i_tv80_core/n526 ), .A2(\z80_core/i_tv80_core/n530 ), .B(
        \z80_core/i_tv80_core/n660 ), .C(\z80_core/i_tv80_core/n661 ), .Y(
        \z80_core/i_tv80_core/n1159 ) );
  OA211x2_ASAP7_75t_L \z80_core/i_tv80_core/U651  ( .A1(
        \z80_core/i_tv80_core/n648 ), .A2(busak_n), .B(
        \z80_core/i_tv80_core/Halt ), .C(\z80_core/i_tv80_core/n550 ), .Y(
        \z80_core/i_tv80_core/n657 ) );
  OA21x2_ASAP7_75t_L \z80_core/i_tv80_core/U646  ( .A1(
        \z80_core/i_tv80_core/n653 ), .A2(\z80_core/i_tv80_core/n89 ), .B(
        \z80_core/i_tv80_core/n677 ), .Y(\z80_core/i_tv80_core/n636 ) );
  AND3x1_ASAP7_75t_L \z80_core/i_tv80_core/U645  ( .A(
        \z80_core/i_tv80_core/n976 ), .B(\z80_core/i_tv80_core/n677 ), .C(
        \z80_core/i_tv80_core/n652 ), .Y(\z80_core/i_tv80_core/n637 ) );
  XOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U641  ( .A(
        \z80_core/i_tv80_core/n650 ), .B(\z80_core/i_tv80_core/Pre_XY_F_M [2]), 
        .Y(\z80_core/i_tv80_core/n520 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/U639  ( .A(
        \z80_core/i_tv80_core/Pre_XY_F_M [0]), .B(\z80_core/i_tv80_core/n630 ), 
        .Y(\z80_core/i_tv80_core/n514 ) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/U638  ( .A(
        \z80_core/i_tv80_core/n242 ), .B(\z80_core/i_tv80_core/n1023 ), .C(
        \z80_core/i_tv80_core/n649 ), .Y(\z80_core/i_tv80_core/n544 ) );
  AOI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U636  ( .A1(
        \z80_core/i_tv80_core/mc[1] ), .A2(\z80_core/i_tv80_core/n662 ), .B1(
        \z80_core/i_tv80_core/n520 ), .B2(\z80_core/i_tv80_core/n514 ), .C1(
        \z80_core/i_tv80_core/n516 ), .C2(\z80_core/mcycle[0] ), .Y(
        \z80_core/i_tv80_core/n1153 ) );
  OAI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/U631  ( .A1(
        \z80_core/i_tv80_core/mc[2] ), .A2(\z80_core/i_tv80_core/mc[1] ), .B(
        \z80_core/i_tv80_core/n1030 ), .C(\z80_core/i_tv80_core/n961 ), .Y(
        \z80_core/i_tv80_core/n646 ) );
  XOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U628  ( .A(
        \z80_core/i_tv80_core/Pre_XY_F_M [1]), .B(
        \z80_core/i_tv80_core/Pre_XY_F_M [0]), .Y(\z80_core/i_tv80_core/n521 )
         );
  AOI322xp5_ASAP7_75t_L \z80_core/i_tv80_core/U623  ( .A1(
        \z80_core/i_tv80_core/n957 ), .A2(\z80_core/i_tv80_core/n959 ), .A3(
        \z80_core/i_tv80_core/n522 ), .B1(\z80_core/i_tv80_core/mc[4] ), .B2(
        \z80_core/i_tv80_core/n662 ), .C1(\z80_core/i_tv80_core/n516 ), .C2(
        \z80_core/i_tv80_core/mc[3] ), .Y(\z80_core/i_tv80_core/n1149 ) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/U622  ( .A1(
        \z80_core/i_tv80_core/n662 ), .A2(\z80_core/i_tv80_core/mc[5] ), .B1(
        \z80_core/i_tv80_core/mc[4] ), .B2(\z80_core/i_tv80_core/n516 ), .Y(
        \z80_core/i_tv80_core/n643 ) );
  AOI311xp33_ASAP7_75t_L \z80_core/i_tv80_core/U621  ( .A1(
        \z80_core/i_tv80_core/n959 ), .A2(\z80_core/i_tv80_core/n521 ), .A3(
        \z80_core/i_tv80_core/n514 ), .B(\z80_core/i_tv80_core/n643 ), .C(
        \z80_core/i_tv80_core/n665 ), .Y(\z80_core/i_tv80_core/n1147 ) );
  OAI31xp33_ASAP7_75t_L \z80_core/i_tv80_core/U619  ( .A1(
        \z80_core/i_tv80_core/n641 ), .A2(\z80_core/i_tv80_core/n609 ), .A3(
        \z80_core/i_tv80_core/n939 ), .B(\z80_core/i_tv80_core/n610 ), .Y(
        \z80_core/i_tv80_core/n640 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/U616  ( .A(
        \z80_core/i_tv80_core/n640 ), .B(\z80_core/i_tv80_core/n620 ), .Y(
        \z80_core/i_tv80_core/n639 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U603  ( .A1(
        \z80_core/i_tv80_core/n505 ), .A2(\z80_core/i_tv80_core/n506 ), .B1(
        \z80_core/i_tv80_core/Pre_XY_F_M [0]), .B2(\z80_core/i_tv80_core/n665 ), .C(\z80_core/i_tv80_core/n632 ), .Y(\z80_core/i_tv80_core/n1127 ) );
  AOI321xp33_ASAP7_75t_L \z80_core/i_tv80_core/U602  ( .A1(
        \z80_core/i_tv80_core/n957 ), .A2(\z80_core/i_tv80_core/n630 ), .A3(
        \z80_core/i_tv80_core/n520 ), .B1(\z80_core/mcycle[0] ), .B2(
        \z80_core/i_tv80_core/n662 ), .C(\z80_core/i_tv80_core/n663 ), .Y(
        \z80_core/i_tv80_core/n1125 ) );
  OR2x2_ASAP7_75t_L \z80_core/i_tv80_core/U601  ( .A(
        \z80_core/i_tv80_core/n629 ), .B(\z80_core/i_tv80_core/n547 ), .Y(
        \z80_core/i_tv80_core/n545 ) );
  OAI311xp33_ASAP7_75t_L \z80_core/i_tv80_core/U599  ( .A1(
        \z80_core/i_tv80_core/n151 ), .A2(\z80_core/i_tv80_core/Auto_Wait_t2 ), 
        .A3(\z80_core/i_tv80_core/n591 ), .B1(\z80_core/i_tv80_core/n531 ), 
        .C1(\z80_core/i_tv80_core/n628 ), .Y(\z80_core/i_tv80_core/n627 ) );
  XOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U587  ( .A(
        \z80_core/i_tv80_core/n624 ), .B(\z80_core/i_tv80_core/Alternate ), 
        .Y(\z80_core/i_tv80_core/n1113 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/U575  ( .A(
        \z80_core/i_tv80_core/Set_Addr_To [0]), .B(\z80_core/i_tv80_core/n614 ), .Y(\z80_core/i_tv80_core/n615 ) );
  OAI32xp33_ASAP7_75t_L \z80_core/i_tv80_core/U574  ( .A1(
        \z80_core/i_tv80_core/n612 ), .A2(\z80_core/i_tv80_core/n615 ), .A3(
        \z80_core/i_tv80_core/n123 ), .B1(\z80_core/i_tv80_core/RegAddrC [0]), 
        .B2(\z80_core/i_tv80_core/n112 ), .Y(\z80_core/i_tv80_core/n1102 ) );
  OAI32xp33_ASAP7_75t_L \z80_core/i_tv80_core/U571  ( .A1(
        \z80_core/i_tv80_core/n613 ), .A2(
        \z80_core/i_tv80_core/Set_Addr_To [1]), .A3(
        \z80_core/i_tv80_core/n123 ), .B1(\z80_core/i_tv80_core/RegAddrC [1]), 
        .B2(\z80_core/i_tv80_core/n116 ), .Y(\z80_core/i_tv80_core/n1101 ) );
  OR2x2_ASAP7_75t_L \z80_core/i_tv80_core/U570  ( .A(
        \z80_core/i_tv80_core/n29 ), .B(\z80_core/i_tv80_core/XY_State [1]), 
        .Y(\z80_core/i_tv80_core/n601 ) );
  OR2x2_ASAP7_75t_L \z80_core/i_tv80_core/U569  ( .A(
        \z80_core/i_tv80_core/n29 ), .B(\z80_core/i_tv80_core/Alternate ), .Y(
        \z80_core/i_tv80_core/n602 ) );
  OAI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U568  ( .A1(
        \z80_core/i_tv80_core/n929 ), .A2(\z80_core/i_tv80_core/n601 ), .B1(
        \z80_core/i_tv80_core/n602 ), .B2(\z80_core/i_tv80_core/n612 ), .C1(
        \z80_core/i_tv80_core/RegAddrC [2]), .C2(\z80_core/i_tv80_core/n112 ), 
        .Y(\z80_core/i_tv80_core/n1100 ) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/U564  ( .A(
        \z80_core/i_tv80_core/n603 ), .B(\z80_core/i_tv80_core/n880 ), .C(
        \z80_core/i_tv80_core/N983 ), .Y(\z80_core/i_tv80_core/n605 ) );
  OAI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U562  ( .A1(
        \z80_core/i_tv80_core/n601 ), .A2(\z80_core/i_tv80_core/n605 ), .B1(
        \z80_core/i_tv80_core/n837 ), .B2(\z80_core/i_tv80_core/n602 ), .C1(
        \z80_core/i_tv80_core/RegAddrB_r [2]), .C2(\z80_core/i_tv80_core/n112 ), .Y(\z80_core/i_tv80_core/n1097 ) );
  OAI32xp33_ASAP7_75t_L \z80_core/i_tv80_core/U561  ( .A1(
        \z80_core/i_tv80_core/n123 ), .A2(
        \z80_core/i_tv80_core/Set_BusB_To [1]), .A3(
        \z80_core/i_tv80_core/n837 ), .B1(\z80_core/i_tv80_core/RegAddrB_r [0]), .B2(\z80_core/i_tv80_core/n112 ), .Y(\z80_core/i_tv80_core/n1096 ) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/U559  ( .A(
        \z80_core/i_tv80_core/n603 ), .B(\z80_core/i_tv80_core/n876 ), .C(
        \z80_core/i_tv80_core/N978 ), .Y(\z80_core/i_tv80_core/n600 ) );
  OAI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U557  ( .A1(
        \z80_core/i_tv80_core/n600 ), .A2(\z80_core/i_tv80_core/n601 ), .B1(
        \z80_core/i_tv80_core/n874 ), .B2(\z80_core/i_tv80_core/n602 ), .C1(
        \z80_core/i_tv80_core/RegAddrA_r [2]), .C2(\z80_core/i_tv80_core/n112 ), .Y(\z80_core/i_tv80_core/n1095 ) );
  OAI32xp33_ASAP7_75t_L \z80_core/i_tv80_core/U556  ( .A1(
        \z80_core/i_tv80_core/n123 ), .A2(
        \z80_core/i_tv80_core/Set_BusA_To [1]), .A3(
        \z80_core/i_tv80_core/n874 ), .B1(\z80_core/i_tv80_core/RegAddrA_r [0]), .B2(\z80_core/i_tv80_core/n116 ), .Y(\z80_core/i_tv80_core/n1094 ) );
  OAI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/U551  ( .A1(
        \z80_core/i_tv80_core/Read_To_Reg_r [3]), .A2(
        \z80_core/i_tv80_core/n112 ), .B(\z80_core/i_tv80_core/n596 ), .C(
        \z80_core/i_tv80_core/n595 ), .Y(\z80_core/i_tv80_core/n1090 ) );
  OR2x2_ASAP7_75t_L \z80_core/i_tv80_core/U550  ( .A(
        \z80_core/i_tv80_core/n36 ), .B(\z80_core/i_tv80_core/Read_To_Acc ), 
        .Y(\z80_core/i_tv80_core/n594 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U549  ( .A1(
        \z80_core/i_tv80_core/Read_To_Reg ), .A2(\z80_core/i_tv80_core/n594 ), 
        .B1(\z80_core/i_tv80_core/Read_To_Reg_r [4]), .B2(
        \z80_core/i_tv80_core/n116 ), .C(\z80_core/i_tv80_core/n595 ), .Y(
        \z80_core/i_tv80_core/n1088 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U548  ( .A1(
        \z80_core/i_tv80_core/N978 ), .A2(\z80_core/i_tv80_core/n594 ), .B1(
        \z80_core/i_tv80_core/Read_To_Reg_r [2]), .B2(
        \z80_core/i_tv80_core/n116 ), .C(\z80_core/i_tv80_core/n595 ), .Y(
        \z80_core/i_tv80_core/n1086 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U547  ( .A1(
        \z80_core/i_tv80_core/Set_BusA_To [1]), .A2(
        \z80_core/i_tv80_core/n594 ), .B1(
        \z80_core/i_tv80_core/Read_To_Reg_r [1]), .B2(
        \z80_core/i_tv80_core/n116 ), .C(\z80_core/i_tv80_core/n595 ), .Y(
        \z80_core/i_tv80_core/n1084 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U546  ( .A1(
        \z80_core/i_tv80_core/Set_BusA_To [0]), .A2(
        \z80_core/i_tv80_core/n594 ), .B1(
        \z80_core/i_tv80_core/Read_To_Reg_r [0]), .B2(
        \z80_core/i_tv80_core/n116 ), .C(\z80_core/i_tv80_core/n595 ), .Y(
        \z80_core/i_tv80_core/n1082 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U544  ( .A1(
        \z80_core/i_tv80_core/Save_ALU ), .A2(\z80_core/i_tv80_core/n123 ), 
        .B1(\z80_core/i_tv80_core/Save_ALU_r ), .B2(
        \z80_core/i_tv80_core/n116 ), .C(\z80_core/i_tv80_core/n593 ), .Y(
        \z80_core/i_tv80_core/n1080 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U543  ( .A1(
        \z80_core/i_tv80_core/ALU_Op [1]), .A2(\z80_core/i_tv80_core/n123 ), 
        .B1(\z80_core/i_tv80_core/ALU_Op_r [1]), .B2(
        \z80_core/i_tv80_core/n116 ), .C(\z80_core/i_tv80_core/n593 ), .Y(
        \z80_core/i_tv80_core/n1078 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U542  ( .A1(
        \z80_core/i_tv80_core/ALU_Op [2]), .A2(\z80_core/i_tv80_core/n123 ), 
        .B1(\z80_core/i_tv80_core/ALU_Op_r [2]), .B2(
        \z80_core/i_tv80_core/n116 ), .C(\z80_core/i_tv80_core/n593 ), .Y(
        \z80_core/i_tv80_core/n1076 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U541  ( .A1(
        \z80_core/i_tv80_core/ALU_Op [3]), .A2(\z80_core/i_tv80_core/n123 ), 
        .B1(\z80_core/i_tv80_core/ALU_Op_r [3]), .B2(
        \z80_core/i_tv80_core/n116 ), .C(\z80_core/i_tv80_core/n593 ), .Y(
        \z80_core/i_tv80_core/n1074 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U540  ( .A1(
        \z80_core/i_tv80_core/ALU_Op [0]), .A2(\z80_core/i_tv80_core/n123 ), 
        .B1(\z80_core/i_tv80_core/ALU_Op_r [0]), .B2(
        \z80_core/i_tv80_core/n116 ), .C(\z80_core/i_tv80_core/n593 ), .Y(
        \z80_core/i_tv80_core/n1072 ) );
  A2O1A1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/U536  ( .A1(
        \z80_core/i_tv80_core/n760 ), .A2(\z80_core/i_tv80_core/n588 ), .B(
        \z80_core/i_tv80_core/n1173 ), .C(\z80_core/i_tv80_core/n589 ), .Y(
        \z80_core/i_tv80_core/n1070 ) );
  OR2x2_ASAP7_75t_L \z80_core/i_tv80_core/U535  ( .A(
        \z80_core/i_tv80_core/Auto_Wait_t2 ), .B(\z80_core/rfsh_n ), .Y(
        \z80_core/i_tv80_core/n587 ) );
  A2O1A1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/U534  ( .A1(
        \z80_core/i_tv80_core/Auto_Wait_t1 ), .A2(\z80_core/i_tv80_core/n760 ), 
        .B(\z80_core/i_tv80_core/n1173 ), .C(\z80_core/i_tv80_core/n587 ), .Y(
        \z80_core/i_tv80_core/n1068 ) );
  OAI332xp33_ASAP7_75t_L \z80_core/i_tv80_core/U530  ( .A1(
        \z80_core/i_tv80_core/n61 ), .A2(\z80_core/i_tv80_core/n724 ), .A3(
        \z80_core/i_tv80_core/n139 ), .B1(\z80_core/i_tv80_core/n582 ), .B2(
        \z80_core/i_tv80_core/n583 ), .B3(\z80_core/i_tv80_core/n142 ), .C1(
        \z80_core/i_tv80_core/ACC [6]), .C2(\z80_core/i_tv80_core/n143 ), .Y(
        \z80_core/i_tv80_core/n1066 ) );
  OAI332xp33_ASAP7_75t_L \z80_core/i_tv80_core/U523  ( .A1(
        \z80_core/i_tv80_core/n564 ), .A2(\z80_core/i_tv80_core/n724 ), .A3(
        \z80_core/i_tv80_core/n139 ), .B1(\z80_core/i_tv80_core/n579 ), .B2(
        \z80_core/i_tv80_core/n580 ), .B3(\z80_core/i_tv80_core/n142 ), .C1(
        \z80_core/i_tv80_core/ACC [1]), .C2(\z80_core/i_tv80_core/n143 ), .Y(
        \z80_core/i_tv80_core/n1060 ) );
  OAI332xp33_ASAP7_75t_L \z80_core/i_tv80_core/U516  ( .A1(
        \z80_core/i_tv80_core/n743 ), .A2(\z80_core/i_tv80_core/n724 ), .A3(
        \z80_core/i_tv80_core/n139 ), .B1(\z80_core/i_tv80_core/n576 ), .B2(
        \z80_core/i_tv80_core/n577 ), .B3(\z80_core/i_tv80_core/n142 ), .C1(
        \z80_core/i_tv80_core/ACC [0]), .C2(\z80_core/i_tv80_core/n143 ), .Y(
        \z80_core/i_tv80_core/n1054 ) );
  OAI32xp33_ASAP7_75t_L \z80_core/i_tv80_core/U504  ( .A1(
        \z80_core/i_tv80_core/n568 ), .A2(\z80_core/i_tv80_core/n111 ), .A3(
        \z80_core/i_tv80_core/n569 ), .B1(\z80_core/i_tv80_core/n417 ), .B2(
        \z80_core/i_tv80_core/n113 ), .Y(\z80_core/i_tv80_core/n567 ) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/U500  ( .A(
        \z80_core/i_tv80_core/n820 ), .B(\z80_core/i_tv80_core/n824 ), .C(
        \z80_core/i_tv80_core/n562 ), .Y(\z80_core/i_tv80_core/n560 ) );
  A2O1A1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/U498  ( .A1(
        \z80_core/i_tv80_core/stop ), .A2(\z80_core/i_tv80_core/Save_ALU_r ), 
        .B(\z80_core/i_tv80_core/n800 ), .C(\z80_core/i_tv80_core/n112 ), .Y(
        \z80_core/i_tv80_core/n558 ) );
  AOI322xp5_ASAP7_75t_L \z80_core/i_tv80_core/U493  ( .A1(
        \z80_core/i_tv80_core/n959 ), .A2(\z80_core/i_tv80_core/n521 ), .A3(
        \z80_core/i_tv80_core/n522 ), .B1(\z80_core/i_tv80_core/mc[6] ), .B2(
        \z80_core/i_tv80_core/n662 ), .C1(\z80_core/i_tv80_core/n516 ), .C2(
        \z80_core/i_tv80_core/mc[5] ), .Y(\z80_core/i_tv80_core/n1043 ) );
  AND3x1_ASAP7_75t_L \z80_core/i_tv80_core/U491  ( .A(
        \z80_core/i_tv80_core/n550 ), .B(\z80_core/i_tv80_core/n648 ), .C(
        \z80_core/i_tv80_core/n552 ), .Y(\z80_core/i_tv80_core/n529 ) );
  OAI31xp33_ASAP7_75t_L \z80_core/i_tv80_core/U490  ( .A1(
        \z80_core/i_tv80_core/n549 ), .A2(\z80_core/i_tv80_core/ts[0] ), .A3(
        \z80_core/i_tv80_core/n529 ), .B(\z80_core/rfsh_n ), .Y(
        \z80_core/i_tv80_core/n548 ) );
  AND4x1_ASAP7_75t_L \z80_core/i_tv80_core/U487  ( .A(
        \z80_core/i_tv80_core/n544 ), .B(\z80_core/i_tv80_core/n242 ), .C(
        \z80_core/i_tv80_core/n545 ), .D(\z80_core/i_tv80_core/n546 ), .Y(
        \z80_core/i_tv80_core/n536 ) );
  OR2x2_ASAP7_75t_L \z80_core/i_tv80_core/U484  ( .A(
        \z80_core/i_tv80_core/n864 ), .B(\z80_core/i_tv80_core/n526 ), .Y(
        \z80_core/i_tv80_core/n537 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/U483  ( .A(
        \z80_core/i_tv80_core/SetDI ), .B(\z80_core/i_tv80_core/ts[3] ), .Y(
        \z80_core/i_tv80_core/n525 ) );
  A2O1A1O1Ixp25_ASAP7_75t_L \z80_core/i_tv80_core/U482  ( .A1(
        \z80_core/i_tv80_core/SetEI ), .A2(\z80_core/i_tv80_core/n862 ), .B(
        \z80_core/i_tv80_core/I_RETN ), .C(\z80_core/tstate [2]), .D(
        \z80_core/i_tv80_core/n525 ), .Y(\z80_core/i_tv80_core/n539 ) );
  AOI32xp33_ASAP7_75t_L \z80_core/i_tv80_core/U480  ( .A1(
        \z80_core/i_tv80_core/n529 ), .A2(\z80_core/i_tv80_core/n531 ), .A3(
        \z80_core/i_tv80_core/n537 ), .B1(\z80_core/i_tv80_core/n860 ), .B2(
        \z80_core/rfsh_n ), .Y(\z80_core/i_tv80_core/n533 ) );
  A2O1A1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/U475  ( .A1(
        \z80_core/i_tv80_core/SetEI ), .A2(\z80_core/tstate [2]), .B(
        \z80_core/i_tv80_core/n525 ), .C(\z80_core/rfsh_n ), .Y(
        \z80_core/i_tv80_core/n527 ) );
  AOI322xp5_ASAP7_75t_L \z80_core/i_tv80_core/U470  ( .A1(
        \z80_core/i_tv80_core/n520 ), .A2(\z80_core/i_tv80_core/n521 ), .A3(
        \z80_core/i_tv80_core/n522 ), .B1(\z80_core/i_tv80_core/mc[2] ), .B2(
        \z80_core/i_tv80_core/n662 ), .C1(\z80_core/i_tv80_core/n516 ), .C2(
        \z80_core/i_tv80_core/mc[1] ), .Y(\z80_core/i_tv80_core/n1035 ) );
  NOR5xp2_ASAP7_75t_L \z80_core/i_tv80_core/U466  ( .A(
        \z80_core/i_tv80_core/n884 ), .B(\z80_core/i_tv80_core/n971 ), .C(
        \z80_core/i_tv80_core/n1028 ), .D(\z80_core/i_tv80_core/ISet [0]), .E(
        \z80_core/i_tv80_core/ALU_Op [2]), .Y(\z80_core/i_tv80_core/n517 ) );
  AOI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U464  ( .A1(
        \z80_core/i_tv80_core/mc[3] ), .A2(\z80_core/i_tv80_core/n662 ), .B1(
        \z80_core/i_tv80_core/n514 ), .B2(\z80_core/i_tv80_core/n957 ), .C1(
        \z80_core/i_tv80_core/n516 ), .C2(\z80_core/i_tv80_core/mc[2] ), .Y(
        \z80_core/i_tv80_core/n1031 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U462  ( .A1(
        \z80_core/i_tv80_core/n505 ), .A2(\z80_core/i_tv80_core/n506 ), .B1(
        \z80_core/i_tv80_core/Pre_XY_F_M [2]), .B2(\z80_core/i_tv80_core/n665 ), .C(\z80_core/i_tv80_core/n508 ), .Y(\z80_core/i_tv80_core/n1029 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U457  ( .A1(
        \z80_core/i_tv80_core/n88 ), .A2(\z80_core/i_tv80_core/n1158 ), .B1(
        \z80_core/i_tv80_core/n91 ), .B2(\z80_core/i_tv80_core/n1142 ), .C(
        \z80_core/i_tv80_core/n502 ), .Y(\z80_core/i_tv80_core/n104 ) );
  AOI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U456  ( .A1(
        \z80_core/i_tv80_core/PC [13]), .A2(\z80_core/i_tv80_core/n678 ), .B1(
        \z80_core/i_tv80_core/n86 ), .B2(\z80_core/i_tv80_core/n104 ), .C1(
        \z80_core/i_tv80_core/PC16 [13]), .C2(\z80_core/i_tv80_core/n85 ), .Y(
        \z80_core/i_tv80_core/n1025 ) );
  AOI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U453  ( .A1(
        \z80_core/i_tv80_core/PC [5]), .A2(\z80_core/i_tv80_core/n758 ), .B1(
        \z80_core/i_tv80_core/RegBusB [13]), .B2(\z80_core/i_tv80_core/n83 ), 
        .C1(\z80_core/i_tv80_core/RegBusB [5]), .C2(\z80_core/i_tv80_core/n84 ), .Y(\z80_core/i_tv80_core/n500 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U452  ( .A1(
        \z80_core/i_tv80_core/n77 ), .A2(\z80_core/i_tv80_core/n1032 ), .B1(
        \z80_core/i_tv80_core/n79 ), .B2(\z80_core/i_tv80_core/n1144 ), .C(
        \z80_core/i_tv80_core/n500 ), .Y(\z80_core/i_tv80_core/n495 ) );
  AO222x2_ASAP7_75t_L \z80_core/i_tv80_core/U451  ( .A1(
        \z80_core/i_tv80_core/n74 ), .A2(\z80_core/i_tv80_core/SP [5]), .B1(
        \z80_core/i_tv80_core/n75 ), .B2(\z80_core/i_tv80_core/F [5]), .C1(
        \z80_core/i_tv80_core/n76 ), .C2(\z80_core/i_tv80_core/ACC [5]), .Y(
        \z80_core/i_tv80_core/n496 ) );
  OAI32xp33_ASAP7_75t_L \z80_core/i_tv80_core/U449  ( .A1(
        \z80_core/i_tv80_core/n495 ), .A2(\z80_core/i_tv80_core/n496 ), .A3(
        \z80_core/i_tv80_core/n497 ), .B1(\z80_core/i_tv80_core/BusB [5]), 
        .B2(\z80_core/i_tv80_core/n116 ), .Y(\z80_core/i_tv80_core/n1024 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/U448  ( .A(
        \z80_core/i_tv80_core/n423 ), .B(\z80_core/i_tv80_core/n980 ), .Y(
        \z80_core/i_tv80_core/n486 ) );
  OA21x2_ASAP7_75t_L \z80_core/i_tv80_core/U445  ( .A1(
        \z80_core/i_tv80_core/LDSPHL ), .A2(\z80_core/i_tv80_core/n489 ), .B(
        \z80_core/i_tv80_core/n89 ), .Y(\z80_core/i_tv80_core/n425 ) );
  OAI31xp33_ASAP7_75t_L \z80_core/i_tv80_core/U442  ( .A1(
        \z80_core/i_tv80_core/n422 ), .A2(\z80_core/i_tv80_core/n426 ), .A3(
        \z80_core/i_tv80_core/n424 ), .B(\z80_core/i_tv80_core/n716 ), .Y(
        \z80_core/i_tv80_core/n488 ) );
  OR2x2_ASAP7_75t_L \z80_core/i_tv80_core/U439  ( .A(
        \z80_core/i_tv80_core/n488 ), .B(\z80_core/i_tv80_core/LDSPHL ), .Y(
        \z80_core/i_tv80_core/n295 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U422  ( .A1(
        \z80_core/i_tv80_core/n1044 ), .A2(\z80_core/i_tv80_core/n439 ), .B1(
        \z80_core/i_tv80_core/n598 ), .B2(\z80_core/i_tv80_core/n438 ), .C(
        \z80_core/i_tv80_core/n449 ), .Y(\z80_core/i_tv80_core/n474 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U398  ( .A1(
        \z80_core/i_tv80_core/n1053 ), .A2(\z80_core/i_tv80_core/n439 ), .B1(
        \z80_core/i_tv80_core/n584 ), .B2(\z80_core/i_tv80_core/n438 ), .C(
        \z80_core/i_tv80_core/n449 ), .Y(\z80_core/i_tv80_core/n453 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U390  ( .A1(
        \z80_core/i_tv80_core/n1059 ), .A2(\z80_core/i_tv80_core/n439 ), .B1(
        \z80_core/i_tv80_core/n578 ), .B2(\z80_core/i_tv80_core/n438 ), .C(
        \z80_core/i_tv80_core/n449 ), .Y(\z80_core/i_tv80_core/n447 ) );
  AOI32xp33_ASAP7_75t_L \z80_core/i_tv80_core/U379  ( .A1(
        \z80_core/i_tv80_core/LDW ), .A2(\z80_core/i_tv80_core/ts[3] ), .A3(
        \z80_core/i_tv80_core/n116 ), .B1(\z80_core/i_tv80_core/n931 ), .B2(
        \z80_core/i_tv80_core/n709 ), .Y(\z80_core/i_tv80_core/n252 ) );
  AOI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U375  ( .A1(
        \z80_core/i_tv80_core/n90 ), .A2(\z80_core/i_tv80_core/TmpAddr [8]), 
        .B1(\z80_core/i_tv80_core/n253 ), .B2(\z80_core/di_reg [0]), .C1(
        \z80_core/i_tv80_core/SP16 [8]), .C2(\z80_core/i_tv80_core/n254 ), .Y(
        \z80_core/i_tv80_core/n986 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U372  ( .A1(
        \z80_core/i_tv80_core/n88 ), .A2(\z80_core/i_tv80_core/n1021 ), .B1(
        \z80_core/i_tv80_core/n91 ), .B2(\z80_core/i_tv80_core/n1067 ), .C(
        \z80_core/i_tv80_core/n430 ), .Y(\z80_core/i_tv80_core/n188 ) );
  AOI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U371  ( .A1(
        \z80_core/i_tv80_core/PC [8]), .A2(\z80_core/i_tv80_core/n678 ), .B1(
        \z80_core/i_tv80_core/n86 ), .B2(\z80_core/i_tv80_core/n188 ), .C1(
        \z80_core/i_tv80_core/PC16 [8]), .C2(\z80_core/i_tv80_core/n85 ), .Y(
        \z80_core/i_tv80_core/n984 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/U370  ( .A(
        \z80_core/i_tv80_core/n426 ), .B(\z80_core/i_tv80_core/n980 ), .Y(
        \z80_core/i_tv80_core/n418 ) );
  OAI31xp33_ASAP7_75t_L \z80_core/i_tv80_core/U367  ( .A1(
        \z80_core/i_tv80_core/n422 ), .A2(\z80_core/i_tv80_core/n423 ), .A3(
        \z80_core/i_tv80_core/n424 ), .B(\z80_core/i_tv80_core/n717 ), .Y(
        \z80_core/i_tv80_core/n420 ) );
  OR2x2_ASAP7_75t_L \z80_core/i_tv80_core/U365  ( .A(
        \z80_core/i_tv80_core/n420 ), .B(\z80_core/i_tv80_core/LDSPHL ), .Y(
        \z80_core/i_tv80_core/n158 ) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/U358  ( .A(
        \z80_core/i_tv80_core/n878 ), .B(\z80_core/i_tv80_core/n882 ), .C(
        \z80_core/i_tv80_core/Set_BusA_To [0]), .Y(\z80_core/i_tv80_core/n132 ) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/U356  ( .A(
        \z80_core/i_tv80_core/n414 ), .B(\z80_core/i_tv80_core/n882 ), .C(
        \z80_core/i_tv80_core/Set_BusA_To [0]), .Y(\z80_core/i_tv80_core/n133 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U351  ( .A1(
        \z80_core/i_tv80_core/n132 ), .A2(\z80_core/i_tv80_core/n1017 ), .B1(
        \z80_core/i_tv80_core/n133 ), .B2(\z80_core/i_tv80_core/ID16 [0]), .C(
        \z80_core/i_tv80_core/n412 ), .Y(\z80_core/i_tv80_core/n404 ) );
  OR3x1_ASAP7_75t_L \z80_core/i_tv80_core/U348  ( .A(
        \z80_core/i_tv80_core/Set_BusA_To [0]), .B(
        \z80_core/i_tv80_core/Set_BusA_To [3]), .C(\z80_core/i_tv80_core/n878 ), .Y(\z80_core/i_tv80_core/n130 ) );
  OAI32xp33_ASAP7_75t_L \z80_core/i_tv80_core/U345  ( .A1(
        \z80_core/i_tv80_core/n404 ), .A2(\z80_core/i_tv80_core/n123 ), .A3(
        \z80_core/i_tv80_core/n405 ), .B1(\z80_core/i_tv80_core/BusA [0]), 
        .B2(\z80_core/i_tv80_core/n112 ), .Y(\z80_core/i_tv80_core/n981 ) );
  AOI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U344  ( .A1(
        \z80_core/i_tv80_core/n90 ), .A2(\z80_core/i_tv80_core/TmpAddr [9]), 
        .B1(\z80_core/i_tv80_core/n253 ), .B2(\z80_core/di_reg [1]), .C1(
        \z80_core/i_tv80_core/SP16 [9]), .C2(\z80_core/i_tv80_core/n254 ), .Y(
        \z80_core/i_tv80_core/n979 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U341  ( .A1(
        \z80_core/i_tv80_core/n88 ), .A2(\z80_core/i_tv80_core/n1015 ), .B1(
        \z80_core/i_tv80_core/n91 ), .B2(\z80_core/i_tv80_core/n1075 ), .C(
        \z80_core/i_tv80_core/n403 ), .Y(\z80_core/i_tv80_core/n182 ) );
  AOI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U340  ( .A1(
        \z80_core/i_tv80_core/PC [9]), .A2(\z80_core/i_tv80_core/n678 ), .B1(
        \z80_core/i_tv80_core/n86 ), .B2(\z80_core/i_tv80_core/n182 ), .C1(
        \z80_core/i_tv80_core/PC16 [9]), .C2(\z80_core/i_tv80_core/n85 ), .Y(
        \z80_core/i_tv80_core/n977 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U333  ( .A1(
        \z80_core/i_tv80_core/n132 ), .A2(\z80_core/i_tv80_core/n1011 ), .B1(
        \z80_core/i_tv80_core/n133 ), .B2(\z80_core/i_tv80_core/n599 ), .C(
        \z80_core/i_tv80_core/n397 ), .Y(\z80_core/i_tv80_core/n392 ) );
  OAI32xp33_ASAP7_75t_L \z80_core/i_tv80_core/U330  ( .A1(
        \z80_core/i_tv80_core/n392 ), .A2(\z80_core/i_tv80_core/n123 ), .A3(
        \z80_core/i_tv80_core/n393 ), .B1(\z80_core/i_tv80_core/BusA [1]), 
        .B2(\z80_core/i_tv80_core/n116 ), .Y(\z80_core/i_tv80_core/n974 ) );
  AOI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U329  ( .A1(
        \z80_core/i_tv80_core/n90 ), .A2(\z80_core/i_tv80_core/TmpAddr [10]), 
        .B1(\z80_core/i_tv80_core/n253 ), .B2(\z80_core/di_reg [2]), .C1(
        \z80_core/i_tv80_core/SP16 [10]), .C2(\z80_core/i_tv80_core/n254 ), 
        .Y(\z80_core/i_tv80_core/n972 ) );
  AOI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U323  ( .A1(
        \z80_core/i_tv80_core/PC [2]), .A2(\z80_core/i_tv80_core/n758 ), .B1(
        \z80_core/i_tv80_core/RegBusB [10]), .B2(\z80_core/i_tv80_core/n83 ), 
        .C1(\z80_core/i_tv80_core/RegBusB [2]), .C2(\z80_core/i_tv80_core/n84 ), .Y(\z80_core/i_tv80_core/n389 ) );
  OAI332xp33_ASAP7_75t_L \z80_core/i_tv80_core/U311  ( .A1(
        \z80_core/i_tv80_core/n563 ), .A2(\z80_core/i_tv80_core/n724 ), .A3(
        \z80_core/i_tv80_core/n139 ), .B1(\z80_core/i_tv80_core/n379 ), .B2(
        \z80_core/i_tv80_core/n380 ), .B3(\z80_core/i_tv80_core/n142 ), .C1(
        \z80_core/i_tv80_core/ACC [2]), .C2(\z80_core/i_tv80_core/n143 ), .Y(
        \z80_core/i_tv80_core/n965 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U307  ( .A1(
        \z80_core/i_tv80_core/n132 ), .A2(\z80_core/i_tv80_core/n1089 ), .B1(
        \z80_core/i_tv80_core/n133 ), .B2(\z80_core/i_tv80_core/n597 ), .C(
        \z80_core/i_tv80_core/n378 ), .Y(\z80_core/i_tv80_core/n373 ) );
  OAI32xp33_ASAP7_75t_L \z80_core/i_tv80_core/U304  ( .A1(
        \z80_core/i_tv80_core/n373 ), .A2(\z80_core/i_tv80_core/n123 ), .A3(
        \z80_core/i_tv80_core/n374 ), .B1(\z80_core/i_tv80_core/BusA [2]), 
        .B2(\z80_core/i_tv80_core/n116 ), .Y(\z80_core/i_tv80_core/n964 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U299  ( .A1(
        \z80_core/i_tv80_core/n88 ), .A2(\z80_core/i_tv80_core/n1099 ), .B1(
        \z80_core/i_tv80_core/n91 ), .B2(\z80_core/i_tv80_core/n1083 ), .C(
        \z80_core/i_tv80_core/n372 ), .Y(\z80_core/i_tv80_core/n176 ) );
  AOI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U298  ( .A1(
        \z80_core/i_tv80_core/PC [10]), .A2(\z80_core/i_tv80_core/n678 ), .B1(
        \z80_core/i_tv80_core/n86 ), .B2(\z80_core/i_tv80_core/n176 ), .C1(
        \z80_core/i_tv80_core/PC16 [10]), .C2(\z80_core/i_tv80_core/n85 ), .Y(
        \z80_core/i_tv80_core/n958 ) );
  XOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U296  ( .A(\z80_core/di_reg [7]), 
        .B(\z80_core/di_reg [6]), .Y(\z80_core/i_tv80_core/n368 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/U295  ( .A(\z80_core/di_reg [5]), .B(
        \z80_core/i_tv80_core/n368 ), .CI(\z80_core/i_tv80_core/n1185 ), .SN(
        \z80_core/i_tv80_core/n365 ) );
  XOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U294  ( .A(\z80_core/di_reg [3]), 
        .B(\z80_core/di_reg [2]), .Y(\z80_core/i_tv80_core/n367 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/U293  ( .A(\z80_core/di_reg [1]), .B(
        \z80_core/i_tv80_core/n367 ), .CI(\z80_core/i_tv80_core/n1175 ), .SN(
        \z80_core/i_tv80_core/n366 ) );
  XOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/U292  ( .A(
        \z80_core/i_tv80_core/n365 ), .B(\z80_core/i_tv80_core/n366 ), .Y(
        \z80_core/i_tv80_core/n360 ) );
  AOI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U291  ( .A1(
        \z80_core/i_tv80_core/Fp [2]), .A2(\z80_core/i_tv80_core/n764 ), .B1(
        \z80_core/i_tv80_core/IntE_FF2 ), .B2(\z80_core/i_tv80_core/n766 ), 
        .C1(\z80_core/i_tv80_core/F_Out [2]), .C2(\z80_core/i_tv80_core/n364 ), 
        .Y(\z80_core/i_tv80_core/n361 ) );
  OAI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/U290  ( .A1(
        \z80_core/i_tv80_core/n278 ), .A2(\z80_core/i_tv80_core/n360 ), .B(
        \z80_core/i_tv80_core/n358 ), .C(\z80_core/i_tv80_core/n361 ), .Y(
        \z80_core/i_tv80_core/n359 ) );
  OAI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/U289  ( .A1(
        \z80_core/i_tv80_core/IncDecZ ), .A2(\z80_core/i_tv80_core/n358 ), .B(
        \z80_core/i_tv80_core/n359 ), .C(\z80_core/i_tv80_core/n978 ), .Y(
        \z80_core/i_tv80_core/n357 ) );
  OAI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/U288  ( .A1(
        \z80_core/i_tv80_core/n356 ), .A2(\z80_core/i_tv80_core/n113 ), .B(
        \z80_core/i_tv80_core/n357 ), .C(\z80_core/i_tv80_core/n354 ), .Y(
        \z80_core/i_tv80_core/n355 ) );
  AOI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U285  ( .A1(
        \z80_core/i_tv80_core/n90 ), .A2(\z80_core/i_tv80_core/TmpAddr [11]), 
        .B1(\z80_core/i_tv80_core/n253 ), .B2(\z80_core/di_reg [3]), .C1(
        \z80_core/i_tv80_core/SP16 [11]), .C2(\z80_core/i_tv80_core/n254 ), 
        .Y(\z80_core/i_tv80_core/n952 ) );
  AOI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U279  ( .A1(
        \z80_core/i_tv80_core/PC [3]), .A2(\z80_core/i_tv80_core/n758 ), .B1(
        \z80_core/i_tv80_core/RegBusB [11]), .B2(\z80_core/i_tv80_core/n83 ), 
        .C1(\z80_core/i_tv80_core/RegBusB [3]), .C2(\z80_core/i_tv80_core/n84 ), .Y(\z80_core/i_tv80_core/n351 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U278  ( .A1(
        \z80_core/i_tv80_core/n77 ), .A2(\z80_core/i_tv80_core/n1122 ), .B1(
        \z80_core/i_tv80_core/n79 ), .B2(\z80_core/i_tv80_core/n1110 ), .C(
        \z80_core/i_tv80_core/n351 ), .Y(\z80_core/i_tv80_core/n347 ) );
  AO222x2_ASAP7_75t_L \z80_core/i_tv80_core/U277  ( .A1(
        \z80_core/i_tv80_core/n74 ), .A2(\z80_core/i_tv80_core/SP [3]), .B1(
        \z80_core/i_tv80_core/n75 ), .B2(\z80_core/i_tv80_core/F [3]), .C1(
        \z80_core/i_tv80_core/n76 ), .C2(\z80_core/i_tv80_core/ACC [3]), .Y(
        \z80_core/i_tv80_core/n348 ) );
  OAI32xp33_ASAP7_75t_L \z80_core/i_tv80_core/U275  ( .A1(
        \z80_core/i_tv80_core/n347 ), .A2(\z80_core/i_tv80_core/n348 ), .A3(
        \z80_core/i_tv80_core/n349 ), .B1(\z80_core/i_tv80_core/BusB [3]), 
        .B2(\z80_core/i_tv80_core/n116 ), .Y(\z80_core/i_tv80_core/n949 ) );
  OAI332xp33_ASAP7_75t_L \z80_core/i_tv80_core/U268  ( .A1(
        \z80_core/i_tv80_core/n561 ), .A2(\z80_core/i_tv80_core/n724 ), .A3(
        \z80_core/i_tv80_core/n139 ), .B1(\z80_core/i_tv80_core/n342 ), .B2(
        \z80_core/i_tv80_core/n343 ), .B3(\z80_core/i_tv80_core/n142 ), .C1(
        \z80_core/i_tv80_core/ACC [3]), .C2(\z80_core/i_tv80_core/n143 ), .Y(
        \z80_core/i_tv80_core/n945 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U264  ( .A1(
        \z80_core/i_tv80_core/n132 ), .A2(\z80_core/i_tv80_core/n1114 ), .B1(
        \z80_core/i_tv80_core/n133 ), .B2(\z80_core/i_tv80_core/n590 ), .C(
        \z80_core/i_tv80_core/n341 ), .Y(\z80_core/i_tv80_core/n337 ) );
  OAI32xp33_ASAP7_75t_L \z80_core/i_tv80_core/U261  ( .A1(
        \z80_core/i_tv80_core/n337 ), .A2(\z80_core/i_tv80_core/n123 ), .A3(
        \z80_core/i_tv80_core/n338 ), .B1(\z80_core/i_tv80_core/BusA [3]), 
        .B2(\z80_core/i_tv80_core/n116 ), .Y(\z80_core/i_tv80_core/n944 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U256  ( .A1(
        \z80_core/i_tv80_core/n88 ), .A2(\z80_core/i_tv80_core/n1120 ), .B1(
        \z80_core/i_tv80_core/n91 ), .B2(\z80_core/i_tv80_core/n1108 ), .C(
        \z80_core/i_tv80_core/n336 ), .Y(\z80_core/i_tv80_core/n170 ) );
  AOI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U255  ( .A1(
        \z80_core/i_tv80_core/PC [11]), .A2(\z80_core/i_tv80_core/n678 ), .B1(
        \z80_core/i_tv80_core/n86 ), .B2(\z80_core/i_tv80_core/n170 ), .C1(
        \z80_core/i_tv80_core/PC16 [11]), .C2(\z80_core/i_tv80_core/n85 ), .Y(
        \z80_core/i_tv80_core/n938 ) );
  OAI322xp33_ASAP7_75t_L \z80_core/i_tv80_core/U251  ( .A1(
        \z80_core/i_tv80_core/n1114 ), .A2(\z80_core/i_tv80_core/ExchangeAF ), 
        .A3(\z80_core/i_tv80_core/n120 ), .B1(\z80_core/i_tv80_core/ACC [3]), 
        .B2(\z80_core/i_tv80_core/n121 ), .C1(\z80_core/i_tv80_core/n915 ), 
        .C2(\z80_core/i_tv80_core/n1124 ), .Y(\z80_core/i_tv80_core/n330 ) );
  AOI322xp5_ASAP7_75t_L \z80_core/i_tv80_core/U250  ( .A1(
        \z80_core/i_tv80_core/n114 ), .A2(\z80_core/i_tv80_core/n115 ), .A3(
        \z80_core/i_tv80_core/F_Out [3]), .B1(\z80_core/i_tv80_core/ALU_Q [3]), 
        .B2(\z80_core/i_tv80_core/n953 ), .C1(\z80_core/i_tv80_core/n117 ), 
        .C2(\z80_core/i_tv80_core/n330 ), .Y(\z80_core/i_tv80_core/n328 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U249  ( .A1(
        \z80_core/i_tv80_core/n328 ), .A2(\z80_core/i_tv80_core/n111 ), .B1(
        \z80_core/i_tv80_core/n329 ), .B2(\z80_core/i_tv80_core/n113 ), .C(
        \z80_core/i_tv80_core/n108 ), .Y(\z80_core/i_tv80_core/n327 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/U239  ( .A(
        \z80_core/i_tv80_core/I_RLD ), .B(\z80_core/i_tv80_core/n903 ), .Y(
        \z80_core/i_tv80_core/n56 ) );
  AO21x1_ASAP7_75t_L \z80_core/i_tv80_core/U237  ( .A1(
        \z80_core/i_tv80_core/n320 ), .A2(\z80_core/i_tv80_core/n321 ), .B(
        \z80_core/i_tv80_core/n47 ), .Y(\z80_core/i_tv80_core/n54 ) );
  AOI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U231  ( .A1(
        \z80_core/i_tv80_core/n90 ), .A2(\z80_core/i_tv80_core/TmpAddr [12]), 
        .B1(\z80_core/i_tv80_core/n253 ), .B2(\z80_core/di_reg [4]), .C1(
        \z80_core/i_tv80_core/SP16 [12]), .C2(\z80_core/i_tv80_core/n254 ), 
        .Y(\z80_core/i_tv80_core/n928 ) );
  AOI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U224  ( .A1(
        \z80_core/i_tv80_core/PC [4]), .A2(\z80_core/i_tv80_core/n758 ), .B1(
        \z80_core/i_tv80_core/RegBusB [12]), .B2(\z80_core/i_tv80_core/n83 ), 
        .C1(\z80_core/i_tv80_core/RegBusB [4]), .C2(\z80_core/i_tv80_core/n84 ), .Y(\z80_core/i_tv80_core/n309 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U223  ( .A1(
        \z80_core/i_tv80_core/n77 ), .A2(\z80_core/i_tv80_core/n1140 ), .B1(
        \z80_core/i_tv80_core/n79 ), .B2(\z80_core/i_tv80_core/n1128 ), .C(
        \z80_core/i_tv80_core/n309 ), .Y(\z80_core/i_tv80_core/n305 ) );
  AO222x2_ASAP7_75t_L \z80_core/i_tv80_core/U222  ( .A1(
        \z80_core/i_tv80_core/n74 ), .A2(\z80_core/i_tv80_core/SP [4]), .B1(
        \z80_core/i_tv80_core/n75 ), .B2(\z80_core/i_tv80_core/F [4]), .C1(
        \z80_core/i_tv80_core/n76 ), .C2(\z80_core/i_tv80_core/ACC [4]), .Y(
        \z80_core/i_tv80_core/n306 ) );
  OAI32xp33_ASAP7_75t_L \z80_core/i_tv80_core/U220  ( .A1(
        \z80_core/i_tv80_core/n305 ), .A2(\z80_core/i_tv80_core/n306 ), .A3(
        \z80_core/i_tv80_core/n307 ), .B1(\z80_core/i_tv80_core/BusB [4]), 
        .B2(\z80_core/i_tv80_core/n116 ), .Y(\z80_core/i_tv80_core/n925 ) );
  OAI332xp33_ASAP7_75t_L \z80_core/i_tv80_core/U206  ( .A1(
        \z80_core/i_tv80_core/n288 ), .A2(\z80_core/i_tv80_core/n724 ), .A3(
        \z80_core/i_tv80_core/n139 ), .B1(\z80_core/i_tv80_core/n289 ), .B2(
        \z80_core/i_tv80_core/n290 ), .B3(\z80_core/i_tv80_core/n142 ), .C1(
        \z80_core/i_tv80_core/ACC [4]), .C2(\z80_core/i_tv80_core/n143 ), .Y(
        \z80_core/i_tv80_core/n917 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U202  ( .A1(
        \z80_core/i_tv80_core/n132 ), .A2(\z80_core/i_tv80_core/n1134 ), .B1(
        \z80_core/i_tv80_core/n133 ), .B2(\z80_core/i_tv80_core/n585 ), .C(
        \z80_core/i_tv80_core/n287 ), .Y(\z80_core/i_tv80_core/n282 ) );
  OAI32xp33_ASAP7_75t_L \z80_core/i_tv80_core/U199  ( .A1(
        \z80_core/i_tv80_core/n282 ), .A2(\z80_core/i_tv80_core/n123 ), .A3(
        \z80_core/i_tv80_core/n283 ), .B1(\z80_core/i_tv80_core/BusA [4]), 
        .B2(\z80_core/i_tv80_core/n116 ), .Y(\z80_core/i_tv80_core/n916 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U194  ( .A1(
        \z80_core/i_tv80_core/n88 ), .A2(\z80_core/i_tv80_core/n1138 ), .B1(
        \z80_core/i_tv80_core/n91 ), .B2(\z80_core/i_tv80_core/n1126 ), .C(
        \z80_core/i_tv80_core/n281 ), .Y(\z80_core/i_tv80_core/n164 ) );
  AOI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U193  ( .A1(
        \z80_core/i_tv80_core/PC [12]), .A2(\z80_core/i_tv80_core/n678 ), .B1(
        \z80_core/i_tv80_core/n86 ), .B2(\z80_core/i_tv80_core/n164 ), .C1(
        \z80_core/i_tv80_core/PC16 [12]), .C2(\z80_core/i_tv80_core/n85 ), .Y(
        \z80_core/i_tv80_core/n910 ) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/U192  ( .A(
        \z80_core/i_tv80_core/n978 ), .B(\z80_core/i_tv80_core/n114 ), .C(
        \z80_core/i_tv80_core/n278 ), .Y(\z80_core/i_tv80_core/n268 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U190  ( .A1(
        \z80_core/i_tv80_core/n915 ), .A2(\z80_core/i_tv80_core/Fp [4]), .B1(
        \z80_core/i_tv80_core/n918 ), .B2(\z80_core/i_tv80_core/n120 ), .C(
        \z80_core/i_tv80_core/n275 ), .Y(\z80_core/i_tv80_core/n273 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U187  ( .A1(
        \z80_core/i_tv80_core/n268 ), .A2(\z80_core/i_tv80_core/n269 ), .B1(
        \z80_core/i_tv80_core/n559 ), .B2(\z80_core/i_tv80_core/n113 ), .C(
        \z80_core/i_tv80_core/n266 ), .Y(\z80_core/i_tv80_core/n267 ) );
  AOI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U184  ( .A1(
        \z80_core/i_tv80_core/n90 ), .A2(\z80_core/i_tv80_core/TmpAddr [13]), 
        .B1(\z80_core/i_tv80_core/n253 ), .B2(\z80_core/di_reg [5]), .C1(
        \z80_core/i_tv80_core/SP16 [13]), .C2(\z80_core/i_tv80_core/n254 ), 
        .Y(\z80_core/i_tv80_core/n904 ) );
  AOI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U180  ( .A1(
        \z80_core/i_tv80_core/n90 ), .A2(\z80_core/i_tv80_core/TmpAddr [14]), 
        .B1(\z80_core/i_tv80_core/n253 ), .B2(\z80_core/di_reg [6]), .C1(
        \z80_core/i_tv80_core/SP16 [14]), .C2(\z80_core/i_tv80_core/n254 ), 
        .Y(\z80_core/i_tv80_core/n900 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U173  ( .A1(
        \z80_core/i_tv80_core/n1005 ), .A2(\z80_core/i_tv80_core/n132 ), .B1(
        \z80_core/i_tv80_core/n133 ), .B2(\z80_core/i_tv80_core/n572 ), .C(
        \z80_core/i_tv80_core/n260 ), .Y(\z80_core/i_tv80_core/n255 ) );
  OAI32xp33_ASAP7_75t_L \z80_core/i_tv80_core/U169  ( .A1(
        \z80_core/i_tv80_core/n255 ), .A2(\z80_core/i_tv80_core/n123 ), .A3(
        \z80_core/i_tv80_core/n256 ), .B1(\z80_core/i_tv80_core/BusA [6]), 
        .B2(\z80_core/i_tv80_core/n116 ), .Y(\z80_core/i_tv80_core/n897 ) );
  AOI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U168  ( .A1(
        \z80_core/i_tv80_core/n90 ), .A2(\z80_core/i_tv80_core/TmpAddr [15]), 
        .B1(\z80_core/i_tv80_core/n253 ), .B2(\z80_core/di_reg [7]), .C1(
        \z80_core/i_tv80_core/n254 ), .C2(\z80_core/i_tv80_core/SP16 [15]), 
        .Y(\z80_core/i_tv80_core/n895 ) );
  OAI311xp33_ASAP7_75t_L \z80_core/i_tv80_core/U165  ( .A1(
        \z80_core/i_tv80_core/n247 ), .A2(\z80_core/i_tv80_core/n1028 ), .A3(
        \z80_core/i_tv80_core/n739 ), .B1(\z80_core/i_tv80_core/n250 ), .C1(
        \z80_core/i_tv80_core/n26 ), .Y(\z80_core/i_tv80_core/n28 ) );
  NOR5xp2_ASAP7_75t_L \z80_core/i_tv80_core/U158  ( .A(
        \z80_core/i_tv80_core/n28 ), .B(\z80_core/i_tv80_core/Set_Addr_To [0]), 
        .C(\z80_core/i_tv80_core/n872 ), .D(\z80_core/i_tv80_core/n772 ), .E(
        \z80_core/i_tv80_core/n886 ), .Y(\z80_core/i_tv80_core/n21 ) );
  OAI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/U156  ( .A1(
        \z80_core/i_tv80_core/n16 ), .A2(\z80_core/i_tv80_core/n1087 ), .B(
        \z80_core/i_tv80_core/n45 ), .C(\z80_core/i_tv80_core/n244 ), .Y(
        \z80_core/i_tv80_core/n227 ) );
  A2O1A1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/U153  ( .A1(
        \z80_core/i_tv80_core/Set_Addr_To [1]), .A2(
        \z80_core/i_tv80_core/Set_Addr_To [0]), .B(\z80_core/i_tv80_core/n241 ), .C(\z80_core/i_tv80_core/n729 ), .Y(\z80_core/i_tv80_core/n39 ) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/U151  ( .A1(
        \z80_core/i_tv80_core/n772 ), .A2(\z80_core/i_tv80_core/n872 ), .B1(
        \z80_core/i_tv80_core/n240 ), .B2(\z80_core/i_tv80_core/n236 ), .Y(
        \z80_core/i_tv80_core/n33 ) );
  OR2x2_ASAP7_75t_L \z80_core/i_tv80_core/U147  ( .A(
        \z80_core/i_tv80_core/n34 ), .B(\z80_core/i_tv80_core/n32 ), .Y(
        \z80_core/i_tv80_core/n233 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U143  ( .A1(
        \z80_core/i_tv80_core/n39 ), .A2(\z80_core/i_tv80_core/n1047 ), .B1(
        \z80_core/i_tv80_core/n14 ), .B2(\z80_core/i_tv80_core/n598 ), .C(
        \z80_core/i_tv80_core/n231 ), .Y(\z80_core/i_tv80_core/n228 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U138  ( .A1(
        \z80_core/i_tv80_core/n16 ), .A2(\z80_core/i_tv80_core/n1112 ), .B1(
        \z80_core/i_tv80_core/n730 ), .B2(\z80_core/i_tv80_core/n1187 ), .C(
        \z80_core/i_tv80_core/n226 ), .Y(\z80_core/i_tv80_core/n220 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U134  ( .A1(
        \z80_core/i_tv80_core/n16 ), .A2(\z80_core/i_tv80_core/n1132 ), .B1(
        \z80_core/i_tv80_core/n730 ), .B2(\z80_core/i_tv80_core/n1185 ), .C(
        \z80_core/i_tv80_core/n219 ), .Y(\z80_core/i_tv80_core/n213 ) );
  OAI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/U130  ( .A1(
        \z80_core/i_tv80_core/n16 ), .A2(\z80_core/i_tv80_core/n1036 ), .B(
        \z80_core/i_tv80_core/n45 ), .C(\z80_core/i_tv80_core/n212 ), .Y(
        \z80_core/i_tv80_core/n206 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U127  ( .A1(
        \z80_core/i_tv80_core/n39 ), .A2(\z80_core/i_tv80_core/n1055 ), .B1(
        \z80_core/i_tv80_core/n14 ), .B2(\z80_core/i_tv80_core/n584 ), .C(
        \z80_core/i_tv80_core/n210 ), .Y(\z80_core/i_tv80_core/n207 ) );
  OAI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/U124  ( .A1(
        \z80_core/i_tv80_core/n16 ), .A2(\z80_core/i_tv80_core/n1057 ), .B(
        \z80_core/i_tv80_core/n45 ), .C(\z80_core/i_tv80_core/n205 ), .Y(
        \z80_core/i_tv80_core/n199 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U121  ( .A1(
        \z80_core/i_tv80_core/n39 ), .A2(\z80_core/i_tv80_core/n1061 ), .B1(
        \z80_core/i_tv80_core/n14 ), .B2(\z80_core/i_tv80_core/n578 ), .C(
        \z80_core/i_tv80_core/n203 ), .Y(\z80_core/i_tv80_core/n200 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U118  ( .A1(
        \z80_core/i_tv80_core/n16 ), .A2(\z80_core/i_tv80_core/n1063 ), .B1(
        \z80_core/i_tv80_core/n730 ), .B2(\z80_core/i_tv80_core/n1177 ), .C(
        \z80_core/i_tv80_core/n198 ), .Y(\z80_core/i_tv80_core/n192 ) );
  AOI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U115  ( .A1(
        \z80_core/i_tv80_core/TmpAddr [8]), .A2(\z80_core/i_tv80_core/n32 ), 
        .B1(\z80_core/i_tv80_core/RegBusC [8]), .B2(\z80_core/i_tv80_core/n33 ), .C1(\z80_core/i_tv80_core/n34 ), .C2(\z80_core/di_reg [0]), .Y(
        \z80_core/i_tv80_core/n189 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U113  ( .A1(
        \z80_core/i_tv80_core/n189 ), .A2(\z80_core/i_tv80_core/n28 ), .B1(
        \z80_core/i_tv80_core/n16 ), .B2(\z80_core/i_tv80_core/n1071 ), .C(
        \z80_core/i_tv80_core/n191 ), .Y(\z80_core/i_tv80_core/n186 ) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/U112  ( .A1(
        \z80_core/i_tv80_core/n188 ), .A2(\z80_core/i_tv80_core/n26 ), .B1(
        \z80_core/i_tv80_core/n727 ), .B2(\z80_core/i_tv80_core/PC [8]), .Y(
        \z80_core/i_tv80_core/n187 ) );
  AOI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U110  ( .A1(
        \z80_core/i_tv80_core/TmpAddr [9]), .A2(\z80_core/i_tv80_core/n32 ), 
        .B1(\z80_core/i_tv80_core/RegBusC [9]), .B2(\z80_core/i_tv80_core/n33 ), .C1(\z80_core/di_reg [1]), .C2(\z80_core/i_tv80_core/n34 ), .Y(
        \z80_core/i_tv80_core/n183 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U108  ( .A1(
        \z80_core/i_tv80_core/n183 ), .A2(\z80_core/i_tv80_core/n28 ), .B1(
        \z80_core/i_tv80_core/n16 ), .B2(\z80_core/i_tv80_core/n1079 ), .C(
        \z80_core/i_tv80_core/n185 ), .Y(\z80_core/i_tv80_core/n180 ) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/U107  ( .A1(
        \z80_core/i_tv80_core/n182 ), .A2(\z80_core/i_tv80_core/n26 ), .B1(
        \z80_core/i_tv80_core/n727 ), .B2(\z80_core/i_tv80_core/PC [9]), .Y(
        \z80_core/i_tv80_core/n181 ) );
  AOI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U105  ( .A1(
        \z80_core/i_tv80_core/TmpAddr [10]), .A2(\z80_core/i_tv80_core/n32 ), 
        .B1(\z80_core/i_tv80_core/RegBusC [10]), .B2(
        \z80_core/i_tv80_core/n33 ), .C1(\z80_core/di_reg [2]), .C2(
        \z80_core/i_tv80_core/n34 ), .Y(\z80_core/i_tv80_core/n177 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U103  ( .A1(
        \z80_core/i_tv80_core/n177 ), .A2(\z80_core/i_tv80_core/n28 ), .B1(
        \z80_core/i_tv80_core/n16 ), .B2(\z80_core/i_tv80_core/n1085 ), .C(
        \z80_core/i_tv80_core/n179 ), .Y(\z80_core/i_tv80_core/n174 ) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/U102  ( .A1(
        \z80_core/i_tv80_core/n176 ), .A2(\z80_core/i_tv80_core/n26 ), .B1(
        \z80_core/i_tv80_core/n727 ), .B2(\z80_core/i_tv80_core/PC [10]), .Y(
        \z80_core/i_tv80_core/n175 ) );
  AOI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U100  ( .A1(
        \z80_core/i_tv80_core/TmpAddr [11]), .A2(\z80_core/i_tv80_core/n32 ), 
        .B1(\z80_core/i_tv80_core/RegBusC [11]), .B2(
        \z80_core/i_tv80_core/n33 ), .C1(\z80_core/di_reg [3]), .C2(
        \z80_core/i_tv80_core/n34 ), .Y(\z80_core/i_tv80_core/n171 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U98  ( .A1(
        \z80_core/i_tv80_core/n171 ), .A2(\z80_core/i_tv80_core/n28 ), .B1(
        \z80_core/i_tv80_core/n16 ), .B2(\z80_core/i_tv80_core/n1110 ), .C(
        \z80_core/i_tv80_core/n173 ), .Y(\z80_core/i_tv80_core/n168 ) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/U97  ( .A1(
        \z80_core/i_tv80_core/n170 ), .A2(\z80_core/i_tv80_core/n26 ), .B1(
        \z80_core/i_tv80_core/n727 ), .B2(\z80_core/i_tv80_core/PC [11]), .Y(
        \z80_core/i_tv80_core/n169 ) );
  AOI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U95  ( .A1(
        \z80_core/i_tv80_core/TmpAddr [12]), .A2(\z80_core/i_tv80_core/n32 ), 
        .B1(\z80_core/i_tv80_core/RegBusC [12]), .B2(
        \z80_core/i_tv80_core/n33 ), .C1(\z80_core/di_reg [4]), .C2(
        \z80_core/i_tv80_core/n34 ), .Y(\z80_core/i_tv80_core/n165 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U93  ( .A1(
        \z80_core/i_tv80_core/n165 ), .A2(\z80_core/i_tv80_core/n28 ), .B1(
        \z80_core/i_tv80_core/n16 ), .B2(\z80_core/i_tv80_core/n1128 ), .C(
        \z80_core/i_tv80_core/n167 ), .Y(\z80_core/i_tv80_core/n162 ) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/U92  ( .A1(
        \z80_core/i_tv80_core/n164 ), .A2(\z80_core/i_tv80_core/n26 ), .B1(
        \z80_core/i_tv80_core/n727 ), .B2(\z80_core/i_tv80_core/PC [12]), .Y(
        \z80_core/i_tv80_core/n163 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U84  ( .A1(
        \z80_core/i_tv80_core/n749 ), .A2(\z80_core/i_tv80_core/n132 ), .B1(
        \z80_core/i_tv80_core/n133 ), .B2(\z80_core/i_tv80_core/n565 ), .C(
        \z80_core/i_tv80_core/n154 ), .Y(\z80_core/i_tv80_core/n149 ) );
  OAI32xp33_ASAP7_75t_L \z80_core/i_tv80_core/U81  ( .A1(
        \z80_core/i_tv80_core/n149 ), .A2(\z80_core/i_tv80_core/n123 ), .A3(
        \z80_core/i_tv80_core/n150 ), .B1(\z80_core/i_tv80_core/BusA [7]), 
        .B2(\z80_core/i_tv80_core/n116 ), .Y(\z80_core/i_tv80_core/n870 ) );
  OAI332xp33_ASAP7_75t_L \z80_core/i_tv80_core/U77  ( .A1(
        \z80_core/i_tv80_core/n57 ), .A2(\z80_core/i_tv80_core/n724 ), .A3(
        \z80_core/i_tv80_core/n139 ), .B1(\z80_core/i_tv80_core/n140 ), .B2(
        \z80_core/i_tv80_core/n141 ), .B3(\z80_core/i_tv80_core/n142 ), .C1(
        \z80_core/i_tv80_core/ACC [5]), .C2(\z80_core/i_tv80_core/n143 ), .Y(
        \z80_core/i_tv80_core/n868 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U73  ( .A1(
        \z80_core/i_tv80_core/n1154 ), .A2(\z80_core/i_tv80_core/n132 ), .B1(
        \z80_core/i_tv80_core/n133 ), .B2(\z80_core/i_tv80_core/n581 ), .C(
        \z80_core/i_tv80_core/n135 ), .Y(\z80_core/i_tv80_core/n126 ) );
  OAI32xp33_ASAP7_75t_L \z80_core/i_tv80_core/U70  ( .A1(
        \z80_core/i_tv80_core/n126 ), .A2(\z80_core/i_tv80_core/n123 ), .A3(
        \z80_core/i_tv80_core/n128 ), .B1(\z80_core/i_tv80_core/BusA [5]), 
        .B2(\z80_core/i_tv80_core/n116 ), .Y(\z80_core/i_tv80_core/n867 ) );
  OAI322xp33_ASAP7_75t_L \z80_core/i_tv80_core/U66  ( .A1(
        \z80_core/i_tv80_core/n1154 ), .A2(\z80_core/i_tv80_core/ExchangeAF ), 
        .A3(\z80_core/i_tv80_core/n120 ), .B1(\z80_core/i_tv80_core/ACC [5]), 
        .B2(\z80_core/i_tv80_core/n121 ), .C1(\z80_core/i_tv80_core/n915 ), 
        .C2(\z80_core/i_tv80_core/n1160 ), .Y(\z80_core/i_tv80_core/n118 ) );
  AOI322xp5_ASAP7_75t_L \z80_core/i_tv80_core/U65  ( .A1(
        \z80_core/i_tv80_core/n114 ), .A2(\z80_core/i_tv80_core/n115 ), .A3(
        \z80_core/i_tv80_core/F_Out [5]), .B1(\z80_core/i_tv80_core/n953 ), 
        .B2(\z80_core/i_tv80_core/ALU_Q [1]), .C1(\z80_core/i_tv80_core/n117 ), 
        .C2(\z80_core/i_tv80_core/n118 ), .Y(\z80_core/i_tv80_core/n110 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U64  ( .A1(
        \z80_core/i_tv80_core/n110 ), .A2(\z80_core/i_tv80_core/n111 ), .B1(
        \z80_core/i_tv80_core/n556 ), .B2(\z80_core/i_tv80_core/n113 ), .C(
        \z80_core/i_tv80_core/n108 ), .Y(\z80_core/i_tv80_core/n109 ) );
  AOI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U61  ( .A1(
        \z80_core/i_tv80_core/TmpAddr [13]), .A2(\z80_core/i_tv80_core/n32 ), 
        .B1(\z80_core/i_tv80_core/RegBusC [13]), .B2(
        \z80_core/i_tv80_core/n33 ), .C1(\z80_core/di_reg [5]), .C2(
        \z80_core/i_tv80_core/n34 ), .Y(\z80_core/i_tv80_core/n105 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U59  ( .A1(
        \z80_core/i_tv80_core/n105 ), .A2(\z80_core/i_tv80_core/n28 ), .B1(
        \z80_core/i_tv80_core/n16 ), .B2(\z80_core/i_tv80_core/n1144 ), .C(
        \z80_core/i_tv80_core/n107 ), .Y(\z80_core/i_tv80_core/n102 ) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/U58  ( .A1(
        \z80_core/i_tv80_core/n104 ), .A2(\z80_core/i_tv80_core/n26 ), .B1(
        \z80_core/i_tv80_core/n727 ), .B2(\z80_core/i_tv80_core/PC [13]), .Y(
        \z80_core/i_tv80_core/n103 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U54  ( .A1(
        \z80_core/i_tv80_core/n88 ), .A2(\z80_core/i_tv80_core/n1009 ), .B1(
        \z80_core/i_tv80_core/n91 ), .B2(\z80_core/i_tv80_core/n1146 ), .C(
        \z80_core/i_tv80_core/n101 ), .Y(\z80_core/i_tv80_core/n96 ) );
  AOI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U53  ( .A1(
        \z80_core/i_tv80_core/n678 ), .A2(\z80_core/i_tv80_core/PC [14]), .B1(
        \z80_core/i_tv80_core/n86 ), .B2(\z80_core/i_tv80_core/n96 ), .C1(
        \z80_core/i_tv80_core/PC16 [14]), .C2(\z80_core/i_tv80_core/n85 ), .Y(
        \z80_core/i_tv80_core/n855 ) );
  AOI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U52  ( .A1(
        \z80_core/i_tv80_core/TmpAddr [14]), .A2(\z80_core/i_tv80_core/n32 ), 
        .B1(\z80_core/i_tv80_core/RegBusC [14]), .B2(
        \z80_core/i_tv80_core/n33 ), .C1(\z80_core/di_reg [6]), .C2(
        \z80_core/i_tv80_core/n34 ), .Y(\z80_core/i_tv80_core/n97 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U50  ( .A1(
        \z80_core/i_tv80_core/n97 ), .A2(\z80_core/i_tv80_core/n28 ), .B1(
        \z80_core/i_tv80_core/n16 ), .B2(\z80_core/i_tv80_core/n1148 ), .C(
        \z80_core/i_tv80_core/n98 ), .Y(\z80_core/i_tv80_core/n94 ) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/U49  ( .A1(
        \z80_core/i_tv80_core/n96 ), .A2(\z80_core/i_tv80_core/n26 ), .B1(
        \z80_core/i_tv80_core/n727 ), .B2(\z80_core/i_tv80_core/PC [14]), .Y(
        \z80_core/i_tv80_core/n95 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U45  ( .A1(
        \z80_core/i_tv80_core/n88 ), .A2(\z80_core/i_tv80_core/n755 ), .B1(
        \z80_core/i_tv80_core/n1150 ), .B2(\z80_core/i_tv80_core/n91 ), .C(
        \z80_core/i_tv80_core/n92 ), .Y(\z80_core/i_tv80_core/n25 ) );
  AOI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U44  ( .A1(
        \z80_core/i_tv80_core/n678 ), .A2(\z80_core/i_tv80_core/PC [15]), .B1(
        \z80_core/i_tv80_core/n86 ), .B2(\z80_core/i_tv80_core/n25 ), .C1(
        \z80_core/i_tv80_core/PC16 [15]), .C2(\z80_core/i_tv80_core/n85 ), .Y(
        \z80_core/i_tv80_core/n851 ) );
  AOI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U42  ( .A1(
        \z80_core/i_tv80_core/PC [6]), .A2(\z80_core/i_tv80_core/n758 ), .B1(
        \z80_core/i_tv80_core/RegBusB [14]), .B2(\z80_core/i_tv80_core/n83 ), 
        .C1(\z80_core/i_tv80_core/RegBusB [6]), .C2(\z80_core/i_tv80_core/n84 ), .Y(\z80_core/i_tv80_core/n81 ) );
  OAI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/U21  ( .A1(
        \z80_core/i_tv80_core/n16 ), .A2(\z80_core/i_tv80_core/n1040 ), .B(
        \z80_core/i_tv80_core/n45 ), .C(\z80_core/i_tv80_core/n46 ), .Y(
        \z80_core/i_tv80_core/n37 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U18  ( .A1(
        \z80_core/i_tv80_core/n39 ), .A2(\z80_core/i_tv80_core/n854 ), .B1(
        \z80_core/i_tv80_core/n14 ), .B2(\z80_core/i_tv80_core/n604 ), .C(
        \z80_core/i_tv80_core/n42 ), .Y(\z80_core/i_tv80_core/n38 ) );
  AOI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/U11  ( .A1(
        \z80_core/i_tv80_core/TmpAddr [15]), .A2(\z80_core/i_tv80_core/n32 ), 
        .B1(\z80_core/i_tv80_core/RegBusC [15]), .B2(
        \z80_core/i_tv80_core/n33 ), .C1(\z80_core/di_reg [7]), .C2(
        \z80_core/i_tv80_core/n34 ), .Y(\z80_core/i_tv80_core/n27 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U9  ( .A1(
        \z80_core/i_tv80_core/n27 ), .A2(\z80_core/i_tv80_core/n28 ), .B1(
        \z80_core/i_tv80_core/n16 ), .B2(\z80_core/i_tv80_core/n1152 ), .C(
        \z80_core/i_tv80_core/n30 ), .Y(\z80_core/i_tv80_core/n23 ) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/U8  ( .A1(
        \z80_core/i_tv80_core/n25 ), .A2(\z80_core/i_tv80_core/n26 ), .B1(
        \z80_core/i_tv80_core/n727 ), .B2(\z80_core/i_tv80_core/PC [15]), .Y(
        \z80_core/i_tv80_core/n24 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/U5  ( .A1(
        \z80_core/i_tv80_core/n16 ), .A2(\z80_core/i_tv80_core/n1038 ), .B1(
        \z80_core/i_tv80_core/n730 ), .B2(\z80_core/i_tv80_core/n1175 ), .C(
        \z80_core/i_tv80_core/n20 ), .Y(\z80_core/i_tv80_core/n10 ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/BusB_reg[6]  ( .D(
        \z80_core/i_tv80_core/n850 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/BusB [6]) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/BusA_reg[5]  ( .D(
        \z80_core/i_tv80_core/n867 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/BusA [5]) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/BusA_reg[7]  ( .D(
        \z80_core/i_tv80_core/n870 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/BusA [7]) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/BusA_reg[6]  ( .D(
        \z80_core/i_tv80_core/n897 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/BusA [6]) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/BusA_reg[4]  ( .D(
        \z80_core/i_tv80_core/n916 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/BusA [4]) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/BusB_reg[4]  ( .D(
        \z80_core/i_tv80_core/n925 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/BusB [4]) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/BusA_reg[3]  ( .D(
        \z80_core/i_tv80_core/n944 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/BusA [3]) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/BusB_reg[3]  ( .D(
        \z80_core/i_tv80_core/n949 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/BusB [3]) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/BusA_reg[2]  ( .D(
        \z80_core/i_tv80_core/n964 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/BusA [2]) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/BusB_reg[2]  ( .D(
        \z80_core/i_tv80_core/n969 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/BusB [2]) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/BusA_reg[1]  ( .D(
        \z80_core/i_tv80_core/n974 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/BusA [1]) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/BusA_reg[0]  ( .D(
        \z80_core/i_tv80_core/n981 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/BusA [0]) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/BusB_reg[5]  ( .D(
        \z80_core/i_tv80_core/n1024 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/BusB [5]) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/IncDecZ_reg  ( .D(
        \z80_core/i_tv80_core/n1045 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/IncDecZ ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/RegAddrA_r_reg[0]  ( .D(
        \z80_core/i_tv80_core/n1094 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/RegAddrA_r [0]) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/RegAddrA_r_reg[2]  ( .D(
        \z80_core/i_tv80_core/n1095 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/RegAddrA_r [2]) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/RegAddrB_r_reg[0]  ( .D(
        \z80_core/i_tv80_core/n1096 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/RegAddrB_r [0]) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/RegAddrB_r_reg[2]  ( .D(
        \z80_core/i_tv80_core/n1097 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/RegAddrB_r [2]) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/RegAddrC_reg[2]  ( .D(
        \z80_core/i_tv80_core/n1100 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/RegAddrC [2]) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/RegAddrC_reg[1]  ( .D(
        \z80_core/i_tv80_core/n1101 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/RegAddrC [1]) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/RegAddrC_reg[0]  ( .D(
        \z80_core/i_tv80_core/n1102 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/RegAddrC [0]) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/BusB_reg[1]  ( .D(
        \z80_core/i_tv80_core/n1171 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/BusB [1]) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/RegAddrA_r_reg[1]  ( .D(
        \z80_core/i_tv80_core/n1180 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/RegAddrA_r [1]) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/RegAddrB_r_reg[1]  ( .D(
        \z80_core/i_tv80_core/n1181 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/RegAddrB_r [1]) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/BusB_reg[7]  ( .D(
        \z80_core/i_tv80_core/n1194 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/BusB [7]) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/RegBusA_r_reg[7]  ( .D(
        \z80_core/i_tv80_core/n1195 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/RegBusA_r [7]) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/RegBusA_r_reg[6]  ( .D(
        \z80_core/i_tv80_core/n1196 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/RegBusA_r [6]) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/RegBusA_r_reg[5]  ( .D(
        \z80_core/i_tv80_core/n1197 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/RegBusA_r [5]) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/RegBusA_r_reg[4]  ( .D(
        \z80_core/i_tv80_core/n1198 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/RegBusA_r [4]) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/RegBusA_r_reg[3]  ( .D(
        \z80_core/i_tv80_core/n1199 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/RegBusA_r [3]) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/RegBusA_r_reg[2]  ( .D(
        \z80_core/i_tv80_core/n1200 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/RegBusA_r [2]) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/RegBusA_r_reg[1]  ( .D(
        \z80_core/i_tv80_core/n1201 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/RegBusA_r [1]) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/RegBusA_r_reg[0]  ( .D(
        \z80_core/i_tv80_core/n1202 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/RegBusA_r [0]) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/RegBusA_r_reg[15]  ( .D(
        \z80_core/i_tv80_core/n1203 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/RegBusA_r [15]) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/RegBusA_r_reg[14]  ( .D(
        \z80_core/i_tv80_core/n1204 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/RegBusA_r [14]) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/RegBusA_r_reg[13]  ( .D(
        \z80_core/i_tv80_core/n1205 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/RegBusA_r [13]) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/RegBusA_r_reg[12]  ( .D(
        \z80_core/i_tv80_core/n1206 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/RegBusA_r [12]) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/RegBusA_r_reg[11]  ( .D(
        \z80_core/i_tv80_core/n1207 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/RegBusA_r [11]) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/RegBusA_r_reg[10]  ( .D(
        \z80_core/i_tv80_core/n1208 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/RegBusA_r [10]) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/RegBusA_r_reg[9]  ( .D(
        \z80_core/i_tv80_core/n1209 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/RegBusA_r [9]) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/RegBusA_r_reg[8]  ( .D(
        \z80_core/i_tv80_core/n1210 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/RegBusA_r [8]) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/BusB_reg[0]  ( .D(
        \z80_core/i_tv80_core/n1211 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/BusB [0]) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U717  ( .A(
        \z80_core/i_tv80_core/i_mcode/n391 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n647 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U716  ( .A(
        \z80_core/i_tv80_core/i_mcode/n280 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n644 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U715  ( .A(
        \z80_core/i_tv80_core/i_mcode/n290 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n643 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U714  ( .A(
        \z80_core/i_tv80_core/i_mcode/n292 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n641 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U713  ( .A(
        \z80_core/i_tv80_core/i_mcode/n611 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n637 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U712  ( .A(
        \z80_core/i_tv80_core/i_mcode/n526 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n148 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U711  ( .A(
        \z80_core/i_tv80_core/i_mcode/n425 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n147 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U710  ( .A(
        \z80_core/i_tv80_core/i_mcode/n592 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n146 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U709  ( .A(
        \z80_core/i_tv80_core/i_mcode/n601 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n145 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U708  ( .A(
        \z80_core/i_tv80_core/i_mcode/n287 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n143 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U707  ( .A(
        \z80_core/i_tv80_core/i_mcode/n155 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n141 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U706  ( .A(
        \z80_core/i_tv80_core/i_mcode/n261 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n140 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U705  ( .A(
        \z80_core/i_tv80_core/i_mcode/n322 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n139 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U704  ( .A(
        \z80_core/i_tv80_core/i_mcode/n288 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n138 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U703  ( .A(
        \z80_core/i_tv80_core/i_mcode/n474 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n136 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U702  ( .A(
        \z80_core/i_tv80_core/i_mcode/n533 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n135 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U701  ( .A(
        \z80_core/i_tv80_core/i_mcode/n193 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n133 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U693  ( .A(
        \z80_core/i_tv80_core/i_mcode/n515 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n131 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U690  ( .A(
        \z80_core/i_tv80_core/i_mcode/n236 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n130 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U686  ( .A(
        \z80_core/i_tv80_core/i_mcode/n481 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n127 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U685  ( .A(
        \z80_core/i_tv80_core/i_mcode/n252 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n126 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U683  ( .A(
        \z80_core/i_tv80_core/i_mcode/n291 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n125 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U671  ( .A(
        \z80_core/i_tv80_core/i_mcode/n384 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n124 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U645  ( .A(
        \z80_core/i_tv80_core/i_mcode/n247 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n123 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U638  ( .A(
        \z80_core/i_tv80_core/i_mcode/n406 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n122 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U584  ( .A(
        \z80_core/i_tv80_core/i_mcode/n535 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n121 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U520  ( .A(
        \z80_core/i_tv80_core/i_mcode/n596 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n120 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U515  ( .A(
        \z80_core/i_tv80_core/I_BT ), .Y(\z80_core/i_tv80_core/i_mcode/n118 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U514  ( .A(
        \z80_core/i_tv80_core/i_mcode/n528 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n113 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U513  ( .A(
        \z80_core/i_tv80_core/i_mcode/n358 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n112 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U512  ( .A(
        \z80_core/i_tv80_core/i_mcode/n429 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n111 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U511  ( .A(
        \z80_core/i_tv80_core/i_mcode/n493 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n110 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U510  ( .A(
        \z80_core/i_tv80_core/i_mcode/n235 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n106 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U509  ( .A(
        \z80_core/i_tv80_core/i_mcode/n555 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n104 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U508  ( .A(
        \z80_core/i_tv80_core/i_mcode/n250 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n101 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U507  ( .A(
        \z80_core/i_tv80_core/i_mcode/n492 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n99 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U506  ( .A(
        \z80_core/i_tv80_core/i_mcode/n624 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n97 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U505  ( .A(
        \z80_core/i_tv80_core/i_mcode/n308 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n96 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U504  ( .A(
        \z80_core/i_tv80_core/i_mcode/n370 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n95 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U503  ( .A(
        \z80_core/i_tv80_core/i_mcode/n423 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n94 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U502  ( .A(
        \z80_core/i_tv80_core/i_mcode/n215 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n93 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U501  ( .A(
        \z80_core/i_tv80_core/i_mcode/n503 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n92 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U500  ( .A(
        \z80_core/i_tv80_core/i_mcode/n245 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n91 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U499  ( .A(
        \z80_core/i_tv80_core/i_mcode/n547 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n90 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U498  ( .A(
        \z80_core/i_tv80_core/i_mcode/n469 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n89 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U497  ( .A(
        \z80_core/i_tv80_core/i_mcode/n361 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n88 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U496  ( .A(
        \z80_core/i_tv80_core/i_mcode/n338 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n87 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U495  ( .A(
        \z80_core/i_tv80_core/i_mcode/n331 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n86 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U494  ( .A(
        \z80_core/i_tv80_core/i_mcode/n422 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n85 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U493  ( .A(
        \z80_core/i_tv80_core/i_mcode/n426 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n84 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U492  ( .A(
        \z80_core/i_tv80_core/i_mcode/n436 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n83 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U491  ( .A(
        \z80_core/i_tv80_core/i_mcode/n305 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n82 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U490  ( .A(
        \z80_core/i_tv80_core/i_mcode/n368 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n81 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U489  ( .A(
        \z80_core/i_tv80_core/i_mcode/n403 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n80 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U488  ( .A(
        \z80_core/i_tv80_core/i_mcode/n202 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n79 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U487  ( .A(
        \z80_core/i_tv80_core/i_mcode/n276 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n78 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U486  ( .A(
        \z80_core/i_tv80_core/i_mcode/n433 ), .Y(
        \z80_core/i_tv80_core/Arith16 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U485  ( .A(
        \z80_core/i_tv80_core/i_mcode/n434 ), .Y(\z80_core/i_tv80_core/JumpE )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U484  ( .A(
        \z80_core/i_tv80_core/i_mcode/n200 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n75 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U483  ( .A(
        \z80_core/i_tv80_core/i_mcode/n451 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n74 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U482  ( .A(
        \z80_core/i_tv80_core/i_mcode/n463 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n73 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U481  ( .A(
        \z80_core/i_tv80_core/i_mcode/n411 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n72 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U480  ( .A(
        \z80_core/i_tv80_core/i_mcode/n170 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n71 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U479  ( .A(
        \z80_core/i_tv80_core/i_mcode/n330 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n70 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U478  ( .A(
        \z80_core/i_tv80_core/i_mcode/n420 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n69 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U477  ( .A(
        \z80_core/i_tv80_core/i_mcode/n309 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n68 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U476  ( .A(
        \z80_core/i_tv80_core/i_mcode/n439 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n67 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U475  ( .A(
        \z80_core/i_tv80_core/i_mcode/n228 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n66 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U474  ( .A(
        \z80_core/i_tv80_core/i_mcode/n257 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n65 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U473  ( .A(
        \z80_core/i_tv80_core/Special_LD [1]), .Y(
        \z80_core/i_tv80_core/i_mcode/n64 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U472  ( .A(
        \z80_core/i_tv80_core/i_mcode/n231 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n62 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U471  ( .A(
        \z80_core/i_tv80_core/i_mcode/n523 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n61 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U470  ( .A(
        \z80_core/i_tv80_core/i_mcode/n194 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n60 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U469  ( .A(
        \z80_core/i_tv80_core/i_mcode/n389 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n59 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U468  ( .A(
        \z80_core/i_tv80_core/i_mcode/n293 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n58 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U467  ( .A(
        \z80_core/i_tv80_core/i_mcode/n153 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n57 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U466  ( .A(
        \z80_core/i_tv80_core/i_mcode/n345 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n56 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U465  ( .A(
        \z80_core/i_tv80_core/i_mcode/n393 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n55 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U464  ( .A(
        \z80_core/i_tv80_core/i_mcode/n208 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n54 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U463  ( .A(
        \z80_core/i_tv80_core/i_mcode/n253 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n53 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U462  ( .A(
        \z80_core/i_tv80_core/i_mcode/n549 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n52 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U461  ( .A(
        \z80_core/i_tv80_core/i_mcode/n224 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n50 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U460  ( .A(
        \z80_core/i_tv80_core/i_mcode/n314 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n49 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U459  ( .A(
        \z80_core/i_tv80_core/i_mcode/n379 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n48 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U458  ( .A(
        \z80_core/i_tv80_core/I_RETN ), .Y(\z80_core/i_tv80_core/i_mcode/n46 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U457  ( .A(
        \z80_core/i_tv80_core/i_mcode/n354 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n44 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U456  ( .A(
        \z80_core/i_tv80_core/i_mcode/n230 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n43 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U455  ( .A(
        \z80_core/i_tv80_core/IntCycle ), .Y(
        \z80_core/i_tv80_core/i_mcode/n42 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U454  ( .A(
        \z80_core/i_tv80_core/i_mcode/n238 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n41 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U453  ( .A(
        \z80_core/i_tv80_core/i_mcode/n219 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n40 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U452  ( .A(
        \z80_core/i_tv80_core/i_mcode/n444 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n39 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U451  ( .A(
        \z80_core/i_tv80_core/F [7]), .Y(\z80_core/i_tv80_core/i_mcode/n38 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U450  ( .A(
        \z80_core/i_tv80_core/i_mcode/n273 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n37 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U449  ( .A(
        \z80_core/i_tv80_core/i_mcode/n372 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n34 ) );
  NOR4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U448  ( .A(
        \z80_core/i_tv80_core/i_mcode/n271 ), .B(
        \z80_core/i_tv80_core/i_mcode/n272 ), .C(
        \z80_core/i_tv80_core/i_mcode/n273 ), .D(
        \z80_core/i_tv80_core/i_mcode/n274 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n269 ) );
  AOI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U447  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n130 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n106 ), .B(
        \z80_core/i_tv80_core/i_mcode/n500 ), .C(
        \z80_core/i_tv80_core/i_mcode/n501 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n496 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U446  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n132 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n19 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n131 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n23 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n346 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U445  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n23 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n132 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n11 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n19 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n300 ) );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U444  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n191 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n192 ), .B(
        \z80_core/i_tv80_core/i_mcode/n193 ), .C(\z80_core/mcycle[0] ), .Y(
        \z80_core/i_tv80_core/i_mcode/n190 ) );
  AOI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U443  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n137 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n192 ), .B(
        \z80_core/i_tv80_core/i_mcode/n281 ), .C(
        \z80_core/i_tv80_core/i_mcode/n282 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n268 ) );
  AOI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U442  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n288 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n192 ), .B(
        \z80_core/i_tv80_core/i_mcode/n289 ), .C(
        \z80_core/i_tv80_core/i_mcode/n282 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n284 ) );
  NOR3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U441  ( .A(
        \z80_core/i_tv80_core/i_mcode/n26 ), .B(
        \z80_core/i_tv80_core/i_mcode/n171 ), .C(
        \z80_core/i_tv80_core/i_mcode/n415 ), .Y(\z80_core/i_tv80_core/RstP )
         );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U440  ( .A(
        \z80_core/i_tv80_core/i_mcode/n584 ), .B(
        \z80_core/i_tv80_core/i_mcode/n19 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n615 ) );
  NOR3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U439  ( .A(
        \z80_core/i_tv80_core/i_mcode/n169 ), .B(
        \z80_core/i_tv80_core/i_mcode/n170 ), .C(
        \z80_core/i_tv80_core/i_mcode/n180 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n198 ) );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U438  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n5 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n169 ), .B(
        \z80_core/i_tv80_core/i_mcode/n85 ), .C(
        \z80_core/i_tv80_core/i_mcode/n405 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n401 ) );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U437  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n382 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n383 ), .B(
        \z80_core/i_tv80_core/i_mcode/n384 ), .C(
        \z80_core/i_tv80_core/i_mcode/n385 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n381 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U436  ( .A(
        \z80_core/i_tv80_core/i_mcode/n620 ), .B(
        \z80_core/i_tv80_core/i_mcode/n604 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n530 ) );
  AOI21xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U435  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n217 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n156 ), .B(
        \z80_core/i_tv80_core/i_mcode/n75 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n233 ) );
  AOI21xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U434  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n649 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n648 ), .B(\z80_core/i_tv80_core/n67 ), 
        .Y(\z80_core/i_tv80_core/i_mcode/n395 ) );
  AOI21xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U433  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n83 ), .A2(\z80_core/i_tv80_core/n67 ), 
        .B(\z80_core/i_tv80_core/i_mcode/n311 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n310 ) );
  AOI21xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U432  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n419 ), .A2(\z80_core/i_tv80_core/n67 ), 
        .B(\z80_core/i_tv80_core/i_mcode/n420 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n330 ) );
  AOI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U431  ( .A1(
        \z80_core/i_tv80_core/n67 ), .A2(\z80_core/i_tv80_core/i_mcode/n224 ), 
        .B(\z80_core/i_tv80_core/i_mcode/n342 ), .C(
        \z80_core/i_tv80_core/i_mcode/n324 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n333 ) );
  OAI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U430  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n480 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n156 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n101 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n481 ), .Y(\z80_core/i_tv80_core/LDW )
         );
  NOR3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U429  ( .A(
        \z80_core/i_tv80_core/i_mcode/n3 ), .B(
        \z80_core/i_tv80_core/i_mcode/n18 ), .C(
        \z80_core/i_tv80_core/i_mcode/n640 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n277 ) );
  OAI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U428  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n119 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n239 ), .B1(\z80_core/mcycle[0] ), .B2(
        \z80_core/i_tv80_core/i_mcode/n355 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n352 ) );
  AOI21xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U427  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n279 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n23 ), .B(
        \z80_core/i_tv80_core/i_mcode/n103 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n306 ) );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U426  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n266 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n78 ), .B(
        \z80_core/i_tv80_core/i_mcode/n23 ), .C(
        \z80_core/i_tv80_core/i_mcode/n267 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n258 ) );
  NOR4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U425  ( .A(
        \z80_core/i_tv80_core/I_RRD ), .B(\z80_core/i_tv80_core/I_RLD ), .C(
        \z80_core/i_tv80_core/I_BTR ), .D(\z80_core/i_tv80_core/I_BT ), .Y(
        \z80_core/i_tv80_core/i_mcode/n154 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U424  ( .A(
        \z80_core/i_tv80_core/i_mcode/n382 ), .B(
        \z80_core/i_tv80_core/i_mcode/n204 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n213 ) );
  OAI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U423  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n180 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n4 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n129 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n475 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n505 ) );
  OA22x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U422  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n24 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n513 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n264 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n38 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n514 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U421  ( .A(
        \z80_core/i_tv80_core/i_mcode/n639 ), .B(
        \z80_core/i_tv80_core/i_mcode/n147 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n456 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U420  ( .A(
        \z80_core/i_tv80_core/i_mcode/n23 ), .B(
        \z80_core/i_tv80_core/i_mcode/n11 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n298 ) );
  OAI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U419  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n275 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n175 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n68 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n638 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n272 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U418  ( .A(
        \z80_core/i_tv80_core/i_mcode/n638 ), .B(\z80_core/i_tv80_core/n63 ), 
        .Y(\z80_core/i_tv80_core/i_mcode/n582 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U417  ( .A(
        \z80_core/i_tv80_core/i_mcode/n98 ), .B(
        \z80_core/i_tv80_core/i_mcode/n462 ), .C(\z80_core/i_tv80_core/n63 ), 
        .D(\z80_core/i_tv80_core/i_mcode/n638 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n399 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U416  ( .A(
        \z80_core/i_tv80_core/i_mcode/n577 ), .B(
        \z80_core/i_tv80_core/i_mcode/n578 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n301 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U415  ( .A(
        \z80_core/i_tv80_core/i_mcode/n578 ), .B(
        \z80_core/i_tv80_core/i_mcode/n579 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n418 ) );
  INVxp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U414  ( .A(
        \z80_core/i_tv80_core/i_mcode/n505 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n47 ) );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U413  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n457 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n156 ), .B(
        \z80_core/i_tv80_core/i_mcode/n182 ), .C(
        \z80_core/i_tv80_core/i_mcode/n174 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n511 ) );
  OAI21xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U412  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n5 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n400 ), .B(
        \z80_core/i_tv80_core/i_mcode/n424 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n311 ) );
  OAI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U411  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n66 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n251 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n117 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n239 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n353 ) );
  OAI21xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U410  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n110 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n99 ), .B(
        \z80_core/i_tv80_core/i_mcode/n251 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n491 ) );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U409  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n5 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n277 ), .B(
        \z80_core/i_tv80_core/i_mcode/n298 ), .C(
        \z80_core/i_tv80_core/i_mcode/n202 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n305 ) );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U408  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n641 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n5 ), .B(
        \z80_core/i_tv80_core/i_mcode/n298 ), .C(
        \z80_core/i_tv80_core/i_mcode/n50 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n297 ) );
  NOR3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U407  ( .A(
        \z80_core/i_tv80_core/i_mcode/n182 ), .B(
        \z80_core/i_tv80_core/i_mcode/n517 ), .C(
        \z80_core/i_tv80_core/i_mcode/n142 ), .Y(\z80_core/i_tv80_core/I_RRD )
         );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U406  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n166 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n167 ), .B(
        \z80_core/i_tv80_core/i_mcode/n168 ), .C(
        \z80_core/i_tv80_core/i_mcode/n5 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n165 ) );
  NOR3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U405  ( .A(
        \z80_core/i_tv80_core/i_mcode/n142 ), .B(
        \z80_core/i_tv80_core/i_mcode/n182 ), .C(
        \z80_core/i_tv80_core/i_mcode/n440 ), .Y(\z80_core/i_tv80_core/I_RLD )
         );
  OAI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U404  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n116 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n171 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n5 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n440 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n439 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U403  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n471 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n14 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n472 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n13 ), .C(
        \z80_core/i_tv80_core/i_mcode/n5 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n467 ) );
  AOI21xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U402  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n564 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n251 ), .B(
        \z80_core/i_tv80_core/i_mcode/n13 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n562 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U401  ( .A(
        \z80_core/i_tv80_core/i_mcode/n169 ), .B(
        \z80_core/i_tv80_core/i_mcode/n17 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n247 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U400  ( .A(
        \z80_core/i_tv80_core/i_mcode/n169 ), .B(
        \z80_core/i_tv80_core/i_mcode/n124 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n545 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U399  ( .A(
        \z80_core/i_tv80_core/F [2]), .Y(\z80_core/i_tv80_core/i_mcode/n24 )
         );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U398  ( .A(
        \z80_core/i_tv80_core/i_mcode/n425 ), .B(
        \z80_core/i_tv80_core/i_mcode/n169 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n470 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U397  ( .A(
        \z80_core/i_tv80_core/i_mcode/n625 ), .B(
        \z80_core/i_tv80_core/i_mcode/n580 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n410 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U396  ( .A(
        \z80_core/i_tv80_core/i_mcode/n604 ), .B(
        \z80_core/i_tv80_core/i_mcode/n624 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n538 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U395  ( .A(
        \z80_core/i_tv80_core/i_mcode/n621 ), .B(
        \z80_core/i_tv80_core/i_mcode/n584 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n501 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U394  ( .A(
        \z80_core/i_tv80_core/i_mcode/n16 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n23 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U393  ( .A(
        \z80_core/i_tv80_core/i_mcode/n174 ), .B(
        \z80_core/i_tv80_core/i_mcode/n156 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n445 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U392  ( .A(
        \z80_core/i_tv80_core/i_mcode/n116 ), .B(
        \z80_core/i_tv80_core/i_mcode/n180 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n414 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U391  ( .A(
        \z80_core/i_tv80_core/i_mcode/n639 ), .B(
        \z80_core/i_tv80_core/i_mcode/n180 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n322 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U390  ( .A(
        \z80_core/i_tv80_core/i_mcode/n114 ), .B(
        \z80_core/i_tv80_core/i_mcode/n180 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n266 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U389  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n128 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n477 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n110 ), .B2(\z80_core/i_tv80_core/mc[2] ), .C(\z80_core/i_tv80_core/i_mcode/n485 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n484 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U388  ( .A(
        \z80_core/i_tv80_core/i_mcode/n14 ), .B(
        \z80_core/i_tv80_core/i_mcode/n299 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n292 ) );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U387  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n545 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n546 ), .B(
        \z80_core/i_tv80_core/i_mcode/n14 ), .C(
        \z80_core/i_tv80_core/i_mcode/n566 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n550 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U386  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n314 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n643 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n56 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n14 ), .C(
        \z80_core/i_tv80_core/i_mcode/n282 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n326 ) );
  AOI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U385  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n327 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n14 ), .B(
        \z80_core/i_tv80_core/i_mcode/n328 ), .C(
        \z80_core/i_tv80_core/i_mcode/n329 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n325 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U384  ( .A(
        \z80_core/mcycle[0] ), .B(\z80_core/i_tv80_core/i_mcode/n14 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n556 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U383  ( .A(
        \z80_core/i_tv80_core/i_mcode/n14 ), .B(
        \z80_core/i_tv80_core/i_mcode/n19 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n290 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U382  ( .A(
        \z80_core/i_tv80_core/i_mcode/n599 ), .B(\z80_core/i_tv80_core/n51 ), 
        .Y(\z80_core/i_tv80_core/i_mcode/n425 ) );
  AOI31xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U381  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n98 ), .A2(\z80_core/i_tv80_core/n51 ), 
        .A3(\z80_core/i_tv80_core/i_mcode/n462 ), .B(
        \z80_core/i_tv80_core/i_mcode/n73 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n170 ) );
  INVxp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U380  ( .A(
        \z80_core/i_tv80_core/i_mcode/n18 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n21 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U379  ( .A(
        \z80_core/i_tv80_core/i_mcode/n98 ), .B(
        \z80_core/i_tv80_core/i_mcode/n18 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n547 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U378  ( .A(
        \z80_core/i_tv80_core/i_mcode/n635 ), .B(
        \z80_core/i_tv80_core/i_mcode/n12 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n20 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U377  ( .A(
        \z80_core/i_tv80_core/i_mcode/n14 ), .B(\z80_core/i_tv80_core/n63 ), 
        .Y(\z80_core/i_tv80_core/i_mcode/n19 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U376  ( .A(
        \z80_core/i_tv80_core/i_mcode/n634 ), .B(\z80_core/i_tv80_core/IR [0]), 
        .Y(\z80_core/i_tv80_core/i_mcode/n599 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U375  ( .A(
        \z80_core/i_tv80_core/i_mcode/n108 ), .B(
        \z80_core/i_tv80_core/i_mcode/n642 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n625 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U374  ( .A(
        \z80_core/i_tv80_core/i_mcode/n567 ), .B(
        \z80_core/i_tv80_core/i_mcode/n1 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n612 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U373  ( .A(
        \z80_core/i_tv80_core/i_mcode/n32 ), .B(
        \z80_core/i_tv80_core/i_mcode/n5 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n17 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U372  ( .A(
        \z80_core/i_tv80_core/i_mcode/n15 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n16 ) );
  INVxp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U371  ( .A(
        \z80_core/i_tv80_core/i_mcode/n642 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n15 ) );
  OR2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U370  ( .A(
        \z80_core/i_tv80_core/i_mcode/n30 ), .B(\z80_core/i_tv80_core/n63 ), 
        .Y(\z80_core/i_tv80_core/i_mcode/n299 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U369  ( .A(
        \z80_core/i_tv80_core/n63 ), .B(\z80_core/i_tv80_core/i_mcode/n19 ), 
        .Y(\z80_core/i_tv80_core/i_mcode/n280 ) );
  AOI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U368  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n56 ), .A2(\z80_core/i_tv80_core/n63 ), 
        .B(\z80_core/i_tv80_core/i_mcode/n323 ), .C(
        \z80_core/i_tv80_core/i_mcode/n324 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n315 ) );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U367  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n545 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n546 ), .B(\z80_core/i_tv80_core/n63 ), 
        .C(\z80_core/i_tv80_core/i_mcode/n539 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n541 ) );
  INVxp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U366  ( .A(
        \z80_core/i_tv80_core/i_mcode/n13 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n14 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U365  ( .A(
        \z80_core/i_tv80_core/IR [4]), .Y(\z80_core/i_tv80_core/i_mcode/n30 )
         );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U364  ( .A(
        \z80_core/i_tv80_core/i_mcode/n98 ), .B(
        \z80_core/i_tv80_core/i_mcode/n3 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n12 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U363  ( .A(
        \z80_core/i_tv80_core/i_mcode/n26 ), .B(
        \z80_core/i_tv80_core/i_mcode/n528 ), .Y(
        \z80_core/i_tv80_core/ExchangeRS ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U362  ( .A(
        \z80_core/i_tv80_core/i_mcode/n142 ), .B(\z80_core/i_tv80_core/mc[6] ), 
        .Y(\z80_core/i_tv80_core/i_mcode/n261 ) );
  NOR4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U361  ( .A(
        \z80_core/i_tv80_core/i_mcode/n443 ), .B(
        \z80_core/i_tv80_core/i_mcode/n109 ), .C(
        \z80_core/i_tv80_core/i_mcode/n196 ), .D(
        \z80_core/i_tv80_core/i_mcode/n39 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n441 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U360  ( .A(
        \z80_core/i_tv80_core/mc[6] ), .B(\z80_core/i_tv80_core/i_mcode/n141 ), 
        .Y(\z80_core/i_tv80_core/i_mcode/n270 ) );
  AO221x1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U358  ( .A1(
        \z80_core/i_tv80_core/mc[2] ), .A2(\z80_core/i_tv80_core/i_mcode/n83 ), 
        .B1(\z80_core/i_tv80_core/i_mcode/n164 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n103 ), .C(
        \z80_core/i_tv80_core/i_mcode/n165 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n162 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U357  ( .A(
        \z80_core/i_tv80_core/i_mcode/n26 ), .B(\z80_core/i_tv80_core/mc[6] ), 
        .Y(\z80_core/i_tv80_core/i_mcode/n287 ) );
  NOR4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U356  ( .A(
        \z80_core/i_tv80_core/i_mcode/n461 ), .B(
        \z80_core/i_tv80_core/i_mcode/n403 ), .C(
        \z80_core/i_tv80_core/i_mcode/n358 ), .D(
        \z80_core/i_tv80_core/i_mcode/n71 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n460 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U355  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n489 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n291 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n94 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n137 ), .C(
        \z80_core/i_tv80_core/i_mcode/n490 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n487 ) );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U354  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n83 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n141 ), .B(\z80_core/i_tv80_core/mc[6] ), 
        .C(\z80_core/i_tv80_core/mc[5] ), .Y(
        \z80_core/i_tv80_core/i_mcode/n488 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U352  ( .A(
        \z80_core/i_tv80_core/mc[6] ), .B(\z80_core/mcycle[0] ), .Y(
        \z80_core/i_tv80_core/i_mcode/n391 ) );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U350  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n186 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n187 ), .B(
        \z80_core/i_tv80_core/i_mcode/n25 ), .C(\z80_core/i_tv80_core/mc[6] ), 
        .Y(\z80_core/i_tv80_core/i_mcode/n185 ) );
  NOR4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U349  ( .A(
        \z80_core/i_tv80_core/i_mcode/n561 ), .B(
        \z80_core/i_tv80_core/i_mcode/n562 ), .C(
        \z80_core/i_tv80_core/i_mcode/n43 ), .D(
        \z80_core/i_tv80_core/i_mcode/n414 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n551 ) );
  NOR3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U348  ( .A(
        \z80_core/i_tv80_core/i_mcode/n214 ), .B(
        \z80_core/i_tv80_core/i_mcode/n215 ), .C(
        \z80_core/i_tv80_core/i_mcode/n216 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n205 ) );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U347  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n205 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n27 ), .B(
        \z80_core/i_tv80_core/i_mcode/n206 ), .C(\z80_core/i_tv80_core/mc[6] ), 
        .Y(\z80_core/i_tv80_core/tstates [1]) );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U346  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n242 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n243 ), .B(
        \z80_core/i_tv80_core/i_mcode/n33 ), .C(
        \z80_core/i_tv80_core/i_mcode/n244 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n241 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U344  ( .A(
        \z80_core/i_tv80_core/IR [7]), .Y(\z80_core/i_tv80_core/i_mcode/n100 )
         );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U342  ( .A(
        \z80_core/i_tv80_core/mc[2] ), .B(\z80_core/i_tv80_core/i_mcode/n5 ), 
        .Y(\z80_core/i_tv80_core/i_mcode/n156 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U341  ( .A(
        \z80_core/i_tv80_core/i_mcode/n27 ), .B(
        \z80_core/i_tv80_core/i_mcode/n410 ), .Y(\z80_core/i_tv80_core/SetDI )
         );
  AOI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U340  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n421 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n166 ), .B(
        \z80_core/i_tv80_core/i_mcode/n167 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n455 ) );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U339  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n35 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n33 ), .B(
        \z80_core/i_tv80_core/i_mcode/n454 ), .C(
        \z80_core/i_tv80_core/i_mcode/n455 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n453 ) );
  AOI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U338  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n148 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n525 ), .B(
        \z80_core/i_tv80_core/i_mcode/n141 ), .C(
        \z80_core/i_tv80_core/i_mcode/n6 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n524 ) );
  NOR3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U337  ( .A(
        \z80_core/i_tv80_core/i_mcode/n456 ), .B(
        \z80_core/i_tv80_core/i_mcode/n167 ), .C(
        \z80_core/i_tv80_core/i_mcode/n26 ), .Y(\z80_core/i_tv80_core/Halt )
         );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U336  ( .A(
        \z80_core/i_tv80_core/i_mcode/n480 ), .B(
        \z80_core/i_tv80_core/i_mcode/n182 ), .Y(\z80_core/i_tv80_core/Inc_WZ ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U333  ( .A(
        \z80_core/i_tv80_core/i_mcode/n470 ), .B(
        \z80_core/i_tv80_core/i_mcode/n167 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n420 ) );
  AOI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U332  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n291 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n224 ), .B(
        \z80_core/i_tv80_core/i_mcode/n414 ), .C(
        \z80_core/i_tv80_core/i_mcode/n571 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n570 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U331  ( .A1(
        \z80_core/mcycle[0] ), .A2(\z80_core/i_tv80_core/i_mcode/n52 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n28 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n594 ), .C(
        \z80_core/i_tv80_core/i_mcode/n595 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n569 ) );
  AOI31xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U330  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n406 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n167 ), .A3(
        \z80_core/i_tv80_core/i_mcode/n407 ), .B(\z80_core/mcycle[0] ), .Y(
        \z80_core/i_tv80_core/i_mcode/n405 ) );
  NOR3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U329  ( .A(
        \z80_core/i_tv80_core/i_mcode/n26 ), .B(
        \z80_core/i_tv80_core/i_mcode/n101 ), .C(
        \z80_core/i_tv80_core/i_mcode/n515 ), .Y(\z80_core/i_tv80_core/Call )
         );
  AOI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U328  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n648 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n649 ), .B(
        \z80_core/i_tv80_core/i_mcode/n237 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n376 ) );
  AOI31xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U327  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n238 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n320 ), .A3(
        \z80_core/i_tv80_core/i_mcode/n376 ), .B(
        \z80_core/i_tv80_core/i_mcode/n239 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n375 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U326  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n135 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n59 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n532 ), .B2(\z80_core/mcycle[0] ), .C(
        \z80_core/i_tv80_core/i_mcode/n426 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n531 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U325  ( .A(
        \z80_core/i_tv80_core/i_mcode/n182 ), .B(\z80_core/mcycle[0] ), .Y(
        \z80_core/i_tv80_core/i_mcode/n193 ) );
  NOR4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U324  ( .A(
        \z80_core/i_tv80_core/i_mcode/n378 ), .B(
        \z80_core/i_tv80_core/i_mcode/n223 ), .C(
        \z80_core/i_tv80_core/i_mcode/n379 ), .D(
        \z80_core/i_tv80_core/i_mcode/n380 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n362 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U323  ( .A(
        \z80_core/i_tv80_core/i_mcode/n141 ), .B(
        \z80_core/i_tv80_core/i_mcode/n351 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n364 ) );
  AOI31xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U322  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n348 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n349 ), .A3(
        \z80_core/i_tv80_core/i_mcode/n350 ), .B(
        \z80_core/i_tv80_core/i_mcode/n351 ), .Y(
        \z80_core/i_tv80_core/Set_Addr_To [2]) );
  AOI31xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U321  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n386 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n387 ), .A3(
        \z80_core/i_tv80_core/i_mcode/n350 ), .B(
        \z80_core/i_tv80_core/i_mcode/n351 ), .Y(
        \z80_core/i_tv80_core/Set_Addr_To [0]) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U320  ( .A(
        \z80_core/i_tv80_core/i_mcode/n25 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n142 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U318  ( .A(
        \z80_core/i_tv80_core/i_mcode/n607 ), .B(
        \z80_core/i_tv80_core/i_mcode/n167 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n586 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U317  ( .A(
        \z80_core/i_tv80_core/i_mcode/n28 ), .B(\z80_core/i_tv80_core/n51 ), 
        .Y(\z80_core/i_tv80_core/i_mcode/n623 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U316  ( .A(
        \z80_core/i_tv80_core/i_mcode/n100 ), .B(
        \z80_core/i_tv80_core/i_mcode/n645 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n584 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U314  ( .A(
        \z80_core/i_tv80_core/i_mcode/n182 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n132 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U313  ( .A(
        \z80_core/i_tv80_core/i_mcode/n167 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n63 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U310  ( .A(
        \z80_core/i_tv80_core/n63 ), .Y(\z80_core/i_tv80_core/i_mcode/n31 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U309  ( .A(
        \z80_core/i_tv80_core/i_mcode/n638 ), .B(
        \z80_core/i_tv80_core/i_mcode/n28 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n600 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U308  ( .A(
        \z80_core/i_tv80_core/n51 ), .Y(\z80_core/i_tv80_core/i_mcode/n638 )
         );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U306  ( .A(
        \z80_core/i_tv80_core/i_mcode/n612 ), .B(
        \z80_core/i_tv80_core/i_mcode/n585 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n279 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U305  ( .A(
        \z80_core/i_tv80_core/IR [4]), .B(\z80_core/i_tv80_core/n63 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n264 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U304  ( .A(
        \z80_core/i_tv80_core/n63 ), .B(\z80_core/i_tv80_core/i_mcode/n13 ), 
        .Y(\z80_core/i_tv80_core/i_mcode/n18 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U303  ( .A(
        \z80_core/i_tv80_core/i_mcode/n518 ), .B(
        \z80_core/i_tv80_core/i_mcode/n116 ), .Y(\z80_core/i_tv80_core/I_BC )
         );
  AOI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U301  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n389 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n596 ), .B(
        \z80_core/i_tv80_core/i_mcode/n533 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n595 ) );
  NOR4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U298  ( .A(
        \z80_core/i_tv80_core/i_mcode/n87 ), .B(
        \z80_core/i_tv80_core/i_mcode/n279 ), .C(
        \z80_core/i_tv80_core/i_mcode/n102 ), .D(
        \z80_core/i_tv80_core/i_mcode/n79 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n459 ) );
  AOI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U297  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n127 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n358 ), .B(\z80_core/i_tv80_core/I_INRC ), .C(\z80_core/i_tv80_core/i_mcode/n57 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n521 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U296  ( .A(
        \z80_core/i_tv80_core/i_mcode/n131 ), .B(
        \z80_core/i_tv80_core/i_mcode/n132 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n158 ) );
  AOI31xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U295  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n50 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n66 ), .A3(
        \z80_core/i_tv80_core/i_mcode/n544 ), .B(
        \z80_core/i_tv80_core/i_mcode/n29 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n571 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U294  ( .A(
        \z80_core/i_tv80_core/i_mcode/n142 ), .B(
        \z80_core/i_tv80_core/i_mcode/n255 ), .Y(
        \z80_core/i_tv80_core/Special_LD [1]) );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U293  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n170 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n139 ), .B(
        \z80_core/i_tv80_core/i_mcode/n330 ), .C(
        \z80_core/i_tv80_core/i_mcode/n13 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n329 ) );
  AOI31xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U289  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n291 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n224 ), .A3(
        \z80_core/i_tv80_core/i_mcode/n292 ), .B(
        \z80_core/i_tv80_core/i_mcode/n58 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n283 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U288  ( .A(
        \z80_core/i_tv80_core/i_mcode/n144 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n26 ) );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U286  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n109 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n200 ), .B(
        \z80_core/i_tv80_core/i_mcode/n11 ), .C(
        \z80_core/i_tv80_core/i_mcode/n201 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n199 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U284  ( .A(
        \z80_core/i_tv80_core/i_mcode/n475 ), .B(
        \z80_core/i_tv80_core/i_mcode/n518 ), .Y(\z80_core/i_tv80_core/I_RETN ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U282  ( .A(
        \z80_core/i_tv80_core/i_mcode/n33 ), .B(
        \z80_core/i_tv80_core/i_mcode/n238 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n234 ) );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U281  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n525 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n591 ), .B(
        \z80_core/i_tv80_core/i_mcode/n573 ), .C(
        \z80_core/i_tv80_core/i_mcode/n597 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n389 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U280  ( .A(
        \z80_core/i_tv80_core/i_mcode/n251 ), .B(\z80_core/mcycle[0] ), .Y(
        \z80_core/i_tv80_core/i_mcode/n227 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U279  ( .A(
        \z80_core/i_tv80_core/i_mcode/n563 ), .B(
        \z80_core/i_tv80_core/i_mcode/n572 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n608 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U278  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n223 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n137 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n224 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n17 ), .C(
        \z80_core/i_tv80_core/i_mcode/n225 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n210 ) );
  NOR3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U276  ( .A(
        \z80_core/i_tv80_core/i_mcode/n122 ), .B(
        \z80_core/i_tv80_core/i_mcode/n63 ), .C(
        \z80_core/i_tv80_core/i_mcode/n361 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n369 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U275  ( .A(
        \z80_core/i_tv80_core/i_mcode/n119 ), .B(
        \z80_core/i_tv80_core/i_mcode/n518 ), .Y(\z80_core/i_tv80_core/I_BT )
         );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U274  ( .A(
        \z80_core/i_tv80_core/i_mcode/n29 ), .B(
        \z80_core/i_tv80_core/i_mcode/n638 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n581 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U273  ( .A(
        \z80_core/i_tv80_core/i_mcode/n620 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n636 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U272  ( .A(
        \z80_core/i_tv80_core/i_mcode/n631 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n635 ) );
  OR2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U271  ( .A(
        \z80_core/i_tv80_core/i_mcode/n5 ), .B(\z80_core/mcycle[0] ), .Y(
        \z80_core/i_tv80_core/i_mcode/n180 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U269  ( .A(
        \z80_core/i_tv80_core/i_mcode/n454 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n105 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U268  ( .A(
        \z80_core/i_tv80_core/i_mcode/n264 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n642 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U267  ( .A(
        \z80_core/i_tv80_core/i_mcode/n108 ), .B(
        \z80_core/i_tv80_core/i_mcode/n18 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n622 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U266  ( .A(
        \z80_core/i_tv80_core/i_mcode/n26 ), .B(
        \z80_core/i_tv80_core/i_mcode/n409 ), .Y(\z80_core/i_tv80_core/SetEI )
         );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U265  ( .A(
        \z80_core/i_tv80_core/i_mcode/n430 ), .B(
        \z80_core/i_tv80_core/i_mcode/n26 ), .Y(
        \z80_core/i_tv80_core/Prefix [1]) );
  AOI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U264  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n431 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n432 ), .B(
        \z80_core/i_tv80_core/i_mcode/n26 ), .Y(
        \z80_core/i_tv80_core/Prefix [0]) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U263  ( .A(
        \z80_core/i_tv80_core/i_mcode/n318 ), .B(
        \z80_core/i_tv80_core/i_mcode/n267 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n411 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U262  ( .A(
        \z80_core/i_tv80_core/i_mcode/n26 ), .B(
        \z80_core/i_tv80_core/i_mcode/n519 ), .Y(\z80_core/i_tv80_core/I_CPL )
         );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U261  ( .A(
        \z80_core/i_tv80_core/i_mcode/n26 ), .B(
        \z80_core/i_tv80_core/i_mcode/n482 ), .Y(\z80_core/i_tv80_core/LDSPHL ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U260  ( .A(
        \z80_core/i_tv80_core/i_mcode/n26 ), .B(
        \z80_core/i_tv80_core/i_mcode/n516 ), .Y(\z80_core/i_tv80_core/I_SCF )
         );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U259  ( .A(
        \z80_core/i_tv80_core/i_mcode/n26 ), .B(
        \z80_core/i_tv80_core/i_mcode/n520 ), .Y(\z80_core/i_tv80_core/I_CCF )
         );
  AOI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U258  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n389 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n422 ), .B(
        \z80_core/i_tv80_core/i_mcode/n126 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n558 ) );
  NOR3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U257  ( .A(
        \z80_core/i_tv80_core/i_mcode/n423 ), .B(
        \z80_core/i_tv80_core/i_mcode/n138 ), .C(
        \z80_core/i_tv80_core/i_mcode/n26 ), .Y(\z80_core/i_tv80_core/stop )
         );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U254  ( .A(
        \z80_core/i_tv80_core/i_mcode/n26 ), .B(
        \z80_core/i_tv80_core/i_mcode/n69 ), .Y(
        \z80_core/i_tv80_core/ExchangeRp ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U253  ( .A(
        \z80_core/i_tv80_core/i_mcode/n347 ), .B(
        \z80_core/i_tv80_core/i_mcode/n158 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n314 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U252  ( .A(
        \z80_core/i_tv80_core/i_mcode/n311 ), .B(
        \z80_core/i_tv80_core/i_mcode/n91 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n332 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U250  ( .A(
        \z80_core/i_tv80_core/i_mcode/n26 ), .B(
        \z80_core/i_tv80_core/i_mcode/n483 ), .Y(\z80_core/i_tv80_core/JumpXY ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U247  ( .A(
        \z80_core/i_tv80_core/i_mcode/n33 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n32 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U246  ( .A(
        \z80_core/i_tv80_core/i_mcode/n17 ), .B(
        \z80_core/i_tv80_core/i_mcode/n202 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n201 ) );
  NOR3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U245  ( .A(
        \z80_core/i_tv80_core/i_mcode/n250 ), .B(
        \z80_core/i_tv80_core/i_mcode/n215 ), .C(
        \z80_core/i_tv80_core/i_mcode/n237 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n629 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U244  ( .A(
        \z80_core/i_tv80_core/i_mcode/n137 ), .B(
        \z80_core/i_tv80_core/i_mcode/n227 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n217 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U243  ( .A(
        \z80_core/i_tv80_core/i_mcode/n547 ), .B(
        \z80_core/i_tv80_core/i_mcode/n548 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n539 ) );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U242  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n94 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n41 ), .B(
        \z80_core/i_tv80_core/i_mcode/n227 ), .C(
        \z80_core/i_tv80_core/i_mcode/n237 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n219 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U241  ( .A(
        \z80_core/i_tv80_core/i_mcode/n532 ), .B(
        \z80_core/i_tv80_core/i_mcode/n121 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n549 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U240  ( .A(
        \z80_core/i_tv80_core/i_mcode/n145 ), .B(
        \z80_core/i_tv80_core/i_mcode/n578 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n532 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U239  ( .A(
        \z80_core/i_tv80_core/i_mcode/n97 ), .B(
        \z80_core/i_tv80_core/i_mcode/n606 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n602 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U238  ( .A(
        \z80_core/i_tv80_core/i_mcode/n245 ), .B(
        \z80_core/i_tv80_core/i_mcode/n466 ), .C(
        \z80_core/i_tv80_core/i_mcode/n423 ), .D(
        \z80_core/i_tv80_core/i_mcode/n202 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n368 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U237  ( .A(
        \z80_core/i_tv80_core/i_mcode/n423 ), .B(
        \z80_core/i_tv80_core/i_mcode/n171 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n197 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U233  ( .A(
        \z80_core/i_tv80_core/i_mcode/n621 ), .B(
        \z80_core/i_tv80_core/i_mcode/n622 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n529 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U232  ( .A(
        \z80_core/i_tv80_core/i_mcode/n572 ), .B(
        \z80_core/i_tv80_core/i_mcode/n51 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n475 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U231  ( .A(
        \z80_core/i_tv80_core/i_mcode/n588 ), .B(
        \z80_core/i_tv80_core/i_mcode/n577 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n356 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U230  ( .A(
        \z80_core/i_tv80_core/i_mcode/n627 ), .B(
        \z80_core/i_tv80_core/i_mcode/n630 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n598 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U229  ( .A(
        \z80_core/i_tv80_core/i_mcode/n367 ), .B(
        \z80_core/i_tv80_core/i_mcode/n358 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n451 ) );
  AOI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U228  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n137 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n102 ), .B(
        \z80_core/i_tv80_core/i_mcode/n86 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n312 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U227  ( .A(
        \z80_core/i_tv80_core/i_mcode/n356 ), .B(
        \z80_core/i_tv80_core/i_mcode/n55 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n355 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U226  ( .A(
        \z80_core/i_tv80_core/i_mcode/n553 ), .B(
        \z80_core/i_tv80_core/i_mcode/n85 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n157 ) );
  AOI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U225  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n537 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n538 ), .B(
        \z80_core/i_tv80_core/i_mcode/n539 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n245 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U224  ( .A(
        \z80_core/i_tv80_core/i_mcode/n308 ), .B(
        \z80_core/i_tv80_core/i_mcode/n428 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n370 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U222  ( .A(
        \z80_core/i_tv80_core/i_mcode/n560 ), .B(
        \z80_core/i_tv80_core/i_mcode/n104 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n536 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U220  ( .A(
        \z80_core/i_tv80_core/i_mcode/n418 ), .B(
        \z80_core/i_tv80_core/i_mcode/n301 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n393 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U219  ( .A(
        \z80_core/i_tv80_core/i_mcode/n385 ), .B(
        \z80_core/i_tv80_core/i_mcode/n45 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n396 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U218  ( .A(
        \z80_core/i_tv80_core/i_mcode/n383 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n119 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U217  ( .A(
        \z80_core/i_tv80_core/i_mcode/n356 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n116 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U216  ( .A(
        \z80_core/i_tv80_core/i_mcode/n204 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n129 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U215  ( .A(
        \z80_core/i_tv80_core/i_mcode/n537 ), .B(
        \z80_core/i_tv80_core/i_mcode/n598 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n415 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U214  ( .A(
        \z80_core/i_tv80_core/i_mcode/n192 ), .B(
        \z80_core/i_tv80_core/i_mcode/n191 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n438 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U213  ( .A(
        \z80_core/i_tv80_core/i_mcode/n192 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n117 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U212  ( .A(
        \z80_core/i_tv80_core/i_mcode/n191 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n115 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U211  ( .A(
        \z80_core/i_tv80_core/mc[2] ), .B(\z80_core/i_tv80_core/i_mcode/n5 ), 
        .Y(\z80_core/i_tv80_core/i_mcode/n11 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U210  ( .A(
        \z80_core/i_tv80_core/i_mcode/n391 ), .B(\z80_core/i_tv80_core/n67 ), 
        .Y(\z80_core/i_tv80_core/i_mcode/n533 ) );
  AOI21xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U208  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n63 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n404 ), .B(
        \z80_core/i_tv80_core/i_mcode/n469 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n468 ) );
  OAI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U207  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n142 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n230 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n427 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n27 ), .Y(
        \z80_core/i_tv80_core/Read_To_Acc ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U206  ( .A(
        \z80_core/i_tv80_core/ISet [0]), .B(
        \z80_core/i_tv80_core/i_mcode/n142 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n155 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U205  ( .A(
        \z80_core/i_tv80_core/i_mcode/n584 ), .B(
        \z80_core/i_tv80_core/i_mcode/n585 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n583 ) );
  AOI21xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U204  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n25 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n222 ), .B(\z80_core/i_tv80_core/mc[6] ), 
        .Y(\z80_core/i_tv80_core/i_mcode/n221 ) );
  INVxp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U203  ( .A(
        \z80_core/i_tv80_core/mc[3] ), .Y(\z80_core/i_tv80_core/i_mcode/n649 )
         );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U201  ( .A(
        \z80_core/i_tv80_core/IR [7]), .B(\z80_core/i_tv80_core/i_mcode/n645 ), 
        .Y(\z80_core/i_tv80_core/i_mcode/n406 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U200  ( .A(
        \z80_core/i_tv80_core/n63 ), .B(\z80_core/i_tv80_core/i_mcode/n30 ), 
        .Y(\z80_core/i_tv80_core/i_mcode/n513 ) );
  AOI221x1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U199  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n3 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n472 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n38 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n639 ), .C(
        \z80_core/i_tv80_core/i_mcode/n512 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n457 ) );
  NAND2x1p5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U198  ( .A(
        \z80_core/i_tv80_core/mc[3] ), .B(\z80_core/i_tv80_core/i_mcode/n134 ), 
        .Y(\z80_core/i_tv80_core/i_mcode/n182 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U196  ( .A(
        \z80_core/i_tv80_core/i_mcode/n137 ), .B(
        \z80_core/i_tv80_core/i_mcode/n25 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n474 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U195  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n252 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n194 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n253 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n33 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n540 ) );
  OAI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U192  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n29 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n345 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n346 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n347 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n342 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U191  ( .A(
        \z80_core/i_tv80_core/i_mcode/n5 ), .B(
        \z80_core/i_tv80_core/i_mcode/n156 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n291 ) );
  OAI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U190  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n263 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n290 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n283 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n13 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n289 ) );
  AOI21xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U189  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n106 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n137 ), .B(
        \z80_core/i_tv80_core/i_mcode/n274 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n307 ) );
  OAI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U188  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n29 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n293 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n300 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n159 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n296 ) );
  OAI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U187  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n280 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n263 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n283 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n31 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n281 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U186  ( .A(
        \z80_core/i_tv80_core/i_mcode/n495 ), .B(
        \z80_core/i_tv80_core/i_mcode/n20 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n444 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U185  ( .A(
        \z80_core/i_tv80_core/i_mcode/n20 ), .B(
        \z80_core/i_tv80_core/i_mcode/n377 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n238 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U184  ( .A(
        \z80_core/i_tv80_core/i_mcode/n599 ), .B(
        \z80_core/i_tv80_core/i_mcode/n1 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n526 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U183  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n28 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n498 ), .B1(\z80_core/mcycle[0] ), .B2(
        \z80_core/i_tv80_core/i_mcode/n191 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n497 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U182  ( .A(
        \z80_core/i_tv80_core/i_mcode/n599 ), .B(
        \z80_core/i_tv80_core/i_mcode/n628 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n592 ) );
  AOI31xp67_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U178  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n288 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n377 ), .A3(
        \z80_core/i_tv80_core/i_mcode/n20 ), .B(
        \z80_core/i_tv80_core/i_mcode/n511 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n510 ) );
  OAI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U177  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n115 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n138 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n499 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n171 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n506 ) );
  AOI21xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U176  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n256 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n257 ), .B(
        \z80_core/i_tv80_core/i_mcode/n142 ), .Y(
        \z80_core/i_tv80_core/Special_LD [0]) );
  OAI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U175  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n157 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n533 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n534 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n33 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n426 ) );
  OAI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U174  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n423 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n33 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n170 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n139 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n267 ) );
  OAI21xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U173  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n254 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n142 ), .B(
        \z80_core/i_tv80_core/i_mcode/n64 ), .Y(
        \z80_core/i_tv80_core/Special_LD [2]) );
  OAI21xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U172  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n137 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n425 ), .B(
        \z80_core/i_tv80_core/i_mcode/n122 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n424 ) );
  OAI21xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U171  ( .A1(
        \z80_core/mcycle[0] ), .A2(\z80_core/i_tv80_core/i_mcode/n393 ), .B(
        \z80_core/i_tv80_core/i_mcode/n394 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n380 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U170  ( .A(
        \z80_core/i_tv80_core/i_mcode/n625 ), .B(
        \z80_core/i_tv80_core/i_mcode/n610 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n482 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U169  ( .A(
        \z80_core/i_tv80_core/i_mcode/n33 ), .B(
        \z80_core/i_tv80_core/i_mcode/n5 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n239 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U168  ( .A(
        \z80_core/i_tv80_core/i_mcode/n610 ), .B(
        \z80_core/i_tv80_core/i_mcode/n98 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n202 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U167  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n63 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n404 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n123 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n71 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n402 ) );
  AOI21xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U166  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n122 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n425 ), .B(
        \z80_core/i_tv80_core/i_mcode/n102 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n465 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U165  ( .A(
        \z80_core/i_tv80_core/i_mcode/n122 ), .B(
        \z80_core/i_tv80_core/i_mcode/n573 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n596 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U163  ( .A(
        \z80_core/i_tv80_core/i_mcode/n304 ), .B(
        \z80_core/i_tv80_core/i_mcode/n174 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n250 ) );
  AOI21xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U162  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n616 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n586 ), .B(
        \z80_core/i_tv80_core/i_mcode/n65 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n255 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U161  ( .A(
        \z80_core/i_tv80_core/i_mcode/n586 ), .B(
        \z80_core/i_tv80_core/i_mcode/n633 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n257 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U160  ( .A(
        \z80_core/i_tv80_core/i_mcode/n619 ), .B(
        \z80_core/i_tv80_core/i_mcode/n580 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n176 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U159  ( .A(
        \z80_core/i_tv80_core/i_mcode/n97 ), .B(
        \z80_core/i_tv80_core/i_mcode/n593 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n179 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U158  ( .A(
        \z80_core/i_tv80_core/i_mcode/n593 ), .B(
        \z80_core/i_tv80_core/i_mcode/n12 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n168 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U157  ( .A(
        \z80_core/i_tv80_core/i_mcode/n149 ), .B(
        \z80_core/i_tv80_core/i_mcode/n626 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n431 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U155  ( .A(
        \z80_core/i_tv80_core/i_mcode/n149 ), .B(
        \z80_core/i_tv80_core/i_mcode/n619 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n429 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U154  ( .A(
        \z80_core/i_tv80_core/i_mcode/n610 ), .B(
        \z80_core/i_tv80_core/i_mcode/n107 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n483 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U153  ( .A(
        \z80_core/i_tv80_core/i_mcode/n122 ), .B(
        \z80_core/i_tv80_core/i_mcode/n601 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n535 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U152  ( .A(
        \z80_core/i_tv80_core/i_mcode/n593 ), .B(
        \z80_core/i_tv80_core/i_mcode/n51 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n565 ) );
  OAI21xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U151  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n578 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n592 ), .B(
        \z80_core/i_tv80_core/i_mcode/n565 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n224 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U150  ( .A(
        \z80_core/i_tv80_core/i_mcode/n563 ), .B(
        \z80_core/i_tv80_core/i_mcode/n51 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n230 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U148  ( .A(
        \z80_core/i_tv80_core/i_mcode/n626 ), .B(
        \z80_core/i_tv80_core/i_mcode/n580 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n493 ) );
  INVxp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U147  ( .A(
        \z80_core/i_tv80_core/i_mcode/n537 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n617 ) );
  OAI21xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U146  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n252 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n253 ), .B(
        \z80_core/i_tv80_core/i_mcode/n33 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n208 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U143  ( .A(
        \z80_core/i_tv80_core/i_mcode/n610 ), .B(
        \z80_core/i_tv80_core/i_mcode/n619 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n528 ) );
  OAI21xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U142  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n193 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n137 ), .B(
        \z80_core/i_tv80_core/i_mcode/n106 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n248 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U140  ( .A(
        \z80_core/i_tv80_core/i_mcode/n593 ), .B(
        \z80_core/i_tv80_core/i_mcode/n90 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n175 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U139  ( .A(
        \z80_core/i_tv80_core/i_mcode/n615 ), .B(
        \z80_core/i_tv80_core/i_mcode/n593 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n181 ) );
  OAI21xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U138  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n606 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n538 ), .B(
        \z80_core/i_tv80_core/i_mcode/n609 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n338 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U136  ( .A(
        \z80_core/i_tv80_core/i_mcode/n611 ), .B(
        \z80_core/i_tv80_core/i_mcode/n612 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n572 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U135  ( .A(
        \z80_core/i_tv80_core/i_mcode/n610 ), .B(
        \z80_core/i_tv80_core/i_mcode/n626 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n458 ) );
  NOR2x1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U134  ( .A(
        \z80_core/i_tv80_core/i_mcode/n593 ), .B(
        \z80_core/i_tv80_core/i_mcode/n146 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n590 ) );
  NOR2x1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U132  ( .A(
        \z80_core/i_tv80_core/i_mcode/n107 ), .B(
        \z80_core/i_tv80_core/i_mcode/n626 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n630 ) );
  INVxp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U130  ( .A(
        \z80_core/i_tv80_core/i_mcode/n171 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n128 ) );
  NOR2x1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U129  ( .A(
        \z80_core/i_tv80_core/i_mcode/n11 ), .B(
        \z80_core/i_tv80_core/i_mcode/n132 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n275 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U128  ( .A(
        \z80_core/i_tv80_core/i_mcode/n33 ), .B(
        \z80_core/i_tv80_core/i_mcode/n239 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n384 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U127  ( .A(
        \z80_core/i_tv80_core/i_mcode/n343 ), .B(
        \z80_core/i_tv80_core/i_mcode/n344 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n324 ) );
  INVxp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U125  ( .A(
        \z80_core/i_tv80_core/i_mcode/n320 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n102 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U124  ( .A(
        \z80_core/i_tv80_core/i_mcode/n503 ), .B(
        \z80_core/i_tv80_core/i_mcode/n482 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n215 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U123  ( .A(
        \z80_core/i_tv80_core/i_mcode/n635 ), .B(
        \z80_core/i_tv80_core/i_mcode/n12 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n374 ) );
  INVxp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U122  ( .A(
        \z80_core/i_tv80_core/i_mcode/n304 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n109 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U121  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n203 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n106 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n204 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n41 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n177 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U120  ( .A(
        \z80_core/i_tv80_core/i_mcode/n146 ), .B(
        \z80_core/i_tv80_core/i_mcode/n12 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n605 ) );
  INVxp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U119  ( .A(
        \z80_core/i_tv80_core/i_mcode/n548 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n616 ) );
  OAI21xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U118  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n235 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n236 ), .B(
        \z80_core/i_tv80_core/i_mcode/n219 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n232 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U115  ( .A(
        \z80_core/i_tv80_core/i_mcode/n149 ), .B(
        \z80_core/i_tv80_core/i_mcode/n625 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n409 ) );
  OAI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U114  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n574 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n575 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n548 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n576 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n523 ) );
  INVxp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U113  ( .A(
        \z80_core/i_tv80_core/i_mcode/n587 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n633 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U110  ( .A(
        \z80_core/i_tv80_core/i_mcode/n636 ), .B(
        \z80_core/i_tv80_core/i_mcode/n97 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n494 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U108  ( .A(
        \z80_core/i_tv80_core/i_mcode/n98 ), .B(
        \z80_core/i_tv80_core/i_mcode/n3 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n604 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U107  ( .A(
        \z80_core/i_tv80_core/i_mcode/n97 ), .B(
        \z80_core/i_tv80_core/i_mcode/n635 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n423 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U106  ( .A(
        \z80_core/i_tv80_core/i_mcode/n580 ), .B(
        \z80_core/i_tv80_core/i_mcode/n51 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n159 ) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U105  ( .A(
        \z80_core/i_tv80_core/i_mcode/n483 ), .B(
        \z80_core/i_tv80_core/i_mcode/n410 ), .C(
        \z80_core/i_tv80_core/i_mcode/n409 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n9 ) );
  NOR5xp2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U104  ( .A(
        \z80_core/i_tv80_core/i_mcode/n7 ), .B(
        \z80_core/i_tv80_core/i_mcode/n8 ), .C(
        \z80_core/i_tv80_core/i_mcode/n452 ), .D(
        \z80_core/i_tv80_core/i_mcode/n9 ), .E(
        \z80_core/i_tv80_core/i_mcode/n10 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n466 ) );
  AOI21xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U103  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n98 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n580 ), .B(
        \z80_core/i_tv80_core/i_mcode/n501 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n503 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U101  ( .A(
        \z80_core/i_tv80_core/i_mcode/n107 ), .B(
        \z80_core/i_tv80_core/i_mcode/n580 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n235 ) );
  NOR2x1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U100  ( .A(
        \z80_core/i_tv80_core/i_mcode/n635 ), .B(
        \z80_core/i_tv80_core/i_mcode/n636 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n579 ) );
  AOI211x1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U99  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n203 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n106 ), .B(
        \z80_core/i_tv80_core/i_mcode/n500 ), .C(
        \z80_core/i_tv80_core/i_mcode/n509 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n502 ) );
  NOR2x1p5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U97  ( .A(
        \z80_core/i_tv80_core/i_mcode/n320 ), .B(
        \z80_core/i_tv80_core/i_mcode/n129 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n327 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U96  ( .A(
        \z80_core/mcycle[0] ), .B(\z80_core/i_tv80_core/i_mcode/n301 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n293 ) );
  OAI21xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U94  ( .A1(
        \z80_core/mcycle[0] ), .A2(\z80_core/i_tv80_core/i_mcode/n189 ), .B(
        \z80_core/i_tv80_core/i_mcode/n66 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n223 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U92  ( .A(
        \z80_core/i_tv80_core/i_mcode/n601 ), .B(
        \z80_core/i_tv80_core/i_mcode/n598 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n555 ) );
  INVxp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U91  ( .A(
        \z80_core/i_tv80_core/i_mcode/n475 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n45 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U90  ( .A(
        \z80_core/i_tv80_core/i_mcode/n137 ), .B(
        \z80_core/i_tv80_core/i_mcode/n191 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n343 ) );
  INVxp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U89  ( .A(
        \z80_core/i_tv80_core/i_mcode/n415 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n103 ) );
  OR3x1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U88  ( .A(
        \z80_core/i_tv80_core/IntCycle ), .B(\z80_core/i_tv80_core/NMICycle ), 
        .C(\z80_core/i_tv80_core/i_mcode/n374 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n249 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U86  ( .A(
        \z80_core/i_tv80_core/ISet [1]), .Y(\z80_core/i_tv80_core/i_mcode/n25 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U85  ( .A(
        \z80_core/i_tv80_core/ISet [0]), .B(\z80_core/i_tv80_core/i_mcode/n25 ), .Y(\z80_core/i_tv80_core/i_mcode/n163 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U84  ( .A(
        \z80_core/i_tv80_core/i_mcode/n42 ), .B(
        \z80_core/i_tv80_core/NMICycle ), .Y(
        \z80_core/i_tv80_core/i_mcode/n495 ) );
  INVx2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U83  ( .A(
        \z80_core/i_tv80_core/mc[2] ), .Y(\z80_core/i_tv80_core/i_mcode/n648 )
         );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U82  ( .A(
        \z80_core/i_tv80_core/i_mcode/n585 ), .B(
        \z80_core/i_tv80_core/i_mcode/n299 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n619 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U81  ( .A(
        \z80_core/i_tv80_core/i_mcode/n144 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n27 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U79  ( .A(
        \z80_core/i_tv80_core/i_mcode/n584 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n98 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U78  ( .A(
        \z80_core/i_tv80_core/i_mcode/n299 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n640 ) );
  OR5x1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U77  ( .A(
        \z80_core/i_tv80_core/i_mcode/n618 ), .B(
        \z80_core/i_tv80_core/i_mcode/n87 ), .C(
        \z80_core/i_tv80_core/i_mcode/n529 ), .D(
        \z80_core/i_tv80_core/i_mcode/n530 ), .E(
        \z80_core/i_tv80_core/i_mcode/n113 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n10 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U76  ( .A(
        \z80_core/i_tv80_core/i_mcode/n431 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n8 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U75  ( .A(
        \z80_core/i_tv80_core/i_mcode/n430 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n7 ) );
  INVxp67_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U74  ( .A(
        \z80_core/i_tv80_core/i_mcode/n163 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n144 ) );
  INVxp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U73  ( .A(
        \z80_core/i_tv80_core/i_mcode/n144 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n6 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U72  ( .A(
        \z80_core/i_tv80_core/i_mcode/n171 ), .B(
        \z80_core/i_tv80_core/i_mcode/n236 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n203 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U71  ( .A(
        \z80_core/i_tv80_core/i_mcode/n640 ), .B(
        \z80_core/i_tv80_core/i_mcode/n63 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n574 ) );
  INVx2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U70  ( .A(
        \z80_core/i_tv80_core/i_mcode/n251 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n134 ) );
  INVxp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U69  ( .A(
        \z80_core/i_tv80_core/i_mcode/n180 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n137 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U68  ( .A(
        \z80_core/i_tv80_core/i_mcode/n33 ), .B(
        \z80_core/i_tv80_core/i_mcode/n180 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n288 ) );
  NAND2x1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U67  ( .A(
        \z80_core/i_tv80_core/IR [6]), .B(\z80_core/i_tv80_core/i_mcode/n100 ), 
        .Y(\z80_core/i_tv80_core/i_mcode/n167 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U66  ( .A(
        \z80_core/i_tv80_core/i_mcode/n16 ), .B(
        \z80_core/i_tv80_core/i_mcode/n63 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n576 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U65  ( .A(
        \z80_core/i_tv80_core/i_mcode/n180 ), .B(
        \z80_core/i_tv80_core/i_mcode/n171 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n204 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U64  ( .A(
        \z80_core/i_tv80_core/i_mcode/n134 ), .B(\z80_core/mcycle[0] ), .Y(
        \z80_core/i_tv80_core/i_mcode/n164 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U62  ( .A(
        \z80_core/i_tv80_core/i_mcode/n619 ), .B(
        \z80_core/i_tv80_core/i_mcode/n625 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n627 ) );
  NAND2x1p5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U60  ( .A(
        \z80_core/i_tv80_core/i_mcode/n642 ), .B(
        \z80_core/i_tv80_core/i_mcode/n29 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n169 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U59  ( .A(
        \z80_core/i_tv80_core/i_mcode/n167 ), .B(
        \z80_core/i_tv80_core/i_mcode/n21 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n591 ) );
  NAND2x1p5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U58  ( .A(
        \z80_core/i_tv80_core/i_mcode/n11 ), .B(
        \z80_core/i_tv80_core/i_mcode/n33 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n171 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U57  ( .A(
        \z80_core/i_tv80_core/i_mcode/n578 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n51 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U55  ( .A(
        \z80_core/i_tv80_core/i_mcode/n574 ), .B(
        \z80_core/i_tv80_core/i_mcode/n576 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n525 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U54  ( .A(
        \z80_core/i_tv80_core/i_mcode/n4 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n382 ) );
  INVxp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U53  ( .A(
        \z80_core/i_tv80_core/i_mcode/n457 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n35 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U52  ( .A(
        \z80_core/i_tv80_core/i_mcode/n518 ), .B(
        \z80_core/i_tv80_core/i_mcode/n117 ), .Y(\z80_core/i_tv80_core/I_BTR )
         );
  NOR2x1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U51  ( .A(
        \z80_core/i_tv80_core/i_mcode/n525 ), .B(
        \z80_core/i_tv80_core/i_mcode/n2 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n578 ) );
  NOR2xp67_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U50  ( .A(
        \z80_core/i_tv80_core/n1 ), .B(\z80_core/i_tv80_core/IR [0]), .Y(
        \z80_core/i_tv80_core/i_mcode/n462 ) );
  INVx2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U49  ( .A(
        \z80_core/i_tv80_core/IR [4]), .Y(\z80_core/i_tv80_core/i_mcode/n13 )
         );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U48  ( .A(
        \z80_core/i_tv80_core/i_mcode/n31 ), .B(
        \z80_core/i_tv80_core/i_mcode/n13 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n3 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U47  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n16 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n18 ), .B(
        \z80_core/i_tv80_core/i_mcode/n122 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n588 ) );
  OR2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U46  ( .A(
        \z80_core/i_tv80_core/i_mcode/n588 ), .B(
        \z80_core/i_tv80_core/i_mcode/n589 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n4 ) );
  OR2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U45  ( .A(
        \z80_core/i_tv80_core/i_mcode/n586 ), .B(
        \z80_core/i_tv80_core/i_mcode/n591 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n2 ) );
  INVx2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U44  ( .A(
        \z80_core/i_tv80_core/n1 ), .Y(\z80_core/i_tv80_core/i_mcode/n634 ) );
  INVx2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U43  ( .A(
        \z80_core/i_tv80_core/i_mcode/n169 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n639 ) );
  INVx3_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U42  ( .A(
        \z80_core/i_tv80_core/n67 ), .Y(\z80_core/i_tv80_core/i_mcode/n5 ) );
  INVx3_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U41  ( .A(
        \z80_core/i_tv80_core/i_mcode/n28 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n29 ) );
  NOR2x1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U40  ( .A(
        \z80_core/i_tv80_core/i_mcode/n29 ), .B(\z80_core/i_tv80_core/n51 ), 
        .Y(\z80_core/i_tv80_core/i_mcode/n628 ) );
  XOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U39  ( .A(
        \z80_core/i_tv80_core/i_mcode/n29 ), .B(\z80_core/i_tv80_core/F [0]), 
        .Y(\z80_core/i_tv80_core/i_mcode/n471 ) );
  NAND2x1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U38  ( .A(
        \z80_core/i_tv80_core/i_mcode/n189 ), .B(
        \z80_core/i_tv80_core/i_mcode/n4 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n192 ) );
  OR2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U37  ( .A(
        \z80_core/i_tv80_core/i_mcode/n611 ), .B(
        \z80_core/i_tv80_core/i_mcode/n627 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n432 ) );
  AND3x1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U36  ( .A(
        \z80_core/i_tv80_core/i_mcode/n394 ), .B(
        \z80_core/i_tv80_core/i_mcode/n475 ), .C(
        \z80_core/i_tv80_core/i_mcode/n442 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n522 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U35  ( .A(
        \z80_core/i_tv80_core/i_mcode/n548 ), .B(
        \z80_core/i_tv80_core/i_mcode/n587 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n537 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U34  ( .A(
        \z80_core/i_tv80_core/i_mcode/n119 ), .B(
        \z80_core/i_tv80_core/i_mcode/n116 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n191 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U33  ( .A(
        \z80_core/i_tv80_core/i_mcode/n149 ), .B(
        \z80_core/i_tv80_core/i_mcode/n580 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n589 ) );
  XOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U32  ( .A(
        \z80_core/i_tv80_core/i_mcode/n28 ), .B(\z80_core/i_tv80_core/F [0]), 
        .Y(\z80_core/i_tv80_core/i_mcode/n22 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U31  ( .A(
        \z80_core/i_tv80_core/i_mcode/n588 ), .B(
        \z80_core/i_tv80_core/i_mcode/n579 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n383 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U29  ( .A(
        \z80_core/i_tv80_core/i_mcode/n279 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n114 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U28  ( .A(
        \z80_core/i_tv80_core/i_mcode/n621 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n149 ) );
  OR2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U27  ( .A(
        \z80_core/i_tv80_core/i_mcode/n574 ), .B(
        \z80_core/i_tv80_core/i_mcode/n587 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n256 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U26  ( .A(
        \z80_core/i_tv80_core/i_mcode/n622 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n107 ) );
  AND4x1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U25  ( .A(
        \z80_core/i_tv80_core/i_mcode/n422 ), .B(
        \z80_core/i_tv80_core/i_mcode/n320 ), .C(
        \z80_core/i_tv80_core/i_mcode/n400 ), .D(
        \z80_core/i_tv80_core/i_mcode/n369 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n614 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U22  ( .A(
        \z80_core/i_tv80_core/i_mcode/n105 ), .B(
        \z80_core/i_tv80_core/i_mcode/n458 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n477 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U21  ( .A(
        \z80_core/i_tv80_core/i_mcode/n609 ), .B(
        \z80_core/i_tv80_core/i_mcode/n610 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n577 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U20  ( .A(
        \z80_core/i_tv80_core/i_mcode/n634 ), .B(
        \z80_core/i_tv80_core/i_mcode/n646 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n632 ) );
  NOR2x1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U19  ( .A(
        \z80_core/i_tv80_core/i_mcode/n646 ), .B(\z80_core/i_tv80_core/n1 ), 
        .Y(\z80_core/i_tv80_core/i_mcode/n567 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U18  ( .A(
        \z80_core/i_tv80_core/i_mcode/n567 ), .B(
        \z80_core/i_tv80_core/i_mcode/n581 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n611 ) );
  BUFx6f_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U16  ( .A(
        \z80_core/i_tv80_core/IR [3]), .Y(\z80_core/i_tv80_core/i_mcode/n28 )
         );
  INVx2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U15  ( .A(
        \z80_core/i_tv80_core/i_mcode/n502 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n36 ) );
  INVx3_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U13  ( .A(
        \z80_core/i_tv80_core/i_mcode/n585 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n108 ) );
  NAND2x1p5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U11  ( .A(
        \z80_core/i_tv80_core/IR [7]), .B(\z80_core/i_tv80_core/IR [6]), .Y(
        \z80_core/i_tv80_core/i_mcode/n585 ) );
  INVx3_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U10  ( .A(
        \z80_core/mcycle[0] ), .Y(\z80_core/i_tv80_core/i_mcode/n33 ) );
  NAND2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U9  ( .A(
        \z80_core/i_tv80_core/i_mcode/n457 ), .B(
        \z80_core/i_tv80_core/i_mcode/n445 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n373 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U8  ( .A(
        \z80_core/i_tv80_core/i_mcode/n31 ), .B(
        \z80_core/i_tv80_core/i_mcode/n13 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n607 ) );
  NOR2x1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U7  ( .A(
        \z80_core/i_tv80_core/i_mcode/n585 ), .B(
        \z80_core/i_tv80_core/i_mcode/n607 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n626 ) );
  NAND2x1p5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U6  ( .A(
        \z80_core/i_tv80_core/i_mcode/n5 ), .B(
        \z80_core/i_tv80_core/i_mcode/n648 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n251 ) );
  INVx2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U5  ( .A(
        \z80_core/i_tv80_core/IR [0]), .Y(\z80_core/i_tv80_core/i_mcode/n646 )
         );
  BUFx3_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U4  ( .A(
        \z80_core/i_tv80_core/i_mcode/n600 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n1 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U3  ( .A(
        \z80_core/i_tv80_core/IR [6]), .Y(\z80_core/i_tv80_core/i_mcode/n645 )
         );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U700  ( .A(
        \z80_core/i_tv80_core/i_mcode/n623 ), .B(
        \z80_core/i_tv80_core/i_mcode/n632 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n580 ) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U699  ( .A(
        \z80_core/i_tv80_core/i_mcode/n462 ), .B(\z80_core/i_tv80_core/n51 ), 
        .C(\z80_core/i_tv80_core/i_mcode/n108 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n174 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U698  ( .A(
        \z80_core/i_tv80_core/i_mcode/n567 ), .B(
        \z80_core/i_tv80_core/i_mcode/n628 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n610 ) );
  OAI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U697  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n579 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n630 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n585 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n631 ), .C1(
        \z80_core/i_tv80_core/i_mcode/n627 ), .C2(
        \z80_core/i_tv80_core/i_mcode/n620 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n454 ) );
  OR3x1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U696  ( .A(
        \z80_core/i_tv80_core/i_mcode/n103 ), .B(
        \z80_core/i_tv80_core/i_mcode/n279 ), .C(
        \z80_core/i_tv80_core/i_mcode/n477 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n237 ) );
  AND4x1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U695  ( .A(
        \z80_core/i_tv80_core/i_mcode/n235 ), .B(
        \z80_core/i_tv80_core/i_mcode/n374 ), .C(
        \z80_core/i_tv80_core/i_mcode/n494 ), .D(
        \z80_core/i_tv80_core/i_mcode/n629 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n464 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U694  ( .A(
        \z80_core/i_tv80_core/i_mcode/n599 ), .B(
        \z80_core/i_tv80_core/i_mcode/n623 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n593 ) );
  OA21x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U692  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n622 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n611 ), .B(
        \z80_core/i_tv80_core/i_mcode/n432 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n430 ) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U691  ( .A(
        \z80_core/i_tv80_core/i_mcode/n599 ), .B(
        \z80_core/i_tv80_core/i_mcode/n638 ), .C(
        \z80_core/i_tv80_core/i_mcode/n108 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n486 ) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U689  ( .A(
        \z80_core/i_tv80_core/i_mcode/n520 ), .B(
        \z80_core/i_tv80_core/i_mcode/n519 ), .C(
        \z80_core/i_tv80_core/i_mcode/n516 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n618 ) );
  OR2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U688  ( .A(
        \z80_core/i_tv80_core/i_mcode/n615 ), .B(
        \z80_core/i_tv80_core/i_mcode/n90 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n606 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U687  ( .A(
        \z80_core/i_tv80_core/i_mcode/n567 ), .B(
        \z80_core/i_tv80_core/i_mcode/n623 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n609 ) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U684  ( .A(
        \z80_core/i_tv80_core/i_mcode/n492 ), .B(
        \z80_core/i_tv80_core/i_mcode/n181 ), .C(
        \z80_core/i_tv80_core/i_mcode/n89 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n361 ) );
  AND4x1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U682  ( .A(
        \z80_core/i_tv80_core/i_mcode/n112 ), .B(
        \z80_core/i_tv80_core/i_mcode/n370 ), .C(
        \z80_core/i_tv80_core/i_mcode/n466 ), .D(
        \z80_core/i_tv80_core/i_mcode/n614 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n246 ) );
  OA21x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U681  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n202 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n251 ), .B(
        \z80_core/i_tv80_core/i_mcode/n399 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n613 ) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U680  ( .A(
        \z80_core/i_tv80_core/i_mcode/n464 ), .B(
        \z80_core/i_tv80_core/i_mcode/n246 ), .C(
        \z80_core/i_tv80_core/i_mcode/n613 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n546 ) );
  OA21x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U679  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n581 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n1 ), .B(
        \z80_core/i_tv80_core/i_mcode/n462 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n563 ) );
  AND5x1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U678  ( .A(
        \z80_core/i_tv80_core/i_mcode/n579 ), .B(
        \z80_core/i_tv80_core/i_mcode/n617 ), .C(
        \z80_core/i_tv80_core/i_mcode/n589 ), .D(
        \z80_core/i_tv80_core/i_mcode/n608 ), .E(
        \z80_core/i_tv80_core/i_mcode/n577 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n603 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U677  ( .A(
        \z80_core/i_tv80_core/i_mcode/n605 ), .B(
        \z80_core/i_tv80_core/i_mcode/n168 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n407 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U676  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n145 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n602 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n603 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n604 ), .C(
        \z80_core/i_tv80_core/i_mcode/n407 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n560 ) );
  AO21x1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U675  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n598 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n573 ), .B(
        \z80_core/i_tv80_core/i_mcode/n120 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n553 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U674  ( .A(
        \z80_core/i_tv80_core/i_mcode/n586 ), .B(
        \z80_core/i_tv80_core/i_mcode/n147 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n597 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U673  ( .A1(
        \z80_core/mcycle[0] ), .A2(\z80_core/i_tv80_core/i_mcode/n536 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n60 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n126 ), .C(
        \z80_core/i_tv80_core/i_mcode/n549 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n594 ) );
  OR2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U672  ( .A(
        \z80_core/i_tv80_core/i_mcode/n588 ), .B(
        \z80_core/i_tv80_core/i_mcode/n590 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n189 ) );
  OA21x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U670  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n548 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n574 ), .B(
        \z80_core/i_tv80_core/i_mcode/n256 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n254 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U669  ( .A(
        \z80_core/i_tv80_core/i_mcode/n254 ), .B(
        \z80_core/i_tv80_core/i_mcode/n255 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n188 ) );
  AOI321xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U668  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n23 ), .A2(\z80_core/i_tv80_core/n1 ), 
        .A3(\z80_core/i_tv80_core/i_mcode/n581 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n167 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n582 ), .C(
        \z80_core/i_tv80_core/i_mcode/n583 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n527 ) );
  OR2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U667  ( .A(
        \z80_core/i_tv80_core/i_mcode/n573 ), .B(
        \z80_core/i_tv80_core/i_mcode/n523 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n385 ) );
  AND4x1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U666  ( .A(
        \z80_core/i_tv80_core/i_mcode/n527 ), .B(
        \z80_core/i_tv80_core/i_mcode/n48 ), .C(
        \z80_core/i_tv80_core/i_mcode/n393 ), .D(
        \z80_core/i_tv80_core/i_mcode/n396 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n229 ) );
  OA211x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U665  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n115 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n124 ), .B(
        \z80_core/i_tv80_core/i_mcode/n188 ), .C(
        \z80_core/i_tv80_core/i_mcode/n229 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n564 ) );
  OA21x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U664  ( .A1(
        \z80_core/mcycle[0] ), .A2(\z80_core/i_tv80_core/i_mcode/n117 ), .B(
        \z80_core/i_tv80_core/i_mcode/n564 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n544 ) );
  OAI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U663  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n568 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n27 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n569 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n155 ), .C1(
        \z80_core/i_tv80_core/i_mcode/n570 ), .C2(
        \z80_core/i_tv80_core/i_mcode/n142 ), .Y(
        \z80_core/i_tv80_core/ALU_Op [0]) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U662  ( .A(
        \z80_core/i_tv80_core/i_mcode/n567 ), .B(\z80_core/i_tv80_core/n51 ), 
        .C(\z80_core/i_tv80_core/i_mcode/n98 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n463 ) );
  OAI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U661  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n517 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n156 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n117 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n556 ), .C1(
        \z80_core/i_tv80_core/i_mcode/n125 ), .C2(
        \z80_core/i_tv80_core/i_mcode/n565 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n561 ) );
  OA21x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U660  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n560 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n532 ), .B(
        \z80_core/i_tv80_core/i_mcode/n33 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n559 ) );
  OAI31xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U659  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n553 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n558 ), .A3(
        \z80_core/i_tv80_core/i_mcode/n559 ), .B(
        \z80_core/i_tv80_core/i_mcode/n14 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n557 ) );
  A2O1A1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U658  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n555 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n535 ), .B(
        \z80_core/i_tv80_core/i_mcode/n556 ), .C(
        \z80_core/i_tv80_core/i_mcode/n557 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n554 ) );
  A2O1A1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U657  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n135 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n553 ), .B(
        \z80_core/i_tv80_core/i_mcode/n554 ), .C(
        \z80_core/i_tv80_core/i_mcode/n141 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n552 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U656  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n550 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n27 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n551 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n142 ), .C(
        \z80_core/i_tv80_core/i_mcode/n552 ), .Y(
        \z80_core/i_tv80_core/ALU_Op [1]) );
  OAI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U655  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n50 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n251 ), .B(
        \z80_core/i_tv80_core/i_mcode/n66 ), .C(
        \z80_core/i_tv80_core/i_mcode/n544 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n543 ) );
  A2O1A1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U654  ( .A1(
        \z80_core/i_tv80_core/n63 ), .A2(\z80_core/i_tv80_core/i_mcode/n543 ), 
        .B(\z80_core/i_tv80_core/i_mcode/n414 ), .C(
        \z80_core/i_tv80_core/i_mcode/n25 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n542 ) );
  OAI321xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U653  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n155 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n540 ), .A3(
        \z80_core/i_tv80_core/i_mcode/n31 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n541 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n27 ), .C(
        \z80_core/i_tv80_core/i_mcode/n542 ), .Y(
        \z80_core/i_tv80_core/ALU_Op [2]) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U652  ( .A(
        \z80_core/i_tv80_core/i_mcode/n535 ), .B(
        \z80_core/i_tv80_core/i_mcode/n536 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n534 ) );
  OAI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U651  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n245 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n27 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n142 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n344 ), .C1(
        \z80_core/i_tv80_core/i_mcode/n531 ), .C2(
        \z80_core/i_tv80_core/i_mcode/n155 ), .Y(
        \z80_core/i_tv80_core/ALU_Op [3]) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U650  ( .A(
        \z80_core/i_tv80_core/i_mcode/n134 ), .B(
        \z80_core/i_tv80_core/i_mcode/n649 ), .C(\z80_core/i_tv80_core/mc[4] ), 
        .Y(\z80_core/i_tv80_core/i_mcode/n515 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U649  ( .A(
        \z80_core/i_tv80_core/i_mcode/n6 ), .B(
        \z80_core/i_tv80_core/i_mcode/n530 ), .Y(
        \z80_core/i_tv80_core/ExchangeAF ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U648  ( .A(
        \z80_core/i_tv80_core/i_mcode/n163 ), .B(
        \z80_core/i_tv80_core/i_mcode/n529 ), .Y(
        \z80_core/i_tv80_core/ExchangeDH ) );
  AND4x1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U647  ( .A(
        \z80_core/i_tv80_core/i_mcode/n50 ), .B(
        \z80_core/i_tv80_core/i_mcode/n527 ), .C(
        \z80_core/i_tv80_core/i_mcode/n188 ), .D(
        \z80_core/i_tv80_core/i_mcode/n230 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n394 ) );
  AND3x1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U646  ( .A(
        \z80_core/i_tv80_core/i_mcode/n48 ), .B(
        \z80_core/i_tv80_core/i_mcode/n66 ), .C(
        \z80_core/i_tv80_core/i_mcode/n438 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n442 ) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U644  ( .A(
        \z80_core/i_tv80_core/i_mcode/n522 ), .B(
        \z80_core/i_tv80_core/i_mcode/n393 ), .C(
        \z80_core/i_tv80_core/i_mcode/n524 ), .Y(
        \z80_core/i_tv80_core/IMode [0]) );
  NAND5xp2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U643  ( .A(
        \z80_core/i_tv80_core/i_mcode/n155 ), .B(
        \z80_core/i_tv80_core/i_mcode/n27 ), .C(
        \z80_core/i_tv80_core/i_mcode/n61 ), .D(
        \z80_core/i_tv80_core/i_mcode/n522 ), .E(
        \z80_core/i_tv80_core/i_mcode/n393 ), .Y(
        \z80_core/i_tv80_core/IMode [1]) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U642  ( .A(
        \z80_core/i_tv80_core/i_mcode/n418 ), .B(
        \z80_core/i_tv80_core/i_mcode/n136 ), .Y(\z80_core/i_tv80_core/I_INRC ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U641  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n474 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n189 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n518 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n4 ), .C(
        \z80_core/i_tv80_core/i_mcode/n521 ), .Y(\z80_core/iorq ) );
  OR2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U640  ( .A(
        \z80_core/i_tv80_core/NMICycle ), .B(
        \z80_core/i_tv80_core/i_mcode/n495 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n377 ) );
  XNOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U639  ( .A(
        \z80_core/i_tv80_core/i_mcode/n28 ), .B(\z80_core/i_tv80_core/F [6]), 
        .Y(\z80_core/i_tv80_core/i_mcode/n472 ) );
  OAI322xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U637  ( .A1(
        \z80_core/i_tv80_core/F [2]), .A2(\z80_core/i_tv80_core/i_mcode/n28 ), 
        .A3(\z80_core/i_tv80_core/i_mcode/n513 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n299 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n22 ), .C1(
        \z80_core/i_tv80_core/i_mcode/n29 ), .C2(
        \z80_core/i_tv80_core/i_mcode/n514 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n512 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U636  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n275 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n304 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n17 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n415 ), .C(
        \z80_core/i_tv80_core/i_mcode/n510 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n273 ) );
  AO21x1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U635  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n164 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n477 ), .B(
        \z80_core/i_tv80_core/i_mcode/n327 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n509 ) );
  A2O1A1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U634  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n14 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n92 ), .B(
        \z80_core/i_tv80_core/i_mcode/n36 ), .C(
        \z80_core/i_tv80_core/i_mcode/n6 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n508 ) );
  OAI311xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U633  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n475 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n129 ), .A3(
        \z80_core/i_tv80_core/i_mcode/n142 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n118 ), .C1(
        \z80_core/i_tv80_core/i_mcode/n508 ), .Y(
        \z80_core/i_tv80_core/IncDec_16 [0]) );
  A2O1A1O1Ixp25_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U632  ( .A1(
        \z80_core/i_tv80_core/n63 ), .A2(\z80_core/i_tv80_core/i_mcode/n92 ), 
        .B(\z80_core/i_tv80_core/i_mcode/n36 ), .C(
        \z80_core/i_tv80_core/i_mcode/n6 ), .D(\z80_core/i_tv80_core/I_BTR ), 
        .Y(\z80_core/i_tv80_core/i_mcode/n507 ) );
  A2O1A1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U631  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n47 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n343 ), .B(
        \z80_core/i_tv80_core/i_mcode/n142 ), .C(
        \z80_core/i_tv80_core/i_mcode/n507 ), .Y(
        \z80_core/i_tv80_core/IncDec_16 [1]) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U630  ( .A(
        \z80_core/i_tv80_core/i_mcode/n119 ), .B(
        \z80_core/i_tv80_core/i_mcode/n189 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n499 ) );
  A2O1A1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U629  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n502 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n503 ), .B(
        \z80_core/i_tv80_core/i_mcode/n27 ), .C(
        \z80_core/i_tv80_core/i_mcode/n504 ), .Y(
        \z80_core/i_tv80_core/IncDec_16 [2]) );
  OAI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U628  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n499 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n171 ), .B(
        \z80_core/i_tv80_core/i_mcode/n213 ), .C(
        \z80_core/i_tv80_core/i_mcode/n343 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n498 ) );
  NAND5xp2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U627  ( .A(
        \z80_core/i_tv80_core/i_mcode/n486 ), .B(
        \z80_core/i_tv80_core/i_mcode/n338 ), .C(
        \z80_core/i_tv80_core/i_mcode/n181 ), .D(
        \z80_core/i_tv80_core/i_mcode/n101 ), .E(
        \z80_core/i_tv80_core/i_mcode/n89 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n489 ) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U626  ( .A(
        \z80_core/i_tv80_core/i_mcode/n400 ), .B(
        \z80_core/i_tv80_core/i_mcode/n422 ), .C(
        \z80_core/i_tv80_core/i_mcode/n75 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n367 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U625  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n133 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n444 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n451 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n5 ), .C(
        \z80_core/i_tv80_core/i_mcode/n491 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n490 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U624  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n125 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n473 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n487 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n27 ), .C(
        \z80_core/i_tv80_core/i_mcode/n488 ), .Y(\z80_core/i_tv80_core/Inc_PC ) );
  OA21x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U623  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n89 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n27 ), .B(
        \z80_core/i_tv80_core/i_mcode/n473 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n480 ) );
  OAI32xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U622  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n486 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n457 ), .A3(
        \z80_core/i_tv80_core/i_mcode/n156 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n236 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n444 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n485 ) );
  OAI31xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U621  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n250 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n452 ), .A3(
        \z80_core/i_tv80_core/i_mcode/n361 ), .B(\z80_core/i_tv80_core/n67 ), 
        .Y(\z80_core/i_tv80_core/i_mcode/n479 ) );
  A2O1A1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U620  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n33 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n182 ), .B(
        \z80_core/i_tv80_core/i_mcode/n444 ), .C(
        \z80_core/i_tv80_core/i_mcode/n479 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n478 ) );
  A2O1A1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U619  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n137 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n477 ), .B(
        \z80_core/i_tv80_core/i_mcode/n478 ), .C(
        \z80_core/i_tv80_core/i_mcode/n6 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n476 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U618  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n5 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n473 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n474 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n475 ), .C(
        \z80_core/i_tv80_core/i_mcode/n476 ), .Y(\z80_core/i_tv80_core/LDZ )
         );
  OAI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U617  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n467 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n399 ), .B(
        \z80_core/i_tv80_core/i_mcode/n436 ), .C(
        \z80_core/i_tv80_core/i_mcode/n468 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n461 ) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U616  ( .A(
        \z80_core/i_tv80_core/i_mcode/n464 ), .B(
        \z80_core/i_tv80_core/i_mcode/n81 ), .C(
        \z80_core/i_tv80_core/i_mcode/n465 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n403 ) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U615  ( .A(
        \z80_core/i_tv80_core/i_mcode/n48 ), .B(
        \z80_core/i_tv80_core/i_mcode/n396 ), .C(
        \z80_core/i_tv80_core/i_mcode/n394 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n354 ) );
  OAI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U614  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n460 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n27 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n44 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n142 ), .C1(
        \z80_core/i_tv80_core/i_mcode/n155 ), .C2(
        \z80_core/i_tv80_core/i_mcode/n59 ), .Y(
        \z80_core/i_tv80_core/mcycles_d [0]) );
  NAND5xp2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U613  ( .A(
        \z80_core/i_tv80_core/i_mcode/n458 ), .B(
        \z80_core/i_tv80_core/i_mcode/n423 ), .C(
        \z80_core/i_tv80_core/i_mcode/n373 ), .D(
        \z80_core/i_tv80_core/i_mcode/n415 ), .E(
        \z80_core/i_tv80_core/i_mcode/n459 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n448 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U612  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n170 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n169 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n406 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n425 ), .C(
        \z80_core/i_tv80_core/i_mcode/n453 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n449 ) );
  AO21x1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U611  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n20 ), .A2(
        \z80_core/i_tv80_core/NMICycle ), .B(
        \z80_core/i_tv80_core/i_mcode/n452 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n450 ) );
  NOR5xp2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U610  ( .A(
        \z80_core/i_tv80_core/i_mcode/n448 ), .B(
        \z80_core/i_tv80_core/i_mcode/n449 ), .C(
        \z80_core/i_tv80_core/i_mcode/n450 ), .D(
        \z80_core/i_tv80_core/i_mcode/n95 ), .E(
        \z80_core/i_tv80_core/i_mcode/n74 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n446 ) );
  OAI31xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U609  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n224 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n45 ), .A3(
        \z80_core/i_tv80_core/i_mcode/n55 ), .B(
        \z80_core/i_tv80_core/i_mcode/n25 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n447 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U608  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n60 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n155 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n446 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n27 ), .C(
        \z80_core/i_tv80_core/i_mcode/n447 ), .Y(
        \z80_core/i_tv80_core/mcycles_d [1]) );
  OAI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U607  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n11 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n174 ), .B(
        \z80_core/i_tv80_core/i_mcode/n235 ), .C(
        \z80_core/i_tv80_core/i_mcode/n88 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n443 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U606  ( .A(
        \z80_core/i_tv80_core/i_mcode/n445 ), .B(
        \z80_core/i_tv80_core/i_mcode/n35 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n196 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U605  ( .A(
        \z80_core/i_tv80_core/mc[6] ), .B(\z80_core/i_tv80_core/i_mcode/n155 ), 
        .Y(\z80_core/i_tv80_core/i_mcode/n351 ) );
  OAI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U604  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n438 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n133 ), .B(
        \z80_core/i_tv80_core/i_mcode/n262 ), .C(
        \z80_core/i_tv80_core/i_mcode/n67 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n437 ) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U603  ( .A(
        \z80_core/i_tv80_core/i_mcode/n433 ), .B(
        \z80_core/i_tv80_core/i_mcode/n434 ), .C(
        \z80_core/i_tv80_core/i_mcode/n435 ), .Y(\z80_core/no_read ) );
  AO32x1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U602  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n6 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n71 ), .A3(
        \z80_core/i_tv80_core/i_mcode/n322 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n25 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n414 ), .Y(
        \z80_core/i_tv80_core/PreserveC ) );
  AOI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U601  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n99 ), .A2(\z80_core/i_tv80_core/mc[3] ), 
        .B1(\z80_core/i_tv80_core/n67 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n428 ), .C1(
        \z80_core/i_tv80_core/i_mcode/n111 ), .C2(
        \z80_core/i_tv80_core/i_mcode/n11 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n427 ) );
  NOR5xp2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U600  ( .A(
        \z80_core/i_tv80_core/i_mcode/n319 ), .B(
        \z80_core/i_tv80_core/i_mcode/n72 ), .C(
        \z80_core/i_tv80_core/i_mcode/n70 ), .D(
        \z80_core/i_tv80_core/i_mcode/n86 ), .E(
        \z80_core/i_tv80_core/i_mcode/n327 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n416 ) );
  OAI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U599  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n117 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n33 ), .B(
        \z80_core/i_tv80_core/i_mcode/n344 ), .C(
        \z80_core/i_tv80_core/i_mcode/n262 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n413 ) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U598  ( .A(
        \z80_core/i_tv80_core/i_mcode/n137 ), .B(
        \z80_core/i_tv80_core/i_mcode/n169 ), .C(
        \z80_core/i_tv80_core/i_mcode/n418 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n345 ) );
  OAI31xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U597  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n413 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n56 ), .A3(
        \z80_core/i_tv80_core/i_mcode/n314 ), .B(
        \z80_core/i_tv80_core/i_mcode/n25 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n417 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U596  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n84 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n155 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n416 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n27 ), .C(
        \z80_core/i_tv80_core/i_mcode/n417 ), .Y(
        \z80_core/i_tv80_core/Read_To_Reg ) );
  OAI31xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U595  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n413 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n43 ), .A3(
        \z80_core/i_tv80_core/i_mcode/n414 ), .B(
        \z80_core/i_tv80_core/i_mcode/n25 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n412 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U594  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n411 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n27 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n84 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n155 ), .C(
        \z80_core/i_tv80_core/i_mcode/n412 ), .Y(
        \z80_core/i_tv80_core/Save_ALU ) );
  OAI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U593  ( .A1(
        \z80_core/i_tv80_core/n67 ), .A2(\z80_core/i_tv80_core/i_mcode/n112 ), 
        .B1(\z80_core/i_tv80_core/i_mcode/n89 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n395 ), .C1(
        \z80_core/i_tv80_core/i_mcode/n11 ), .C2(
        \z80_core/i_tv80_core/i_mcode/n181 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n397 ) );
  NAND5xp2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U592  ( .A(
        \z80_core/i_tv80_core/i_mcode/n399 ), .B(
        \z80_core/i_tv80_core/i_mcode/n400 ), .C(
        \z80_core/i_tv80_core/i_mcode/n401 ), .D(
        \z80_core/i_tv80_core/i_mcode/n402 ), .E(
        \z80_core/i_tv80_core/i_mcode/n80 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n359 ) );
  AO21x1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U591  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n648 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n99 ), .B(
        \z80_core/i_tv80_core/i_mcode/n359 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n398 ) );
  OAI31xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U590  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n397 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n360 ), .A3(
        \z80_core/i_tv80_core/i_mcode/n398 ), .B(
        \z80_core/i_tv80_core/i_mcode/n6 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n386 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U589  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n48 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n395 ), .B1(\z80_core/mcycle[0] ), .B2(
        \z80_core/i_tv80_core/i_mcode/n115 ), .C(
        \z80_core/i_tv80_core/i_mcode/n396 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n392 ) );
  OAI31xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U588  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n392 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n353 ), .A3(
        \z80_core/i_tv80_core/i_mcode/n380 ), .B(
        \z80_core/i_tv80_core/i_mcode/n25 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n387 ) );
  OAI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U587  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n647 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n389 ), .B(
        \z80_core/i_tv80_core/i_mcode/n53 ), .C(
        \z80_core/i_tv80_core/i_mcode/n390 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n388 ) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U586  ( .A(
        \z80_core/i_tv80_core/i_mcode/n116 ), .B(
        \z80_core/i_tv80_core/i_mcode/n239 ), .C(
        \z80_core/i_tv80_core/i_mcode/n381 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n378 ) );
  A2O1A1O1Ixp25_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U585  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n134 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n649 ), .B(\z80_core/i_tv80_core/n67 ), 
        .C(\z80_core/i_tv80_core/i_mcode/n250 ), .D(
        \z80_core/i_tv80_core/i_mcode/n375 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n371 ) );
  OAI311xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U583  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n35 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n105 ), .A3(
        \z80_core/i_tv80_core/i_mcode/n33 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n373 ), .C1(
        \z80_core/i_tv80_core/i_mcode/n249 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n372 ) );
  OAI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U582  ( .A1(
        \z80_core/mcycle[0] ), .A2(\z80_core/i_tv80_core/i_mcode/n370 ), .B(
        \z80_core/i_tv80_core/i_mcode/n371 ), .C(
        \z80_core/i_tv80_core/i_mcode/n34 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n365 ) );
  OAI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U581  ( .A1(
        \z80_core/i_tv80_core/n67 ), .A2(\z80_core/i_tv80_core/i_mcode/n112 ), 
        .B(\z80_core/i_tv80_core/i_mcode/n93 ), .C(
        \z80_core/i_tv80_core/i_mcode/n369 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n366 ) );
  NOR5xp2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U580  ( .A(
        \z80_core/i_tv80_core/i_mcode/n365 ), .B(
        \z80_core/i_tv80_core/i_mcode/n366 ), .C(
        \z80_core/i_tv80_core/i_mcode/n367 ), .D(
        \z80_core/i_tv80_core/i_mcode/n71 ), .E(
        \z80_core/i_tv80_core/i_mcode/n368 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n363 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U579  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n362 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n142 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n363 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n27 ), .C(
        \z80_core/i_tv80_core/i_mcode/n364 ), .Y(
        \z80_core/i_tv80_core/Set_Addr_To [1]) );
  AO21x1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U578  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n33 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n360 ), .B(
        \z80_core/i_tv80_core/i_mcode/n361 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n357 ) );
  OAI31xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U577  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n357 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n358 ), .A3(
        \z80_core/i_tv80_core/i_mcode/n359 ), .B(
        \z80_core/i_tv80_core/i_mcode/n6 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n348 ) );
  OAI31xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U576  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n352 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n353 ), .A3(
        \z80_core/i_tv80_core/i_mcode/n354 ), .B(
        \z80_core/i_tv80_core/i_mcode/n25 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n349 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U575  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n182 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n341 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n180 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n235 ), .C(
        \z80_core/i_tv80_core/i_mcode/n332 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n335 ) );
  A2O1A1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U574  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n23 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n128 ), .B(
        \z80_core/i_tv80_core/i_mcode/n137 ), .C(
        \z80_core/i_tv80_core/i_mcode/n102 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n340 ) );
  A2O1A1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U573  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n170 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n330 ), .B(
        \z80_core/i_tv80_core/i_mcode/n29 ), .C(
        \z80_core/i_tv80_core/i_mcode/n340 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n336 ) );
  A2O1A1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U572  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n87 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n19 ), .B(
        \z80_core/i_tv80_core/i_mcode/n79 ), .C(\z80_core/i_tv80_core/n67 ), 
        .Y(\z80_core/i_tv80_core/i_mcode/n339 ) );
  OAI31xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U571  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n335 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n336 ), .A3(
        \z80_core/i_tv80_core/i_mcode/n337 ), .B(
        \z80_core/i_tv80_core/i_mcode/n6 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n334 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U570  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n333 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n142 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n646 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n155 ), .C(
        \z80_core/i_tv80_core/i_mcode/n334 ), .Y(
        \z80_core/i_tv80_core/Set_BusA_To [0]) );
  OR2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U569  ( .A(
        \z80_core/i_tv80_core/i_mcode/n324 ), .B(
        \z80_core/i_tv80_core/i_mcode/n43 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n282 ) );
  OAI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U568  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n325 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n27 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n326 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n142 ), .C1(
        \z80_core/i_tv80_core/i_mcode/n634 ), .C2(
        \z80_core/i_tv80_core/i_mcode/n155 ), .Y(
        \z80_core/i_tv80_core/Set_BusA_To [1]) );
  A2O1A1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U567  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n322 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n71 ), .B(
        \z80_core/i_tv80_core/i_mcode/n70 ), .C(\z80_core/i_tv80_core/n63 ), 
        .Y(\z80_core/i_tv80_core/i_mcode/n321 ) );
  OAI321xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U566  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n320 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n31 ), .A3(
        \z80_core/i_tv80_core/i_mcode/n171 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n312 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n280 ), .C(
        \z80_core/i_tv80_core/i_mcode/n321 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n317 ) );
  OAI31xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U565  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n317 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n318 ), .A3(
        \z80_core/i_tv80_core/i_mcode/n319 ), .B(
        \z80_core/i_tv80_core/i_mcode/n6 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n316 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U564  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n315 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n142 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n638 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n155 ), .C(
        \z80_core/i_tv80_core/i_mcode/n316 ), .Y(\z80_core/i_tv80_core/N978 )
         );
  A2O1A1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U563  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n314 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n23 ), .B(
        \z80_core/i_tv80_core/i_mcode/n43 ), .C(
        \z80_core/i_tv80_core/i_mcode/n25 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n313 ) );
  OAI31xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U562  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n27 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n312 ), .A3(
        \z80_core/i_tv80_core/i_mcode/n19 ), .B(
        \z80_core/i_tv80_core/i_mcode/n313 ), .Y(
        \z80_core/i_tv80_core/Set_BusA_To [3]) );
  OAI311xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U561  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n33 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n167 ), .A3(
        \z80_core/i_tv80_core/i_mcode/n166 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n69 ), .C1(
        \z80_core/i_tv80_core/i_mcode/n310 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n309 ) );
  OAI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U560  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n156 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n181 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n96 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n33 ), .C1(
        \z80_core/i_tv80_core/i_mcode/n5 ), .C2(
        \z80_core/i_tv80_core/i_mcode/n176 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n274 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U559  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n306 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n32 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n68 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n646 ), .C(
        \z80_core/i_tv80_core/i_mcode/n307 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n302 ) );
  A2O1A1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U558  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n175 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n304 ), .B(
        \z80_core/i_tv80_core/i_mcode/n156 ), .C(
        \z80_core/i_tv80_core/i_mcode/n82 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n303 ) );
  NOR5xp2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U557  ( .A(
        \z80_core/i_tv80_core/i_mcode/n302 ), .B(
        \z80_core/i_tv80_core/i_mcode/n303 ), .C(
        \z80_core/i_tv80_core/i_mcode/n266 ), .D(
        \z80_core/i_tv80_core/i_mcode/n196 ), .E(
        \z80_core/i_tv80_core/i_mcode/n234 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n294 ) );
  OAI31xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U556  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n296 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n43 ), .A3(
        \z80_core/i_tv80_core/i_mcode/n297 ), .B(
        \z80_core/i_tv80_core/i_mcode/n261 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n295 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U555  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n294 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n143 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n270 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n646 ), .C(
        \z80_core/i_tv80_core/i_mcode/n295 ), .Y(
        \z80_core/i_tv80_core/Set_BusB_To [0]) );
  OR2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U554  ( .A(
        \z80_core/i_tv80_core/i_mcode/n159 ), .B(
        \z80_core/i_tv80_core/i_mcode/n275 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n263 ) );
  OAI332xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U553  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n276 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n277 ), .A3(
        \z80_core/i_tv80_core/i_mcode/n13 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n114 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n138 ), .B3(
        \z80_core/i_tv80_core/i_mcode/n13 ), .C1(
        \z80_core/i_tv80_core/i_mcode/n68 ), .C2(
        \z80_core/i_tv80_core/i_mcode/n634 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n286 ) );
  OAI31xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U552  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n286 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n267 ), .A3(
        \z80_core/i_tv80_core/i_mcode/n274 ), .B(
        \z80_core/i_tv80_core/i_mcode/n287 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n285 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U551  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n284 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n140 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n270 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n634 ), .C(
        \z80_core/i_tv80_core/i_mcode/n285 ), .Y(
        \z80_core/i_tv80_core/Set_BusB_To [1]) );
  AOI32xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U550  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n279 ), .A2(\z80_core/i_tv80_core/n63 ), 
        .A3(\z80_core/mcycle[0] ), .B1(\z80_core/i_tv80_core/i_mcode/n644 ), 
        .B2(\z80_core/i_tv80_core/i_mcode/n266 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n278 ) );
  OAI311xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U549  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n276 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n277 ), .A3(
        \z80_core/i_tv80_core/i_mcode/n31 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n248 ), .C1(
        \z80_core/i_tv80_core/i_mcode/n278 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n271 ) );
  OAI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U548  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n268 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n140 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n269 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n143 ), .C1(
        \z80_core/i_tv80_core/i_mcode/n270 ), .C2(
        \z80_core/i_tv80_core/i_mcode/n638 ), .Y(\z80_core/i_tv80_core/N983 )
         );
  A2O1A1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U547  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n262 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n263 ), .B(
        \z80_core/i_tv80_core/i_mcode/n19 ), .C(
        \z80_core/i_tv80_core/i_mcode/n265 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n260 ) );
  A2O1A1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U546  ( .A1(
        \z80_core/mcycle[0] ), .A2(\z80_core/i_tv80_core/i_mcode/n192 ), .B(
        \z80_core/i_tv80_core/i_mcode/n260 ), .C(
        \z80_core/i_tv80_core/i_mcode/n261 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n259 ) );
  A2O1A1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U545  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n258 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n37 ), .B(
        \z80_core/i_tv80_core/i_mcode/n143 ), .C(
        \z80_core/i_tv80_core/i_mcode/n259 ), .Y(
        \z80_core/i_tv80_core/Set_BusB_To [3]) );
  OAI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U544  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n170 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n247 ), .B(
        \z80_core/i_tv80_core/i_mcode/n248 ), .C(
        \z80_core/i_tv80_core/i_mcode/n249 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n242 ) );
  OAI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U543  ( .A1(
        \z80_core/i_tv80_core/mc[2] ), .A2(\z80_core/i_tv80_core/i_mcode/n174 ), .B(\z80_core/i_tv80_core/i_mcode/n245 ), .C(
        \z80_core/i_tv80_core/i_mcode/n246 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n243 ) );
  OAI33xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U542  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n35 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n171 ), .A3(
        \z80_core/i_tv80_core/i_mcode/n174 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n212 ), .B2(\z80_core/i_tv80_core/mc[4] ), .B3(\z80_core/i_tv80_core/i_mcode/n235 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n244 ) );
  OAI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U541  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n202 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n239 ), .B(
        \z80_core/i_tv80_core/i_mcode/n240 ), .C(
        \z80_core/i_tv80_core/i_mcode/n241 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n216 ) );
  NOR5xp2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U540  ( .A(
        \z80_core/i_tv80_core/i_mcode/n216 ), .B(
        \z80_core/i_tv80_core/i_mcode/n232 ), .C(
        \z80_core/i_tv80_core/i_mcode/n233 ), .D(
        \z80_core/i_tv80_core/i_mcode/n234 ), .E(
        \z80_core/i_tv80_core/i_mcode/n94 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n220 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U539  ( .A(
        \z80_core/i_tv80_core/i_mcode/n212 ), .B(
        \z80_core/i_tv80_core/i_mcode/n180 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n209 ) );
  A2O1A1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U538  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n171 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n209 ), .B(
        \z80_core/i_tv80_core/i_mcode/n115 ), .C(
        \z80_core/i_tv80_core/i_mcode/n188 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n231 ) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U537  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n226 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n32 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n227 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n228 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n225 ) );
  NAND5xp2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U536  ( .A(
        \z80_core/i_tv80_core/i_mcode/n133 ), .B(
        \z80_core/i_tv80_core/i_mcode/n4 ), .C(
        \z80_core/i_tv80_core/i_mcode/n212 ), .D(
        \z80_core/i_tv80_core/i_mcode/n62 ), .E(
        \z80_core/i_tv80_core/i_mcode/n210 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n222 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U535  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n155 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n208 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n220 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n27 ), .C(
        \z80_core/i_tv80_core/i_mcode/n221 ), .Y(
        \z80_core/i_tv80_core/tstates [0]) );
  A2O1A1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U534  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n94 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n137 ), .B(
        \z80_core/i_tv80_core/i_mcode/n40 ), .C(
        \z80_core/i_tv80_core/i_mcode/n33 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n218 ) );
  OA21x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U533  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n212 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n117 ), .B(
        \z80_core/i_tv80_core/i_mcode/n213 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n211 ) );
  OAI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U532  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n115 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n209 ), .B(
        \z80_core/i_tv80_core/i_mcode/n210 ), .C(
        \z80_core/i_tv80_core/i_mcode/n211 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n207 ) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U531  ( .A(
        \z80_core/i_tv80_core/i_mcode/n93 ), .B(
        \z80_core/i_tv80_core/i_mcode/n177 ), .C(
        \z80_core/i_tv80_core/i_mcode/n199 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n195 ) );
  NOR5xp2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U530  ( .A(
        \z80_core/i_tv80_core/i_mcode/n195 ), .B(\z80_core/mcycle[0] ), .C(
        \z80_core/i_tv80_core/i_mcode/n196 ), .D(
        \z80_core/i_tv80_core/i_mcode/n197 ), .E(
        \z80_core/i_tv80_core/i_mcode/n198 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n183 ) );
  A2O1A1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U529  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n135 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n194 ), .B(\z80_core/mcycle[0] ), .C(
        \z80_core/i_tv80_core/i_mcode/n141 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n184 ) );
  A2O1A1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U528  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n115 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n189 ), .B(
        \z80_core/i_tv80_core/i_mcode/n171 ), .C(
        \z80_core/i_tv80_core/i_mcode/n190 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n186 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U527  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n17 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n50 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n66 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n156 ), .C(
        \z80_core/i_tv80_core/i_mcode/n188 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n187 ) );
  OAI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U526  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n183 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n27 ), .B(
        \z80_core/i_tv80_core/i_mcode/n184 ), .C(
        \z80_core/i_tv80_core/i_mcode/n185 ), .Y(
        \z80_core/i_tv80_core/tstates [2]) );
  OA222x2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U525  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n179 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n180 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n114 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n129 ), .C1(
        \z80_core/i_tv80_core/i_mcode/n181 ), .C2(
        \z80_core/i_tv80_core/i_mcode/n182 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n178 ) );
  OAI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U524  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n156 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n176 ), .B(
        \z80_core/i_tv80_core/i_mcode/n177 ), .C(
        \z80_core/i_tv80_core/i_mcode/n178 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n160 ) );
  AO21x1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U523  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n174 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n175 ), .B(
        \z80_core/i_tv80_core/i_mcode/n158 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n172 ) );
  A2O1A1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U522  ( .A1(
        \z80_core/i_tv80_core/mc[4] ), .A2(\z80_core/i_tv80_core/i_mcode/n134 ), .B(\z80_core/i_tv80_core/i_mcode/n132 ), .C(
        \z80_core/i_tv80_core/i_mcode/n109 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n173 ) );
  OAI311xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U521  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n169 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n170 ), .A3(
        \z80_core/i_tv80_core/i_mcode/n171 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n172 ), .C1(
        \z80_core/i_tv80_core/i_mcode/n173 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n161 ) );
  OAI31xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U519  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n160 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n161 ), .A3(
        \z80_core/i_tv80_core/i_mcode/n162 ), .B(
        \z80_core/i_tv80_core/i_mcode/n6 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n150 ) );
  OR3x1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U518  ( .A(
        \z80_core/i_tv80_core/i_mcode/n142 ), .B(
        \z80_core/i_tv80_core/i_mcode/n158 ), .C(
        \z80_core/i_tv80_core/i_mcode/n159 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n151 ) );
  OR4x1_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U517  ( .A(
        \z80_core/i_tv80_core/i_mcode/n647 ), .B(
        \z80_core/i_tv80_core/i_mcode/n155 ), .C(
        \z80_core/i_tv80_core/i_mcode/n156 ), .D(
        \z80_core/i_tv80_core/i_mcode/n157 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n152 ) );
  NAND5xp2_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U516  ( .A(
        \z80_core/i_tv80_core/i_mcode/n150 ), .B(
        \z80_core/i_tv80_core/i_mcode/n151 ), .C(
        \z80_core/i_tv80_core/i_mcode/n152 ), .D(
        \z80_core/i_tv80_core/i_mcode/n153 ), .E(
        \z80_core/i_tv80_core/i_mcode/n154 ), .Y(\z80_core/write ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U359  ( .A(
        \z80_core/i_tv80_core/i_mcode/n462 ), .B(
        \z80_core/i_tv80_core/i_mcode/n623 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n631 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U353  ( .A(
        \z80_core/i_tv80_core/i_mcode/n462 ), .B(
        \z80_core/i_tv80_core/i_mcode/n628 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n620 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U351  ( .A(
        \z80_core/i_tv80_core/i_mcode/n98 ), .B(
        \z80_core/i_tv80_core/i_mcode/n640 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n624 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U345  ( .A(
        \z80_core/i_tv80_core/i_mcode/n626 ), .B(
        \z80_core/i_tv80_core/i_mcode/n637 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n304 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U343  ( .A(
        \z80_core/i_tv80_core/i_mcode/n628 ), .B(
        \z80_core/i_tv80_core/i_mcode/n632 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n621 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U335  ( .A(
        \z80_core/i_tv80_core/i_mcode/n1 ), .B(
        \z80_core/i_tv80_core/i_mcode/n632 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n548 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U334  ( .A(
        \z80_core/i_tv80_core/i_mcode/n581 ), .B(
        \z80_core/i_tv80_core/i_mcode/n632 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n587 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U319  ( .A(
        \z80_core/i_tv80_core/i_mcode/n429 ), .B(
        \z80_core/i_tv80_core/i_mcode/n176 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n358 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U315  ( .A(
        \z80_core/i_tv80_core/i_mcode/n168 ), .B(
        \z80_core/i_tv80_core/i_mcode/n179 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n308 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U312  ( .A(
        \z80_core/i_tv80_core/i_mcode/n146 ), .B(
        \z80_core/i_tv80_core/i_mcode/n97 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n408 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U311  ( .A(
        \z80_core/i_tv80_core/i_mcode/n605 ), .B(
        \z80_core/i_tv80_core/i_mcode/n408 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n428 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U307  ( .A(
        \z80_core/i_tv80_core/i_mcode/n493 ), .B(
        \z80_core/i_tv80_core/i_mcode/n486 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n452 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U302  ( .A(
        \z80_core/i_tv80_core/i_mcode/n615 ), .B(
        \z80_core/i_tv80_core/i_mcode/n633 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n520 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U300  ( .A(
        \z80_core/i_tv80_core/i_mcode/n90 ), .B(
        \z80_core/i_tv80_core/i_mcode/n633 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n519 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U299  ( .A(
        \z80_core/i_tv80_core/i_mcode/n615 ), .B(
        \z80_core/i_tv80_core/i_mcode/n616 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n516 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U292  ( .A(
        \z80_core/i_tv80_core/i_mcode/n98 ), .B(
        \z80_core/i_tv80_core/i_mcode/n147 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n422 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U291  ( .A(
        \z80_core/i_tv80_core/i_mcode/n609 ), .B(
        \z80_core/i_tv80_core/i_mcode/n108 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n320 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U290  ( .A(
        \z80_core/i_tv80_core/i_mcode/n108 ), .B(
        \z80_core/i_tv80_core/i_mcode/n147 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n400 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U287  ( .A(
        \z80_core/i_tv80_core/i_mcode/n146 ), .B(
        \z80_core/i_tv80_core/i_mcode/n615 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n492 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U285  ( .A(
        \z80_core/i_tv80_core/i_mcode/n146 ), .B(
        \z80_core/i_tv80_core/i_mcode/n90 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n341 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U283  ( .A(
        \z80_core/i_tv80_core/i_mcode/n341 ), .B(
        \z80_core/i_tv80_core/i_mcode/n175 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n469 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U277  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n28 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n546 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n79 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n11 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n568 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U270  ( .A(
        \z80_core/i_tv80_core/i_mcode/n590 ), .B(
        \z80_core/i_tv80_core/i_mcode/n603 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n601 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U256  ( .A(
        \z80_core/i_tv80_core/i_mcode/n147 ), .B(
        \z80_core/i_tv80_core/i_mcode/n28 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n575 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U255  ( .A(
        \z80_core/i_tv80_core/i_mcode/n526 ), .B(
        \z80_core/i_tv80_core/i_mcode/n575 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n573 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U251  ( .A(
        \z80_core/i_tv80_core/i_mcode/n157 ), .B(
        \z80_core/i_tv80_core/i_mcode/n389 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n194 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U249  ( .A(
        \z80_core/i_tv80_core/i_mcode/n391 ), .B(
        \z80_core/i_tv80_core/i_mcode/n5 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n390 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U248  ( .A(
        \z80_core/i_tv80_core/i_mcode/n391 ), .B(
        \z80_core/i_tv80_core/i_mcode/n390 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n252 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U236  ( .A(
        \z80_core/i_tv80_core/i_mcode/n633 ), .B(
        \z80_core/i_tv80_core/i_mcode/n591 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n440 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U235  ( .A(
        \z80_core/i_tv80_core/i_mcode/n616 ), .B(
        \z80_core/i_tv80_core/i_mcode/n591 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n517 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U234  ( .A(
        \z80_core/i_tv80_core/i_mcode/n440 ), .B(
        \z80_core/i_tv80_core/i_mcode/n517 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n228 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U223  ( .A(
        \z80_core/i_tv80_core/i_mcode/n149 ), .B(
        \z80_core/i_tv80_core/i_mcode/n51 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n347 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U221  ( .A(
        \z80_core/i_tv80_core/i_mcode/n347 ), .B(
        \z80_core/i_tv80_core/i_mcode/n159 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n379 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U209  ( .A(
        \z80_core/i_tv80_core/i_mcode/n423 ), .B(
        \z80_core/i_tv80_core/i_mcode/n463 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n566 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U202  ( .A(
        \z80_core/i_tv80_core/i_mcode/n536 ), .B(
        \z80_core/i_tv80_core/i_mcode/n549 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n253 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U197  ( .A(
        \z80_core/i_tv80_core/i_mcode/n11 ), .B(
        \z80_core/i_tv80_core/i_mcode/n228 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n344 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U194  ( .A(
        \z80_core/i_tv80_core/i_mcode/n79 ), .B(
        \z80_core/i_tv80_core/i_mcode/n291 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n276 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U193  ( .A(
        \z80_core/i_tv80_core/i_mcode/n78 ), .B(
        \z80_core/i_tv80_core/i_mcode/n6 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n433 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U181  ( .A(
        \z80_core/i_tv80_core/i_mcode/n128 ), .B(
        \z80_core/i_tv80_core/i_mcode/n25 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n518 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U180  ( .A(
        \z80_core/i_tv80_core/i_mcode/n6 ), .B(
        \z80_core/i_tv80_core/i_mcode/n11 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n481 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U179  ( .A(
        \z80_core/i_tv80_core/i_mcode/n301 ), .B(
        \z80_core/i_tv80_core/i_mcode/n136 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n153 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U164  ( .A(
        \z80_core/i_tv80_core/i_mcode/n131 ), .B(
        \z80_core/i_tv80_core/i_mcode/n33 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n236 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U156  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n138 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n114 ), .B(
        \z80_core/i_tv80_core/i_mcode/n37 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n500 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U149  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n505 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n506 ), .B(
        \z80_core/i_tv80_core/i_mcode/n25 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n504 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U145  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n496 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n27 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n497 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n142 ), .Y(
        \z80_core/i_tv80_core/IncDec_16 [3]) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U144  ( .A(
        \z80_core/i_tv80_core/i_mcode/n25 ), .B(
        \z80_core/i_tv80_core/i_mcode/n379 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n473 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U141  ( .A(
        \z80_core/i_tv80_core/i_mcode/n494 ), .B(
        \z80_core/i_tv80_core/i_mcode/n399 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n200 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U137  ( .A(
        \z80_core/i_tv80_core/i_mcode/n85 ), .B(
        \z80_core/i_tv80_core/i_mcode/n639 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n436 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U133  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n484 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n27 ), .B(
        \z80_core/i_tv80_core/i_mcode/n46 ), .Y(\z80_core/i_tv80_core/Jump )
         );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U131  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n6 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n197 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n200 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n127 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n434 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U126  ( .A(
        \z80_core/i_tv80_core/i_mcode/n456 ), .B(
        \z80_core/i_tv80_core/i_mcode/n470 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n404 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U117  ( .A(
        \z80_core/i_tv80_core/i_mcode/n147 ), .B(
        \z80_core/i_tv80_core/i_mcode/n456 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n421 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U116  ( .A(
        \z80_core/i_tv80_core/i_mcode/n639 ), .B(
        \z80_core/i_tv80_core/i_mcode/n456 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n166 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U112  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n441 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n27 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n442 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n142 ), .Y(
        \z80_core/i_tv80_core/mcycles_d [2]) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U111  ( .A(
        \z80_core/i_tv80_core/i_mcode/n291 ), .B(
        \z80_core/i_tv80_core/i_mcode/n224 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n262 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U109  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n351 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n436 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n25 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n437 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n435 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U102  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n158 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n341 ), .B(
        \z80_core/i_tv80_core/i_mcode/n248 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n319 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U98  ( .A(
        \z80_core/i_tv80_core/i_mcode/n332 ), .B(
        \z80_core/i_tv80_core/i_mcode/n276 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n318 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U95  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n421 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n167 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n422 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n639 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n419 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U93  ( .A(
        \z80_core/i_tv80_core/i_mcode/n87 ), .B(
        \z80_core/i_tv80_core/i_mcode/n291 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n331 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U87  ( .A(
        \z80_core/i_tv80_core/i_mcode/n408 ), .B(
        \z80_core/i_tv80_core/i_mcode/n179 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n360 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U80  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n388 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n141 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n83 ), .B2(\z80_core/i_tv80_core/mc[5] ), 
        .Y(\z80_core/i_tv80_core/i_mcode/n350 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U63  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n338 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n298 ), .B(
        \z80_core/i_tv80_core/i_mcode/n339 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n337 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U61  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n290 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n331 ), .B(
        \z80_core/i_tv80_core/i_mcode/n332 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n328 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U56  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n280 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n49 ), .B(
        \z80_core/i_tv80_core/i_mcode/n262 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n323 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U30  ( .A(
        \z80_core/i_tv80_core/i_mcode/n58 ), .B(
        \z80_core/i_tv80_core/i_mcode/n639 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n265 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U24  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n137 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n250 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n227 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n109 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n240 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U23  ( .A(
        \z80_core/i_tv80_core/i_mcode/n227 ), .B(
        \z80_core/i_tv80_core/i_mcode/n649 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n212 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U17  ( .A(
        \z80_core/i_tv80_core/i_mcode/n229 ), .B(
        \z80_core/i_tv80_core/i_mcode/n230 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n226 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U14  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n75 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n217 ), .B(
        \z80_core/i_tv80_core/i_mcode/n218 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n214 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_mcode/U12  ( .A1(
        \z80_core/i_tv80_core/i_mcode/n25 ), .A2(
        \z80_core/i_tv80_core/i_mcode/n207 ), .B1(
        \z80_core/i_tv80_core/i_mcode/n54 ), .B2(
        \z80_core/i_tv80_core/i_mcode/n141 ), .Y(
        \z80_core/i_tv80_core/i_mcode/n206 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U321  ( .A(
        \z80_core/i_tv80_core/i_alu/n55 ), .B(\z80_core/i_tv80_core/i_alu/N58 ), .CI(\z80_core/i_tv80_core/i_alu/n36 ), .SN(
        \z80_core/i_tv80_core/i_alu/Q_v [4]) );
  MAJIxp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U320  ( .A(
        \z80_core/i_tv80_core/i_alu/N58 ), .B(\z80_core/i_tv80_core/i_alu/n36 ), .C(\z80_core/i_tv80_core/i_alu/HalfCarry_v ), .Y(
        \z80_core/i_tv80_core/i_alu/n272 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U319  ( .A(
        \z80_core/i_tv80_core/i_alu/N59 ), .B(\z80_core/i_tv80_core/i_alu/n37 ), .CI(\z80_core/i_tv80_core/i_alu/n272 ), .SN(
        \z80_core/i_tv80_core/i_alu/Q_v [5]) );
  MAJx2_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U318  ( .A(
        \z80_core/i_tv80_core/i_alu/N58 ), .B(
        \z80_core/i_tv80_core/i_alu/HalfCarry_v ), .C(
        \z80_core/i_tv80_core/i_alu/n36 ), .Y(
        \z80_core/i_tv80_core/i_alu/n270 ) );
  MAJIxp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U317  ( .A(
        \z80_core/i_tv80_core/i_alu/n270 ), .B(
        \z80_core/i_tv80_core/i_alu/n37 ), .C(\z80_core/i_tv80_core/i_alu/N59 ), .Y(\z80_core/i_tv80_core/i_alu/n271 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U316  ( .A(
        \z80_core/i_tv80_core/i_alu/N60 ), .B(\z80_core/i_tv80_core/i_alu/n38 ), .CI(\z80_core/i_tv80_core/i_alu/n271 ), .SN(
        \z80_core/i_tv80_core/i_alu/Q_v [6]) );
  MAJx2_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U315  ( .A(
        \z80_core/i_tv80_core/i_alu/n270 ), .B(
        \z80_core/i_tv80_core/i_alu/N59 ), .C(\z80_core/i_tv80_core/i_alu/n37 ), .Y(\z80_core/i_tv80_core/i_alu/n269 ) );
  MAJx2_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U314  ( .A(
        \z80_core/i_tv80_core/i_alu/n269 ), .B(
        \z80_core/i_tv80_core/i_alu/N60 ), .C(\z80_core/i_tv80_core/i_alu/n38 ), .Y(\z80_core/i_tv80_core/i_alu/Carry7_v ) );
  XOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U313  ( .A(
        \z80_core/i_tv80_core/i_alu/N66 ), .B(
        \z80_core/i_tv80_core/i_alu/Carry7_v ), .Y(
        \z80_core/i_tv80_core/i_alu/n268 ) );
  XOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U312  ( .A(
        \z80_core/i_tv80_core/i_alu/n39 ), .B(
        \z80_core/i_tv80_core/i_alu/n268 ), .Y(
        \z80_core/i_tv80_core/i_alu/Q_v [7]) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U311  ( .A1(
        \z80_core/i_tv80_core/i_alu/Carry7_v ), .A2(
        \z80_core/i_tv80_core/i_alu/N66 ), .B1(
        \z80_core/i_tv80_core/i_alu/n268 ), .B2(
        \z80_core/i_tv80_core/i_alu/n39 ), .Y(
        \z80_core/i_tv80_core/i_alu/Carry_v ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U310  ( .A(
        \z80_core/i_tv80_core/F [4]), .Y(\z80_core/i_tv80_core/i_alu/n267 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U309  ( .A(
        \z80_core/i_tv80_core/i_alu/n36 ), .Y(
        \z80_core/i_tv80_core/i_alu/n266 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U308  ( .A(
        \z80_core/i_tv80_core/i_alu/n35 ), .Y(
        \z80_core/i_tv80_core/i_alu/n265 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U307  ( .A(
        \z80_core/i_tv80_core/BusB [3]), .Y(\z80_core/i_tv80_core/i_alu/n264 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U306  ( .A(
        \z80_core/i_tv80_core/i_alu/N219 ), .Y(
        \z80_core/i_tv80_core/i_alu/n263 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U305  ( .A(
        \z80_core/i_tv80_core/i_alu/n33 ), .Y(
        \z80_core/i_tv80_core/i_alu/n262 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U304  ( .A(
        \z80_core/i_tv80_core/BusB [5]), .Y(\z80_core/i_tv80_core/i_alu/n261 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U303  ( .A(
        \z80_core/i_tv80_core/ALU_Op_r [0]), .Y(
        \z80_core/i_tv80_core/i_alu/n259 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U302  ( .A(
        \z80_core/i_tv80_core/ALU_Op_r [2]), .Y(
        \z80_core/i_tv80_core/i_alu/n258 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U301  ( .A(
        \z80_core/i_tv80_core/i_alu/n187 ), .Y(
        \z80_core/i_tv80_core/i_alu/n257 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U300  ( .A(
        \z80_core/i_tv80_core/i_alu/n106 ), .Y(
        \z80_core/i_tv80_core/i_alu/n256 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U299  ( .A(
        \z80_core/i_tv80_core/i_alu/n114 ), .Y(
        \z80_core/i_tv80_core/i_alu/n254 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U298  ( .A(
        \z80_core/i_tv80_core/i_alu/n40 ), .Y(
        \z80_core/i_tv80_core/i_alu/n253 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U297  ( .A(
        \z80_core/i_tv80_core/i_alu/n210 ), .Y(
        \z80_core/i_tv80_core/i_alu/n252 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U296  ( .A(
        \z80_core/i_tv80_core/i_alu/n111 ), .Y(
        \z80_core/i_tv80_core/i_alu/n251 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U295  ( .A(
        \z80_core/i_tv80_core/i_alu/n199 ), .Y(
        \z80_core/i_tv80_core/i_alu/n250 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U294  ( .A(
        \z80_core/i_tv80_core/i_alu/n158 ), .Y(
        \z80_core/i_tv80_core/i_alu/n249 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U293  ( .A(
        \z80_core/i_tv80_core/i_alu/n138 ), .Y(
        \z80_core/i_tv80_core/i_alu/n247 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U292  ( .A(
        \z80_core/i_tv80_core/i_alu/n129 ), .Y(
        \z80_core/i_tv80_core/i_alu/n246 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U291  ( .A(
        \z80_core/i_tv80_core/i_alu/n119 ), .Y(
        \z80_core/i_tv80_core/i_alu/n245 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U290  ( .A(
        \z80_core/i_tv80_core/i_alu/n107 ), .Y(
        \z80_core/i_tv80_core/i_alu/n99 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U289  ( .A(
        \z80_core/i_tv80_core/i_alu/n120 ), .Y(
        \z80_core/i_tv80_core/i_alu/n98 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U288  ( .A(
        \z80_core/i_tv80_core/i_alu/n131 ), .Y(
        \z80_core/i_tv80_core/i_alu/n97 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U287  ( .A(
        \z80_core/i_tv80_core/i_alu/n145 ), .Y(
        \z80_core/i_tv80_core/i_alu/n96 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U286  ( .A(
        \z80_core/i_tv80_core/i_alu/N322 ), .Y(
        \z80_core/i_tv80_core/i_alu/n95 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U285  ( .A(
        \z80_core/i_tv80_core/i_alu/N318 ), .Y(
        \z80_core/i_tv80_core/i_alu/n94 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U284  ( .A(
        \z80_core/i_tv80_core/i_alu/n174 ), .Y(
        \z80_core/i_tv80_core/i_alu/n93 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U283  ( .A(
        \z80_core/i_tv80_core/Arith16_r ), .Y(\z80_core/i_tv80_core/i_alu/n90 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U282  ( .A(
        \z80_core/i_tv80_core/BusB [7]), .Y(\z80_core/i_tv80_core/i_alu/n89 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U281  ( .A(
        \z80_core/i_tv80_core/i_alu/Carry_v ), .Y(
        \z80_core/i_tv80_core/i_alu/n88 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U280  ( .A(
        \z80_core/i_tv80_core/i_alu/n130 ), .Y(
        \z80_core/i_tv80_core/i_alu/n87 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U279  ( .A(
        \z80_core/i_tv80_core/i_alu/n124 ), .Y(
        \z80_core/i_tv80_core/i_alu/n86 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U278  ( .A(
        \z80_core/i_tv80_core/i_alu/n116 ), .Y(
        \z80_core/i_tv80_core/i_alu/n85 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U277  ( .A(
        \z80_core/i_tv80_core/i_alu/n112 ), .Y(
        \z80_core/i_tv80_core/i_alu/n84 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U276  ( .A(
        \z80_core/i_tv80_core/i_alu/n101 ), .Y(
        \z80_core/i_tv80_core/i_alu/n83 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U275  ( .A(
        \z80_core/i_tv80_core/i_alu/n238 ), .Y(
        \z80_core/i_tv80_core/i_alu/n82 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U274  ( .A(
        \z80_core/i_tv80_core/i_alu/n81 ), .Y(
        \z80_core/i_tv80_core/i_alu/N234 ) );
  OAI31xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U273  ( .A1(
        \z80_core/i_tv80_core/i_alu/n80 ), .A2(
        \z80_core/i_tv80_core/i_alu/n38 ), .A3(
        \z80_core/i_tv80_core/i_alu/n37 ), .B(\z80_core/i_tv80_core/i_alu/n39 ), .Y(\z80_core/i_tv80_core/i_alu/n81 ) );
  OA211x2_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U272  ( .A1(
        \z80_core/i_tv80_core/i_alu/n33 ), .A2(
        \z80_core/i_tv80_core/i_alu/n34 ), .B(\z80_core/i_tv80_core/i_alu/n35 ), .C(\z80_core/i_tv80_core/i_alu/n36 ), .Y(\z80_core/i_tv80_core/i_alu/n80 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U271  ( .A(
        \z80_core/i_tv80_core/i_alu/n79 ), .Y(
        \z80_core/i_tv80_core/i_alu/N204 ) );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U270  ( .A1(
        \z80_core/i_tv80_core/i_alu/N201 ), .A2(
        \z80_core/i_tv80_core/i_alu/N200 ), .B(
        \z80_core/i_tv80_core/i_alu/N202 ), .C(
        \z80_core/i_tv80_core/i_alu/N203 ), .Y(
        \z80_core/i_tv80_core/i_alu/n79 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U269  ( .A(
        \z80_core/i_tv80_core/BusA [0]), .Y(\z80_core/i_tv80_core/i_alu/n78 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U268  ( .A(
        \z80_core/i_tv80_core/i_alu/n34 ), .Y(\z80_core/i_tv80_core/i_alu/n77 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U267  ( .A(
        \z80_core/i_tv80_core/i_alu/n38 ), .Y(\z80_core/i_tv80_core/i_alu/n76 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U266  ( .A(
        \z80_core/i_tv80_core/i_alu/n39 ), .Y(\z80_core/i_tv80_core/i_alu/n75 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U265  ( .A(
        \z80_core/i_tv80_core/i_alu/n37 ), .Y(\z80_core/i_tv80_core/i_alu/n74 ) );
  OAI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U264  ( .A1(
        \z80_core/i_tv80_core/i_alu/n42 ), .A2(
        \z80_core/i_tv80_core/i_alu/n76 ), .B1(
        \z80_core/i_tv80_core/i_alu/n73 ), .B2(
        \z80_core/i_tv80_core/i_alu/n43 ), .Y(
        \z80_core/i_tv80_core/i_alu/N322 ) );
  AOI32xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U263  ( .A1(
        \z80_core/i_tv80_core/i_alu/n44 ), .A2(
        \z80_core/i_tv80_core/i_alu/n47 ), .A3(\z80_core/i_tv80_core/F [0]), 
        .B1(\z80_core/i_tv80_core/i_alu/n72 ), .B2(
        \z80_core/i_tv80_core/i_alu/n45 ), .Y(\z80_core/i_tv80_core/i_alu/n73 ) );
  OAI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U262  ( .A1(
        \z80_core/i_tv80_core/i_alu/n47 ), .A2(
        \z80_core/i_tv80_core/i_alu/n75 ), .B1(
        \z80_core/i_tv80_core/i_alu/n46 ), .B2(
        \z80_core/i_tv80_core/i_alu/n78 ), .Y(\z80_core/i_tv80_core/i_alu/n72 ) );
  OAI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U261  ( .A1(
        \z80_core/i_tv80_core/i_alu/n75 ), .A2(
        \z80_core/i_tv80_core/i_alu/n43 ), .B1(
        \z80_core/i_tv80_core/i_alu/n42 ), .B2(
        \z80_core/i_tv80_core/i_alu/n74 ), .Y(
        \z80_core/i_tv80_core/i_alu/N321 ) );
  OAI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U260  ( .A1(
        \z80_core/i_tv80_core/i_alu/n43 ), .A2(
        \z80_core/i_tv80_core/i_alu/n76 ), .B1(
        \z80_core/i_tv80_core/i_alu/n42 ), .B2(
        \z80_core/i_tv80_core/i_alu/n266 ), .Y(
        \z80_core/i_tv80_core/i_alu/N320 ) );
  OAI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U259  ( .A1(
        \z80_core/i_tv80_core/i_alu/n43 ), .A2(
        \z80_core/i_tv80_core/i_alu/n74 ), .B1(
        \z80_core/i_tv80_core/i_alu/n42 ), .B2(
        \z80_core/i_tv80_core/i_alu/n265 ), .Y(
        \z80_core/i_tv80_core/i_alu/N319 ) );
  OAI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U258  ( .A1(
        \z80_core/i_tv80_core/i_alu/n43 ), .A2(
        \z80_core/i_tv80_core/i_alu/n266 ), .B1(
        \z80_core/i_tv80_core/i_alu/n42 ), .B2(
        \z80_core/i_tv80_core/i_alu/n77 ), .Y(
        \z80_core/i_tv80_core/i_alu/N318 ) );
  OAI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U257  ( .A1(
        \z80_core/i_tv80_core/i_alu/n43 ), .A2(
        \z80_core/i_tv80_core/i_alu/n265 ), .B1(
        \z80_core/i_tv80_core/i_alu/n42 ), .B2(
        \z80_core/i_tv80_core/i_alu/n262 ), .Y(
        \z80_core/i_tv80_core/i_alu/N317 ) );
  OAI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U256  ( .A1(
        \z80_core/i_tv80_core/i_alu/n43 ), .A2(
        \z80_core/i_tv80_core/i_alu/n77 ), .B1(
        \z80_core/i_tv80_core/i_alu/n42 ), .B2(
        \z80_core/i_tv80_core/i_alu/n78 ), .Y(
        \z80_core/i_tv80_core/i_alu/N316 ) );
  OAI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U255  ( .A1(
        \z80_core/i_tv80_core/i_alu/n43 ), .A2(
        \z80_core/i_tv80_core/i_alu/n262 ), .B1(
        \z80_core/i_tv80_core/i_alu/n42 ), .B2(
        \z80_core/i_tv80_core/i_alu/n71 ), .Y(
        \z80_core/i_tv80_core/i_alu/N315 ) );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U254  ( .A1(
        \z80_core/i_tv80_core/i_alu/n46 ), .A2(\z80_core/i_tv80_core/F [0]), 
        .B(\z80_core/i_tv80_core/i_alu/n44 ), .C(
        \z80_core/i_tv80_core/i_alu/n70 ), .Y(\z80_core/i_tv80_core/i_alu/n71 ) );
  NOR3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U253  ( .A(
        \z80_core/i_tv80_core/i_alu/n75 ), .B(\z80_core/i_tv80_core/i_alu/n44 ), .C(\z80_core/i_tv80_core/i_alu/n46 ), .Y(\z80_core/i_tv80_core/i_alu/n70 )
         );
  OAI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U252  ( .A1(
        \z80_core/i_tv80_core/i_alu/n78 ), .A2(
        \z80_core/i_tv80_core/i_alu/n43 ), .B1(
        \z80_core/i_tv80_core/i_alu/n42 ), .B2(
        \z80_core/i_tv80_core/i_alu/n75 ), .Y(
        \z80_core/i_tv80_core/i_alu/N323 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U251  ( .A(
        \z80_core/i_tv80_core/i_alu/n67 ), .Y(\z80_core/i_tv80_core/i_alu/n69 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U250  ( .A(
        \z80_core/i_tv80_core/i_alu/n66 ), .Y(
        \z80_core/i_tv80_core/i_alu/N244 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U249  ( .A(
        \z80_core/i_tv80_core/i_alu/n63 ), .Y(\z80_core/i_tv80_core/i_alu/n65 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U248  ( .A(
        \z80_core/i_tv80_core/i_alu/n62 ), .Y(
        \z80_core/i_tv80_core/i_alu/N240 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U247  ( .A(
        \z80_core/i_tv80_core/i_alu/n60 ), .Y(\z80_core/i_tv80_core/i_alu/n61 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U246  ( .A(
        \z80_core/i_tv80_core/i_alu/n59 ), .Y(
        \z80_core/i_tv80_core/i_alu/N214 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U245  ( .A(
        \z80_core/i_tv80_core/i_alu/n55 ), .Y(
        \z80_core/i_tv80_core/i_alu/HalfCarry_v ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U243  ( .A(
        \z80_core/i_tv80_core/i_alu/n54 ), .Y(
        \z80_core/i_tv80_core/i_alu/Q_v [3]) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U240  ( .A(
        \z80_core/i_tv80_core/i_alu/n53 ), .Y(\z80_core/i_tv80_core/i_alu/n58 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U168  ( .A(
        \z80_core/i_tv80_core/i_alu/n52 ), .Y(
        \z80_core/i_tv80_core/i_alu/Q_v [2]) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U167  ( .A(
        \z80_core/i_tv80_core/i_alu/n51 ), .Y(\z80_core/i_tv80_core/i_alu/n57 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U136  ( .A(
        \z80_core/i_tv80_core/i_alu/n50 ), .Y(
        \z80_core/i_tv80_core/i_alu/Q_v [1]) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U135  ( .A(
        \z80_core/i_tv80_core/i_alu/n49 ), .Y(\z80_core/i_tv80_core/i_alu/n56 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U134  ( .A(
        \z80_core/i_tv80_core/i_alu/n48 ), .Y(
        \z80_core/i_tv80_core/i_alu/Q_v [0]) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U133  ( .A(
        \z80_core/i_tv80_core/n134 ), .Y(\z80_core/i_tv80_core/i_alu/n44 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U132  ( .A(
        \z80_core/i_tv80_core/n71 ), .Y(\z80_core/i_tv80_core/i_alu/n46 ) );
  INVxp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U131  ( .A(
        \z80_core/i_tv80_core/IR [0]), .Y(\z80_core/i_tv80_core/i_alu/n248 )
         );
  INVxp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U130  ( .A(
        \z80_core/i_tv80_core/F [0]), .Y(\z80_core/i_tv80_core/i_alu/n260 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U129  ( .A(
        \z80_core/i_tv80_core/F [1]), .B(\z80_core/i_tv80_core/i_alu/n155 ), 
        .Y(\z80_core/i_tv80_core/i_alu/n181 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U128  ( .A(
        \z80_core/i_tv80_core/ISet [0]), .B(\z80_core/i_tv80_core/ISet [1]), 
        .Y(\z80_core/i_tv80_core/i_alu/n194 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U127  ( .A(
        \z80_core/i_tv80_core/F [1]), .Y(\z80_core/i_tv80_core/i_alu/n91 ) );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U126  ( .A1(
        \z80_core/i_tv80_core/i_alu/n103 ), .A2(
        \z80_core/i_tv80_core/i_alu/n105 ), .B(
        \z80_core/i_tv80_core/i_alu/n106 ), .C(
        \z80_core/i_tv80_core/i_alu/n89 ), .Y(
        \z80_core/i_tv80_core/i_alu/n104 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U125  ( .A1(
        \z80_core/i_tv80_core/i_alu/HalfCarry_v ), .A2(
        \z80_core/i_tv80_core/i_alu/n154 ), .B1(
        \z80_core/i_tv80_core/i_alu/n182 ), .B2(
        \z80_core/i_tv80_core/i_alu/n55 ), .C(
        \z80_core/i_tv80_core/i_alu/n252 ), .Y(
        \z80_core/i_tv80_core/i_alu/n179 ) );
  AOI31xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U124  ( .A1(
        \z80_core/i_tv80_core/i_alu/n251 ), .A2(\z80_core/i_tv80_core/F [1]), 
        .A3(\z80_core/i_tv80_core/i_alu/n183 ), .B(
        \z80_core/i_tv80_core/i_alu/n177 ), .Y(
        \z80_core/i_tv80_core/i_alu/n178 ) );
  AOI31xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U123  ( .A1(
        \z80_core/i_tv80_core/i_alu/n35 ), .A2(
        \z80_core/i_tv80_core/i_alu/n251 ), .A3(
        \z80_core/i_tv80_core/i_alu/n181 ), .B(
        \z80_core/i_tv80_core/i_alu/n254 ), .Y(
        \z80_core/i_tv80_core/i_alu/n180 ) );
  AOI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U122  ( .A1(
        \z80_core/i_tv80_core/F [3]), .A2(\z80_core/i_tv80_core/i_alu/n177 ), 
        .B(\z80_core/i_tv80_core/i_alu/n130 ), .Y(
        \z80_core/i_tv80_core/i_alu/n184 ) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U121  ( .A(
        \z80_core/i_tv80_core/ALU_Op_r [0]), .B(
        \z80_core/i_tv80_core/i_alu/n253 ), .C(
        \z80_core/i_tv80_core/ALU_Op_r [2]), .Y(
        \z80_core/i_tv80_core/i_alu/n208 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U120  ( .A(
        \z80_core/i_tv80_core/i_alu/n258 ), .B(
        \z80_core/i_tv80_core/ALU_Op_r [0]), .Y(
        \z80_core/i_tv80_core/i_alu/n244 ) );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U119  ( .A1(
        \z80_core/i_tv80_core/BusB [0]), .A2(\z80_core/i_tv80_core/i_alu/n208 ), .B(\z80_core/i_tv80_core/i_alu/n209 ), .C(\z80_core/i_tv80_core/i_alu/n78 ), 
        .Y(\z80_core/i_tv80_core/i_alu/n214 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U118  ( .A1(
        \z80_core/i_tv80_core/BusB [0]), .A2(\z80_core/i_tv80_core/i_alu/n213 ), .B1(\z80_core/i_tv80_core/i_alu/Q_v [0]), .B2(
        \z80_core/i_tv80_core/i_alu/n206 ), .C(
        \z80_core/i_tv80_core/i_alu/n214 ), .Y(
        \z80_core/i_tv80_core/i_alu/n148 ) );
  AOI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U117  ( .A1(
        \z80_core/i_tv80_core/F [5]), .A2(\z80_core/i_tv80_core/i_alu/n177 ), 
        .B(\z80_core/i_tv80_core/i_alu/n85 ), .Y(
        \z80_core/i_tv80_core/i_alu/n176 ) );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U116  ( .A1(
        \z80_core/i_tv80_core/BusB [1]), .A2(\z80_core/i_tv80_core/i_alu/n208 ), .B(\z80_core/i_tv80_core/i_alu/n209 ), .C(\z80_core/i_tv80_core/i_alu/n262 ), 
        .Y(\z80_core/i_tv80_core/i_alu/n216 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U115  ( .A1(
        \z80_core/i_tv80_core/BusB [1]), .A2(\z80_core/i_tv80_core/i_alu/n215 ), .B1(\z80_core/i_tv80_core/i_alu/Q_v [1]), .B2(
        \z80_core/i_tv80_core/i_alu/n206 ), .C(
        \z80_core/i_tv80_core/i_alu/n216 ), .Y(
        \z80_core/i_tv80_core/i_alu/n141 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U114  ( .A(
        \z80_core/i_tv80_core/BusA [7]), .Y(\z80_core/i_tv80_core/i_alu/n39 )
         );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U113  ( .A1(
        \z80_core/i_tv80_core/BusB [2]), .A2(\z80_core/i_tv80_core/i_alu/n208 ), .B(\z80_core/i_tv80_core/i_alu/n209 ), .C(\z80_core/i_tv80_core/i_alu/n77 ), 
        .Y(\z80_core/i_tv80_core/i_alu/n207 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U112  ( .A1(
        \z80_core/i_tv80_core/BusB [2]), .A2(\z80_core/i_tv80_core/i_alu/n205 ), .B1(\z80_core/i_tv80_core/i_alu/Q_v [2]), .B2(
        \z80_core/i_tv80_core/i_alu/n206 ), .C(
        \z80_core/i_tv80_core/i_alu/n207 ), .Y(
        \z80_core/i_tv80_core/i_alu/n134 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U111  ( .A(
        \z80_core/i_tv80_core/BusA [6]), .Y(\z80_core/i_tv80_core/i_alu/n38 )
         );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U110  ( .A(
        \z80_core/i_tv80_core/BusA [5]), .Y(\z80_core/i_tv80_core/i_alu/n37 )
         );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U109  ( .A1(
        \z80_core/i_tv80_core/BusB [3]), .A2(\z80_core/i_tv80_core/i_alu/n208 ), .B(\z80_core/i_tv80_core/i_alu/n209 ), .C(\z80_core/i_tv80_core/i_alu/n265 ), 
        .Y(\z80_core/i_tv80_core/i_alu/n212 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U108  ( .A1(
        \z80_core/i_tv80_core/BusB [3]), .A2(\z80_core/i_tv80_core/i_alu/n211 ), .B1(\z80_core/i_tv80_core/i_alu/Q_v [3]), .B2(
        \z80_core/i_tv80_core/i_alu/n206 ), .C(
        \z80_core/i_tv80_core/i_alu/n212 ), .Y(
        \z80_core/i_tv80_core/i_alu/n126 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U107  ( .A(
        \z80_core/i_tv80_core/BusA [4]), .Y(\z80_core/i_tv80_core/i_alu/n36 )
         );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U106  ( .A1(
        \z80_core/i_tv80_core/i_alu/n164 ), .A2(
        \z80_core/i_tv80_core/i_alu/n254 ), .B1(\z80_core/i_tv80_core/F [6]), 
        .B2(\z80_core/i_tv80_core/i_alu/n157 ), .C(
        \z80_core/i_tv80_core/i_alu/n165 ), .Y(
        \z80_core/i_tv80_core/i_alu/n163 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U105  ( .A(
        \z80_core/i_tv80_core/i_alu/n160 ), .B(
        \z80_core/i_tv80_core/i_alu/n161 ), .C(
        \z80_core/i_tv80_core/i_alu/n162 ), .D(
        \z80_core/i_tv80_core/i_alu/n163 ), .Y(\z80_core/i_tv80_core/F_Out [6]) );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U104  ( .A1(
        \z80_core/i_tv80_core/Z16_r ), .A2(\z80_core/i_tv80_core/Arith16_r ), 
        .B(\z80_core/i_tv80_core/i_alu/n92 ), .C(
        \z80_core/i_tv80_core/ALU_Op_r [3]), .Y(
        \z80_core/i_tv80_core/i_alu/n171 ) );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U103  ( .A1(
        \z80_core/i_tv80_core/BusB [4]), .A2(\z80_core/i_tv80_core/i_alu/n208 ), .B(\z80_core/i_tv80_core/i_alu/n209 ), .C(\z80_core/i_tv80_core/i_alu/n266 ), 
        .Y(\z80_core/i_tv80_core/i_alu/n219 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U102  ( .A1(
        \z80_core/i_tv80_core/BusB [4]), .A2(\z80_core/i_tv80_core/i_alu/n218 ), .B1(\z80_core/i_tv80_core/i_alu/Q_v [4]), .B2(
        \z80_core/i_tv80_core/i_alu/n206 ), .C(
        \z80_core/i_tv80_core/i_alu/n219 ), .Y(
        \z80_core/i_tv80_core/i_alu/n123 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U101  ( .A1(
        \z80_core/i_tv80_core/i_alu/n256 ), .A2(
        \z80_core/i_tv80_core/i_alu/n103 ), .B1(
        \z80_core/i_tv80_core/i_alu/N322 ), .B2(
        \z80_core/i_tv80_core/i_alu/n255 ), .C(
        \z80_core/i_tv80_core/i_alu/n104 ), .Y(
        \z80_core/i_tv80_core/i_alu/n102 ) );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U100  ( .A1(
        \z80_core/i_tv80_core/BusB [5]), .A2(\z80_core/i_tv80_core/i_alu/n208 ), .B(\z80_core/i_tv80_core/i_alu/n209 ), .C(\z80_core/i_tv80_core/i_alu/n74 ), 
        .Y(\z80_core/i_tv80_core/i_alu/n221 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U99  ( .A1(
        \z80_core/i_tv80_core/BusB [5]), .A2(\z80_core/i_tv80_core/i_alu/n220 ), .B1(\z80_core/i_tv80_core/i_alu/Q_v [5]), .B2(
        \z80_core/i_tv80_core/i_alu/n206 ), .C(
        \z80_core/i_tv80_core/i_alu/n221 ), .Y(
        \z80_core/i_tv80_core/i_alu/n115 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U98  ( .A(
        \z80_core/i_tv80_core/BusA [3]), .Y(\z80_core/i_tv80_core/i_alu/n35 )
         );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U97  ( .A(
        \z80_core/i_tv80_core/BusA [1]), .Y(\z80_core/i_tv80_core/i_alu/n33 )
         );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U96  ( .A(
        \z80_core/i_tv80_core/BusA [2]), .Y(\z80_core/i_tv80_core/i_alu/n34 )
         );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U95  ( .A1(
        \z80_core/i_tv80_core/BusB [6]), .A2(\z80_core/i_tv80_core/i_alu/n208 ), .B(\z80_core/i_tv80_core/i_alu/n209 ), .C(\z80_core/i_tv80_core/i_alu/n76 ), 
        .Y(\z80_core/i_tv80_core/i_alu/n223 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U94  ( .A1(
        \z80_core/i_tv80_core/BusB [6]), .A2(\z80_core/i_tv80_core/i_alu/n222 ), .B1(\z80_core/i_tv80_core/i_alu/Q_v [6]), .B2(
        \z80_core/i_tv80_core/i_alu/n206 ), .C(
        \z80_core/i_tv80_core/i_alu/n223 ), .Y(
        \z80_core/i_tv80_core/i_alu/n110 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U93  ( .A(
        \z80_core/i_tv80_core/ALU_Op_r [1]), .Y(
        \z80_core/i_tv80_core/i_alu/n40 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U92  ( .A(
        \z80_core/i_tv80_core/i_alu/n40 ), .B(
        \z80_core/i_tv80_core/ALU_Op_r [2]), .Y(
        \z80_core/i_tv80_core/i_alu/n154 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U91  ( .A(
        \z80_core/i_tv80_core/i_alu/n259 ), .B(
        \z80_core/i_tv80_core/ALU_Op_r [2]), .Y(
        \z80_core/i_tv80_core/i_alu/n152 ) );
  O2A1O1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U90  ( .A1(
        \z80_core/i_tv80_core/BusB [7]), .A2(\z80_core/i_tv80_core/i_alu/n208 ), .B(\z80_core/i_tv80_core/i_alu/n209 ), .C(\z80_core/i_tv80_core/i_alu/n75 ), 
        .Y(\z80_core/i_tv80_core/i_alu/n225 ) );
  AOI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U89  ( .A1(
        \z80_core/i_tv80_core/BusB [7]), .A2(\z80_core/i_tv80_core/i_alu/n224 ), .B1(\z80_core/i_tv80_core/i_alu/Q_v [7]), .B2(
        \z80_core/i_tv80_core/i_alu/n206 ), .C(
        \z80_core/i_tv80_core/i_alu/n225 ), .Y(
        \z80_core/i_tv80_core/i_alu/n100 ) );
  AOI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U88  ( .A1(
        \z80_core/i_tv80_core/i_alu/n33 ), .A2(
        \z80_core/i_tv80_core/i_alu/n34 ), .B(\z80_core/i_tv80_core/i_alu/n35 ), .Y(\z80_core/i_tv80_core/i_alu/n183 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U87  ( .A(
        \z80_core/i_tv80_core/i_alu/n185 ), .B(
        \z80_core/i_tv80_core/i_alu/n194 ), .Y(
        \z80_core/i_tv80_core/i_alu/n174 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U86  ( .A(
        \z80_core/i_tv80_core/i_alu/n40 ), .B(
        \z80_core/i_tv80_core/ALU_Op_r [3]), .C(
        \z80_core/i_tv80_core/i_alu/n259 ), .D(
        \z80_core/i_tv80_core/i_alu/n258 ), .Y(
        \z80_core/i_tv80_core/i_alu/n106 ) );
  AOI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U85  ( .A1(
        \z80_core/i_tv80_core/i_alu/n255 ), .A2(
        \z80_core/i_tv80_core/i_alu/n194 ), .B(
        \z80_core/i_tv80_core/i_alu/n177 ), .Y(
        \z80_core/i_tv80_core/i_alu/n193 ) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U84  ( .A(
        \z80_core/i_tv80_core/i_alu/n40 ), .B(
        \z80_core/i_tv80_core/ALU_Op_r [3]), .C(
        \z80_core/i_tv80_core/i_alu/n152 ), .Y(
        \z80_core/i_tv80_core/i_alu/n105 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U83  ( .A(
        \z80_core/i_tv80_core/n131 ), .Y(\z80_core/i_tv80_core/i_alu/n42 ) );
  AOI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U81  ( .A1(
        \z80_core/i_tv80_core/i_alu/n209 ), .A2(
        \z80_core/i_tv80_core/i_alu/n208 ), .B(
        \z80_core/i_tv80_core/i_alu/n41 ), .Y(
        \z80_core/i_tv80_core/i_alu/n158 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U80  ( .A(
        \z80_core/i_tv80_core/i_alu/n244 ), .B(
        \z80_core/i_tv80_core/i_alu/n253 ), .Y(
        \z80_core/i_tv80_core/i_alu/n210 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U79  ( .A(
        \z80_core/i_tv80_core/i_alu/n253 ), .B(
        \z80_core/i_tv80_core/i_alu/n244 ), .Y(
        \z80_core/i_tv80_core/i_alu/n182 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U77  ( .A(
        \z80_core/i_tv80_core/i_alu/n40 ), .B(
        \z80_core/i_tv80_core/i_alu/n244 ), .Y(
        \z80_core/i_tv80_core/i_alu/n209 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U76  ( .A(
        \z80_core/i_tv80_core/i_alu/n69 ), .B(\z80_core/i_tv80_core/i_alu/n32 ), .Y(\z80_core/i_tv80_core/i_alu/n68 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U75  ( .A(
        \z80_core/i_tv80_core/i_alu/n29 ), .B(\z80_core/i_tv80_core/i_alu/n38 ), .Y(\z80_core/i_tv80_core/i_alu/n64 ) );
  XOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U63  ( .A(
        \z80_core/i_tv80_core/i_alu/n39 ), .B(\z80_core/i_tv80_core/i_alu/n64 ), .Y(\z80_core/i_tv80_core/i_alu/n32 ) );
  OR2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U55  ( .A(
        \z80_core/i_tv80_core/i_alu/n33 ), .B(\z80_core/i_tv80_core/i_alu/n34 ), .Y(\z80_core/i_tv80_core/i_alu/n31 ) );
  OR2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U54  ( .A(
        \z80_core/i_tv80_core/i_alu/n65 ), .B(\z80_core/i_tv80_core/i_alu/n35 ), .Y(\z80_core/i_tv80_core/i_alu/n30 ) );
  OR2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U53  ( .A(
        \z80_core/i_tv80_core/i_alu/n28 ), .B(\z80_core/i_tv80_core/i_alu/n37 ), .Y(\z80_core/i_tv80_core/i_alu/n29 ) );
  OR2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U52  ( .A(
        \z80_core/i_tv80_core/i_alu/n30 ), .B(\z80_core/i_tv80_core/i_alu/n36 ), .Y(\z80_core/i_tv80_core/i_alu/n28 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U51  ( .A(
        \z80_core/i_tv80_core/i_alu/n34 ), .B(\z80_core/i_tv80_core/i_alu/n33 ), .Y(\z80_core/i_tv80_core/i_alu/n155 ) );
  OR2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U50  ( .A(
        \z80_core/i_tv80_core/i_alu/n25 ), .B(\z80_core/i_tv80_core/i_alu/n6 ), 
        .Y(\z80_core/i_tv80_core/i_alu/n27 ) );
  OR2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U49  ( .A(
        \z80_core/i_tv80_core/i_alu/n263 ), .B(
        \z80_core/i_tv80_core/i_alu/n33 ), .Y(\z80_core/i_tv80_core/i_alu/n26 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U48  ( .A1(
        \z80_core/i_tv80_core/i_alu/n155 ), .A2(
        \z80_core/i_tv80_core/i_alu/n265 ), .B(
        \z80_core/i_tv80_core/i_alu/n267 ), .Y(
        \z80_core/i_tv80_core/i_alu/N219 ) );
  NOR3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U47  ( .A(
        \z80_core/i_tv80_core/i_alu/n240 ), .B(
        \z80_core/i_tv80_core/i_alu/n158 ), .C(
        \z80_core/i_tv80_core/i_alu/n254 ), .Y(
        \z80_core/i_tv80_core/i_alu/n242 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U46  ( .A(
        \z80_core/i_tv80_core/i_alu/n185 ), .Y(
        \z80_core/i_tv80_core/i_alu/n255 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U45  ( .A(
        \z80_core/i_tv80_core/ALU_Op_r [3]), .Y(
        \z80_core/i_tv80_core/i_alu/n41 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U44  ( .A(
        \z80_core/i_tv80_core/i_alu/n42 ), .Y(\z80_core/i_tv80_core/i_alu/n43 ) );
  NOR3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U43  ( .A(
        \z80_core/i_tv80_core/i_alu/n45 ), .B(\z80_core/i_tv80_core/i_alu/n43 ), .C(\z80_core/i_tv80_core/i_alu/n47 ), .Y(\z80_core/i_tv80_core/i_alu/n103 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U42  ( .A(
        \z80_core/i_tv80_core/i_alu/n44 ), .Y(\z80_core/i_tv80_core/i_alu/n45 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U41  ( .A(
        \z80_core/i_tv80_core/i_alu/n46 ), .Y(\z80_core/i_tv80_core/i_alu/n47 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U40  ( .A(
        \z80_core/i_tv80_core/F [0]), .B(\z80_core/i_tv80_core/i_alu/N234 ), 
        .Y(\z80_core/i_tv80_core/i_alu/n25 ) );
  AOI21xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U38  ( .A1(
        \z80_core/i_tv80_core/F [7]), .A2(\z80_core/i_tv80_core/i_alu/n157 ), 
        .B(\z80_core/i_tv80_core/i_alu/n83 ), .Y(
        \z80_core/i_tv80_core/i_alu/n156 ) );
  INVxp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U37  ( .A(
        \z80_core/i_tv80_core/F [6]), .Y(\z80_core/i_tv80_core/i_alu/n92 ) );
  XNOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U36  ( .A(
        \z80_core/i_tv80_core/i_alu/n33 ), .B(\z80_core/i_tv80_core/i_alu/n34 ), .Y(\z80_core/i_tv80_core/i_alu/n24 ) );
  XOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U33  ( .A(
        \z80_core/i_tv80_core/i_alu/n31 ), .B(\z80_core/i_tv80_core/i_alu/n35 ), .Y(\z80_core/i_tv80_core/i_alu/n23 ) );
  XOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U32  ( .A(
        \z80_core/i_tv80_core/i_alu/n9 ), .B(\z80_core/i_tv80_core/i_alu/n36 ), 
        .Y(\z80_core/i_tv80_core/i_alu/n22 ) );
  XNOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U31  ( .A(
        \z80_core/i_tv80_core/i_alu/n263 ), .B(
        \z80_core/i_tv80_core/i_alu/n33 ), .Y(\z80_core/i_tv80_core/i_alu/n21 ) );
  XNOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U30  ( .A(
        \z80_core/i_tv80_core/i_alu/n65 ), .B(\z80_core/i_tv80_core/i_alu/n35 ), .Y(\z80_core/i_tv80_core/i_alu/n20 ) );
  XNOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U29  ( .A(
        \z80_core/i_tv80_core/i_alu/n30 ), .B(\z80_core/i_tv80_core/i_alu/n36 ), .Y(\z80_core/i_tv80_core/i_alu/n19 ) );
  XOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U28  ( .A(
        \z80_core/i_tv80_core/i_alu/N205 ), .B(
        \z80_core/i_tv80_core/i_alu/N200 ), .Y(
        \z80_core/i_tv80_core/i_alu/n18 ) );
  XOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U27  ( .A(
        \z80_core/i_tv80_core/i_alu/n3 ), .B(\z80_core/i_tv80_core/i_alu/n37 ), 
        .Y(\z80_core/i_tv80_core/i_alu/n17 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U26  ( .A(
        \z80_core/i_tv80_core/i_alu/n39 ), .B(\z80_core/i_tv80_core/i_alu/n8 ), 
        .Y(\z80_core/i_tv80_core/i_alu/n16 ) );
  XOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U25  ( .A(
        \z80_core/i_tv80_core/i_alu/N203 ), .B(
        \z80_core/i_tv80_core/i_alu/n14 ), .Y(\z80_core/i_tv80_core/i_alu/n15 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U24  ( .A(
        \z80_core/i_tv80_core/i_alu/N202 ), .B(
        \z80_core/i_tv80_core/i_alu/n61 ), .Y(\z80_core/i_tv80_core/i_alu/n14 ) );
  XOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U23  ( .A(
        \z80_core/i_tv80_core/i_alu/n7 ), .B(\z80_core/i_tv80_core/i_alu/n38 ), 
        .Y(\z80_core/i_tv80_core/i_alu/n13 ) );
  XOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U22  ( .A(
        \z80_core/i_tv80_core/i_alu/n61 ), .B(
        \z80_core/i_tv80_core/i_alu/N202 ), .Y(
        \z80_core/i_tv80_core/i_alu/n12 ) );
  XOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U21  ( .A(
        \z80_core/i_tv80_core/i_alu/n8 ), .B(\z80_core/i_tv80_core/i_alu/n39 ), 
        .Y(\z80_core/i_tv80_core/i_alu/n11 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U13  ( .A(
        \z80_core/i_tv80_core/i_alu/N200 ), .B(
        \z80_core/i_tv80_core/i_alu/N205 ), .Y(
        \z80_core/i_tv80_core/i_alu/n10 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U12  ( .A(
        \z80_core/i_tv80_core/i_alu/n35 ), .B(\z80_core/i_tv80_core/i_alu/n31 ), .Y(\z80_core/i_tv80_core/i_alu/n9 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U11  ( .A(
        \z80_core/i_tv80_core/i_alu/n38 ), .B(\z80_core/i_tv80_core/i_alu/n7 ), 
        .Y(\z80_core/i_tv80_core/i_alu/n8 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U10  ( .A(
        \z80_core/i_tv80_core/i_alu/n37 ), .B(\z80_core/i_tv80_core/i_alu/n3 ), 
        .Y(\z80_core/i_tv80_core/i_alu/n7 ) );
  XNOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U9  ( .A(
        \z80_core/i_tv80_core/i_alu/n28 ), .B(\z80_core/i_tv80_core/i_alu/n37 ), .Y(\z80_core/i_tv80_core/i_alu/n6 ) );
  XNOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U8  ( .A(
        \z80_core/i_tv80_core/i_alu/n29 ), .B(\z80_core/i_tv80_core/i_alu/n38 ), .Y(\z80_core/i_tv80_core/i_alu/n5 ) );
  XNOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U7  ( .A(
        \z80_core/i_tv80_core/i_alu/n25 ), .B(\z80_core/i_tv80_core/i_alu/n6 ), 
        .Y(\z80_core/i_tv80_core/i_alu/n4 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U6  ( .A(
        \z80_core/i_tv80_core/i_alu/n36 ), .B(\z80_core/i_tv80_core/i_alu/n9 ), 
        .Y(\z80_core/i_tv80_core/i_alu/n3 ) );
  XNOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U5  ( .A(
        \z80_core/i_tv80_core/i_alu/n25 ), .B(\z80_core/i_tv80_core/i_alu/n68 ), .Y(\z80_core/i_tv80_core/i_alu/n2 ) );
  XNOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U4  ( .A(
        \z80_core/i_tv80_core/i_alu/n69 ), .B(\z80_core/i_tv80_core/i_alu/n32 ), .Y(\z80_core/i_tv80_core/i_alu/n1 ) );
  OR2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U3  ( .A(
        \z80_core/i_tv80_core/F [0]), .B(\z80_core/i_tv80_core/i_alu/N204 ), 
        .Y(\z80_core/i_tv80_core/i_alu/N205 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/add_1_root_add_61_2_C110/U1_3  ( 
        .A(\z80_core/i_tv80_core/i_alu/n35 ), .B(
        \z80_core/i_tv80_core/i_alu/N49 ), .CI(
        \z80_core/i_tv80_core/i_alu/n58 ), .CON(
        \z80_core/i_tv80_core/i_alu/n55 ), .SN(
        \z80_core/i_tv80_core/i_alu/n54 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/add_1_root_add_61_2_C110/U1_2  ( 
        .A(\z80_core/i_tv80_core/i_alu/n34 ), .B(
        \z80_core/i_tv80_core/i_alu/N48 ), .CI(
        \z80_core/i_tv80_core/i_alu/n57 ), .CON(
        \z80_core/i_tv80_core/i_alu/n53 ), .SN(
        \z80_core/i_tv80_core/i_alu/n52 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/add_1_root_add_61_2_C110/U1_1  ( 
        .A(\z80_core/i_tv80_core/i_alu/n33 ), .B(
        \z80_core/i_tv80_core/i_alu/N47 ), .CI(
        \z80_core/i_tv80_core/i_alu/n56 ), .CON(
        \z80_core/i_tv80_core/i_alu/n51 ), .SN(
        \z80_core/i_tv80_core/i_alu/n50 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/add_1_root_add_61_2_C110/U1_0  ( 
        .A(\z80_core/i_tv80_core/BusA [0]), .B(
        \z80_core/i_tv80_core/i_alu/N46 ), .CI(
        \z80_core/i_tv80_core/i_alu/N41 ), .CON(
        \z80_core/i_tv80_core/i_alu/n49 ), .SN(
        \z80_core/i_tv80_core/i_alu/n48 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/add_240_aco/U1_6  ( .A(
        \z80_core/i_tv80_core/i_alu/N201 ), .B(
        \z80_core/i_tv80_core/i_alu/N205 ), .CI(
        \z80_core/i_tv80_core/i_alu/n10 ), .CON(
        \z80_core/i_tv80_core/i_alu/n60 ), .SN(
        \z80_core/i_tv80_core/i_alu/n59 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/sub_252_aco/U2_2  ( .A(
        \z80_core/i_tv80_core/i_alu/n34 ), .B(
        \z80_core/i_tv80_core/i_alu/n263 ), .CI(
        \z80_core/i_tv80_core/i_alu/n26 ), .CON(
        \z80_core/i_tv80_core/i_alu/n63 ), .SN(
        \z80_core/i_tv80_core/i_alu/n62 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/sub_256_aco/U2_6  ( .A(
        \z80_core/i_tv80_core/i_alu/n5 ), .B(\z80_core/i_tv80_core/i_alu/n25 ), 
        .CI(\z80_core/i_tv80_core/i_alu/n27 ), .CON(
        \z80_core/i_tv80_core/i_alu/n67 ), .SN(
        \z80_core/i_tv80_core/i_alu/n66 ) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U244  ( .A(
        \z80_core/i_tv80_core/ALU_Op_r [2]), .B(
        \z80_core/i_tv80_core/ALU_Op_r [0]), .C(
        \z80_core/i_tv80_core/i_alu/n40 ), .Y(
        \z80_core/i_tv80_core/i_alu/n187 ) );
  OAI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U242  ( .A1(
        \z80_core/i_tv80_core/i_alu/n41 ), .A2(
        \z80_core/i_tv80_core/i_alu/n187 ), .B(
        \z80_core/i_tv80_core/i_alu/n105 ), .C(
        \z80_core/i_tv80_core/i_alu/n106 ), .Y(
        \z80_core/i_tv80_core/i_alu/n177 ) );
  OR2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U241  ( .A(
        \z80_core/i_tv80_core/i_alu/n177 ), .B(
        \z80_core/i_tv80_core/i_alu/n251 ), .Y(
        \z80_core/i_tv80_core/i_alu/n240 ) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U239  ( .A(
        \z80_core/i_tv80_core/ALU_Op_r [0]), .B(
        \z80_core/i_tv80_core/i_alu/n154 ), .C(
        \z80_core/i_tv80_core/ALU_Op_r [3]), .Y(
        \z80_core/i_tv80_core/i_alu/n114 ) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U238  ( .A(
        \z80_core/i_tv80_core/i_alu/n154 ), .B(
        \z80_core/i_tv80_core/i_alu/n259 ), .C(
        \z80_core/i_tv80_core/ALU_Op_r [3]), .Y(
        \z80_core/i_tv80_core/i_alu/n185 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U237  ( .A1(
        \z80_core/i_tv80_core/ALU_Op_r [3]), .A2(
        \z80_core/i_tv80_core/i_alu/n241 ), .B1(
        \z80_core/i_tv80_core/i_alu/n242 ), .B2(
        \z80_core/i_tv80_core/i_alu/n260 ), .C(
        \z80_core/i_tv80_core/i_alu/n243 ), .Y(\z80_core/i_tv80_core/F_Out [0]) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U236  ( .A1(
        \z80_core/i_tv80_core/i_alu/n41 ), .A2(
        \z80_core/i_tv80_core/i_alu/n182 ), .B1(
        \z80_core/i_tv80_core/i_alu/n240 ), .B2(\z80_core/i_tv80_core/F [1]), 
        .Y(\z80_core/i_tv80_core/F_Out [1]) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U235  ( .A1(
        \z80_core/i_tv80_core/i_alu/n1 ), .A2(\z80_core/i_tv80_core/F [1]), 
        .B1(\z80_core/i_tv80_core/i_alu/n12 ), .B2(
        \z80_core/i_tv80_core/i_alu/n91 ), .Y(
        \z80_core/i_tv80_core/i_alu/n159 ) );
  XOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U234  ( .A(
        \z80_core/i_tv80_core/i_alu/n159 ), .B(
        \z80_core/i_tv80_core/i_alu/n84 ), .Y(
        \z80_core/i_tv80_core/i_alu/n239 ) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U233  ( .A1(
        \z80_core/i_tv80_core/i_alu/n4 ), .A2(\z80_core/i_tv80_core/F [1]), 
        .B1(\z80_core/i_tv80_core/i_alu/n18 ), .B2(
        \z80_core/i_tv80_core/i_alu/n91 ), .Y(
        \z80_core/i_tv80_core/i_alu/n167 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U232  ( .A(
        \z80_core/i_tv80_core/i_alu/n239 ), .B(
        \z80_core/i_tv80_core/i_alu/n167 ), .CI(
        \z80_core/i_tv80_core/i_alu/n86 ), .SN(
        \z80_core/i_tv80_core/i_alu/n235 ) );
  XOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U231  ( .A(
        \z80_core/i_tv80_core/i_alu/n168 ), .B(
        \z80_core/i_tv80_core/i_alu/n136 ), .Y(
        \z80_core/i_tv80_core/i_alu/n237 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U230  ( .A(
        \z80_core/i_tv80_core/i_alu/n237 ), .B(
        \z80_core/i_tv80_core/i_alu/n143 ), .CI(
        \z80_core/i_tv80_core/i_alu/n238 ), .SN(
        \z80_core/i_tv80_core/i_alu/n236 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U229  ( .A(
        \z80_core/i_tv80_core/i_alu/n150 ), .B(
        \z80_core/i_tv80_core/i_alu/n235 ), .CI(
        \z80_core/i_tv80_core/i_alu/n236 ), .SN(
        \z80_core/i_tv80_core/i_alu/n188 ) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U228  ( .A(
        \z80_core/i_tv80_core/i_alu/n45 ), .B(\z80_core/i_tv80_core/i_alu/n47 ), .C(\z80_core/i_tv80_core/i_alu/n42 ), .Y(\z80_core/i_tv80_core/i_alu/n138 )
         );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U227  ( .A(
        \z80_core/i_tv80_core/i_alu/n45 ), .B(\z80_core/i_tv80_core/i_alu/n47 ), .C(\z80_core/i_tv80_core/i_alu/n43 ), .Y(\z80_core/i_tv80_core/i_alu/n145 )
         );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U226  ( .A(
        \z80_core/i_tv80_core/i_alu/n42 ), .B(\z80_core/i_tv80_core/i_alu/n47 ), .C(\z80_core/i_tv80_core/i_alu/n44 ), .Y(\z80_core/i_tv80_core/i_alu/n129 )
         );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U225  ( .A(
        \z80_core/i_tv80_core/i_alu/n43 ), .B(\z80_core/i_tv80_core/i_alu/n47 ), .C(\z80_core/i_tv80_core/i_alu/n44 ), .Y(\z80_core/i_tv80_core/i_alu/n131 )
         );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U224  ( .A(
        \z80_core/i_tv80_core/i_alu/n42 ), .B(\z80_core/i_tv80_core/i_alu/n45 ), .C(\z80_core/i_tv80_core/i_alu/n46 ), .Y(\z80_core/i_tv80_core/i_alu/n119 )
         );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U223  ( .A(
        \z80_core/i_tv80_core/i_alu/n43 ), .B(\z80_core/i_tv80_core/i_alu/n45 ), .C(\z80_core/i_tv80_core/i_alu/n46 ), .Y(\z80_core/i_tv80_core/i_alu/n120 )
         );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U222  ( .A(
        \z80_core/i_tv80_core/i_alu/n44 ), .B(\z80_core/i_tv80_core/i_alu/n43 ), .C(\z80_core/i_tv80_core/i_alu/n46 ), .Y(\z80_core/i_tv80_core/i_alu/n107 )
         );
  AND4x1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U221  ( .A(
        \z80_core/i_tv80_core/i_alu/n231 ), .B(
        \z80_core/i_tv80_core/i_alu/n232 ), .C(
        \z80_core/i_tv80_core/i_alu/n233 ), .D(
        \z80_core/i_tv80_core/i_alu/n234 ), .Y(
        \z80_core/i_tv80_core/i_alu/n164 ) );
  XOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U220  ( .A(
        \z80_core/i_tv80_core/i_alu/n39 ), .B(\z80_core/i_tv80_core/i_alu/n38 ), .Y(\z80_core/i_tv80_core/i_alu/n230 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U219  ( .A(
        \z80_core/i_tv80_core/i_alu/n230 ), .B(
        \z80_core/i_tv80_core/i_alu/n74 ), .CI(
        \z80_core/i_tv80_core/i_alu/n266 ), .SN(
        \z80_core/i_tv80_core/i_alu/n227 ) );
  XNOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U218  ( .A(
        \z80_core/i_tv80_core/i_alu/n135 ), .B(
        \z80_core/i_tv80_core/i_alu/n169 ), .Y(
        \z80_core/i_tv80_core/i_alu/n229 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U217  ( .A(
        \z80_core/i_tv80_core/i_alu/n142 ), .B(
        \z80_core/i_tv80_core/i_alu/n149 ), .CI(
        \z80_core/i_tv80_core/i_alu/n229 ), .SN(
        \z80_core/i_tv80_core/i_alu/n228 ) );
  XOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U216  ( .A(
        \z80_core/i_tv80_core/i_alu/n227 ), .B(
        \z80_core/i_tv80_core/i_alu/n228 ), .Y(
        \z80_core/i_tv80_core/i_alu/n226 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U215  ( .A1(
        \z80_core/i_tv80_core/i_alu/n39 ), .A2(
        \z80_core/i_tv80_core/i_alu/n208 ), .B1(
        \z80_core/i_tv80_core/i_alu/n75 ), .B2(
        \z80_core/i_tv80_core/i_alu/n210 ), .C(
        \z80_core/i_tv80_core/i_alu/n209 ), .Y(
        \z80_core/i_tv80_core/i_alu/n224 ) );
  OR2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U214  ( .A(
        \z80_core/i_tv80_core/i_alu/n154 ), .B(
        \z80_core/i_tv80_core/i_alu/n182 ), .Y(
        \z80_core/i_tv80_core/i_alu/n206 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U213  ( .A1(
        \z80_core/i_tv80_core/i_alu/n38 ), .A2(
        \z80_core/i_tv80_core/i_alu/n208 ), .B1(
        \z80_core/i_tv80_core/i_alu/n210 ), .B2(
        \z80_core/i_tv80_core/i_alu/n76 ), .C(
        \z80_core/i_tv80_core/i_alu/n209 ), .Y(
        \z80_core/i_tv80_core/i_alu/n222 ) );
  XOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U212  ( .A(
        \z80_core/i_tv80_core/i_alu/n100 ), .B(
        \z80_core/i_tv80_core/i_alu/n110 ), .Y(
        \z80_core/i_tv80_core/i_alu/n217 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U211  ( .A1(
        \z80_core/i_tv80_core/i_alu/n37 ), .A2(
        \z80_core/i_tv80_core/i_alu/n208 ), .B1(
        \z80_core/i_tv80_core/i_alu/n210 ), .B2(
        \z80_core/i_tv80_core/i_alu/n74 ), .C(
        \z80_core/i_tv80_core/i_alu/n209 ), .Y(
        \z80_core/i_tv80_core/i_alu/n220 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U210  ( .A1(
        \z80_core/i_tv80_core/i_alu/n36 ), .A2(
        \z80_core/i_tv80_core/i_alu/n208 ), .B1(
        \z80_core/i_tv80_core/i_alu/n210 ), .B2(
        \z80_core/i_tv80_core/i_alu/n266 ), .C(
        \z80_core/i_tv80_core/i_alu/n209 ), .Y(
        \z80_core/i_tv80_core/i_alu/n218 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U209  ( .A(
        \z80_core/i_tv80_core/i_alu/n217 ), .B(
        \z80_core/i_tv80_core/i_alu/n115 ), .CI(
        \z80_core/i_tv80_core/i_alu/n123 ), .SN(
        \z80_core/i_tv80_core/i_alu/n202 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U208  ( .A1(
        \z80_core/i_tv80_core/i_alu/n33 ), .A2(
        \z80_core/i_tv80_core/i_alu/n208 ), .B1(
        \z80_core/i_tv80_core/i_alu/n210 ), .B2(
        \z80_core/i_tv80_core/i_alu/n262 ), .C(
        \z80_core/i_tv80_core/i_alu/n209 ), .Y(
        \z80_core/i_tv80_core/i_alu/n215 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U207  ( .A1(
        \z80_core/i_tv80_core/BusA [0]), .A2(\z80_core/i_tv80_core/i_alu/n208 ), .B1(\z80_core/i_tv80_core/i_alu/n210 ), .B2(\z80_core/i_tv80_core/i_alu/n78 ), .C(\z80_core/i_tv80_core/i_alu/n209 ), .Y(\z80_core/i_tv80_core/i_alu/n213 )
         );
  XOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U206  ( .A(
        \z80_core/i_tv80_core/i_alu/n141 ), .B(
        \z80_core/i_tv80_core/i_alu/n148 ), .Y(
        \z80_core/i_tv80_core/i_alu/n204 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U205  ( .A1(
        \z80_core/i_tv80_core/i_alu/n35 ), .A2(
        \z80_core/i_tv80_core/i_alu/n208 ), .B1(
        \z80_core/i_tv80_core/i_alu/n210 ), .B2(
        \z80_core/i_tv80_core/i_alu/n265 ), .C(
        \z80_core/i_tv80_core/i_alu/n209 ), .Y(
        \z80_core/i_tv80_core/i_alu/n211 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U204  ( .A1(
        \z80_core/i_tv80_core/i_alu/n34 ), .A2(
        \z80_core/i_tv80_core/i_alu/n208 ), .B1(
        \z80_core/i_tv80_core/i_alu/n210 ), .B2(
        \z80_core/i_tv80_core/i_alu/n77 ), .C(
        \z80_core/i_tv80_core/i_alu/n209 ), .Y(
        \z80_core/i_tv80_core/i_alu/n205 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U203  ( .A(
        \z80_core/i_tv80_core/i_alu/n204 ), .B(
        \z80_core/i_tv80_core/i_alu/n126 ), .CI(
        \z80_core/i_tv80_core/i_alu/n134 ), .SN(
        \z80_core/i_tv80_core/i_alu/n203 ) );
  XOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U202  ( .A(
        \z80_core/i_tv80_core/i_alu/n202 ), .B(
        \z80_core/i_tv80_core/i_alu/n203 ), .Y(
        \z80_core/i_tv80_core/i_alu/n200 ) );
  XOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U201  ( .A(
        \z80_core/i_tv80_core/i_alu/n88 ), .B(
        \z80_core/i_tv80_core/i_alu/Carry7_v ), .Y(
        \z80_core/i_tv80_core/i_alu/n201 ) );
  XOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U200  ( .A(
        \z80_core/i_tv80_core/i_alu/N318 ), .B(
        \z80_core/i_tv80_core/i_alu/N317 ), .Y(
        \z80_core/i_tv80_core/i_alu/n198 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U199  ( .A(
        \z80_core/i_tv80_core/i_alu/n198 ), .B(
        \z80_core/i_tv80_core/i_alu/N316 ), .CI(
        \z80_core/i_tv80_core/i_alu/N315 ), .SN(
        \z80_core/i_tv80_core/i_alu/n195 ) );
  XOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U198  ( .A(
        \z80_core/i_tv80_core/i_alu/N322 ), .B(
        \z80_core/i_tv80_core/i_alu/N321 ), .Y(
        \z80_core/i_tv80_core/i_alu/n197 ) );
  FAx1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U197  ( .A(
        \z80_core/i_tv80_core/i_alu/N320 ), .B(
        \z80_core/i_tv80_core/i_alu/n197 ), .CI(
        \z80_core/i_tv80_core/i_alu/N319 ), .SN(
        \z80_core/i_tv80_core/i_alu/n196 ) );
  XNOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U196  ( .A(
        \z80_core/i_tv80_core/i_alu/n195 ), .B(
        \z80_core/i_tv80_core/i_alu/n196 ), .Y(
        \z80_core/i_tv80_core/i_alu/n192 ) );
  AOI322xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U195  ( .A1(
        \z80_core/i_tv80_core/i_alu/n41 ), .A2(
        \z80_core/i_tv80_core/i_alu/n90 ), .A3(
        \z80_core/i_tv80_core/i_alu/n191 ), .B1(
        \z80_core/i_tv80_core/i_alu/n192 ), .B2(
        \z80_core/i_tv80_core/i_alu/n174 ), .C1(\z80_core/i_tv80_core/F [2]), 
        .C2(\z80_core/i_tv80_core/i_alu/n157 ), .Y(
        \z80_core/i_tv80_core/i_alu/n190 ) );
  OAI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U194  ( .A1(
        \z80_core/i_tv80_core/i_alu/n188 ), .A2(
        \z80_core/i_tv80_core/i_alu/n111 ), .B(
        \z80_core/i_tv80_core/i_alu/n189 ), .C(
        \z80_core/i_tv80_core/i_alu/n190 ), .Y(\z80_core/i_tv80_core/F_Out [2]) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U193  ( .A(
        \z80_core/i_tv80_core/n1 ), .B(\z80_core/i_tv80_core/i_alu/n248 ), .C(
        \z80_core/i_tv80_core/n51 ), .Y(\z80_core/i_tv80_core/i_alu/n186 ) );
  OAI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U192  ( .A1(
        \z80_core/i_tv80_core/i_alu/n169 ), .A2(
        \z80_core/i_tv80_core/i_alu/n249 ), .B1(
        \z80_core/i_tv80_core/i_alu/n185 ), .B2(
        \z80_core/i_tv80_core/i_alu/n94 ), .C1(
        \z80_core/i_tv80_core/i_alu/n168 ), .C2(
        \z80_core/i_tv80_core/i_alu/n111 ), .Y(
        \z80_core/i_tv80_core/i_alu/n130 ) );
  OAI321xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U191  ( .A1(
        \z80_core/i_tv80_core/i_alu/n126 ), .A2(
        \z80_core/i_tv80_core/ALU_Op_r [3]), .A3(
        \z80_core/i_tv80_core/i_alu/n257 ), .B1(
        \z80_core/i_tv80_core/i_alu/n175 ), .B2(
        \z80_core/i_tv80_core/i_alu/n264 ), .C(
        \z80_core/i_tv80_core/i_alu/n184 ), .Y(\z80_core/i_tv80_core/F_Out [3]) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U190  ( .A1(
        \z80_core/i_tv80_core/i_alu/n178 ), .A2(
        \z80_core/i_tv80_core/i_alu/n267 ), .B1(
        \z80_core/i_tv80_core/ALU_Op_r [3]), .B2(
        \z80_core/i_tv80_core/i_alu/n179 ), .C(
        \z80_core/i_tv80_core/i_alu/n180 ), .Y(\z80_core/i_tv80_core/F_Out [4]) );
  AOI222xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U189  ( .A1(
        \z80_core/i_tv80_core/i_alu/n158 ), .A2(
        \z80_core/i_tv80_core/i_alu/n37 ), .B1(
        \z80_core/i_tv80_core/i_alu/n255 ), .B2(
        \z80_core/i_tv80_core/i_alu/N320 ), .C1(
        \z80_core/i_tv80_core/i_alu/n167 ), .C2(
        \z80_core/i_tv80_core/i_alu/n251 ), .Y(
        \z80_core/i_tv80_core/i_alu/n116 ) );
  OAI321xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U188  ( .A1(
        \z80_core/i_tv80_core/i_alu/n115 ), .A2(
        \z80_core/i_tv80_core/ALU_Op_r [3]), .A3(
        \z80_core/i_tv80_core/i_alu/n257 ), .B1(
        \z80_core/i_tv80_core/i_alu/n175 ), .B2(
        \z80_core/i_tv80_core/i_alu/n261 ), .C(
        \z80_core/i_tv80_core/i_alu/n176 ), .Y(\z80_core/i_tv80_core/F_Out [5]) );
  OR5x1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U187  ( .A(
        \z80_core/i_tv80_core/i_alu/N319 ), .B(
        \z80_core/i_tv80_core/i_alu/N318 ), .C(
        \z80_core/i_tv80_core/i_alu/N320 ), .D(
        \z80_core/i_tv80_core/i_alu/N322 ), .E(
        \z80_core/i_tv80_core/i_alu/N321 ), .Y(
        \z80_core/i_tv80_core/i_alu/n173 ) );
  OR5x1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U186  ( .A(
        \z80_core/i_tv80_core/i_alu/n93 ), .B(
        \z80_core/i_tv80_core/i_alu/N315 ), .C(
        \z80_core/i_tv80_core/i_alu/N316 ), .D(
        \z80_core/i_tv80_core/i_alu/N317 ), .E(
        \z80_core/i_tv80_core/i_alu/n173 ), .Y(
        \z80_core/i_tv80_core/i_alu/n160 ) );
  AND5x1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U185  ( .A(
        \z80_core/i_tv80_core/i_alu/n110 ), .B(
        \z80_core/i_tv80_core/i_alu/n100 ), .C(
        \z80_core/i_tv80_core/i_alu/n115 ), .D(
        \z80_core/i_tv80_core/i_alu/n126 ), .E(
        \z80_core/i_tv80_core/i_alu/n123 ), .Y(
        \z80_core/i_tv80_core/i_alu/n172 ) );
  NAND5xp2_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U184  ( .A(
        \z80_core/i_tv80_core/i_alu/n134 ), .B(
        \z80_core/i_tv80_core/i_alu/n141 ), .C(
        \z80_core/i_tv80_core/i_alu/n171 ), .D(
        \z80_core/i_tv80_core/i_alu/n148 ), .E(
        \z80_core/i_tv80_core/i_alu/n172 ), .Y(
        \z80_core/i_tv80_core/i_alu/n161 ) );
  NOR5xp2_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U183  ( .A(
        \z80_core/i_tv80_core/i_alu/n36 ), .B(
        \z80_core/i_tv80_core/i_alu/n249 ), .C(
        \z80_core/i_tv80_core/i_alu/n37 ), .D(\z80_core/i_tv80_core/i_alu/n39 ), .E(\z80_core/i_tv80_core/i_alu/n38 ), .Y(\z80_core/i_tv80_core/i_alu/n170 )
         );
  NAND5xp2_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U182  ( .A(
        \z80_core/i_tv80_core/i_alu/n169 ), .B(
        \z80_core/i_tv80_core/i_alu/n135 ), .C(
        \z80_core/i_tv80_core/i_alu/n142 ), .D(
        \z80_core/i_tv80_core/i_alu/n149 ), .E(
        \z80_core/i_tv80_core/i_alu/n170 ), .Y(
        \z80_core/i_tv80_core/i_alu/n162 ) );
  NAND5xp2_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U181  ( .A(
        \z80_core/i_tv80_core/i_alu/n150 ), .B(
        \z80_core/i_tv80_core/i_alu/n251 ), .C(
        \z80_core/i_tv80_core/i_alu/n143 ), .D(
        \z80_core/i_tv80_core/i_alu/n168 ), .E(
        \z80_core/i_tv80_core/i_alu/n136 ), .Y(
        \z80_core/i_tv80_core/i_alu/n166 ) );
  NOR5xp2_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U180  ( .A(
        \z80_core/i_tv80_core/i_alu/n166 ), .B(
        \z80_core/i_tv80_core/i_alu/n86 ), .C(
        \z80_core/i_tv80_core/i_alu/n167 ), .D(
        \z80_core/i_tv80_core/i_alu/n84 ), .E(
        \z80_core/i_tv80_core/i_alu/n159 ), .Y(
        \z80_core/i_tv80_core/i_alu/n165 ) );
  AOI322xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U179  ( .A1(
        \z80_core/i_tv80_core/BusB [7]), .A2(\z80_core/i_tv80_core/i_alu/n254 ), .A3(\z80_core/i_tv80_core/i_alu/n103 ), .B1(
        \z80_core/i_tv80_core/i_alu/n158 ), .B2(
        \z80_core/i_tv80_core/i_alu/n39 ), .C1(
        \z80_core/i_tv80_core/i_alu/n159 ), .C2(
        \z80_core/i_tv80_core/i_alu/n251 ), .Y(
        \z80_core/i_tv80_core/i_alu/n101 ) );
  OAI321xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U178  ( .A1(
        \z80_core/i_tv80_core/i_alu/n100 ), .A2(
        \z80_core/i_tv80_core/Arith16_r ), .A3(
        \z80_core/i_tv80_core/ALU_Op_r [3]), .B1(
        \z80_core/i_tv80_core/i_alu/n95 ), .B2(
        \z80_core/i_tv80_core/i_alu/n93 ), .C(
        \z80_core/i_tv80_core/i_alu/n156 ), .Y(\z80_core/i_tv80_core/F_Out [7]) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U177  ( .A1(
        \z80_core/i_tv80_core/BusA [0]), .A2(\z80_core/i_tv80_core/i_alu/N219 ), .B1(\z80_core/i_tv80_core/BusA [0]), .B2(\z80_core/i_tv80_core/i_alu/n263 ), 
        .Y(\z80_core/i_tv80_core/i_alu/N208 ) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U176  ( .A1(
        \z80_core/i_tv80_core/i_alu/n262 ), .A2(
        \z80_core/i_tv80_core/i_alu/N219 ), .B1(
        \z80_core/i_tv80_core/i_alu/n33 ), .B2(
        \z80_core/i_tv80_core/i_alu/n263 ), .Y(
        \z80_core/i_tv80_core/i_alu/N209 ) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U175  ( .A1(
        \z80_core/i_tv80_core/i_alu/n24 ), .A2(
        \z80_core/i_tv80_core/i_alu/N219 ), .B1(
        \z80_core/i_tv80_core/i_alu/n34 ), .B2(
        \z80_core/i_tv80_core/i_alu/n263 ), .Y(
        \z80_core/i_tv80_core/i_alu/N210 ) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U174  ( .A1(
        \z80_core/i_tv80_core/i_alu/n23 ), .A2(
        \z80_core/i_tv80_core/i_alu/N219 ), .B1(
        \z80_core/i_tv80_core/i_alu/n35 ), .B2(
        \z80_core/i_tv80_core/i_alu/n263 ), .Y(
        \z80_core/i_tv80_core/i_alu/N211 ) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U173  ( .A1(
        \z80_core/i_tv80_core/i_alu/n22 ), .A2(
        \z80_core/i_tv80_core/i_alu/N219 ), .B1(
        \z80_core/i_tv80_core/i_alu/n36 ), .B2(
        \z80_core/i_tv80_core/i_alu/n263 ), .Y(
        \z80_core/i_tv80_core/i_alu/N212 ) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U172  ( .A1(
        \z80_core/i_tv80_core/i_alu/n17 ), .A2(
        \z80_core/i_tv80_core/i_alu/N219 ), .B1(
        \z80_core/i_tv80_core/i_alu/n37 ), .B2(
        \z80_core/i_tv80_core/i_alu/n263 ), .Y(
        \z80_core/i_tv80_core/i_alu/N200 ) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U171  ( .A1(
        \z80_core/i_tv80_core/i_alu/n13 ), .A2(
        \z80_core/i_tv80_core/i_alu/N219 ), .B1(
        \z80_core/i_tv80_core/i_alu/n38 ), .B2(
        \z80_core/i_tv80_core/i_alu/n263 ), .Y(
        \z80_core/i_tv80_core/i_alu/N201 ) );
  AO22x1_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U170  ( .A1(
        \z80_core/i_tv80_core/i_alu/n11 ), .A2(
        \z80_core/i_tv80_core/i_alu/N219 ), .B1(
        \z80_core/i_tv80_core/i_alu/n39 ), .B2(
        \z80_core/i_tv80_core/i_alu/n263 ), .Y(
        \z80_core/i_tv80_core/i_alu/N202 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U169  ( .A(
        \z80_core/i_tv80_core/i_alu/n16 ), .B(
        \z80_core/i_tv80_core/i_alu/N219 ), .Y(
        \z80_core/i_tv80_core/i_alu/N203 ) );
  NAND3xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U166  ( .A(
        \z80_core/i_tv80_core/ALU_Op_r [0]), .B(
        \z80_core/i_tv80_core/i_alu/n154 ), .C(\z80_core/i_tv80_core/F [0]), 
        .Y(\z80_core/i_tv80_core/i_alu/n153 ) );
  A2O1A1Ixp33_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U165  ( .A1(
        \z80_core/i_tv80_core/F [0]), .A2(\z80_core/i_tv80_core/i_alu/n152 ), 
        .B(\z80_core/i_tv80_core/i_alu/n253 ), .C(
        \z80_core/i_tv80_core/i_alu/n153 ), .Y(
        \z80_core/i_tv80_core/i_alu/N41 ) );
  XOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U164  ( .A(
        \z80_core/i_tv80_core/BusB [0]), .B(\z80_core/i_tv80_core/i_alu/n40 ), 
        .Y(\z80_core/i_tv80_core/i_alu/N46 ) );
  XOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U163  ( .A(
        \z80_core/i_tv80_core/BusB [1]), .B(\z80_core/i_tv80_core/i_alu/n40 ), 
        .Y(\z80_core/i_tv80_core/i_alu/N47 ) );
  XOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U162  ( .A(
        \z80_core/i_tv80_core/BusB [2]), .B(\z80_core/i_tv80_core/i_alu/n40 ), 
        .Y(\z80_core/i_tv80_core/i_alu/N48 ) );
  XOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U161  ( .A(
        \z80_core/i_tv80_core/BusB [3]), .B(\z80_core/i_tv80_core/i_alu/n40 ), 
        .Y(\z80_core/i_tv80_core/i_alu/N49 ) );
  XOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U160  ( .A(
        \z80_core/i_tv80_core/BusB [4]), .B(\z80_core/i_tv80_core/i_alu/n40 ), 
        .Y(\z80_core/i_tv80_core/i_alu/N58 ) );
  XOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U159  ( .A(
        \z80_core/i_tv80_core/BusB [5]), .B(\z80_core/i_tv80_core/i_alu/n40 ), 
        .Y(\z80_core/i_tv80_core/i_alu/N59 ) );
  XOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U158  ( .A(
        \z80_core/i_tv80_core/BusB [6]), .B(\z80_core/i_tv80_core/i_alu/n40 ), 
        .Y(\z80_core/i_tv80_core/i_alu/N60 ) );
  XOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U157  ( .A(
        \z80_core/i_tv80_core/BusB [7]), .B(\z80_core/i_tv80_core/i_alu/n40 ), 
        .Y(\z80_core/i_tv80_core/i_alu/N66 ) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U156  ( .A1(
        \z80_core/i_tv80_core/i_alu/n96 ), .A2(
        \z80_core/i_tv80_core/i_alu/n105 ), .B1(
        \z80_core/i_tv80_core/i_alu/n114 ), .B2(
        \z80_core/i_tv80_core/i_alu/n145 ), .C(
        \z80_core/i_tv80_core/i_alu/n106 ), .Y(
        \z80_core/i_tv80_core/i_alu/n151 ) );
  OA222x2_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U155  ( .A1(
        \z80_core/i_tv80_core/i_alu/n148 ), .A2(
        \z80_core/i_tv80_core/ALU_Op_r [3]), .B1(
        \z80_core/i_tv80_core/i_alu/n249 ), .B2(
        \z80_core/i_tv80_core/i_alu/n149 ), .C1(
        \z80_core/i_tv80_core/i_alu/n111 ), .C2(
        \z80_core/i_tv80_core/i_alu/n150 ), .Y(
        \z80_core/i_tv80_core/i_alu/n147 ) );
  OAI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U154  ( .A1(
        \z80_core/i_tv80_core/i_alu/n106 ), .A2(
        \z80_core/i_tv80_core/i_alu/n145 ), .B(
        \z80_core/i_tv80_core/i_alu/n146 ), .C(
        \z80_core/i_tv80_core/i_alu/n147 ), .Y(\z80_core/i_tv80_core/ALU_Q [0]) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U153  ( .A1(
        \z80_core/i_tv80_core/i_alu/n247 ), .A2(
        \z80_core/i_tv80_core/i_alu/n105 ), .B1(
        \z80_core/i_tv80_core/i_alu/n114 ), .B2(
        \z80_core/i_tv80_core/i_alu/n138 ), .C(
        \z80_core/i_tv80_core/i_alu/n106 ), .Y(
        \z80_core/i_tv80_core/i_alu/n144 ) );
  OA222x2_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U152  ( .A1(
        \z80_core/i_tv80_core/i_alu/n141 ), .A2(
        \z80_core/i_tv80_core/ALU_Op_r [3]), .B1(
        \z80_core/i_tv80_core/i_alu/n249 ), .B2(
        \z80_core/i_tv80_core/i_alu/n142 ), .C1(
        \z80_core/i_tv80_core/i_alu/n111 ), .C2(
        \z80_core/i_tv80_core/i_alu/n143 ), .Y(
        \z80_core/i_tv80_core/i_alu/n140 ) );
  OAI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U151  ( .A1(
        \z80_core/i_tv80_core/i_alu/n106 ), .A2(
        \z80_core/i_tv80_core/i_alu/n138 ), .B(
        \z80_core/i_tv80_core/i_alu/n139 ), .C(
        \z80_core/i_tv80_core/i_alu/n140 ), .Y(\z80_core/i_tv80_core/ALU_Q [1]) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U150  ( .A1(
        \z80_core/i_tv80_core/i_alu/n97 ), .A2(
        \z80_core/i_tv80_core/i_alu/n105 ), .B1(
        \z80_core/i_tv80_core/i_alu/n114 ), .B2(
        \z80_core/i_tv80_core/i_alu/n131 ), .C(
        \z80_core/i_tv80_core/i_alu/n106 ), .Y(
        \z80_core/i_tv80_core/i_alu/n137 ) );
  OA222x2_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U149  ( .A1(
        \z80_core/i_tv80_core/i_alu/n134 ), .A2(
        \z80_core/i_tv80_core/ALU_Op_r [3]), .B1(
        \z80_core/i_tv80_core/i_alu/n249 ), .B2(
        \z80_core/i_tv80_core/i_alu/n135 ), .C1(
        \z80_core/i_tv80_core/i_alu/n111 ), .C2(
        \z80_core/i_tv80_core/i_alu/n136 ), .Y(
        \z80_core/i_tv80_core/i_alu/n133 ) );
  OAI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U148  ( .A1(
        \z80_core/i_tv80_core/i_alu/n106 ), .A2(
        \z80_core/i_tv80_core/i_alu/n131 ), .B(
        \z80_core/i_tv80_core/i_alu/n132 ), .C(
        \z80_core/i_tv80_core/i_alu/n133 ), .Y(\z80_core/i_tv80_core/ALU_Q [2]) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U147  ( .A1(
        \z80_core/i_tv80_core/i_alu/n246 ), .A2(
        \z80_core/i_tv80_core/i_alu/n105 ), .B1(
        \z80_core/i_tv80_core/i_alu/n114 ), .B2(
        \z80_core/i_tv80_core/i_alu/n129 ), .C(
        \z80_core/i_tv80_core/i_alu/n106 ), .Y(
        \z80_core/i_tv80_core/i_alu/n128 ) );
  OAI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U146  ( .A1(
        \z80_core/i_tv80_core/ALU_Op_r [3]), .A2(
        \z80_core/i_tv80_core/i_alu/n126 ), .B(
        \z80_core/i_tv80_core/i_alu/n87 ), .C(
        \z80_core/i_tv80_core/i_alu/n127 ), .Y(\z80_core/i_tv80_core/ALU_Q [3]) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U145  ( .A1(
        \z80_core/i_tv80_core/i_alu/n98 ), .A2(
        \z80_core/i_tv80_core/i_alu/n105 ), .B1(
        \z80_core/i_tv80_core/i_alu/n114 ), .B2(
        \z80_core/i_tv80_core/i_alu/n120 ), .C(
        \z80_core/i_tv80_core/i_alu/n106 ), .Y(
        \z80_core/i_tv80_core/i_alu/n125 ) );
  OA222x2_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U144  ( .A1(
        \z80_core/i_tv80_core/i_alu/n123 ), .A2(
        \z80_core/i_tv80_core/ALU_Op_r [3]), .B1(
        \z80_core/i_tv80_core/i_alu/n266 ), .B2(
        \z80_core/i_tv80_core/i_alu/n249 ), .C1(
        \z80_core/i_tv80_core/i_alu/n111 ), .C2(
        \z80_core/i_tv80_core/i_alu/n124 ), .Y(
        \z80_core/i_tv80_core/i_alu/n122 ) );
  OAI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U143  ( .A1(
        \z80_core/i_tv80_core/i_alu/n106 ), .A2(
        \z80_core/i_tv80_core/i_alu/n120 ), .B(
        \z80_core/i_tv80_core/i_alu/n121 ), .C(
        \z80_core/i_tv80_core/i_alu/n122 ), .Y(\z80_core/i_tv80_core/ALU_Q [4]) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U142  ( .A1(
        \z80_core/i_tv80_core/i_alu/n245 ), .A2(
        \z80_core/i_tv80_core/i_alu/n105 ), .B1(
        \z80_core/i_tv80_core/i_alu/n114 ), .B2(
        \z80_core/i_tv80_core/i_alu/n119 ), .C(
        \z80_core/i_tv80_core/i_alu/n106 ), .Y(
        \z80_core/i_tv80_core/i_alu/n118 ) );
  OAI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U141  ( .A1(
        \z80_core/i_tv80_core/ALU_Op_r [3]), .A2(
        \z80_core/i_tv80_core/i_alu/n115 ), .B(
        \z80_core/i_tv80_core/i_alu/n116 ), .C(
        \z80_core/i_tv80_core/i_alu/n117 ), .Y(\z80_core/i_tv80_core/ALU_Q [5]) );
  OAI221xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U140  ( .A1(
        \z80_core/i_tv80_core/i_alu/n99 ), .A2(
        \z80_core/i_tv80_core/i_alu/n105 ), .B1(
        \z80_core/i_tv80_core/i_alu/n114 ), .B2(
        \z80_core/i_tv80_core/i_alu/n107 ), .C(
        \z80_core/i_tv80_core/i_alu/n106 ), .Y(
        \z80_core/i_tv80_core/i_alu/n113 ) );
  OA222x2_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U139  ( .A1(
        \z80_core/i_tv80_core/i_alu/n110 ), .A2(
        \z80_core/i_tv80_core/ALU_Op_r [3]), .B1(
        \z80_core/i_tv80_core/i_alu/n76 ), .B2(
        \z80_core/i_tv80_core/i_alu/n249 ), .C1(
        \z80_core/i_tv80_core/i_alu/n111 ), .C2(
        \z80_core/i_tv80_core/i_alu/n112 ), .Y(
        \z80_core/i_tv80_core/i_alu/n109 ) );
  OAI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U138  ( .A1(
        \z80_core/i_tv80_core/i_alu/n106 ), .A2(
        \z80_core/i_tv80_core/i_alu/n107 ), .B(
        \z80_core/i_tv80_core/i_alu/n108 ), .C(
        \z80_core/i_tv80_core/i_alu/n109 ), .Y(\z80_core/i_tv80_core/ALU_Q [6]) );
  OAI211xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U137  ( .A1(
        \z80_core/i_tv80_core/ALU_Op_r [3]), .A2(
        \z80_core/i_tv80_core/i_alu/n100 ), .B(
        \z80_core/i_tv80_core/i_alu/n101 ), .C(
        \z80_core/i_tv80_core/i_alu/n102 ), .Y(\z80_core/i_tv80_core/ALU_Q [7]) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U82  ( .A1(
        \z80_core/i_tv80_core/i_alu/n182 ), .A2(
        \z80_core/i_tv80_core/i_alu/n88 ), .B1(
        \z80_core/i_tv80_core/i_alu/Carry_v ), .B2(
        \z80_core/i_tv80_core/i_alu/n154 ), .Y(
        \z80_core/i_tv80_core/i_alu/n241 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U78  ( .A(
        \z80_core/i_tv80_core/i_alu/n252 ), .B(
        \z80_core/i_tv80_core/ALU_Op_r [3]), .Y(
        \z80_core/i_tv80_core/i_alu/n111 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U74  ( .A1(
        \z80_core/i_tv80_core/i_alu/n2 ), .A2(\z80_core/i_tv80_core/F [1]), 
        .B1(\z80_core/i_tv80_core/i_alu/n15 ), .B2(
        \z80_core/i_tv80_core/i_alu/n91 ), .Y(
        \z80_core/i_tv80_core/i_alu/n238 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U73  ( .A1(
        \z80_core/i_tv80_core/i_alu/N323 ), .A2(
        \z80_core/i_tv80_core/i_alu/n255 ), .B1(
        \z80_core/i_tv80_core/i_alu/n251 ), .B2(
        \z80_core/i_tv80_core/i_alu/n82 ), .Y(
        \z80_core/i_tv80_core/i_alu/n243 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U72  ( .A1(
        \z80_core/i_tv80_core/BusA [0]), .A2(\z80_core/i_tv80_core/F [1]), 
        .B1(\z80_core/i_tv80_core/i_alu/N208 ), .B2(
        \z80_core/i_tv80_core/i_alu/n91 ), .Y(
        \z80_core/i_tv80_core/i_alu/n150 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U71  ( .A1(
        \z80_core/i_tv80_core/i_alu/N244 ), .A2(\z80_core/i_tv80_core/F [1]), 
        .B1(\z80_core/i_tv80_core/i_alu/N214 ), .B2(
        \z80_core/i_tv80_core/i_alu/n91 ), .Y(
        \z80_core/i_tv80_core/i_alu/n112 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U70  ( .A1(
        \z80_core/i_tv80_core/i_alu/n19 ), .A2(\z80_core/i_tv80_core/F [1]), 
        .B1(\z80_core/i_tv80_core/i_alu/N212 ), .B2(
        \z80_core/i_tv80_core/i_alu/n91 ), .Y(
        \z80_core/i_tv80_core/i_alu/n124 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U69  ( .A1(
        \z80_core/i_tv80_core/i_alu/n20 ), .A2(\z80_core/i_tv80_core/F [1]), 
        .B1(\z80_core/i_tv80_core/i_alu/N211 ), .B2(
        \z80_core/i_tv80_core/i_alu/n91 ), .Y(
        \z80_core/i_tv80_core/i_alu/n168 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U68  ( .A1(
        \z80_core/i_tv80_core/i_alu/N240 ), .A2(\z80_core/i_tv80_core/F [1]), 
        .B1(\z80_core/i_tv80_core/i_alu/N210 ), .B2(
        \z80_core/i_tv80_core/i_alu/n91 ), .Y(
        \z80_core/i_tv80_core/i_alu/n136 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U67  ( .A1(
        \z80_core/i_tv80_core/i_alu/n21 ), .A2(\z80_core/i_tv80_core/F [1]), 
        .B1(\z80_core/i_tv80_core/i_alu/N209 ), .B2(
        \z80_core/i_tv80_core/i_alu/n91 ), .Y(
        \z80_core/i_tv80_core/i_alu/n143 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U66  ( .A1(
        \z80_core/i_tv80_core/BusB [1]), .A2(\z80_core/i_tv80_core/i_alu/n247 ), .B1(\z80_core/i_tv80_core/BusB [0]), .B2(\z80_core/i_tv80_core/i_alu/n96 ), 
        .Y(\z80_core/i_tv80_core/i_alu/n231 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U65  ( .A1(
        \z80_core/i_tv80_core/i_alu/n246 ), .A2(\z80_core/i_tv80_core/BusB [3]), .B1(\z80_core/i_tv80_core/BusB [2]), .B2(\z80_core/i_tv80_core/i_alu/n97 ), 
        .Y(\z80_core/i_tv80_core/i_alu/n232 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U64  ( .A1(
        \z80_core/i_tv80_core/BusB [5]), .A2(\z80_core/i_tv80_core/i_alu/n245 ), .B1(\z80_core/i_tv80_core/BusB [4]), .B2(\z80_core/i_tv80_core/i_alu/n98 ), 
        .Y(\z80_core/i_tv80_core/i_alu/n233 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U62  ( .A1(
        \z80_core/i_tv80_core/BusB [7]), .A2(\z80_core/i_tv80_core/i_alu/n103 ), .B1(\z80_core/i_tv80_core/BusB [6]), .B2(\z80_core/i_tv80_core/i_alu/n99 ), 
        .Y(\z80_core/i_tv80_core/i_alu/n234 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U61  ( .A1(
        \z80_core/i_tv80_core/ALU_Op_r [0]), .A2(
        \z80_core/i_tv80_core/BusB [5]), .B1(\z80_core/i_tv80_core/i_alu/n259 ), .B2(\z80_core/i_tv80_core/BusB [1]), .Y(\z80_core/i_tv80_core/i_alu/n142 )
         );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U60  ( .A1(
        \z80_core/i_tv80_core/ALU_Op_r [0]), .A2(
        \z80_core/i_tv80_core/BusB [4]), .B1(\z80_core/i_tv80_core/i_alu/n259 ), .B2(\z80_core/i_tv80_core/BusB [0]), .Y(\z80_core/i_tv80_core/i_alu/n149 )
         );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U59  ( .A1(
        \z80_core/i_tv80_core/ALU_Op_r [0]), .A2(
        \z80_core/i_tv80_core/BusB [6]), .B1(\z80_core/i_tv80_core/i_alu/n259 ), .B2(\z80_core/i_tv80_core/BusB [2]), .Y(\z80_core/i_tv80_core/i_alu/n135 )
         );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U58  ( .A1(
        \z80_core/i_tv80_core/ALU_Op_r [0]), .A2(
        \z80_core/i_tv80_core/BusB [7]), .B1(\z80_core/i_tv80_core/i_alu/n259 ), .B2(\z80_core/i_tv80_core/BusB [3]), .Y(\z80_core/i_tv80_core/i_alu/n169 )
         );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U57  ( .A1(
        \z80_core/i_tv80_core/i_alu/n164 ), .A2(
        \z80_core/i_tv80_core/i_alu/n254 ), .B1(
        \z80_core/i_tv80_core/i_alu/n226 ), .B2(
        \z80_core/i_tv80_core/i_alu/n158 ), .Y(
        \z80_core/i_tv80_core/i_alu/n189 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U56  ( .A1(
        \z80_core/i_tv80_core/i_alu/n259 ), .A2(
        \z80_core/i_tv80_core/i_alu/n253 ), .B(
        \z80_core/i_tv80_core/ALU_Op_r [2]), .Y(
        \z80_core/i_tv80_core/i_alu/n199 ) );
  OAI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U39  ( .A1(
        \z80_core/i_tv80_core/i_alu/n199 ), .A2(
        \z80_core/i_tv80_core/i_alu/n200 ), .B1(
        \z80_core/i_tv80_core/i_alu/n250 ), .B2(
        \z80_core/i_tv80_core/i_alu/n201 ), .Y(
        \z80_core/i_tv80_core/i_alu/n191 ) );
  OAI21xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U35  ( .A1(
        \z80_core/i_tv80_core/ALU_Op_r [3]), .A2(
        \z80_core/i_tv80_core/i_alu/n90 ), .B(
        \z80_core/i_tv80_core/i_alu/n193 ), .Y(
        \z80_core/i_tv80_core/i_alu/n157 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U34  ( .A1(
        \z80_core/i_tv80_core/i_alu/n41 ), .A2(
        \z80_core/i_tv80_core/i_alu/n257 ), .B1(
        \z80_core/i_tv80_core/i_alu/n186 ), .B2(
        \z80_core/i_tv80_core/i_alu/n254 ), .Y(
        \z80_core/i_tv80_core/i_alu/n175 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U20  ( .A1(
        \z80_core/i_tv80_core/BusB [0]), .A2(\z80_core/i_tv80_core/i_alu/n151 ), .B1(\z80_core/i_tv80_core/i_alu/N315 ), .B2(
        \z80_core/i_tv80_core/i_alu/n255 ), .Y(
        \z80_core/i_tv80_core/i_alu/n146 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U19  ( .A1(
        \z80_core/i_tv80_core/BusB [1]), .A2(\z80_core/i_tv80_core/i_alu/n144 ), .B1(\z80_core/i_tv80_core/i_alu/N316 ), .B2(
        \z80_core/i_tv80_core/i_alu/n255 ), .Y(
        \z80_core/i_tv80_core/i_alu/n139 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U18  ( .A1(
        \z80_core/i_tv80_core/BusB [2]), .A2(\z80_core/i_tv80_core/i_alu/n137 ), .B1(\z80_core/i_tv80_core/i_alu/N317 ), .B2(
        \z80_core/i_tv80_core/i_alu/n255 ), .Y(
        \z80_core/i_tv80_core/i_alu/n132 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U17  ( .A1(
        \z80_core/i_tv80_core/BusB [3]), .A2(\z80_core/i_tv80_core/i_alu/n128 ), .B1(\z80_core/i_tv80_core/i_alu/n246 ), .B2(
        \z80_core/i_tv80_core/i_alu/n256 ), .Y(
        \z80_core/i_tv80_core/i_alu/n127 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U16  ( .A1(
        \z80_core/i_tv80_core/BusB [4]), .A2(\z80_core/i_tv80_core/i_alu/n125 ), .B1(\z80_core/i_tv80_core/i_alu/N319 ), .B2(
        \z80_core/i_tv80_core/i_alu/n255 ), .Y(
        \z80_core/i_tv80_core/i_alu/n121 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U15  ( .A1(
        \z80_core/i_tv80_core/BusB [5]), .A2(\z80_core/i_tv80_core/i_alu/n118 ), .B1(\z80_core/i_tv80_core/i_alu/n245 ), .B2(
        \z80_core/i_tv80_core/i_alu/n256 ), .Y(
        \z80_core/i_tv80_core/i_alu/n117 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_alu/U14  ( .A1(
        \z80_core/i_tv80_core/BusB [6]), .A2(\z80_core/i_tv80_core/i_alu/n113 ), .B1(\z80_core/i_tv80_core/i_alu/N321 ), .B2(
        \z80_core/i_tv80_core/i_alu/n255 ), .Y(
        \z80_core/i_tv80_core/i_alu/n108 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U460  ( .A(
        \z80_core/i_tv80_core/i_reg/n393 ), .Y(
        \z80_core/i_tv80_core/i_reg/n411 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U459  ( .A(
        \z80_core/i_tv80_core/i_reg/n163 ), .Y(
        \z80_core/i_tv80_core/i_reg/n410 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U458  ( .A(
        \z80_core/i_tv80_core/i_reg/n167 ), .Y(
        \z80_core/i_tv80_core/i_reg/n409 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U457  ( .A(
        \z80_core/i_tv80_core/i_reg/n169 ), .Y(
        \z80_core/i_tv80_core/i_reg/n408 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U456  ( .A(
        \z80_core/i_tv80_core/i_reg/n171 ), .Y(
        \z80_core/i_tv80_core/i_reg/n407 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U455  ( .A(
        \z80_core/i_tv80_core/i_reg/n165 ), .Y(
        \z80_core/i_tv80_core/i_reg/n406 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U454  ( .A(
        \z80_core/i_tv80_core/i_reg/n168 ), .Y(
        \z80_core/i_tv80_core/i_reg/n405 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U453  ( .A(
        \z80_core/i_tv80_core/i_reg/n170 ), .Y(
        \z80_core/i_tv80_core/i_reg/n404 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U452  ( .A(
        \z80_core/i_tv80_core/i_reg/n173 ), .Y(
        \z80_core/i_tv80_core/i_reg/n403 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U451  ( .A(
        \z80_core/i_tv80_core/i_reg/n148 ), .Y(
        \z80_core/i_tv80_core/i_reg/n402 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U450  ( .A(
        \z80_core/i_tv80_core/i_reg/n153 ), .Y(
        \z80_core/i_tv80_core/i_reg/n401 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U449  ( .A(
        \z80_core/i_tv80_core/i_reg/n156 ), .Y(
        \z80_core/i_tv80_core/i_reg/n400 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U448  ( .A(
        \z80_core/i_tv80_core/i_reg/n159 ), .Y(
        \z80_core/i_tv80_core/i_reg/n399 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U447  ( .A(
        \z80_core/i_tv80_core/i_reg/n151 ), .Y(
        \z80_core/i_tv80_core/i_reg/n398 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U446  ( .A(
        \z80_core/i_tv80_core/i_reg/n155 ), .Y(
        \z80_core/i_tv80_core/i_reg/n397 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U445  ( .A(
        \z80_core/i_tv80_core/i_reg/n158 ), .Y(
        \z80_core/i_tv80_core/i_reg/n396 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U444  ( .A(
        \z80_core/i_tv80_core/i_reg/n162 ), .Y(
        \z80_core/i_tv80_core/i_reg/n395 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U443  ( .A(
        \z80_core/i_tv80_core/i_reg/n393 ), .B(
        \z80_core/i_tv80_core/RegAddrA [2]), .Y(
        \z80_core/i_tv80_core/i_reg/n160 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U442  ( .A(
        \z80_core/i_tv80_core/i_reg/n411 ), .B(
        \z80_core/i_tv80_core/RegAddrA [2]), .Y(
        \z80_core/i_tv80_core/i_reg/n157 ) );
  HB1xp67_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U441  ( .A(
        \z80_core/i_tv80_core/RegAddrA [1]), .Y(
        \z80_core/i_tv80_core/i_reg/n393 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U440  ( .A(
        \z80_core/i_tv80_core/RegAddrC [0]), .Y(
        \z80_core/i_tv80_core/i_reg/n392 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U439  ( .A(
        \z80_core/i_tv80_core/RegAddrC [1]), .Y(
        \z80_core/i_tv80_core/i_reg/n391 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U438  ( .A(
        \z80_core/i_tv80_core/RegAddrC [2]), .Y(
        \z80_core/i_tv80_core/i_reg/n390 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U437  ( .A(
        \z80_core/i_tv80_core/i_reg/n389 ), .B(
        \z80_core/i_tv80_core/i_reg/n388 ), .C(
        \z80_core/i_tv80_core/i_reg/n387 ), .D(
        \z80_core/i_tv80_core/i_reg/n386 ), .Y(
        \z80_core/i_tv80_core/RegBusC [15]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U436  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[0][7] ), .A2(
        \z80_core/i_tv80_core/i_reg/n385 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[2][7] ), .B2(
        \z80_core/i_tv80_core/i_reg/n384 ), .Y(
        \z80_core/i_tv80_core/i_reg/n386 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U435  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[4][7] ), .A2(
        \z80_core/i_tv80_core/i_reg/n383 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[6][7] ), .B2(
        \z80_core/i_tv80_core/i_reg/n382 ), .Y(
        \z80_core/i_tv80_core/i_reg/n387 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U434  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[1][7] ), .A2(
        \z80_core/i_tv80_core/i_reg/n381 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[3][7] ), .B2(
        \z80_core/i_tv80_core/i_reg/n380 ), .Y(
        \z80_core/i_tv80_core/i_reg/n388 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U433  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[5][7] ), .A2(
        \z80_core/i_tv80_core/i_reg/n379 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[7][7] ), .B2(
        \z80_core/i_tv80_core/i_reg/n378 ), .Y(
        \z80_core/i_tv80_core/i_reg/n389 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U432  ( .A(
        \z80_core/i_tv80_core/i_reg/n377 ), .B(
        \z80_core/i_tv80_core/i_reg/n376 ), .C(
        \z80_core/i_tv80_core/i_reg/n375 ), .D(
        \z80_core/i_tv80_core/i_reg/n374 ), .Y(
        \z80_core/i_tv80_core/RegBusC [14]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U431  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[0][6] ), .A2(
        \z80_core/i_tv80_core/i_reg/n385 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[2][6] ), .B2(
        \z80_core/i_tv80_core/i_reg/n384 ), .Y(
        \z80_core/i_tv80_core/i_reg/n374 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U430  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[4][6] ), .A2(
        \z80_core/i_tv80_core/i_reg/n383 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[6][6] ), .B2(
        \z80_core/i_tv80_core/i_reg/n382 ), .Y(
        \z80_core/i_tv80_core/i_reg/n375 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U429  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[1][6] ), .A2(
        \z80_core/i_tv80_core/i_reg/n381 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[3][6] ), .B2(
        \z80_core/i_tv80_core/i_reg/n380 ), .Y(
        \z80_core/i_tv80_core/i_reg/n376 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U428  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[5][6] ), .A2(
        \z80_core/i_tv80_core/i_reg/n379 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[7][6] ), .B2(
        \z80_core/i_tv80_core/i_reg/n378 ), .Y(
        \z80_core/i_tv80_core/i_reg/n377 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U427  ( .A(
        \z80_core/i_tv80_core/i_reg/n373 ), .B(
        \z80_core/i_tv80_core/i_reg/n372 ), .C(
        \z80_core/i_tv80_core/i_reg/n371 ), .D(
        \z80_core/i_tv80_core/i_reg/n370 ), .Y(
        \z80_core/i_tv80_core/RegBusC [13]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U426  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[0][5] ), .A2(
        \z80_core/i_tv80_core/i_reg/n385 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[2][5] ), .B2(
        \z80_core/i_tv80_core/i_reg/n384 ), .Y(
        \z80_core/i_tv80_core/i_reg/n370 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U425  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[4][5] ), .A2(
        \z80_core/i_tv80_core/i_reg/n383 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[6][5] ), .B2(
        \z80_core/i_tv80_core/i_reg/n382 ), .Y(
        \z80_core/i_tv80_core/i_reg/n371 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U424  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[1][5] ), .A2(
        \z80_core/i_tv80_core/i_reg/n381 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[3][5] ), .B2(
        \z80_core/i_tv80_core/i_reg/n380 ), .Y(
        \z80_core/i_tv80_core/i_reg/n372 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U423  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[5][5] ), .A2(
        \z80_core/i_tv80_core/i_reg/n379 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[7][5] ), .B2(
        \z80_core/i_tv80_core/i_reg/n378 ), .Y(
        \z80_core/i_tv80_core/i_reg/n373 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U422  ( .A(
        \z80_core/i_tv80_core/i_reg/n369 ), .B(
        \z80_core/i_tv80_core/i_reg/n368 ), .C(
        \z80_core/i_tv80_core/i_reg/n367 ), .D(
        \z80_core/i_tv80_core/i_reg/n366 ), .Y(
        \z80_core/i_tv80_core/RegBusC [12]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U421  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[0][4] ), .A2(
        \z80_core/i_tv80_core/i_reg/n385 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[2][4] ), .B2(
        \z80_core/i_tv80_core/i_reg/n384 ), .Y(
        \z80_core/i_tv80_core/i_reg/n366 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U420  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[4][4] ), .A2(
        \z80_core/i_tv80_core/i_reg/n383 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[6][4] ), .B2(
        \z80_core/i_tv80_core/i_reg/n382 ), .Y(
        \z80_core/i_tv80_core/i_reg/n367 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U419  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[1][4] ), .A2(
        \z80_core/i_tv80_core/i_reg/n381 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[3][4] ), .B2(
        \z80_core/i_tv80_core/i_reg/n380 ), .Y(
        \z80_core/i_tv80_core/i_reg/n368 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U418  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[5][4] ), .A2(
        \z80_core/i_tv80_core/i_reg/n379 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[7][4] ), .B2(
        \z80_core/i_tv80_core/i_reg/n378 ), .Y(
        \z80_core/i_tv80_core/i_reg/n369 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U417  ( .A(
        \z80_core/i_tv80_core/i_reg/n365 ), .B(
        \z80_core/i_tv80_core/i_reg/n364 ), .C(
        \z80_core/i_tv80_core/i_reg/n363 ), .D(
        \z80_core/i_tv80_core/i_reg/n362 ), .Y(
        \z80_core/i_tv80_core/RegBusC [11]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U416  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[0][3] ), .A2(
        \z80_core/i_tv80_core/i_reg/n385 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[2][3] ), .B2(
        \z80_core/i_tv80_core/i_reg/n384 ), .Y(
        \z80_core/i_tv80_core/i_reg/n362 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U415  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[4][3] ), .A2(
        \z80_core/i_tv80_core/i_reg/n383 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[6][3] ), .B2(
        \z80_core/i_tv80_core/i_reg/n382 ), .Y(
        \z80_core/i_tv80_core/i_reg/n363 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U414  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[1][3] ), .A2(
        \z80_core/i_tv80_core/i_reg/n381 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[3][3] ), .B2(
        \z80_core/i_tv80_core/i_reg/n380 ), .Y(
        \z80_core/i_tv80_core/i_reg/n364 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U413  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[5][3] ), .A2(
        \z80_core/i_tv80_core/i_reg/n379 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[7][3] ), .B2(
        \z80_core/i_tv80_core/i_reg/n378 ), .Y(
        \z80_core/i_tv80_core/i_reg/n365 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U412  ( .A(
        \z80_core/i_tv80_core/i_reg/n361 ), .B(
        \z80_core/i_tv80_core/i_reg/n360 ), .C(
        \z80_core/i_tv80_core/i_reg/n359 ), .D(
        \z80_core/i_tv80_core/i_reg/n358 ), .Y(
        \z80_core/i_tv80_core/RegBusC [10]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U411  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[0][2] ), .A2(
        \z80_core/i_tv80_core/i_reg/n385 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[2][2] ), .B2(
        \z80_core/i_tv80_core/i_reg/n384 ), .Y(
        \z80_core/i_tv80_core/i_reg/n358 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U410  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[4][2] ), .A2(
        \z80_core/i_tv80_core/i_reg/n383 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[6][2] ), .B2(
        \z80_core/i_tv80_core/i_reg/n382 ), .Y(
        \z80_core/i_tv80_core/i_reg/n359 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U409  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[1][2] ), .A2(
        \z80_core/i_tv80_core/i_reg/n381 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[3][2] ), .B2(
        \z80_core/i_tv80_core/i_reg/n380 ), .Y(
        \z80_core/i_tv80_core/i_reg/n360 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U408  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[5][2] ), .A2(
        \z80_core/i_tv80_core/i_reg/n379 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[7][2] ), .B2(
        \z80_core/i_tv80_core/i_reg/n378 ), .Y(
        \z80_core/i_tv80_core/i_reg/n361 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U407  ( .A(
        \z80_core/i_tv80_core/i_reg/n357 ), .B(
        \z80_core/i_tv80_core/i_reg/n356 ), .C(
        \z80_core/i_tv80_core/i_reg/n355 ), .D(
        \z80_core/i_tv80_core/i_reg/n354 ), .Y(
        \z80_core/i_tv80_core/RegBusC [9]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U406  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[0][1] ), .A2(
        \z80_core/i_tv80_core/i_reg/n385 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[2][1] ), .B2(
        \z80_core/i_tv80_core/i_reg/n384 ), .Y(
        \z80_core/i_tv80_core/i_reg/n354 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U405  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[4][1] ), .A2(
        \z80_core/i_tv80_core/i_reg/n383 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[6][1] ), .B2(
        \z80_core/i_tv80_core/i_reg/n382 ), .Y(
        \z80_core/i_tv80_core/i_reg/n355 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U404  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[1][1] ), .A2(
        \z80_core/i_tv80_core/i_reg/n381 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[3][1] ), .B2(
        \z80_core/i_tv80_core/i_reg/n380 ), .Y(
        \z80_core/i_tv80_core/i_reg/n356 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U403  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[5][1] ), .A2(
        \z80_core/i_tv80_core/i_reg/n379 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[7][1] ), .B2(
        \z80_core/i_tv80_core/i_reg/n378 ), .Y(
        \z80_core/i_tv80_core/i_reg/n357 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U402  ( .A(
        \z80_core/i_tv80_core/i_reg/n353 ), .B(
        \z80_core/i_tv80_core/i_reg/n352 ), .C(
        \z80_core/i_tv80_core/i_reg/n351 ), .D(
        \z80_core/i_tv80_core/i_reg/n350 ), .Y(
        \z80_core/i_tv80_core/RegBusC [8]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U401  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[0][0] ), .A2(
        \z80_core/i_tv80_core/i_reg/n385 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[2][0] ), .B2(
        \z80_core/i_tv80_core/i_reg/n384 ), .Y(
        \z80_core/i_tv80_core/i_reg/n350 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U400  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[4][0] ), .A2(
        \z80_core/i_tv80_core/i_reg/n383 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[6][0] ), .B2(
        \z80_core/i_tv80_core/i_reg/n382 ), .Y(
        \z80_core/i_tv80_core/i_reg/n351 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U399  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[1][0] ), .A2(
        \z80_core/i_tv80_core/i_reg/n381 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[3][0] ), .B2(
        \z80_core/i_tv80_core/i_reg/n380 ), .Y(
        \z80_core/i_tv80_core/i_reg/n352 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U398  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[5][0] ), .A2(
        \z80_core/i_tv80_core/i_reg/n379 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[7][0] ), .B2(
        \z80_core/i_tv80_core/i_reg/n378 ), .Y(
        \z80_core/i_tv80_core/i_reg/n353 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U397  ( .A(
        \z80_core/i_tv80_core/i_reg/n349 ), .B(
        \z80_core/i_tv80_core/i_reg/n348 ), .C(
        \z80_core/i_tv80_core/i_reg/n347 ), .D(
        \z80_core/i_tv80_core/i_reg/n346 ), .Y(
        \z80_core/i_tv80_core/RegBusC [7]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U396  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[0][7] ), .A2(
        \z80_core/i_tv80_core/i_reg/n385 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[2][7] ), .B2(
        \z80_core/i_tv80_core/i_reg/n384 ), .Y(
        \z80_core/i_tv80_core/i_reg/n346 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U395  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[4][7] ), .A2(
        \z80_core/i_tv80_core/i_reg/n383 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[6][7] ), .B2(
        \z80_core/i_tv80_core/i_reg/n382 ), .Y(
        \z80_core/i_tv80_core/i_reg/n347 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U394  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[1][7] ), .A2(
        \z80_core/i_tv80_core/i_reg/n381 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[3][7] ), .B2(
        \z80_core/i_tv80_core/i_reg/n380 ), .Y(
        \z80_core/i_tv80_core/i_reg/n348 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U393  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[5][7] ), .A2(
        \z80_core/i_tv80_core/i_reg/n379 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[7][7] ), .B2(
        \z80_core/i_tv80_core/i_reg/n378 ), .Y(
        \z80_core/i_tv80_core/i_reg/n349 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U392  ( .A(
        \z80_core/i_tv80_core/i_reg/n345 ), .B(
        \z80_core/i_tv80_core/i_reg/n344 ), .C(
        \z80_core/i_tv80_core/i_reg/n343 ), .D(
        \z80_core/i_tv80_core/i_reg/n342 ), .Y(
        \z80_core/i_tv80_core/RegBusC [6]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U391  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[0][6] ), .A2(
        \z80_core/i_tv80_core/i_reg/n385 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[2][6] ), .B2(
        \z80_core/i_tv80_core/i_reg/n384 ), .Y(
        \z80_core/i_tv80_core/i_reg/n342 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U390  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[4][6] ), .A2(
        \z80_core/i_tv80_core/i_reg/n383 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[6][6] ), .B2(
        \z80_core/i_tv80_core/i_reg/n382 ), .Y(
        \z80_core/i_tv80_core/i_reg/n343 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U389  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[1][6] ), .A2(
        \z80_core/i_tv80_core/i_reg/n381 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[3][6] ), .B2(
        \z80_core/i_tv80_core/i_reg/n380 ), .Y(
        \z80_core/i_tv80_core/i_reg/n344 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U388  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[5][6] ), .A2(
        \z80_core/i_tv80_core/i_reg/n379 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[7][6] ), .B2(
        \z80_core/i_tv80_core/i_reg/n378 ), .Y(
        \z80_core/i_tv80_core/i_reg/n345 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U387  ( .A(
        \z80_core/i_tv80_core/i_reg/n341 ), .B(
        \z80_core/i_tv80_core/i_reg/n340 ), .C(
        \z80_core/i_tv80_core/i_reg/n339 ), .D(
        \z80_core/i_tv80_core/i_reg/n338 ), .Y(
        \z80_core/i_tv80_core/RegBusC [5]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U386  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[0][5] ), .A2(
        \z80_core/i_tv80_core/i_reg/n385 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[2][5] ), .B2(
        \z80_core/i_tv80_core/i_reg/n384 ), .Y(
        \z80_core/i_tv80_core/i_reg/n338 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U385  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[4][5] ), .A2(
        \z80_core/i_tv80_core/i_reg/n383 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[6][5] ), .B2(
        \z80_core/i_tv80_core/i_reg/n382 ), .Y(
        \z80_core/i_tv80_core/i_reg/n339 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U384  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[1][5] ), .A2(
        \z80_core/i_tv80_core/i_reg/n381 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[3][5] ), .B2(
        \z80_core/i_tv80_core/i_reg/n380 ), .Y(
        \z80_core/i_tv80_core/i_reg/n340 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U383  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[5][5] ), .A2(
        \z80_core/i_tv80_core/i_reg/n379 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[7][5] ), .B2(
        \z80_core/i_tv80_core/i_reg/n378 ), .Y(
        \z80_core/i_tv80_core/i_reg/n341 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U382  ( .A(
        \z80_core/i_tv80_core/i_reg/n337 ), .B(
        \z80_core/i_tv80_core/i_reg/n336 ), .C(
        \z80_core/i_tv80_core/i_reg/n335 ), .D(
        \z80_core/i_tv80_core/i_reg/n334 ), .Y(
        \z80_core/i_tv80_core/RegBusC [4]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U381  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[0][4] ), .A2(
        \z80_core/i_tv80_core/i_reg/n385 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[2][4] ), .B2(
        \z80_core/i_tv80_core/i_reg/n384 ), .Y(
        \z80_core/i_tv80_core/i_reg/n334 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U380  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[4][4] ), .A2(
        \z80_core/i_tv80_core/i_reg/n383 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[6][4] ), .B2(
        \z80_core/i_tv80_core/i_reg/n382 ), .Y(
        \z80_core/i_tv80_core/i_reg/n335 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U379  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[1][4] ), .A2(
        \z80_core/i_tv80_core/i_reg/n381 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[3][4] ), .B2(
        \z80_core/i_tv80_core/i_reg/n380 ), .Y(
        \z80_core/i_tv80_core/i_reg/n336 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U378  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[5][4] ), .A2(
        \z80_core/i_tv80_core/i_reg/n379 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[7][4] ), .B2(
        \z80_core/i_tv80_core/i_reg/n378 ), .Y(
        \z80_core/i_tv80_core/i_reg/n337 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U377  ( .A(
        \z80_core/i_tv80_core/i_reg/n333 ), .B(
        \z80_core/i_tv80_core/i_reg/n332 ), .C(
        \z80_core/i_tv80_core/i_reg/n331 ), .D(
        \z80_core/i_tv80_core/i_reg/n330 ), .Y(
        \z80_core/i_tv80_core/RegBusC [3]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U376  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[0][3] ), .A2(
        \z80_core/i_tv80_core/i_reg/n385 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[2][3] ), .B2(
        \z80_core/i_tv80_core/i_reg/n384 ), .Y(
        \z80_core/i_tv80_core/i_reg/n330 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U375  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[4][3] ), .A2(
        \z80_core/i_tv80_core/i_reg/n383 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[6][3] ), .B2(
        \z80_core/i_tv80_core/i_reg/n382 ), .Y(
        \z80_core/i_tv80_core/i_reg/n331 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U374  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[1][3] ), .A2(
        \z80_core/i_tv80_core/i_reg/n381 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[3][3] ), .B2(
        \z80_core/i_tv80_core/i_reg/n380 ), .Y(
        \z80_core/i_tv80_core/i_reg/n332 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U373  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[5][3] ), .A2(
        \z80_core/i_tv80_core/i_reg/n379 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[7][3] ), .B2(
        \z80_core/i_tv80_core/i_reg/n378 ), .Y(
        \z80_core/i_tv80_core/i_reg/n333 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U372  ( .A(
        \z80_core/i_tv80_core/i_reg/n329 ), .B(
        \z80_core/i_tv80_core/i_reg/n328 ), .C(
        \z80_core/i_tv80_core/i_reg/n327 ), .D(
        \z80_core/i_tv80_core/i_reg/n326 ), .Y(
        \z80_core/i_tv80_core/RegBusC [2]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U371  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[0][2] ), .A2(
        \z80_core/i_tv80_core/i_reg/n385 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[2][2] ), .B2(
        \z80_core/i_tv80_core/i_reg/n384 ), .Y(
        \z80_core/i_tv80_core/i_reg/n326 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U370  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[4][2] ), .A2(
        \z80_core/i_tv80_core/i_reg/n383 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[6][2] ), .B2(
        \z80_core/i_tv80_core/i_reg/n382 ), .Y(
        \z80_core/i_tv80_core/i_reg/n327 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U369  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[1][2] ), .A2(
        \z80_core/i_tv80_core/i_reg/n381 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[3][2] ), .B2(
        \z80_core/i_tv80_core/i_reg/n380 ), .Y(
        \z80_core/i_tv80_core/i_reg/n328 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U368  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[5][2] ), .A2(
        \z80_core/i_tv80_core/i_reg/n379 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[7][2] ), .B2(
        \z80_core/i_tv80_core/i_reg/n378 ), .Y(
        \z80_core/i_tv80_core/i_reg/n329 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U367  ( .A(
        \z80_core/i_tv80_core/i_reg/n325 ), .B(
        \z80_core/i_tv80_core/i_reg/n324 ), .C(
        \z80_core/i_tv80_core/i_reg/n323 ), .D(
        \z80_core/i_tv80_core/i_reg/n322 ), .Y(
        \z80_core/i_tv80_core/RegBusC [1]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U366  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[0][1] ), .A2(
        \z80_core/i_tv80_core/i_reg/n385 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[2][1] ), .B2(
        \z80_core/i_tv80_core/i_reg/n384 ), .Y(
        \z80_core/i_tv80_core/i_reg/n322 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U365  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[4][1] ), .A2(
        \z80_core/i_tv80_core/i_reg/n383 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[6][1] ), .B2(
        \z80_core/i_tv80_core/i_reg/n382 ), .Y(
        \z80_core/i_tv80_core/i_reg/n323 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U364  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[1][1] ), .A2(
        \z80_core/i_tv80_core/i_reg/n381 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[3][1] ), .B2(
        \z80_core/i_tv80_core/i_reg/n380 ), .Y(
        \z80_core/i_tv80_core/i_reg/n324 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U363  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[5][1] ), .A2(
        \z80_core/i_tv80_core/i_reg/n379 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[7][1] ), .B2(
        \z80_core/i_tv80_core/i_reg/n378 ), .Y(
        \z80_core/i_tv80_core/i_reg/n325 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U362  ( .A(
        \z80_core/i_tv80_core/i_reg/n321 ), .B(
        \z80_core/i_tv80_core/i_reg/n320 ), .C(
        \z80_core/i_tv80_core/i_reg/n319 ), .D(
        \z80_core/i_tv80_core/i_reg/n318 ), .Y(
        \z80_core/i_tv80_core/RegBusC [0]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U361  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[0][0] ), .A2(
        \z80_core/i_tv80_core/i_reg/n385 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[2][0] ), .B2(
        \z80_core/i_tv80_core/i_reg/n384 ), .Y(
        \z80_core/i_tv80_core/i_reg/n318 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U360  ( .A(
        \z80_core/i_tv80_core/i_reg/n317 ), .B(
        \z80_core/i_tv80_core/i_reg/n392 ), .Y(
        \z80_core/i_tv80_core/i_reg/n384 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U359  ( .A(
        \z80_core/i_tv80_core/i_reg/n316 ), .B(
        \z80_core/i_tv80_core/i_reg/n392 ), .Y(
        \z80_core/i_tv80_core/i_reg/n385 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U358  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[4][0] ), .A2(
        \z80_core/i_tv80_core/i_reg/n383 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[6][0] ), .B2(
        \z80_core/i_tv80_core/i_reg/n382 ), .Y(
        \z80_core/i_tv80_core/i_reg/n319 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U357  ( .A(
        \z80_core/i_tv80_core/i_reg/n315 ), .B(
        \z80_core/i_tv80_core/i_reg/n392 ), .Y(
        \z80_core/i_tv80_core/i_reg/n382 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U356  ( .A(
        \z80_core/i_tv80_core/i_reg/n314 ), .B(
        \z80_core/i_tv80_core/i_reg/n392 ), .Y(
        \z80_core/i_tv80_core/i_reg/n383 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U355  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[1][0] ), .A2(
        \z80_core/i_tv80_core/i_reg/n381 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[3][0] ), .B2(
        \z80_core/i_tv80_core/i_reg/n380 ), .Y(
        \z80_core/i_tv80_core/i_reg/n320 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U354  ( .A(
        \z80_core/i_tv80_core/i_reg/n391 ), .B(
        \z80_core/i_tv80_core/RegAddrC [2]), .Y(
        \z80_core/i_tv80_core/i_reg/n317 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U353  ( .A(
        \z80_core/i_tv80_core/RegAddrC [1]), .B(
        \z80_core/i_tv80_core/RegAddrC [2]), .Y(
        \z80_core/i_tv80_core/i_reg/n316 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U352  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[5][0] ), .A2(
        \z80_core/i_tv80_core/i_reg/n379 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[7][0] ), .B2(
        \z80_core/i_tv80_core/i_reg/n378 ), .Y(
        \z80_core/i_tv80_core/i_reg/n321 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U351  ( .A(
        \z80_core/i_tv80_core/i_reg/n390 ), .B(
        \z80_core/i_tv80_core/i_reg/n391 ), .Y(
        \z80_core/i_tv80_core/i_reg/n315 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U350  ( .A(
        \z80_core/i_tv80_core/i_reg/n390 ), .B(
        \z80_core/i_tv80_core/RegAddrC [1]), .Y(
        \z80_core/i_tv80_core/i_reg/n314 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U349  ( .A(
        \z80_core/i_tv80_core/RegAddrB [1]), .Y(
        \z80_core/i_tv80_core/i_reg/n313 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U348  ( .A(
        \z80_core/i_tv80_core/RegAddrB [2]), .Y(
        \z80_core/i_tv80_core/i_reg/n312 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U347  ( .A(
        \z80_core/i_tv80_core/RegAddrB [0]), .Y(
        \z80_core/i_tv80_core/i_reg/n311 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U346  ( .A(
        \z80_core/i_tv80_core/i_reg/n310 ), .B(
        \z80_core/i_tv80_core/i_reg/n309 ), .C(
        \z80_core/i_tv80_core/i_reg/n308 ), .D(
        \z80_core/i_tv80_core/i_reg/n307 ), .Y(
        \z80_core/i_tv80_core/RegBusB [15]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U345  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[0][7] ), .A2(
        \z80_core/i_tv80_core/i_reg/n306 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[2][7] ), .B2(
        \z80_core/i_tv80_core/i_reg/n305 ), .Y(
        \z80_core/i_tv80_core/i_reg/n307 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U344  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[4][7] ), .A2(
        \z80_core/i_tv80_core/i_reg/n304 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[6][7] ), .B2(
        \z80_core/i_tv80_core/i_reg/n303 ), .Y(
        \z80_core/i_tv80_core/i_reg/n308 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U343  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[1][7] ), .A2(
        \z80_core/i_tv80_core/i_reg/n302 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[3][7] ), .B2(
        \z80_core/i_tv80_core/i_reg/n301 ), .Y(
        \z80_core/i_tv80_core/i_reg/n309 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U342  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[5][7] ), .A2(
        \z80_core/i_tv80_core/i_reg/n300 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[7][7] ), .B2(
        \z80_core/i_tv80_core/i_reg/n299 ), .Y(
        \z80_core/i_tv80_core/i_reg/n310 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U341  ( .A(
        \z80_core/i_tv80_core/i_reg/n298 ), .B(
        \z80_core/i_tv80_core/i_reg/n297 ), .C(
        \z80_core/i_tv80_core/i_reg/n296 ), .D(
        \z80_core/i_tv80_core/i_reg/n295 ), .Y(
        \z80_core/i_tv80_core/RegBusB [14]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U340  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[0][6] ), .A2(
        \z80_core/i_tv80_core/i_reg/n306 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[2][6] ), .B2(
        \z80_core/i_tv80_core/i_reg/n305 ), .Y(
        \z80_core/i_tv80_core/i_reg/n295 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U339  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[4][6] ), .A2(
        \z80_core/i_tv80_core/i_reg/n304 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[6][6] ), .B2(
        \z80_core/i_tv80_core/i_reg/n303 ), .Y(
        \z80_core/i_tv80_core/i_reg/n296 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U338  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[1][6] ), .A2(
        \z80_core/i_tv80_core/i_reg/n302 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[3][6] ), .B2(
        \z80_core/i_tv80_core/i_reg/n301 ), .Y(
        \z80_core/i_tv80_core/i_reg/n297 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U337  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[5][6] ), .A2(
        \z80_core/i_tv80_core/i_reg/n300 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[7][6] ), .B2(
        \z80_core/i_tv80_core/i_reg/n299 ), .Y(
        \z80_core/i_tv80_core/i_reg/n298 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U336  ( .A(
        \z80_core/i_tv80_core/i_reg/n294 ), .B(
        \z80_core/i_tv80_core/i_reg/n293 ), .C(
        \z80_core/i_tv80_core/i_reg/n292 ), .D(
        \z80_core/i_tv80_core/i_reg/n291 ), .Y(
        \z80_core/i_tv80_core/RegBusB [13]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U335  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[0][5] ), .A2(
        \z80_core/i_tv80_core/i_reg/n306 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[2][5] ), .B2(
        \z80_core/i_tv80_core/i_reg/n305 ), .Y(
        \z80_core/i_tv80_core/i_reg/n291 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U334  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[4][5] ), .A2(
        \z80_core/i_tv80_core/i_reg/n304 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[6][5] ), .B2(
        \z80_core/i_tv80_core/i_reg/n303 ), .Y(
        \z80_core/i_tv80_core/i_reg/n292 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U333  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[1][5] ), .A2(
        \z80_core/i_tv80_core/i_reg/n302 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[3][5] ), .B2(
        \z80_core/i_tv80_core/i_reg/n301 ), .Y(
        \z80_core/i_tv80_core/i_reg/n293 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U332  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[5][5] ), .A2(
        \z80_core/i_tv80_core/i_reg/n300 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[7][5] ), .B2(
        \z80_core/i_tv80_core/i_reg/n299 ), .Y(
        \z80_core/i_tv80_core/i_reg/n294 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U331  ( .A(
        \z80_core/i_tv80_core/i_reg/n290 ), .B(
        \z80_core/i_tv80_core/i_reg/n289 ), .C(
        \z80_core/i_tv80_core/i_reg/n288 ), .D(
        \z80_core/i_tv80_core/i_reg/n287 ), .Y(
        \z80_core/i_tv80_core/RegBusB [12]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U330  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[0][4] ), .A2(
        \z80_core/i_tv80_core/i_reg/n306 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[2][4] ), .B2(
        \z80_core/i_tv80_core/i_reg/n305 ), .Y(
        \z80_core/i_tv80_core/i_reg/n287 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U329  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[4][4] ), .A2(
        \z80_core/i_tv80_core/i_reg/n304 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[6][4] ), .B2(
        \z80_core/i_tv80_core/i_reg/n303 ), .Y(
        \z80_core/i_tv80_core/i_reg/n288 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U328  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[1][4] ), .A2(
        \z80_core/i_tv80_core/i_reg/n302 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[3][4] ), .B2(
        \z80_core/i_tv80_core/i_reg/n301 ), .Y(
        \z80_core/i_tv80_core/i_reg/n289 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U327  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[5][4] ), .A2(
        \z80_core/i_tv80_core/i_reg/n300 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[7][4] ), .B2(
        \z80_core/i_tv80_core/i_reg/n299 ), .Y(
        \z80_core/i_tv80_core/i_reg/n290 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U326  ( .A(
        \z80_core/i_tv80_core/i_reg/n286 ), .B(
        \z80_core/i_tv80_core/i_reg/n285 ), .C(
        \z80_core/i_tv80_core/i_reg/n284 ), .D(
        \z80_core/i_tv80_core/i_reg/n283 ), .Y(
        \z80_core/i_tv80_core/RegBusB [11]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U325  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[0][3] ), .A2(
        \z80_core/i_tv80_core/i_reg/n306 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[2][3] ), .B2(
        \z80_core/i_tv80_core/i_reg/n305 ), .Y(
        \z80_core/i_tv80_core/i_reg/n283 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U324  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[4][3] ), .A2(
        \z80_core/i_tv80_core/i_reg/n304 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[6][3] ), .B2(
        \z80_core/i_tv80_core/i_reg/n303 ), .Y(
        \z80_core/i_tv80_core/i_reg/n284 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U323  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[1][3] ), .A2(
        \z80_core/i_tv80_core/i_reg/n302 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[3][3] ), .B2(
        \z80_core/i_tv80_core/i_reg/n301 ), .Y(
        \z80_core/i_tv80_core/i_reg/n285 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U322  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[5][3] ), .A2(
        \z80_core/i_tv80_core/i_reg/n300 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[7][3] ), .B2(
        \z80_core/i_tv80_core/i_reg/n299 ), .Y(
        \z80_core/i_tv80_core/i_reg/n286 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U321  ( .A(
        \z80_core/i_tv80_core/i_reg/n282 ), .B(
        \z80_core/i_tv80_core/i_reg/n281 ), .C(
        \z80_core/i_tv80_core/i_reg/n280 ), .D(
        \z80_core/i_tv80_core/i_reg/n279 ), .Y(
        \z80_core/i_tv80_core/RegBusB [10]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U320  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[0][2] ), .A2(
        \z80_core/i_tv80_core/i_reg/n306 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[2][2] ), .B2(
        \z80_core/i_tv80_core/i_reg/n305 ), .Y(
        \z80_core/i_tv80_core/i_reg/n279 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U319  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[4][2] ), .A2(
        \z80_core/i_tv80_core/i_reg/n304 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[6][2] ), .B2(
        \z80_core/i_tv80_core/i_reg/n303 ), .Y(
        \z80_core/i_tv80_core/i_reg/n280 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U318  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[1][2] ), .A2(
        \z80_core/i_tv80_core/i_reg/n302 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[3][2] ), .B2(
        \z80_core/i_tv80_core/i_reg/n301 ), .Y(
        \z80_core/i_tv80_core/i_reg/n281 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U317  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[5][2] ), .A2(
        \z80_core/i_tv80_core/i_reg/n300 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[7][2] ), .B2(
        \z80_core/i_tv80_core/i_reg/n299 ), .Y(
        \z80_core/i_tv80_core/i_reg/n282 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U316  ( .A(
        \z80_core/i_tv80_core/i_reg/n278 ), .B(
        \z80_core/i_tv80_core/i_reg/n277 ), .C(
        \z80_core/i_tv80_core/i_reg/n276 ), .D(
        \z80_core/i_tv80_core/i_reg/n275 ), .Y(
        \z80_core/i_tv80_core/RegBusB [9]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U315  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[0][1] ), .A2(
        \z80_core/i_tv80_core/i_reg/n306 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[2][1] ), .B2(
        \z80_core/i_tv80_core/i_reg/n305 ), .Y(
        \z80_core/i_tv80_core/i_reg/n275 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U314  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[4][1] ), .A2(
        \z80_core/i_tv80_core/i_reg/n304 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[6][1] ), .B2(
        \z80_core/i_tv80_core/i_reg/n303 ), .Y(
        \z80_core/i_tv80_core/i_reg/n276 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U313  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[1][1] ), .A2(
        \z80_core/i_tv80_core/i_reg/n302 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[3][1] ), .B2(
        \z80_core/i_tv80_core/i_reg/n301 ), .Y(
        \z80_core/i_tv80_core/i_reg/n277 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U312  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[5][1] ), .A2(
        \z80_core/i_tv80_core/i_reg/n300 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[7][1] ), .B2(
        \z80_core/i_tv80_core/i_reg/n299 ), .Y(
        \z80_core/i_tv80_core/i_reg/n278 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U311  ( .A(
        \z80_core/i_tv80_core/i_reg/n274 ), .B(
        \z80_core/i_tv80_core/i_reg/n273 ), .C(
        \z80_core/i_tv80_core/i_reg/n272 ), .D(
        \z80_core/i_tv80_core/i_reg/n271 ), .Y(
        \z80_core/i_tv80_core/RegBusB [8]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U310  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[0][0] ), .A2(
        \z80_core/i_tv80_core/i_reg/n306 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[2][0] ), .B2(
        \z80_core/i_tv80_core/i_reg/n305 ), .Y(
        \z80_core/i_tv80_core/i_reg/n271 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U309  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[4][0] ), .A2(
        \z80_core/i_tv80_core/i_reg/n304 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[6][0] ), .B2(
        \z80_core/i_tv80_core/i_reg/n303 ), .Y(
        \z80_core/i_tv80_core/i_reg/n272 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U308  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[1][0] ), .A2(
        \z80_core/i_tv80_core/i_reg/n302 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[3][0] ), .B2(
        \z80_core/i_tv80_core/i_reg/n301 ), .Y(
        \z80_core/i_tv80_core/i_reg/n273 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U307  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[5][0] ), .A2(
        \z80_core/i_tv80_core/i_reg/n300 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[7][0] ), .B2(
        \z80_core/i_tv80_core/i_reg/n299 ), .Y(
        \z80_core/i_tv80_core/i_reg/n274 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U306  ( .A(
        \z80_core/i_tv80_core/i_reg/n270 ), .B(
        \z80_core/i_tv80_core/i_reg/n269 ), .C(
        \z80_core/i_tv80_core/i_reg/n268 ), .D(
        \z80_core/i_tv80_core/i_reg/n267 ), .Y(
        \z80_core/i_tv80_core/RegBusB [7]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U305  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[0][7] ), .A2(
        \z80_core/i_tv80_core/i_reg/n306 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[2][7] ), .B2(
        \z80_core/i_tv80_core/i_reg/n305 ), .Y(
        \z80_core/i_tv80_core/i_reg/n267 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U304  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[4][7] ), .A2(
        \z80_core/i_tv80_core/i_reg/n304 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[6][7] ), .B2(
        \z80_core/i_tv80_core/i_reg/n303 ), .Y(
        \z80_core/i_tv80_core/i_reg/n268 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U303  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[1][7] ), .A2(
        \z80_core/i_tv80_core/i_reg/n302 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[3][7] ), .B2(
        \z80_core/i_tv80_core/i_reg/n301 ), .Y(
        \z80_core/i_tv80_core/i_reg/n269 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U300  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[5][7] ), .A2(
        \z80_core/i_tv80_core/i_reg/n300 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[7][7] ), .B2(
        \z80_core/i_tv80_core/i_reg/n299 ), .Y(
        \z80_core/i_tv80_core/i_reg/n270 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U299  ( .A(
        \z80_core/i_tv80_core/i_reg/n266 ), .B(
        \z80_core/i_tv80_core/i_reg/n265 ), .C(
        \z80_core/i_tv80_core/i_reg/n264 ), .D(
        \z80_core/i_tv80_core/i_reg/n263 ), .Y(
        \z80_core/i_tv80_core/RegBusB [6]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U298  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[0][6] ), .A2(
        \z80_core/i_tv80_core/i_reg/n306 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[2][6] ), .B2(
        \z80_core/i_tv80_core/i_reg/n305 ), .Y(
        \z80_core/i_tv80_core/i_reg/n263 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U297  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[4][6] ), .A2(
        \z80_core/i_tv80_core/i_reg/n304 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[6][6] ), .B2(
        \z80_core/i_tv80_core/i_reg/n303 ), .Y(
        \z80_core/i_tv80_core/i_reg/n264 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U296  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[1][6] ), .A2(
        \z80_core/i_tv80_core/i_reg/n302 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[3][6] ), .B2(
        \z80_core/i_tv80_core/i_reg/n301 ), .Y(
        \z80_core/i_tv80_core/i_reg/n265 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U295  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[5][6] ), .A2(
        \z80_core/i_tv80_core/i_reg/n300 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[7][6] ), .B2(
        \z80_core/i_tv80_core/i_reg/n299 ), .Y(
        \z80_core/i_tv80_core/i_reg/n266 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U294  ( .A(
        \z80_core/i_tv80_core/i_reg/n262 ), .B(
        \z80_core/i_tv80_core/i_reg/n261 ), .C(
        \z80_core/i_tv80_core/i_reg/n260 ), .D(
        \z80_core/i_tv80_core/i_reg/n259 ), .Y(
        \z80_core/i_tv80_core/RegBusB [5]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U293  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[0][5] ), .A2(
        \z80_core/i_tv80_core/i_reg/n306 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[2][5] ), .B2(
        \z80_core/i_tv80_core/i_reg/n305 ), .Y(
        \z80_core/i_tv80_core/i_reg/n259 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U291  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[4][5] ), .A2(
        \z80_core/i_tv80_core/i_reg/n304 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[6][5] ), .B2(
        \z80_core/i_tv80_core/i_reg/n303 ), .Y(
        \z80_core/i_tv80_core/i_reg/n260 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U290  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[1][5] ), .A2(
        \z80_core/i_tv80_core/i_reg/n302 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[3][5] ), .B2(
        \z80_core/i_tv80_core/i_reg/n301 ), .Y(
        \z80_core/i_tv80_core/i_reg/n261 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U289  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[5][5] ), .A2(
        \z80_core/i_tv80_core/i_reg/n300 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[7][5] ), .B2(
        \z80_core/i_tv80_core/i_reg/n299 ), .Y(
        \z80_core/i_tv80_core/i_reg/n262 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U288  ( .A(
        \z80_core/i_tv80_core/i_reg/n258 ), .B(
        \z80_core/i_tv80_core/i_reg/n257 ), .C(
        \z80_core/i_tv80_core/i_reg/n256 ), .D(
        \z80_core/i_tv80_core/i_reg/n255 ), .Y(
        \z80_core/i_tv80_core/RegBusB [4]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U287  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[0][4] ), .A2(
        \z80_core/i_tv80_core/i_reg/n306 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[2][4] ), .B2(
        \z80_core/i_tv80_core/i_reg/n305 ), .Y(
        \z80_core/i_tv80_core/i_reg/n255 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U286  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[4][4] ), .A2(
        \z80_core/i_tv80_core/i_reg/n304 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[6][4] ), .B2(
        \z80_core/i_tv80_core/i_reg/n303 ), .Y(
        \z80_core/i_tv80_core/i_reg/n256 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U285  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[1][4] ), .A2(
        \z80_core/i_tv80_core/i_reg/n302 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[3][4] ), .B2(
        \z80_core/i_tv80_core/i_reg/n301 ), .Y(
        \z80_core/i_tv80_core/i_reg/n257 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U284  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[5][4] ), .A2(
        \z80_core/i_tv80_core/i_reg/n300 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[7][4] ), .B2(
        \z80_core/i_tv80_core/i_reg/n299 ), .Y(
        \z80_core/i_tv80_core/i_reg/n258 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U283  ( .A(
        \z80_core/i_tv80_core/i_reg/n254 ), .B(
        \z80_core/i_tv80_core/i_reg/n253 ), .C(
        \z80_core/i_tv80_core/i_reg/n252 ), .D(
        \z80_core/i_tv80_core/i_reg/n251 ), .Y(
        \z80_core/i_tv80_core/RegBusB [3]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U282  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[0][3] ), .A2(
        \z80_core/i_tv80_core/i_reg/n306 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[2][3] ), .B2(
        \z80_core/i_tv80_core/i_reg/n305 ), .Y(
        \z80_core/i_tv80_core/i_reg/n251 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U281  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[4][3] ), .A2(
        \z80_core/i_tv80_core/i_reg/n304 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[6][3] ), .B2(
        \z80_core/i_tv80_core/i_reg/n303 ), .Y(
        \z80_core/i_tv80_core/i_reg/n252 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U280  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[1][3] ), .A2(
        \z80_core/i_tv80_core/i_reg/n302 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[3][3] ), .B2(
        \z80_core/i_tv80_core/i_reg/n301 ), .Y(
        \z80_core/i_tv80_core/i_reg/n253 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U279  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[5][3] ), .A2(
        \z80_core/i_tv80_core/i_reg/n300 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[7][3] ), .B2(
        \z80_core/i_tv80_core/i_reg/n299 ), .Y(
        \z80_core/i_tv80_core/i_reg/n254 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U278  ( .A(
        \z80_core/i_tv80_core/i_reg/n250 ), .B(
        \z80_core/i_tv80_core/i_reg/n249 ), .C(
        \z80_core/i_tv80_core/i_reg/n248 ), .D(
        \z80_core/i_tv80_core/i_reg/n247 ), .Y(
        \z80_core/i_tv80_core/RegBusB [2]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U277  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[0][2] ), .A2(
        \z80_core/i_tv80_core/i_reg/n306 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[2][2] ), .B2(
        \z80_core/i_tv80_core/i_reg/n305 ), .Y(
        \z80_core/i_tv80_core/i_reg/n247 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U276  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[4][2] ), .A2(
        \z80_core/i_tv80_core/i_reg/n304 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[6][2] ), .B2(
        \z80_core/i_tv80_core/i_reg/n303 ), .Y(
        \z80_core/i_tv80_core/i_reg/n248 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U275  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[1][2] ), .A2(
        \z80_core/i_tv80_core/i_reg/n302 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[3][2] ), .B2(
        \z80_core/i_tv80_core/i_reg/n301 ), .Y(
        \z80_core/i_tv80_core/i_reg/n249 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U274  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[5][2] ), .A2(
        \z80_core/i_tv80_core/i_reg/n300 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[7][2] ), .B2(
        \z80_core/i_tv80_core/i_reg/n299 ), .Y(
        \z80_core/i_tv80_core/i_reg/n250 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U273  ( .A(
        \z80_core/i_tv80_core/i_reg/n246 ), .B(
        \z80_core/i_tv80_core/i_reg/n245 ), .C(
        \z80_core/i_tv80_core/i_reg/n244 ), .D(
        \z80_core/i_tv80_core/i_reg/n243 ), .Y(
        \z80_core/i_tv80_core/RegBusB [1]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U272  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[0][1] ), .A2(
        \z80_core/i_tv80_core/i_reg/n306 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[2][1] ), .B2(
        \z80_core/i_tv80_core/i_reg/n305 ), .Y(
        \z80_core/i_tv80_core/i_reg/n243 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U271  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[4][1] ), .A2(
        \z80_core/i_tv80_core/i_reg/n304 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[6][1] ), .B2(
        \z80_core/i_tv80_core/i_reg/n303 ), .Y(
        \z80_core/i_tv80_core/i_reg/n244 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U270  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[1][1] ), .A2(
        \z80_core/i_tv80_core/i_reg/n302 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[3][1] ), .B2(
        \z80_core/i_tv80_core/i_reg/n301 ), .Y(
        \z80_core/i_tv80_core/i_reg/n245 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U269  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[5][1] ), .A2(
        \z80_core/i_tv80_core/i_reg/n300 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[7][1] ), .B2(
        \z80_core/i_tv80_core/i_reg/n299 ), .Y(
        \z80_core/i_tv80_core/i_reg/n246 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U268  ( .A(
        \z80_core/i_tv80_core/i_reg/n242 ), .B(
        \z80_core/i_tv80_core/i_reg/n241 ), .C(
        \z80_core/i_tv80_core/i_reg/n240 ), .D(
        \z80_core/i_tv80_core/i_reg/n239 ), .Y(
        \z80_core/i_tv80_core/RegBusB [0]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U267  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[0][0] ), .A2(
        \z80_core/i_tv80_core/i_reg/n306 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[2][0] ), .B2(
        \z80_core/i_tv80_core/i_reg/n305 ), .Y(
        \z80_core/i_tv80_core/i_reg/n239 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U266  ( .A(
        \z80_core/i_tv80_core/i_reg/n238 ), .B(
        \z80_core/i_tv80_core/i_reg/n311 ), .Y(
        \z80_core/i_tv80_core/i_reg/n305 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U265  ( .A(
        \z80_core/i_tv80_core/i_reg/n237 ), .B(
        \z80_core/i_tv80_core/i_reg/n311 ), .Y(
        \z80_core/i_tv80_core/i_reg/n306 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U264  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[4][0] ), .A2(
        \z80_core/i_tv80_core/i_reg/n304 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[6][0] ), .B2(
        \z80_core/i_tv80_core/i_reg/n303 ), .Y(
        \z80_core/i_tv80_core/i_reg/n240 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U263  ( .A(
        \z80_core/i_tv80_core/i_reg/n236 ), .B(
        \z80_core/i_tv80_core/i_reg/n311 ), .Y(
        \z80_core/i_tv80_core/i_reg/n303 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U262  ( .A(
        \z80_core/i_tv80_core/i_reg/n235 ), .B(
        \z80_core/i_tv80_core/i_reg/n311 ), .Y(
        \z80_core/i_tv80_core/i_reg/n304 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U261  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[1][0] ), .A2(
        \z80_core/i_tv80_core/i_reg/n302 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[3][0] ), .B2(
        \z80_core/i_tv80_core/i_reg/n301 ), .Y(
        \z80_core/i_tv80_core/i_reg/n241 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U260  ( .A(
        \z80_core/i_tv80_core/i_reg/n313 ), .B(
        \z80_core/i_tv80_core/RegAddrB [2]), .Y(
        \z80_core/i_tv80_core/i_reg/n238 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U259  ( .A(
        \z80_core/i_tv80_core/RegAddrB [1]), .B(
        \z80_core/i_tv80_core/RegAddrB [2]), .Y(
        \z80_core/i_tv80_core/i_reg/n237 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U258  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[5][0] ), .A2(
        \z80_core/i_tv80_core/i_reg/n300 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[7][0] ), .B2(
        \z80_core/i_tv80_core/i_reg/n299 ), .Y(
        \z80_core/i_tv80_core/i_reg/n242 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U257  ( .A(
        \z80_core/i_tv80_core/i_reg/n312 ), .B(
        \z80_core/i_tv80_core/i_reg/n313 ), .Y(
        \z80_core/i_tv80_core/i_reg/n236 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U256  ( .A(
        \z80_core/i_tv80_core/i_reg/n312 ), .B(
        \z80_core/i_tv80_core/RegAddrB [1]), .Y(
        \z80_core/i_tv80_core/i_reg/n235 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U255  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[0][0] ), .A2(
        \z80_core/i_tv80_core/i_reg/n227 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[2][0] ), .B2(
        \z80_core/i_tv80_core/i_reg/n226 ), .Y(
        \z80_core/i_tv80_core/i_reg/n134 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U254  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[1][1] ), .A2(
        \z80_core/i_tv80_core/i_reg/n223 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[3][1] ), .B2(
        \z80_core/i_tv80_core/i_reg/n222 ), .Y(
        \z80_core/i_tv80_core/i_reg/n140 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U253  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[1][0] ), .A2(
        \z80_core/i_tv80_core/i_reg/n223 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[3][0] ), .B2(
        \z80_core/i_tv80_core/i_reg/n222 ), .Y(
        \z80_core/i_tv80_core/i_reg/n136 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U252  ( .A(
        \z80_core/i_tv80_core/RegAddrA [1]), .B(
        \z80_core/i_tv80_core/RegAddrA [2]), .Y(
        \z80_core/i_tv80_core/i_reg/n132 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U251  ( .A(
        \z80_core/i_tv80_core/i_reg/n132 ), .B(
        \z80_core/i_tv80_core/i_reg/n394 ), .Y(
        \z80_core/i_tv80_core/i_reg/n223 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U250  ( .A(
        \z80_core/i_tv80_core/i_reg/n130 ), .B(
        \z80_core/i_tv80_core/i_reg/n394 ), .Y(
        \z80_core/i_tv80_core/i_reg/n221 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U249  ( .A(
        \z80_core/i_tv80_core/i_reg/n133 ), .B(
        \z80_core/i_tv80_core/i_reg/n394 ), .Y(
        \z80_core/i_tv80_core/i_reg/n222 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U248  ( .A(
        \z80_core/i_tv80_core/i_reg/n394 ), .B(
        \z80_core/i_tv80_core/i_reg/n131 ), .Y(
        \z80_core/i_tv80_core/i_reg/n220 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U247  ( .A(
        \z80_core/i_tv80_core/RegAddrA [1]), .Y(
        \z80_core/i_tv80_core/i_reg/n232 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U246  ( .A(
        \z80_core/i_tv80_core/i_reg/n231 ), .B(
        \z80_core/i_tv80_core/i_reg/n230 ), .C(
        \z80_core/i_tv80_core/i_reg/n229 ), .D(
        \z80_core/i_tv80_core/i_reg/n228 ), .Y(
        \z80_core/i_tv80_core/RegBusA [15]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U245  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[0][7] ), .A2(
        \z80_core/i_tv80_core/i_reg/n227 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[2][7] ), .B2(
        \z80_core/i_tv80_core/i_reg/n226 ), .Y(
        \z80_core/i_tv80_core/i_reg/n228 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U244  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[4][7] ), .A2(
        \z80_core/i_tv80_core/i_reg/n225 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[6][7] ), .B2(
        \z80_core/i_tv80_core/i_reg/n224 ), .Y(
        \z80_core/i_tv80_core/i_reg/n229 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U243  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[1][7] ), .A2(
        \z80_core/i_tv80_core/i_reg/n223 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[3][7] ), .B2(
        \z80_core/i_tv80_core/i_reg/n222 ), .Y(
        \z80_core/i_tv80_core/i_reg/n230 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U242  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[5][7] ), .A2(
        \z80_core/i_tv80_core/i_reg/n221 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[7][7] ), .B2(
        \z80_core/i_tv80_core/i_reg/n220 ), .Y(
        \z80_core/i_tv80_core/i_reg/n231 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U241  ( .A(
        \z80_core/i_tv80_core/i_reg/n219 ), .B(
        \z80_core/i_tv80_core/i_reg/n218 ), .C(
        \z80_core/i_tv80_core/i_reg/n217 ), .D(
        \z80_core/i_tv80_core/i_reg/n216 ), .Y(
        \z80_core/i_tv80_core/RegBusA [14]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U240  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[0][6] ), .A2(
        \z80_core/i_tv80_core/i_reg/n227 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[2][6] ), .B2(
        \z80_core/i_tv80_core/i_reg/n226 ), .Y(
        \z80_core/i_tv80_core/i_reg/n216 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U239  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[4][6] ), .A2(
        \z80_core/i_tv80_core/i_reg/n225 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[6][6] ), .B2(
        \z80_core/i_tv80_core/i_reg/n224 ), .Y(
        \z80_core/i_tv80_core/i_reg/n217 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U238  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[1][6] ), .A2(
        \z80_core/i_tv80_core/i_reg/n223 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[3][6] ), .B2(
        \z80_core/i_tv80_core/i_reg/n222 ), .Y(
        \z80_core/i_tv80_core/i_reg/n218 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U237  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[5][6] ), .A2(
        \z80_core/i_tv80_core/i_reg/n221 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[7][6] ), .B2(
        \z80_core/i_tv80_core/i_reg/n220 ), .Y(
        \z80_core/i_tv80_core/i_reg/n219 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U236  ( .A(
        \z80_core/i_tv80_core/i_reg/n215 ), .B(
        \z80_core/i_tv80_core/i_reg/n214 ), .C(
        \z80_core/i_tv80_core/i_reg/n213 ), .D(
        \z80_core/i_tv80_core/i_reg/n212 ), .Y(
        \z80_core/i_tv80_core/RegBusA [13]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U233  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[0][5] ), .A2(
        \z80_core/i_tv80_core/i_reg/n227 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[2][5] ), .B2(
        \z80_core/i_tv80_core/i_reg/n226 ), .Y(
        \z80_core/i_tv80_core/i_reg/n212 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U232  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[4][5] ), .A2(
        \z80_core/i_tv80_core/i_reg/n225 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[6][5] ), .B2(
        \z80_core/i_tv80_core/i_reg/n224 ), .Y(
        \z80_core/i_tv80_core/i_reg/n213 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U231  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[1][5] ), .A2(
        \z80_core/i_tv80_core/i_reg/n223 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[3][5] ), .B2(
        \z80_core/i_tv80_core/i_reg/n222 ), .Y(
        \z80_core/i_tv80_core/i_reg/n214 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U230  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[5][5] ), .A2(
        \z80_core/i_tv80_core/i_reg/n221 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[7][5] ), .B2(
        \z80_core/i_tv80_core/i_reg/n220 ), .Y(
        \z80_core/i_tv80_core/i_reg/n215 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U229  ( .A(
        \z80_core/i_tv80_core/i_reg/n211 ), .B(
        \z80_core/i_tv80_core/i_reg/n210 ), .C(
        \z80_core/i_tv80_core/i_reg/n209 ), .D(
        \z80_core/i_tv80_core/i_reg/n208 ), .Y(
        \z80_core/i_tv80_core/RegBusA [12]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U228  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[0][4] ), .A2(
        \z80_core/i_tv80_core/i_reg/n227 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[2][4] ), .B2(
        \z80_core/i_tv80_core/i_reg/n226 ), .Y(
        \z80_core/i_tv80_core/i_reg/n208 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U227  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[4][4] ), .A2(
        \z80_core/i_tv80_core/i_reg/n225 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[6][4] ), .B2(
        \z80_core/i_tv80_core/i_reg/n224 ), .Y(
        \z80_core/i_tv80_core/i_reg/n209 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U226  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[1][4] ), .A2(
        \z80_core/i_tv80_core/i_reg/n223 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[3][4] ), .B2(
        \z80_core/i_tv80_core/i_reg/n222 ), .Y(
        \z80_core/i_tv80_core/i_reg/n210 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U224  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[5][4] ), .A2(
        \z80_core/i_tv80_core/i_reg/n221 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[7][4] ), .B2(
        \z80_core/i_tv80_core/i_reg/n220 ), .Y(
        \z80_core/i_tv80_core/i_reg/n211 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U223  ( .A(
        \z80_core/i_tv80_core/i_reg/n207 ), .B(
        \z80_core/i_tv80_core/i_reg/n206 ), .C(
        \z80_core/i_tv80_core/i_reg/n205 ), .D(
        \z80_core/i_tv80_core/i_reg/n204 ), .Y(
        \z80_core/i_tv80_core/RegBusA [11]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U222  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[0][3] ), .A2(
        \z80_core/i_tv80_core/i_reg/n227 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[2][3] ), .B2(
        \z80_core/i_tv80_core/i_reg/n226 ), .Y(
        \z80_core/i_tv80_core/i_reg/n204 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U221  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[4][3] ), .A2(
        \z80_core/i_tv80_core/i_reg/n225 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[6][3] ), .B2(
        \z80_core/i_tv80_core/i_reg/n224 ), .Y(
        \z80_core/i_tv80_core/i_reg/n205 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U220  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[1][3] ), .A2(
        \z80_core/i_tv80_core/i_reg/n223 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[3][3] ), .B2(
        \z80_core/i_tv80_core/i_reg/n222 ), .Y(
        \z80_core/i_tv80_core/i_reg/n206 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U219  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[5][3] ), .A2(
        \z80_core/i_tv80_core/i_reg/n221 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[7][3] ), .B2(
        \z80_core/i_tv80_core/i_reg/n220 ), .Y(
        \z80_core/i_tv80_core/i_reg/n207 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U218  ( .A(
        \z80_core/i_tv80_core/i_reg/n203 ), .B(
        \z80_core/i_tv80_core/i_reg/n202 ), .C(
        \z80_core/i_tv80_core/i_reg/n201 ), .D(
        \z80_core/i_tv80_core/i_reg/n200 ), .Y(
        \z80_core/i_tv80_core/RegBusA [10]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U217  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[0][2] ), .A2(
        \z80_core/i_tv80_core/i_reg/n227 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[2][2] ), .B2(
        \z80_core/i_tv80_core/i_reg/n226 ), .Y(
        \z80_core/i_tv80_core/i_reg/n200 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U216  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[4][2] ), .A2(
        \z80_core/i_tv80_core/i_reg/n225 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[6][2] ), .B2(
        \z80_core/i_tv80_core/i_reg/n224 ), .Y(
        \z80_core/i_tv80_core/i_reg/n201 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U215  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[1][2] ), .A2(
        \z80_core/i_tv80_core/i_reg/n223 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[3][2] ), .B2(
        \z80_core/i_tv80_core/i_reg/n222 ), .Y(
        \z80_core/i_tv80_core/i_reg/n202 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U214  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[5][2] ), .A2(
        \z80_core/i_tv80_core/i_reg/n221 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[7][2] ), .B2(
        \z80_core/i_tv80_core/i_reg/n220 ), .Y(
        \z80_core/i_tv80_core/i_reg/n203 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U213  ( .A(
        \z80_core/i_tv80_core/i_reg/n199 ), .B(
        \z80_core/i_tv80_core/i_reg/n198 ), .C(
        \z80_core/i_tv80_core/i_reg/n197 ), .D(
        \z80_core/i_tv80_core/i_reg/n196 ), .Y(
        \z80_core/i_tv80_core/RegBusA [9]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U212  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[0][1] ), .A2(
        \z80_core/i_tv80_core/i_reg/n227 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[2][1] ), .B2(
        \z80_core/i_tv80_core/i_reg/n226 ), .Y(
        \z80_core/i_tv80_core/i_reg/n196 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U211  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[4][1] ), .A2(
        \z80_core/i_tv80_core/i_reg/n225 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[6][1] ), .B2(
        \z80_core/i_tv80_core/i_reg/n224 ), .Y(
        \z80_core/i_tv80_core/i_reg/n197 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U210  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[1][1] ), .A2(
        \z80_core/i_tv80_core/i_reg/n223 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[3][1] ), .B2(
        \z80_core/i_tv80_core/i_reg/n222 ), .Y(
        \z80_core/i_tv80_core/i_reg/n198 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U209  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[5][1] ), .A2(
        \z80_core/i_tv80_core/i_reg/n221 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[7][1] ), .B2(
        \z80_core/i_tv80_core/i_reg/n220 ), .Y(
        \z80_core/i_tv80_core/i_reg/n199 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U208  ( .A(
        \z80_core/i_tv80_core/i_reg/n195 ), .B(
        \z80_core/i_tv80_core/i_reg/n194 ), .C(
        \z80_core/i_tv80_core/i_reg/n193 ), .D(
        \z80_core/i_tv80_core/i_reg/n192 ), .Y(
        \z80_core/i_tv80_core/RegBusA [8]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U207  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[0][0] ), .A2(
        \z80_core/i_tv80_core/i_reg/n227 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[2][0] ), .B2(
        \z80_core/i_tv80_core/i_reg/n226 ), .Y(
        \z80_core/i_tv80_core/i_reg/n192 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U206  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[4][0] ), .A2(
        \z80_core/i_tv80_core/i_reg/n225 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[6][0] ), .B2(
        \z80_core/i_tv80_core/i_reg/n224 ), .Y(
        \z80_core/i_tv80_core/i_reg/n193 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U205  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[1][0] ), .A2(
        \z80_core/i_tv80_core/i_reg/n223 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[3][0] ), .B2(
        \z80_core/i_tv80_core/i_reg/n222 ), .Y(
        \z80_core/i_tv80_core/i_reg/n194 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U204  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsH[5][0] ), .A2(
        \z80_core/i_tv80_core/i_reg/n221 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[7][0] ), .B2(
        \z80_core/i_tv80_core/i_reg/n220 ), .Y(
        \z80_core/i_tv80_core/i_reg/n195 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U203  ( .A(
        \z80_core/i_tv80_core/i_reg/n191 ), .B(
        \z80_core/i_tv80_core/i_reg/n190 ), .C(
        \z80_core/i_tv80_core/i_reg/n189 ), .D(
        \z80_core/i_tv80_core/i_reg/n188 ), .Y(
        \z80_core/i_tv80_core/RegBusA [7]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U202  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[0][7] ), .A2(
        \z80_core/i_tv80_core/i_reg/n227 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[2][7] ), .B2(
        \z80_core/i_tv80_core/i_reg/n226 ), .Y(
        \z80_core/i_tv80_core/i_reg/n188 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U201  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[4][7] ), .A2(
        \z80_core/i_tv80_core/i_reg/n225 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[6][7] ), .B2(
        \z80_core/i_tv80_core/i_reg/n224 ), .Y(
        \z80_core/i_tv80_core/i_reg/n189 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U200  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[1][7] ), .A2(
        \z80_core/i_tv80_core/i_reg/n223 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[3][7] ), .B2(
        \z80_core/i_tv80_core/i_reg/n222 ), .Y(
        \z80_core/i_tv80_core/i_reg/n190 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U199  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[5][7] ), .A2(
        \z80_core/i_tv80_core/i_reg/n221 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[7][7] ), .B2(
        \z80_core/i_tv80_core/i_reg/n220 ), .Y(
        \z80_core/i_tv80_core/i_reg/n191 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U198  ( .A(
        \z80_core/i_tv80_core/i_reg/n187 ), .B(
        \z80_core/i_tv80_core/i_reg/n186 ), .C(
        \z80_core/i_tv80_core/i_reg/n185 ), .D(
        \z80_core/i_tv80_core/i_reg/n184 ), .Y(
        \z80_core/i_tv80_core/RegBusA [6]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U197  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[0][6] ), .A2(
        \z80_core/i_tv80_core/i_reg/n227 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[2][6] ), .B2(
        \z80_core/i_tv80_core/i_reg/n226 ), .Y(
        \z80_core/i_tv80_core/i_reg/n184 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U196  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[4][6] ), .A2(
        \z80_core/i_tv80_core/i_reg/n225 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[6][6] ), .B2(
        \z80_core/i_tv80_core/i_reg/n224 ), .Y(
        \z80_core/i_tv80_core/i_reg/n185 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U195  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[1][6] ), .A2(
        \z80_core/i_tv80_core/i_reg/n223 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[3][6] ), .B2(
        \z80_core/i_tv80_core/i_reg/n222 ), .Y(
        \z80_core/i_tv80_core/i_reg/n186 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U194  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[5][6] ), .A2(
        \z80_core/i_tv80_core/i_reg/n221 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[7][6] ), .B2(
        \z80_core/i_tv80_core/i_reg/n220 ), .Y(
        \z80_core/i_tv80_core/i_reg/n187 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U193  ( .A(
        \z80_core/i_tv80_core/i_reg/n183 ), .B(
        \z80_core/i_tv80_core/i_reg/n182 ), .C(
        \z80_core/i_tv80_core/i_reg/n181 ), .D(
        \z80_core/i_tv80_core/i_reg/n180 ), .Y(
        \z80_core/i_tv80_core/RegBusA [5]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U192  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[0][5] ), .A2(
        \z80_core/i_tv80_core/i_reg/n227 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[2][5] ), .B2(
        \z80_core/i_tv80_core/i_reg/n226 ), .Y(
        \z80_core/i_tv80_core/i_reg/n180 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U191  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[4][5] ), .A2(
        \z80_core/i_tv80_core/i_reg/n225 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[6][5] ), .B2(
        \z80_core/i_tv80_core/i_reg/n224 ), .Y(
        \z80_core/i_tv80_core/i_reg/n181 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U190  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[1][5] ), .A2(
        \z80_core/i_tv80_core/i_reg/n223 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[3][5] ), .B2(
        \z80_core/i_tv80_core/i_reg/n222 ), .Y(
        \z80_core/i_tv80_core/i_reg/n182 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U189  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[5][5] ), .A2(
        \z80_core/i_tv80_core/i_reg/n221 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[7][5] ), .B2(
        \z80_core/i_tv80_core/i_reg/n220 ), .Y(
        \z80_core/i_tv80_core/i_reg/n183 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U188  ( .A(
        \z80_core/i_tv80_core/i_reg/n179 ), .B(
        \z80_core/i_tv80_core/i_reg/n178 ), .C(
        \z80_core/i_tv80_core/i_reg/n177 ), .D(
        \z80_core/i_tv80_core/i_reg/n176 ), .Y(
        \z80_core/i_tv80_core/RegBusA [4]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U187  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[0][4] ), .A2(
        \z80_core/i_tv80_core/i_reg/n227 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[2][4] ), .B2(
        \z80_core/i_tv80_core/i_reg/n226 ), .Y(
        \z80_core/i_tv80_core/i_reg/n176 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U186  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[4][4] ), .A2(
        \z80_core/i_tv80_core/i_reg/n225 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[6][4] ), .B2(
        \z80_core/i_tv80_core/i_reg/n224 ), .Y(
        \z80_core/i_tv80_core/i_reg/n177 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U185  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[1][4] ), .A2(
        \z80_core/i_tv80_core/i_reg/n223 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[3][4] ), .B2(
        \z80_core/i_tv80_core/i_reg/n222 ), .Y(
        \z80_core/i_tv80_core/i_reg/n178 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U184  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[5][4] ), .A2(
        \z80_core/i_tv80_core/i_reg/n221 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[7][4] ), .B2(
        \z80_core/i_tv80_core/i_reg/n220 ), .Y(
        \z80_core/i_tv80_core/i_reg/n179 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U183  ( .A(
        \z80_core/i_tv80_core/i_reg/n175 ), .B(
        \z80_core/i_tv80_core/i_reg/n174 ), .C(
        \z80_core/i_tv80_core/i_reg/n147 ), .D(
        \z80_core/i_tv80_core/i_reg/n146 ), .Y(
        \z80_core/i_tv80_core/RegBusA [3]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U182  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[0][3] ), .A2(
        \z80_core/i_tv80_core/i_reg/n227 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[2][3] ), .B2(
        \z80_core/i_tv80_core/i_reg/n226 ), .Y(
        \z80_core/i_tv80_core/i_reg/n146 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U181  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[4][3] ), .A2(
        \z80_core/i_tv80_core/i_reg/n225 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[6][3] ), .B2(
        \z80_core/i_tv80_core/i_reg/n224 ), .Y(
        \z80_core/i_tv80_core/i_reg/n147 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U180  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[1][3] ), .A2(
        \z80_core/i_tv80_core/i_reg/n223 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[3][3] ), .B2(
        \z80_core/i_tv80_core/i_reg/n222 ), .Y(
        \z80_core/i_tv80_core/i_reg/n174 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U179  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[5][3] ), .A2(
        \z80_core/i_tv80_core/i_reg/n221 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[7][3] ), .B2(
        \z80_core/i_tv80_core/i_reg/n220 ), .Y(
        \z80_core/i_tv80_core/i_reg/n175 ) );
  NAND4xp25_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U178  ( .A(
        \z80_core/i_tv80_core/i_reg/n145 ), .B(
        \z80_core/i_tv80_core/i_reg/n144 ), .C(
        \z80_core/i_tv80_core/i_reg/n143 ), .D(
        \z80_core/i_tv80_core/i_reg/n142 ), .Y(
        \z80_core/i_tv80_core/RegBusA [2]) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U177  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[0][2] ), .A2(
        \z80_core/i_tv80_core/i_reg/n227 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[2][2] ), .B2(
        \z80_core/i_tv80_core/i_reg/n226 ), .Y(
        \z80_core/i_tv80_core/i_reg/n142 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U176  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[4][2] ), .A2(
        \z80_core/i_tv80_core/i_reg/n225 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[6][2] ), .B2(
        \z80_core/i_tv80_core/i_reg/n224 ), .Y(
        \z80_core/i_tv80_core/i_reg/n143 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U175  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[1][2] ), .A2(
        \z80_core/i_tv80_core/i_reg/n223 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[3][2] ), .B2(
        \z80_core/i_tv80_core/i_reg/n222 ), .Y(
        \z80_core/i_tv80_core/i_reg/n144 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U174  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[5][2] ), .A2(
        \z80_core/i_tv80_core/i_reg/n221 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[7][2] ), .B2(
        \z80_core/i_tv80_core/i_reg/n220 ), .Y(
        \z80_core/i_tv80_core/i_reg/n145 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U173  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[0][1] ), .A2(
        \z80_core/i_tv80_core/i_reg/n227 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[2][1] ), .B2(
        \z80_core/i_tv80_core/i_reg/n226 ), .Y(
        \z80_core/i_tv80_core/i_reg/n138 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U172  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[5][1] ), .A2(
        \z80_core/i_tv80_core/i_reg/n221 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[7][1] ), .B2(
        \z80_core/i_tv80_core/i_reg/n220 ), .Y(
        \z80_core/i_tv80_core/i_reg/n141 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U171  ( .A(
        \z80_core/i_tv80_core/i_reg/n133 ), .B(
        \z80_core/i_tv80_core/i_reg/n234 ), .Y(
        \z80_core/i_tv80_core/i_reg/n226 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U170  ( .A(
        \z80_core/i_tv80_core/i_reg/n132 ), .B(
        \z80_core/i_tv80_core/i_reg/n234 ), .Y(
        \z80_core/i_tv80_core/i_reg/n227 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U169  ( .A(
        \z80_core/i_tv80_core/i_reg/n131 ), .B(
        \z80_core/i_tv80_core/i_reg/n234 ), .Y(
        \z80_core/i_tv80_core/i_reg/n224 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U168  ( .A(
        \z80_core/i_tv80_core/i_reg/n130 ), .B(
        \z80_core/i_tv80_core/i_reg/n234 ), .Y(
        \z80_core/i_tv80_core/i_reg/n225 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U167  ( .A(
        \z80_core/i_tv80_core/i_reg/n232 ), .B(
        \z80_core/i_tv80_core/RegAddrA [2]), .Y(
        \z80_core/i_tv80_core/i_reg/n133 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U166  ( .A(
        \z80_core/i_tv80_core/i_reg/n233 ), .B(
        \z80_core/i_tv80_core/i_reg/n232 ), .Y(
        \z80_core/i_tv80_core/i_reg/n131 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U165  ( .A(
        \z80_core/i_tv80_core/i_reg/n233 ), .B(
        \z80_core/i_tv80_core/RegAddrA [1]), .Y(
        \z80_core/i_tv80_core/i_reg/n130 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U164  ( .A(
        \z80_core/i_tv80_core/i_reg/n316 ), .B(
        \z80_core/i_tv80_core/RegAddrC [0]), .Y(
        \z80_core/i_tv80_core/i_reg/n381 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U163  ( .A(
        \z80_core/i_tv80_core/RegAddrC [0]), .B(
        \z80_core/i_tv80_core/i_reg/n315 ), .Y(
        \z80_core/i_tv80_core/i_reg/n378 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U162  ( .A(
        \z80_core/i_tv80_core/i_reg/n317 ), .B(
        \z80_core/i_tv80_core/RegAddrC [0]), .Y(
        \z80_core/i_tv80_core/i_reg/n380 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U161  ( .A(
        \z80_core/i_tv80_core/i_reg/n314 ), .B(
        \z80_core/i_tv80_core/RegAddrC [0]), .Y(
        \z80_core/i_tv80_core/i_reg/n379 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U160  ( .A(
        \z80_core/i_tv80_core/i_reg/n237 ), .B(
        \z80_core/i_tv80_core/RegAddrB [0]), .Y(
        \z80_core/i_tv80_core/i_reg/n302 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U159  ( .A(
        \z80_core/i_tv80_core/i_reg/n238 ), .B(
        \z80_core/i_tv80_core/RegAddrB [0]), .Y(
        \z80_core/i_tv80_core/i_reg/n301 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U158  ( .A(
        \z80_core/i_tv80_core/RegAddrB [0]), .B(
        \z80_core/i_tv80_core/i_reg/n236 ), .Y(
        \z80_core/i_tv80_core/i_reg/n299 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U157  ( .A(
        \z80_core/i_tv80_core/i_reg/n235 ), .B(
        \z80_core/i_tv80_core/RegAddrB [0]), .Y(
        \z80_core/i_tv80_core/i_reg/n300 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U156  ( .A(
        \z80_core/i_tv80_core/RegAddrA [2]), .Y(
        \z80_core/i_tv80_core/i_reg/n233 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U155  ( .A(
        \z80_core/i_tv80_core/i_reg/n164 ), .B(
        \z80_core/i_tv80_core/i_reg/n154 ), .Y(
        \z80_core/i_tv80_core/i_reg/n167 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U154  ( .A(
        \z80_core/i_tv80_core/i_reg/n164 ), .B(
        \z80_core/i_tv80_core/i_reg/n149 ), .Y(
        \z80_core/i_tv80_core/i_reg/n163 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U153  ( .A(
        \z80_core/i_tv80_core/i_reg/n154 ), .B(
        \z80_core/i_tv80_core/i_reg/n150 ), .Y(
        \z80_core/i_tv80_core/i_reg/n153 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U152  ( .A(
        \z80_core/i_tv80_core/i_reg/n233 ), .B(
        \z80_core/i_tv80_core/i_reg/n393 ), .Y(
        \z80_core/i_tv80_core/i_reg/n154 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U151  ( .A(
        \z80_core/i_tv80_core/i_reg/n149 ), .B(
        \z80_core/i_tv80_core/i_reg/n150 ), .Y(
        \z80_core/i_tv80_core/i_reg/n148 ) );
  NOR2xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U150  ( .A(
        \z80_core/i_tv80_core/i_reg/n233 ), .B(
        \z80_core/i_tv80_core/i_reg/n411 ), .Y(
        \z80_core/i_tv80_core/i_reg/n149 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U149  ( .A(
        \z80_core/i_tv80_core/i_reg/n166 ), .B(
        \z80_core/i_tv80_core/i_reg/n157 ), .Y(
        \z80_core/i_tv80_core/i_reg/n170 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U148  ( .A(
        \z80_core/i_tv80_core/i_reg/n164 ), .B(
        \z80_core/i_tv80_core/i_reg/n157 ), .Y(
        \z80_core/i_tv80_core/i_reg/n169 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U147  ( .A(
        \z80_core/i_tv80_core/i_reg/n157 ), .B(
        \z80_core/i_tv80_core/i_reg/n152 ), .Y(
        \z80_core/i_tv80_core/i_reg/n158 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U146  ( .A(
        \z80_core/i_tv80_core/i_reg/n157 ), .B(
        \z80_core/i_tv80_core/i_reg/n150 ), .Y(
        \z80_core/i_tv80_core/i_reg/n156 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U145  ( .A(
        \z80_core/i_tv80_core/i_reg/n166 ), .B(
        \z80_core/i_tv80_core/i_reg/n160 ), .Y(
        \z80_core/i_tv80_core/i_reg/n173 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U144  ( .A(
        \z80_core/i_tv80_core/i_reg/n164 ), .B(
        \z80_core/i_tv80_core/i_reg/n160 ), .Y(
        \z80_core/i_tv80_core/i_reg/n171 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U143  ( .A(
        \z80_core/i_tv80_core/i_reg/n160 ), .B(
        \z80_core/i_tv80_core/i_reg/n152 ), .Y(
        \z80_core/i_tv80_core/i_reg/n162 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U142  ( .A(
        \z80_core/i_tv80_core/i_reg/n160 ), .B(
        \z80_core/i_tv80_core/i_reg/n150 ), .Y(
        \z80_core/i_tv80_core/i_reg/n159 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U141  ( .A(
        \z80_core/i_tv80_core/i_reg/n166 ), .B(
        \z80_core/i_tv80_core/i_reg/n154 ), .Y(
        \z80_core/i_tv80_core/i_reg/n168 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U140  ( .A(
        \z80_core/i_tv80_core/i_reg/n166 ), .B(
        \z80_core/i_tv80_core/i_reg/n149 ), .Y(
        \z80_core/i_tv80_core/i_reg/n165 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U139  ( .A(
        \z80_core/i_tv80_core/i_reg/n152 ), .B(
        \z80_core/i_tv80_core/i_reg/n149 ), .Y(
        \z80_core/i_tv80_core/i_reg/n151 ) );
  NAND2xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U138  ( .A(
        \z80_core/i_tv80_core/i_reg/n154 ), .B(
        \z80_core/i_tv80_core/i_reg/n152 ), .Y(
        \z80_core/i_tv80_core/i_reg/n155 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U137  ( .A1(
        \z80_core/i_tv80_core/i_reg/n397 ), .A2(
        \z80_core/i_tv80_core/RegDIH [1]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[4][1] ), .B2(
        \z80_core/i_tv80_core/i_reg/n155 ), .Y(
        \z80_core/i_tv80_core/i_reg/n129 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U136  ( .A1(
        \z80_core/i_tv80_core/i_reg/n401 ), .A2(
        \z80_core/i_tv80_core/RegDIH [1]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[5][1] ), .B2(
        \z80_core/i_tv80_core/i_reg/n153 ), .Y(
        \z80_core/i_tv80_core/i_reg/n128 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U135  ( .A1(
        \z80_core/i_tv80_core/i_reg/n395 ), .A2(
        \z80_core/i_tv80_core/RegDIH [1]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[0][1] ), .B2(
        \z80_core/i_tv80_core/i_reg/n162 ), .Y(
        \z80_core/i_tv80_core/i_reg/n127 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U134  ( .A1(
        \z80_core/i_tv80_core/i_reg/n399 ), .A2(
        \z80_core/i_tv80_core/RegDIH [1]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[1][1] ), .B2(
        \z80_core/i_tv80_core/i_reg/n159 ), .Y(
        \z80_core/i_tv80_core/i_reg/n126 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U133  ( .A1(
        \z80_core/i_tv80_core/i_reg/n396 ), .A2(
        \z80_core/i_tv80_core/RegDIH [1]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[2][1] ), .B2(
        \z80_core/i_tv80_core/i_reg/n158 ), .Y(
        \z80_core/i_tv80_core/i_reg/n125 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U132  ( .A1(
        \z80_core/i_tv80_core/i_reg/n400 ), .A2(
        \z80_core/i_tv80_core/RegDIH [1]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[3][1] ), .B2(
        \z80_core/i_tv80_core/i_reg/n156 ), .Y(
        \z80_core/i_tv80_core/i_reg/n124 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U131  ( .A1(
        \z80_core/i_tv80_core/i_reg/n398 ), .A2(
        \z80_core/i_tv80_core/RegDIH [1]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[6][1] ), .B2(
        \z80_core/i_tv80_core/i_reg/n151 ), .Y(
        \z80_core/i_tv80_core/i_reg/n123 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U130  ( .A1(
        \z80_core/i_tv80_core/RegDIH [1]), .A2(
        \z80_core/i_tv80_core/i_reg/n402 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[7][1] ), .B2(
        \z80_core/i_tv80_core/i_reg/n148 ), .Y(
        \z80_core/i_tv80_core/i_reg/n122 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U129  ( .A1(
        \z80_core/i_tv80_core/i_reg/n397 ), .A2(
        \z80_core/i_tv80_core/RegDIH [2]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[4][2] ), .B2(
        \z80_core/i_tv80_core/i_reg/n155 ), .Y(
        \z80_core/i_tv80_core/i_reg/n121 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U128  ( .A1(
        \z80_core/i_tv80_core/i_reg/n401 ), .A2(
        \z80_core/i_tv80_core/RegDIH [2]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[5][2] ), .B2(
        \z80_core/i_tv80_core/i_reg/n153 ), .Y(
        \z80_core/i_tv80_core/i_reg/n120 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U127  ( .A1(
        \z80_core/i_tv80_core/i_reg/n395 ), .A2(
        \z80_core/i_tv80_core/RegDIH [2]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[0][2] ), .B2(
        \z80_core/i_tv80_core/i_reg/n162 ), .Y(
        \z80_core/i_tv80_core/i_reg/n119 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U126  ( .A1(
        \z80_core/i_tv80_core/i_reg/n399 ), .A2(
        \z80_core/i_tv80_core/RegDIH [2]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[1][2] ), .B2(
        \z80_core/i_tv80_core/i_reg/n159 ), .Y(
        \z80_core/i_tv80_core/i_reg/n118 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U125  ( .A1(
        \z80_core/i_tv80_core/i_reg/n396 ), .A2(
        \z80_core/i_tv80_core/RegDIH [2]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[2][2] ), .B2(
        \z80_core/i_tv80_core/i_reg/n158 ), .Y(
        \z80_core/i_tv80_core/i_reg/n117 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U124  ( .A1(
        \z80_core/i_tv80_core/i_reg/n400 ), .A2(
        \z80_core/i_tv80_core/RegDIH [2]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[3][2] ), .B2(
        \z80_core/i_tv80_core/i_reg/n156 ), .Y(
        \z80_core/i_tv80_core/i_reg/n116 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U123  ( .A1(
        \z80_core/i_tv80_core/i_reg/n398 ), .A2(
        \z80_core/i_tv80_core/RegDIH [2]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[6][2] ), .B2(
        \z80_core/i_tv80_core/i_reg/n151 ), .Y(
        \z80_core/i_tv80_core/i_reg/n115 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U122  ( .A1(
        \z80_core/i_tv80_core/RegDIH [2]), .A2(
        \z80_core/i_tv80_core/i_reg/n402 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[7][2] ), .B2(
        \z80_core/i_tv80_core/i_reg/n148 ), .Y(
        \z80_core/i_tv80_core/i_reg/n114 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U121  ( .A1(
        \z80_core/i_tv80_core/i_reg/n397 ), .A2(
        \z80_core/i_tv80_core/RegDIH [3]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[4][3] ), .B2(
        \z80_core/i_tv80_core/i_reg/n155 ), .Y(
        \z80_core/i_tv80_core/i_reg/n113 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U120  ( .A1(
        \z80_core/i_tv80_core/i_reg/n401 ), .A2(
        \z80_core/i_tv80_core/RegDIH [3]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[5][3] ), .B2(
        \z80_core/i_tv80_core/i_reg/n153 ), .Y(
        \z80_core/i_tv80_core/i_reg/n112 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U119  ( .A1(
        \z80_core/i_tv80_core/i_reg/n395 ), .A2(
        \z80_core/i_tv80_core/RegDIH [3]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[0][3] ), .B2(
        \z80_core/i_tv80_core/i_reg/n162 ), .Y(
        \z80_core/i_tv80_core/i_reg/n111 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U118  ( .A1(
        \z80_core/i_tv80_core/i_reg/n399 ), .A2(
        \z80_core/i_tv80_core/RegDIH [3]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[1][3] ), .B2(
        \z80_core/i_tv80_core/i_reg/n159 ), .Y(
        \z80_core/i_tv80_core/i_reg/n110 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U117  ( .A1(
        \z80_core/i_tv80_core/i_reg/n396 ), .A2(
        \z80_core/i_tv80_core/RegDIH [3]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[2][3] ), .B2(
        \z80_core/i_tv80_core/i_reg/n158 ), .Y(
        \z80_core/i_tv80_core/i_reg/n109 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U116  ( .A1(
        \z80_core/i_tv80_core/i_reg/n400 ), .A2(
        \z80_core/i_tv80_core/RegDIH [3]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[3][3] ), .B2(
        \z80_core/i_tv80_core/i_reg/n156 ), .Y(
        \z80_core/i_tv80_core/i_reg/n108 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U115  ( .A1(
        \z80_core/i_tv80_core/i_reg/n398 ), .A2(
        \z80_core/i_tv80_core/RegDIH [3]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[6][3] ), .B2(
        \z80_core/i_tv80_core/i_reg/n151 ), .Y(
        \z80_core/i_tv80_core/i_reg/n107 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U114  ( .A1(
        \z80_core/i_tv80_core/RegDIH [3]), .A2(
        \z80_core/i_tv80_core/i_reg/n402 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[7][3] ), .B2(
        \z80_core/i_tv80_core/i_reg/n148 ), .Y(
        \z80_core/i_tv80_core/i_reg/n106 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U113  ( .A1(
        \z80_core/i_tv80_core/i_reg/n397 ), .A2(
        \z80_core/i_tv80_core/RegDIH [4]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[4][4] ), .B2(
        \z80_core/i_tv80_core/i_reg/n155 ), .Y(
        \z80_core/i_tv80_core/i_reg/n105 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U112  ( .A1(
        \z80_core/i_tv80_core/i_reg/n401 ), .A2(
        \z80_core/i_tv80_core/RegDIH [4]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[5][4] ), .B2(
        \z80_core/i_tv80_core/i_reg/n153 ), .Y(
        \z80_core/i_tv80_core/i_reg/n104 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U111  ( .A1(
        \z80_core/i_tv80_core/i_reg/n395 ), .A2(
        \z80_core/i_tv80_core/RegDIH [4]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[0][4] ), .B2(
        \z80_core/i_tv80_core/i_reg/n162 ), .Y(
        \z80_core/i_tv80_core/i_reg/n103 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U110  ( .A1(
        \z80_core/i_tv80_core/i_reg/n399 ), .A2(
        \z80_core/i_tv80_core/RegDIH [4]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[1][4] ), .B2(
        \z80_core/i_tv80_core/i_reg/n159 ), .Y(
        \z80_core/i_tv80_core/i_reg/n102 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U109  ( .A1(
        \z80_core/i_tv80_core/i_reg/n396 ), .A2(
        \z80_core/i_tv80_core/RegDIH [4]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[2][4] ), .B2(
        \z80_core/i_tv80_core/i_reg/n158 ), .Y(
        \z80_core/i_tv80_core/i_reg/n101 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U108  ( .A1(
        \z80_core/i_tv80_core/i_reg/n400 ), .A2(
        \z80_core/i_tv80_core/RegDIH [4]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[3][4] ), .B2(
        \z80_core/i_tv80_core/i_reg/n156 ), .Y(
        \z80_core/i_tv80_core/i_reg/n100 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U107  ( .A1(
        \z80_core/i_tv80_core/i_reg/n398 ), .A2(
        \z80_core/i_tv80_core/RegDIH [4]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[6][4] ), .B2(
        \z80_core/i_tv80_core/i_reg/n151 ), .Y(
        \z80_core/i_tv80_core/i_reg/n99 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U106  ( .A1(
        \z80_core/i_tv80_core/RegDIH [4]), .A2(
        \z80_core/i_tv80_core/i_reg/n402 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[7][4] ), .B2(
        \z80_core/i_tv80_core/i_reg/n148 ), .Y(
        \z80_core/i_tv80_core/i_reg/n98 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U105  ( .A1(
        \z80_core/i_tv80_core/i_reg/n397 ), .A2(
        \z80_core/i_tv80_core/RegDIH [5]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[4][5] ), .B2(
        \z80_core/i_tv80_core/i_reg/n155 ), .Y(
        \z80_core/i_tv80_core/i_reg/n97 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U104  ( .A1(
        \z80_core/i_tv80_core/i_reg/n401 ), .A2(
        \z80_core/i_tv80_core/RegDIH [5]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[5][5] ), .B2(
        \z80_core/i_tv80_core/i_reg/n153 ), .Y(
        \z80_core/i_tv80_core/i_reg/n96 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U103  ( .A1(
        \z80_core/i_tv80_core/i_reg/n395 ), .A2(
        \z80_core/i_tv80_core/RegDIH [5]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[0][5] ), .B2(
        \z80_core/i_tv80_core/i_reg/n162 ), .Y(
        \z80_core/i_tv80_core/i_reg/n95 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U102  ( .A1(
        \z80_core/i_tv80_core/i_reg/n399 ), .A2(
        \z80_core/i_tv80_core/RegDIH [5]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[1][5] ), .B2(
        \z80_core/i_tv80_core/i_reg/n159 ), .Y(
        \z80_core/i_tv80_core/i_reg/n94 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U101  ( .A1(
        \z80_core/i_tv80_core/i_reg/n396 ), .A2(
        \z80_core/i_tv80_core/RegDIH [5]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[2][5] ), .B2(
        \z80_core/i_tv80_core/i_reg/n158 ), .Y(
        \z80_core/i_tv80_core/i_reg/n93 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U100  ( .A1(
        \z80_core/i_tv80_core/i_reg/n400 ), .A2(
        \z80_core/i_tv80_core/RegDIH [5]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[3][5] ), .B2(
        \z80_core/i_tv80_core/i_reg/n156 ), .Y(
        \z80_core/i_tv80_core/i_reg/n92 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U99  ( .A1(
        \z80_core/i_tv80_core/i_reg/n398 ), .A2(
        \z80_core/i_tv80_core/RegDIH [5]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[6][5] ), .B2(
        \z80_core/i_tv80_core/i_reg/n151 ), .Y(
        \z80_core/i_tv80_core/i_reg/n91 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U98  ( .A1(
        \z80_core/i_tv80_core/RegDIH [5]), .A2(
        \z80_core/i_tv80_core/i_reg/n402 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[7][5] ), .B2(
        \z80_core/i_tv80_core/i_reg/n148 ), .Y(
        \z80_core/i_tv80_core/i_reg/n90 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U97  ( .A1(
        \z80_core/i_tv80_core/i_reg/n397 ), .A2(
        \z80_core/i_tv80_core/RegDIH [6]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[4][6] ), .B2(
        \z80_core/i_tv80_core/i_reg/n155 ), .Y(
        \z80_core/i_tv80_core/i_reg/n89 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U96  ( .A1(
        \z80_core/i_tv80_core/i_reg/n401 ), .A2(
        \z80_core/i_tv80_core/RegDIH [6]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[5][6] ), .B2(
        \z80_core/i_tv80_core/i_reg/n153 ), .Y(
        \z80_core/i_tv80_core/i_reg/n88 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U95  ( .A1(
        \z80_core/i_tv80_core/i_reg/n395 ), .A2(
        \z80_core/i_tv80_core/RegDIH [6]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[0][6] ), .B2(
        \z80_core/i_tv80_core/i_reg/n162 ), .Y(
        \z80_core/i_tv80_core/i_reg/n87 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U94  ( .A1(
        \z80_core/i_tv80_core/i_reg/n399 ), .A2(
        \z80_core/i_tv80_core/RegDIH [6]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[1][6] ), .B2(
        \z80_core/i_tv80_core/i_reg/n159 ), .Y(
        \z80_core/i_tv80_core/i_reg/n86 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U93  ( .A1(
        \z80_core/i_tv80_core/i_reg/n396 ), .A2(
        \z80_core/i_tv80_core/RegDIH [6]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[2][6] ), .B2(
        \z80_core/i_tv80_core/i_reg/n158 ), .Y(
        \z80_core/i_tv80_core/i_reg/n85 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U92  ( .A1(
        \z80_core/i_tv80_core/i_reg/n400 ), .A2(
        \z80_core/i_tv80_core/RegDIH [6]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[3][6] ), .B2(
        \z80_core/i_tv80_core/i_reg/n156 ), .Y(
        \z80_core/i_tv80_core/i_reg/n84 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U91  ( .A1(
        \z80_core/i_tv80_core/i_reg/n398 ), .A2(
        \z80_core/i_tv80_core/RegDIH [6]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[6][6] ), .B2(
        \z80_core/i_tv80_core/i_reg/n151 ), .Y(
        \z80_core/i_tv80_core/i_reg/n83 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U90  ( .A1(
        \z80_core/i_tv80_core/RegDIH [6]), .A2(
        \z80_core/i_tv80_core/i_reg/n402 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[7][6] ), .B2(
        \z80_core/i_tv80_core/i_reg/n148 ), .Y(
        \z80_core/i_tv80_core/i_reg/n82 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U89  ( .A1(
        \z80_core/i_tv80_core/i_reg/n397 ), .A2(
        \z80_core/i_tv80_core/RegDIH [7]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[4][7] ), .B2(
        \z80_core/i_tv80_core/i_reg/n155 ), .Y(
        \z80_core/i_tv80_core/i_reg/n81 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U88  ( .A1(
        \z80_core/i_tv80_core/i_reg/n401 ), .A2(
        \z80_core/i_tv80_core/RegDIH [7]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[5][7] ), .B2(
        \z80_core/i_tv80_core/i_reg/n153 ), .Y(
        \z80_core/i_tv80_core/i_reg/n80 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U87  ( .A1(
        \z80_core/i_tv80_core/i_reg/n395 ), .A2(
        \z80_core/i_tv80_core/RegDIH [7]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[0][7] ), .B2(
        \z80_core/i_tv80_core/i_reg/n162 ), .Y(
        \z80_core/i_tv80_core/i_reg/n79 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U86  ( .A1(
        \z80_core/i_tv80_core/i_reg/n399 ), .A2(
        \z80_core/i_tv80_core/RegDIH [7]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[1][7] ), .B2(
        \z80_core/i_tv80_core/i_reg/n159 ), .Y(
        \z80_core/i_tv80_core/i_reg/n78 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U85  ( .A1(
        \z80_core/i_tv80_core/i_reg/n396 ), .A2(
        \z80_core/i_tv80_core/RegDIH [7]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[2][7] ), .B2(
        \z80_core/i_tv80_core/i_reg/n158 ), .Y(
        \z80_core/i_tv80_core/i_reg/n77 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U84  ( .A1(
        \z80_core/i_tv80_core/i_reg/n400 ), .A2(
        \z80_core/i_tv80_core/RegDIH [7]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[3][7] ), .B2(
        \z80_core/i_tv80_core/i_reg/n156 ), .Y(
        \z80_core/i_tv80_core/i_reg/n76 ) );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U83  ( .A1(
        \z80_core/i_tv80_core/i_reg/n402 ), .A2(
        \z80_core/i_tv80_core/RegDIH [7]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[7][7] ), .B2(
        \z80_core/i_tv80_core/i_reg/n148 ), .Y(
        \z80_core/i_tv80_core/i_reg/n75 ) );
  BUFx3_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U82  ( .A(
        \z80_core/i_tv80_core/RegAddrA [0]), .Y(
        \z80_core/i_tv80_core/i_reg/n394 ) );
  NAND3x1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U81  ( .A(
        \z80_core/i_tv80_core/i_reg/n1 ), .B(\z80_core/i_tv80_core/i_reg/n139 ), .C(\z80_core/i_tv80_core/i_reg/n141 ), .Y(\z80_core/i_tv80_core/RegBusA [1])
         );
  AOI22xp33_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U80  ( .A1(
        \z80_core/i_tv80_core/i_reg/n398 ), .A2(
        \z80_core/i_tv80_core/RegDIH [7]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[6][7] ), .B2(
        \z80_core/i_tv80_core/i_reg/n151 ), .Y(
        \z80_core/i_tv80_core/i_reg/n74 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U79  ( .A1(
        \z80_core/i_tv80_core/i_reg/n403 ), .A2(
        \z80_core/i_tv80_core/RegDIL [0]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[0][0] ), .B2(
        \z80_core/i_tv80_core/i_reg/n173 ), .Y(
        \z80_core/i_tv80_core/i_reg/n73 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U78  ( .A1(
        \z80_core/i_tv80_core/i_reg/n407 ), .A2(
        \z80_core/i_tv80_core/RegDIL [0]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[1][0] ), .B2(
        \z80_core/i_tv80_core/i_reg/n171 ), .Y(
        \z80_core/i_tv80_core/i_reg/n72 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U77  ( .A1(
        \z80_core/i_tv80_core/i_reg/n404 ), .A2(
        \z80_core/i_tv80_core/RegDIL [0]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[2][0] ), .B2(
        \z80_core/i_tv80_core/i_reg/n170 ), .Y(
        \z80_core/i_tv80_core/i_reg/n71 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U76  ( .A1(
        \z80_core/i_tv80_core/i_reg/n408 ), .A2(
        \z80_core/i_tv80_core/RegDIL [0]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[3][0] ), .B2(
        \z80_core/i_tv80_core/i_reg/n169 ), .Y(
        \z80_core/i_tv80_core/i_reg/n70 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U75  ( .A1(
        \z80_core/i_tv80_core/i_reg/n405 ), .A2(
        \z80_core/i_tv80_core/RegDIL [0]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[4][0] ), .B2(
        \z80_core/i_tv80_core/i_reg/n168 ), .Y(
        \z80_core/i_tv80_core/i_reg/n69 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U74  ( .A1(
        \z80_core/i_tv80_core/i_reg/n409 ), .A2(
        \z80_core/i_tv80_core/RegDIL [0]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[5][0] ), .B2(
        \z80_core/i_tv80_core/i_reg/n167 ), .Y(
        \z80_core/i_tv80_core/i_reg/n68 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U73  ( .A1(
        \z80_core/i_tv80_core/i_reg/n406 ), .A2(
        \z80_core/i_tv80_core/RegDIL [0]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[6][0] ), .B2(
        \z80_core/i_tv80_core/i_reg/n165 ), .Y(
        \z80_core/i_tv80_core/i_reg/n67 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U72  ( .A1(
        \z80_core/i_tv80_core/RegDIL [0]), .A2(
        \z80_core/i_tv80_core/i_reg/n410 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[7][0] ), .B2(
        \z80_core/i_tv80_core/i_reg/n163 ), .Y(
        \z80_core/i_tv80_core/i_reg/n66 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U71  ( .A1(
        \z80_core/i_tv80_core/i_reg/n403 ), .A2(
        \z80_core/i_tv80_core/RegDIL [1]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[0][1] ), .B2(
        \z80_core/i_tv80_core/i_reg/n173 ), .Y(
        \z80_core/i_tv80_core/i_reg/n65 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U70  ( .A1(
        \z80_core/i_tv80_core/i_reg/n407 ), .A2(
        \z80_core/i_tv80_core/RegDIL [1]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[1][1] ), .B2(
        \z80_core/i_tv80_core/i_reg/n171 ), .Y(
        \z80_core/i_tv80_core/i_reg/n64 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U69  ( .A1(
        \z80_core/i_tv80_core/i_reg/n404 ), .A2(
        \z80_core/i_tv80_core/RegDIL [1]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[2][1] ), .B2(
        \z80_core/i_tv80_core/i_reg/n170 ), .Y(
        \z80_core/i_tv80_core/i_reg/n63 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U68  ( .A1(
        \z80_core/i_tv80_core/i_reg/n408 ), .A2(
        \z80_core/i_tv80_core/RegDIL [1]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[3][1] ), .B2(
        \z80_core/i_tv80_core/i_reg/n169 ), .Y(
        \z80_core/i_tv80_core/i_reg/n62 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U67  ( .A1(
        \z80_core/i_tv80_core/i_reg/n405 ), .A2(
        \z80_core/i_tv80_core/RegDIL [1]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[4][1] ), .B2(
        \z80_core/i_tv80_core/i_reg/n168 ), .Y(
        \z80_core/i_tv80_core/i_reg/n61 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U66  ( .A1(
        \z80_core/i_tv80_core/i_reg/n409 ), .A2(
        \z80_core/i_tv80_core/RegDIL [1]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[5][1] ), .B2(
        \z80_core/i_tv80_core/i_reg/n167 ), .Y(
        \z80_core/i_tv80_core/i_reg/n60 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U65  ( .A1(
        \z80_core/i_tv80_core/i_reg/n406 ), .A2(
        \z80_core/i_tv80_core/RegDIL [1]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[6][1] ), .B2(
        \z80_core/i_tv80_core/i_reg/n165 ), .Y(
        \z80_core/i_tv80_core/i_reg/n59 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U64  ( .A1(
        \z80_core/i_tv80_core/RegDIL [1]), .A2(
        \z80_core/i_tv80_core/i_reg/n410 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[7][1] ), .B2(
        \z80_core/i_tv80_core/i_reg/n163 ), .Y(
        \z80_core/i_tv80_core/i_reg/n58 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U63  ( .A1(
        \z80_core/i_tv80_core/i_reg/n403 ), .A2(
        \z80_core/i_tv80_core/RegDIL [2]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[0][2] ), .B2(
        \z80_core/i_tv80_core/i_reg/n173 ), .Y(
        \z80_core/i_tv80_core/i_reg/n57 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U62  ( .A1(
        \z80_core/i_tv80_core/i_reg/n407 ), .A2(
        \z80_core/i_tv80_core/RegDIL [2]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[1][2] ), .B2(
        \z80_core/i_tv80_core/i_reg/n171 ), .Y(
        \z80_core/i_tv80_core/i_reg/n56 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U61  ( .A1(
        \z80_core/i_tv80_core/i_reg/n404 ), .A2(
        \z80_core/i_tv80_core/RegDIL [2]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[2][2] ), .B2(
        \z80_core/i_tv80_core/i_reg/n170 ), .Y(
        \z80_core/i_tv80_core/i_reg/n55 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U60  ( .A1(
        \z80_core/i_tv80_core/i_reg/n408 ), .A2(
        \z80_core/i_tv80_core/RegDIL [2]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[3][2] ), .B2(
        \z80_core/i_tv80_core/i_reg/n169 ), .Y(
        \z80_core/i_tv80_core/i_reg/n54 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U59  ( .A1(
        \z80_core/i_tv80_core/i_reg/n405 ), .A2(
        \z80_core/i_tv80_core/RegDIL [2]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[4][2] ), .B2(
        \z80_core/i_tv80_core/i_reg/n168 ), .Y(
        \z80_core/i_tv80_core/i_reg/n53 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U58  ( .A1(
        \z80_core/i_tv80_core/i_reg/n409 ), .A2(
        \z80_core/i_tv80_core/RegDIL [2]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[5][2] ), .B2(
        \z80_core/i_tv80_core/i_reg/n167 ), .Y(
        \z80_core/i_tv80_core/i_reg/n52 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U57  ( .A1(
        \z80_core/i_tv80_core/i_reg/n406 ), .A2(
        \z80_core/i_tv80_core/RegDIL [2]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[6][2] ), .B2(
        \z80_core/i_tv80_core/i_reg/n165 ), .Y(
        \z80_core/i_tv80_core/i_reg/n51 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U56  ( .A1(
        \z80_core/i_tv80_core/RegDIL [2]), .A2(
        \z80_core/i_tv80_core/i_reg/n410 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[7][2] ), .B2(
        \z80_core/i_tv80_core/i_reg/n163 ), .Y(
        \z80_core/i_tv80_core/i_reg/n50 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U55  ( .A1(
        \z80_core/i_tv80_core/i_reg/n403 ), .A2(
        \z80_core/i_tv80_core/RegDIL [3]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[0][3] ), .B2(
        \z80_core/i_tv80_core/i_reg/n173 ), .Y(
        \z80_core/i_tv80_core/i_reg/n49 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U54  ( .A1(
        \z80_core/i_tv80_core/i_reg/n407 ), .A2(
        \z80_core/i_tv80_core/RegDIL [3]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[1][3] ), .B2(
        \z80_core/i_tv80_core/i_reg/n171 ), .Y(
        \z80_core/i_tv80_core/i_reg/n48 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U53  ( .A1(
        \z80_core/i_tv80_core/i_reg/n404 ), .A2(
        \z80_core/i_tv80_core/RegDIL [3]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[2][3] ), .B2(
        \z80_core/i_tv80_core/i_reg/n170 ), .Y(
        \z80_core/i_tv80_core/i_reg/n47 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U52  ( .A1(
        \z80_core/i_tv80_core/i_reg/n408 ), .A2(
        \z80_core/i_tv80_core/RegDIL [3]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[3][3] ), .B2(
        \z80_core/i_tv80_core/i_reg/n169 ), .Y(
        \z80_core/i_tv80_core/i_reg/n46 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U51  ( .A1(
        \z80_core/i_tv80_core/i_reg/n405 ), .A2(
        \z80_core/i_tv80_core/RegDIL [3]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[4][3] ), .B2(
        \z80_core/i_tv80_core/i_reg/n168 ), .Y(
        \z80_core/i_tv80_core/i_reg/n45 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U50  ( .A1(
        \z80_core/i_tv80_core/i_reg/n409 ), .A2(
        \z80_core/i_tv80_core/RegDIL [3]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[5][3] ), .B2(
        \z80_core/i_tv80_core/i_reg/n167 ), .Y(
        \z80_core/i_tv80_core/i_reg/n44 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U49  ( .A1(
        \z80_core/i_tv80_core/i_reg/n406 ), .A2(
        \z80_core/i_tv80_core/RegDIL [3]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[6][3] ), .B2(
        \z80_core/i_tv80_core/i_reg/n165 ), .Y(
        \z80_core/i_tv80_core/i_reg/n43 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U48  ( .A1(
        \z80_core/i_tv80_core/RegDIL [3]), .A2(
        \z80_core/i_tv80_core/i_reg/n410 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[7][3] ), .B2(
        \z80_core/i_tv80_core/i_reg/n163 ), .Y(
        \z80_core/i_tv80_core/i_reg/n42 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U47  ( .A1(
        \z80_core/i_tv80_core/i_reg/n403 ), .A2(
        \z80_core/i_tv80_core/RegDIL [4]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[0][4] ), .B2(
        \z80_core/i_tv80_core/i_reg/n173 ), .Y(
        \z80_core/i_tv80_core/i_reg/n41 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U46  ( .A1(
        \z80_core/i_tv80_core/i_reg/n407 ), .A2(
        \z80_core/i_tv80_core/RegDIL [4]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[1][4] ), .B2(
        \z80_core/i_tv80_core/i_reg/n171 ), .Y(
        \z80_core/i_tv80_core/i_reg/n40 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U45  ( .A1(
        \z80_core/i_tv80_core/i_reg/n404 ), .A2(
        \z80_core/i_tv80_core/RegDIL [4]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[2][4] ), .B2(
        \z80_core/i_tv80_core/i_reg/n170 ), .Y(
        \z80_core/i_tv80_core/i_reg/n39 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U44  ( .A1(
        \z80_core/i_tv80_core/i_reg/n408 ), .A2(
        \z80_core/i_tv80_core/RegDIL [4]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[3][4] ), .B2(
        \z80_core/i_tv80_core/i_reg/n169 ), .Y(
        \z80_core/i_tv80_core/i_reg/n38 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U43  ( .A1(
        \z80_core/i_tv80_core/i_reg/n405 ), .A2(
        \z80_core/i_tv80_core/RegDIL [4]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[4][4] ), .B2(
        \z80_core/i_tv80_core/i_reg/n168 ), .Y(
        \z80_core/i_tv80_core/i_reg/n37 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U42  ( .A1(
        \z80_core/i_tv80_core/i_reg/n409 ), .A2(
        \z80_core/i_tv80_core/RegDIL [4]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[5][4] ), .B2(
        \z80_core/i_tv80_core/i_reg/n167 ), .Y(
        \z80_core/i_tv80_core/i_reg/n36 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U41  ( .A1(
        \z80_core/i_tv80_core/i_reg/n406 ), .A2(
        \z80_core/i_tv80_core/RegDIL [4]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[6][4] ), .B2(
        \z80_core/i_tv80_core/i_reg/n165 ), .Y(
        \z80_core/i_tv80_core/i_reg/n35 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U40  ( .A1(
        \z80_core/i_tv80_core/RegDIL [4]), .A2(
        \z80_core/i_tv80_core/i_reg/n410 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[7][4] ), .B2(
        \z80_core/i_tv80_core/i_reg/n163 ), .Y(
        \z80_core/i_tv80_core/i_reg/n34 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U39  ( .A1(
        \z80_core/i_tv80_core/i_reg/n403 ), .A2(
        \z80_core/i_tv80_core/RegDIL [5]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[0][5] ), .B2(
        \z80_core/i_tv80_core/i_reg/n173 ), .Y(
        \z80_core/i_tv80_core/i_reg/n33 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U38  ( .A1(
        \z80_core/i_tv80_core/i_reg/n407 ), .A2(
        \z80_core/i_tv80_core/RegDIL [5]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[1][5] ), .B2(
        \z80_core/i_tv80_core/i_reg/n171 ), .Y(
        \z80_core/i_tv80_core/i_reg/n32 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U37  ( .A1(
        \z80_core/i_tv80_core/i_reg/n404 ), .A2(
        \z80_core/i_tv80_core/RegDIL [5]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[2][5] ), .B2(
        \z80_core/i_tv80_core/i_reg/n170 ), .Y(
        \z80_core/i_tv80_core/i_reg/n31 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U36  ( .A1(
        \z80_core/i_tv80_core/i_reg/n408 ), .A2(
        \z80_core/i_tv80_core/RegDIL [5]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[3][5] ), .B2(
        \z80_core/i_tv80_core/i_reg/n169 ), .Y(
        \z80_core/i_tv80_core/i_reg/n30 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U35  ( .A1(
        \z80_core/i_tv80_core/i_reg/n405 ), .A2(
        \z80_core/i_tv80_core/RegDIL [5]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[4][5] ), .B2(
        \z80_core/i_tv80_core/i_reg/n168 ), .Y(
        \z80_core/i_tv80_core/i_reg/n29 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U34  ( .A1(
        \z80_core/i_tv80_core/i_reg/n409 ), .A2(
        \z80_core/i_tv80_core/RegDIL [5]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[5][5] ), .B2(
        \z80_core/i_tv80_core/i_reg/n167 ), .Y(
        \z80_core/i_tv80_core/i_reg/n28 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U33  ( .A1(
        \z80_core/i_tv80_core/i_reg/n406 ), .A2(
        \z80_core/i_tv80_core/RegDIL [5]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[6][5] ), .B2(
        \z80_core/i_tv80_core/i_reg/n165 ), .Y(
        \z80_core/i_tv80_core/i_reg/n27 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U32  ( .A1(
        \z80_core/i_tv80_core/RegDIL [5]), .A2(
        \z80_core/i_tv80_core/i_reg/n410 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[7][5] ), .B2(
        \z80_core/i_tv80_core/i_reg/n163 ), .Y(
        \z80_core/i_tv80_core/i_reg/n26 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U31  ( .A1(
        \z80_core/i_tv80_core/i_reg/n403 ), .A2(
        \z80_core/i_tv80_core/RegDIL [6]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[0][6] ), .B2(
        \z80_core/i_tv80_core/i_reg/n173 ), .Y(
        \z80_core/i_tv80_core/i_reg/n25 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U30  ( .A1(
        \z80_core/i_tv80_core/i_reg/n407 ), .A2(
        \z80_core/i_tv80_core/RegDIL [6]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[1][6] ), .B2(
        \z80_core/i_tv80_core/i_reg/n171 ), .Y(
        \z80_core/i_tv80_core/i_reg/n24 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U29  ( .A1(
        \z80_core/i_tv80_core/i_reg/n404 ), .A2(
        \z80_core/i_tv80_core/RegDIL [6]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[2][6] ), .B2(
        \z80_core/i_tv80_core/i_reg/n170 ), .Y(
        \z80_core/i_tv80_core/i_reg/n23 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U28  ( .A1(
        \z80_core/i_tv80_core/i_reg/n408 ), .A2(
        \z80_core/i_tv80_core/RegDIL [6]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[3][6] ), .B2(
        \z80_core/i_tv80_core/i_reg/n169 ), .Y(
        \z80_core/i_tv80_core/i_reg/n22 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U27  ( .A1(
        \z80_core/i_tv80_core/i_reg/n405 ), .A2(
        \z80_core/i_tv80_core/RegDIL [6]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[4][6] ), .B2(
        \z80_core/i_tv80_core/i_reg/n168 ), .Y(
        \z80_core/i_tv80_core/i_reg/n21 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U26  ( .A1(
        \z80_core/i_tv80_core/i_reg/n409 ), .A2(
        \z80_core/i_tv80_core/RegDIL [6]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[5][6] ), .B2(
        \z80_core/i_tv80_core/i_reg/n167 ), .Y(
        \z80_core/i_tv80_core/i_reg/n20 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U25  ( .A1(
        \z80_core/i_tv80_core/i_reg/n406 ), .A2(
        \z80_core/i_tv80_core/RegDIL [6]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[6][6] ), .B2(
        \z80_core/i_tv80_core/i_reg/n165 ), .Y(
        \z80_core/i_tv80_core/i_reg/n19 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U24  ( .A1(
        \z80_core/i_tv80_core/RegDIL [6]), .A2(
        \z80_core/i_tv80_core/i_reg/n410 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[7][6] ), .B2(
        \z80_core/i_tv80_core/i_reg/n163 ), .Y(
        \z80_core/i_tv80_core/i_reg/n18 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U23  ( .A1(
        \z80_core/i_tv80_core/i_reg/n403 ), .A2(
        \z80_core/i_tv80_core/RegDIL [7]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[0][7] ), .B2(
        \z80_core/i_tv80_core/i_reg/n173 ), .Y(
        \z80_core/i_tv80_core/i_reg/n17 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U22  ( .A1(
        \z80_core/i_tv80_core/i_reg/n407 ), .A2(
        \z80_core/i_tv80_core/RegDIL [7]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[1][7] ), .B2(
        \z80_core/i_tv80_core/i_reg/n171 ), .Y(
        \z80_core/i_tv80_core/i_reg/n16 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U21  ( .A1(
        \z80_core/i_tv80_core/i_reg/n404 ), .A2(
        \z80_core/i_tv80_core/RegDIL [7]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[2][7] ), .B2(
        \z80_core/i_tv80_core/i_reg/n170 ), .Y(
        \z80_core/i_tv80_core/i_reg/n15 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U20  ( .A1(
        \z80_core/i_tv80_core/i_reg/n408 ), .A2(
        \z80_core/i_tv80_core/RegDIL [7]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[3][7] ), .B2(
        \z80_core/i_tv80_core/i_reg/n169 ), .Y(
        \z80_core/i_tv80_core/i_reg/n14 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U19  ( .A1(
        \z80_core/i_tv80_core/i_reg/n405 ), .A2(
        \z80_core/i_tv80_core/RegDIL [7]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[4][7] ), .B2(
        \z80_core/i_tv80_core/i_reg/n168 ), .Y(
        \z80_core/i_tv80_core/i_reg/n13 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U18  ( .A1(
        \z80_core/i_tv80_core/i_reg/n409 ), .A2(
        \z80_core/i_tv80_core/RegDIL [7]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[5][7] ), .B2(
        \z80_core/i_tv80_core/i_reg/n167 ), .Y(
        \z80_core/i_tv80_core/i_reg/n12 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U17  ( .A1(
        \z80_core/i_tv80_core/i_reg/n406 ), .A2(
        \z80_core/i_tv80_core/RegDIL [7]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[6][7] ), .B2(
        \z80_core/i_tv80_core/i_reg/n165 ), .Y(
        \z80_core/i_tv80_core/i_reg/n11 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U16  ( .A1(
        \z80_core/i_tv80_core/RegDIL [7]), .A2(
        \z80_core/i_tv80_core/i_reg/n410 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[7][7] ), .B2(
        \z80_core/i_tv80_core/i_reg/n163 ), .Y(
        \z80_core/i_tv80_core/i_reg/n10 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U15  ( .A1(
        \z80_core/i_tv80_core/i_reg/n397 ), .A2(
        \z80_core/i_tv80_core/RegDIH [0]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[4][0] ), .B2(
        \z80_core/i_tv80_core/i_reg/n155 ), .Y(\z80_core/i_tv80_core/i_reg/n9 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U14  ( .A1(
        \z80_core/i_tv80_core/i_reg/n401 ), .A2(
        \z80_core/i_tv80_core/RegDIH [0]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[5][0] ), .B2(
        \z80_core/i_tv80_core/i_reg/n153 ), .Y(\z80_core/i_tv80_core/i_reg/n8 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U13  ( .A1(
        \z80_core/i_tv80_core/i_reg/n395 ), .A2(
        \z80_core/i_tv80_core/RegDIH [0]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[0][0] ), .B2(
        \z80_core/i_tv80_core/i_reg/n162 ), .Y(\z80_core/i_tv80_core/i_reg/n7 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U12  ( .A1(
        \z80_core/i_tv80_core/i_reg/n399 ), .A2(
        \z80_core/i_tv80_core/RegDIH [0]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[1][0] ), .B2(
        \z80_core/i_tv80_core/i_reg/n159 ), .Y(\z80_core/i_tv80_core/i_reg/n6 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U11  ( .A1(
        \z80_core/i_tv80_core/i_reg/n396 ), .A2(
        \z80_core/i_tv80_core/RegDIH [0]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[2][0] ), .B2(
        \z80_core/i_tv80_core/i_reg/n158 ), .Y(\z80_core/i_tv80_core/i_reg/n5 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U10  ( .A1(
        \z80_core/i_tv80_core/i_reg/n400 ), .A2(
        \z80_core/i_tv80_core/RegDIH [0]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[3][0] ), .B2(
        \z80_core/i_tv80_core/i_reg/n156 ), .Y(\z80_core/i_tv80_core/i_reg/n4 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U9  ( .A1(
        \z80_core/i_tv80_core/i_reg/n398 ), .A2(
        \z80_core/i_tv80_core/RegDIH [0]), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[6][0] ), .B2(
        \z80_core/i_tv80_core/i_reg/n151 ), .Y(\z80_core/i_tv80_core/i_reg/n3 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U8  ( .A1(
        \z80_core/i_tv80_core/RegDIH [0]), .A2(
        \z80_core/i_tv80_core/i_reg/n402 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsH[7][0] ), .B2(
        \z80_core/i_tv80_core/i_reg/n148 ), .Y(\z80_core/i_tv80_core/i_reg/n2 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U7  ( .A(
        \z80_core/i_tv80_core/i_reg/n138 ), .B(
        \z80_core/i_tv80_core/i_reg/n140 ), .Y(\z80_core/i_tv80_core/i_reg/n1 ) );
  NAND4xp75_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U6  ( .A(
        \z80_core/i_tv80_core/i_reg/n137 ), .B(
        \z80_core/i_tv80_core/i_reg/n136 ), .C(
        \z80_core/i_tv80_core/i_reg/n135 ), .D(
        \z80_core/i_tv80_core/i_reg/n134 ), .Y(
        \z80_core/i_tv80_core/RegBusA [0]) );
  INVx3_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U5  ( .A(
        \z80_core/i_tv80_core/i_reg/n394 ), .Y(
        \z80_core/i_tv80_core/i_reg/n234 ) );
  AOI22x1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U4  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[4][0] ), .A2(
        \z80_core/i_tv80_core/i_reg/n225 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[6][0] ), .B2(
        \z80_core/i_tv80_core/i_reg/n224 ), .Y(
        \z80_core/i_tv80_core/i_reg/n135 ) );
  AOI22x1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U3  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[5][0] ), .A2(
        \z80_core/i_tv80_core/i_reg/n221 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[7][0] ), .B2(
        \z80_core/i_tv80_core/i_reg/n220 ), .Y(
        \z80_core/i_tv80_core/i_reg/n137 ) );
  AOI22xp5_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U2  ( .A1(
        \z80_core/i_tv80_core/i_reg/RegsL[4][1] ), .A2(
        \z80_core/i_tv80_core/i_reg/n225 ), .B1(
        \z80_core/i_tv80_core/i_reg/RegsL[6][1] ), .B2(
        \z80_core/i_tv80_core/i_reg/n224 ), .Y(
        \z80_core/i_tv80_core/i_reg/n139 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U302  ( .A(
        \z80_core/i_tv80_core/RegWEL ), .B(\z80_core/i_tv80_core/n40 ), .Y(
        \z80_core/i_tv80_core/i_reg/n172 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U301  ( .A(
        \z80_core/i_tv80_core/i_reg/n172 ), .B(
        \z80_core/i_tv80_core/i_reg/n234 ), .Y(
        \z80_core/i_tv80_core/i_reg/n166 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U292  ( .A(
        \z80_core/i_tv80_core/i_reg/n172 ), .B(
        \z80_core/i_tv80_core/i_reg/n394 ), .Y(
        \z80_core/i_tv80_core/i_reg/n164 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U235  ( .A(
        \z80_core/i_tv80_core/RegWEH ), .B(\z80_core/i_tv80_core/n40 ), .Y(
        \z80_core/i_tv80_core/i_reg/n161 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U234  ( .A(
        \z80_core/i_tv80_core/i_reg/n161 ), .B(
        \z80_core/i_tv80_core/i_reg/n234 ), .Y(
        \z80_core/i_tv80_core/i_reg/n152 ) );
  AND2x2_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/U225  ( .A(
        \z80_core/i_tv80_core/i_reg/n394 ), .B(
        \z80_core/i_tv80_core/i_reg/n161 ), .Y(
        \z80_core/i_tv80_core/i_reg/n150 ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[7][0]  ( .D(
        \z80_core/i_tv80_core/i_reg/n2 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[7][0] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[7][1]  ( .D(
        \z80_core/i_tv80_core/i_reg/n122 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[7][1] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[7][2]  ( .D(
        \z80_core/i_tv80_core/i_reg/n114 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[7][2] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[7][3]  ( .D(
        \z80_core/i_tv80_core/i_reg/n106 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[7][3] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[7][4]  ( .D(
        \z80_core/i_tv80_core/i_reg/n98 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[7][4] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[7][5]  ( .D(
        \z80_core/i_tv80_core/i_reg/n90 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[7][5] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[7][6]  ( .D(
        \z80_core/i_tv80_core/i_reg/n82 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[7][6] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[7][7]  ( .D(
        \z80_core/i_tv80_core/i_reg/n75 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[7][7] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[6][0]  ( .D(
        \z80_core/i_tv80_core/i_reg/n3 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[6][0] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[6][1]  ( .D(
        \z80_core/i_tv80_core/i_reg/n123 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[6][1] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[6][2]  ( .D(
        \z80_core/i_tv80_core/i_reg/n115 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[6][2] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[6][3]  ( .D(
        \z80_core/i_tv80_core/i_reg/n107 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[6][3] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[6][4]  ( .D(
        \z80_core/i_tv80_core/i_reg/n99 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[6][4] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[6][5]  ( .D(
        \z80_core/i_tv80_core/i_reg/n91 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[6][5] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[6][6]  ( .D(
        \z80_core/i_tv80_core/i_reg/n83 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[6][6] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[6][7]  ( .D(
        \z80_core/i_tv80_core/i_reg/n74 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[6][7] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[5][0]  ( .D(
        \z80_core/i_tv80_core/i_reg/n8 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[5][0] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[5][1]  ( .D(
        \z80_core/i_tv80_core/i_reg/n128 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[5][1] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[5][2]  ( .D(
        \z80_core/i_tv80_core/i_reg/n120 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[5][2] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[5][3]  ( .D(
        \z80_core/i_tv80_core/i_reg/n112 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[5][3] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[5][4]  ( .D(
        \z80_core/i_tv80_core/i_reg/n104 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[5][4] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[5][5]  ( .D(
        \z80_core/i_tv80_core/i_reg/n96 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[5][5] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[5][6]  ( .D(
        \z80_core/i_tv80_core/i_reg/n88 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[5][6] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[5][7]  ( .D(
        \z80_core/i_tv80_core/i_reg/n80 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[5][7] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[4][0]  ( .D(
        \z80_core/i_tv80_core/i_reg/n9 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[4][0] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[4][1]  ( .D(
        \z80_core/i_tv80_core/i_reg/n129 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[4][1] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[4][2]  ( .D(
        \z80_core/i_tv80_core/i_reg/n121 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[4][2] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[4][3]  ( .D(
        \z80_core/i_tv80_core/i_reg/n113 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[4][3] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[4][4]  ( .D(
        \z80_core/i_tv80_core/i_reg/n105 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[4][4] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[4][5]  ( .D(
        \z80_core/i_tv80_core/i_reg/n97 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[4][5] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[4][6]  ( .D(
        \z80_core/i_tv80_core/i_reg/n89 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[4][6] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[4][7]  ( .D(
        \z80_core/i_tv80_core/i_reg/n81 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[4][7] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[3][0]  ( .D(
        \z80_core/i_tv80_core/i_reg/n4 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[3][0] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[3][1]  ( .D(
        \z80_core/i_tv80_core/i_reg/n124 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[3][1] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[3][2]  ( .D(
        \z80_core/i_tv80_core/i_reg/n116 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[3][2] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[3][3]  ( .D(
        \z80_core/i_tv80_core/i_reg/n108 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[3][3] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[3][4]  ( .D(
        \z80_core/i_tv80_core/i_reg/n100 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[3][4] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[3][5]  ( .D(
        \z80_core/i_tv80_core/i_reg/n92 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[3][5] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[3][6]  ( .D(
        \z80_core/i_tv80_core/i_reg/n84 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[3][6] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[3][7]  ( .D(
        \z80_core/i_tv80_core/i_reg/n76 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[3][7] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[2][0]  ( .D(
        \z80_core/i_tv80_core/i_reg/n5 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[2][0] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[2][1]  ( .D(
        \z80_core/i_tv80_core/i_reg/n125 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[2][1] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[2][2]  ( .D(
        \z80_core/i_tv80_core/i_reg/n117 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[2][2] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[2][3]  ( .D(
        \z80_core/i_tv80_core/i_reg/n109 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[2][3] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[2][4]  ( .D(
        \z80_core/i_tv80_core/i_reg/n101 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[2][4] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[2][5]  ( .D(
        \z80_core/i_tv80_core/i_reg/n93 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[2][5] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[2][6]  ( .D(
        \z80_core/i_tv80_core/i_reg/n85 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[2][6] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[2][7]  ( .D(
        \z80_core/i_tv80_core/i_reg/n77 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[2][7] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[1][0]  ( .D(
        \z80_core/i_tv80_core/i_reg/n6 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[1][0] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[1][1]  ( .D(
        \z80_core/i_tv80_core/i_reg/n126 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[1][1] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[1][2]  ( .D(
        \z80_core/i_tv80_core/i_reg/n118 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[1][2] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[1][3]  ( .D(
        \z80_core/i_tv80_core/i_reg/n110 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[1][3] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[1][4]  ( .D(
        \z80_core/i_tv80_core/i_reg/n102 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[1][4] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[1][5]  ( .D(
        \z80_core/i_tv80_core/i_reg/n94 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[1][5] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[1][6]  ( .D(
        \z80_core/i_tv80_core/i_reg/n86 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[1][6] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[1][7]  ( .D(
        \z80_core/i_tv80_core/i_reg/n78 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[1][7] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[0][0]  ( .D(
        \z80_core/i_tv80_core/i_reg/n7 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[0][0] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[0][1]  ( .D(
        \z80_core/i_tv80_core/i_reg/n127 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[0][1] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[0][2]  ( .D(
        \z80_core/i_tv80_core/i_reg/n119 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[0][2] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[0][3]  ( .D(
        \z80_core/i_tv80_core/i_reg/n111 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[0][3] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[0][4]  ( .D(
        \z80_core/i_tv80_core/i_reg/n103 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[0][4] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[0][5]  ( .D(
        \z80_core/i_tv80_core/i_reg/n95 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[0][5] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[0][6]  ( .D(
        \z80_core/i_tv80_core/i_reg/n87 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[0][6] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsH_reg[0][7]  ( .D(
        \z80_core/i_tv80_core/i_reg/n79 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsH[0][7] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[7][0]  ( .D(
        \z80_core/i_tv80_core/i_reg/n66 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[7][0] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[7][1]  ( .D(
        \z80_core/i_tv80_core/i_reg/n58 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[7][1] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[7][2]  ( .D(
        \z80_core/i_tv80_core/i_reg/n50 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[7][2] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[7][3]  ( .D(
        \z80_core/i_tv80_core/i_reg/n42 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[7][3] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[7][4]  ( .D(
        \z80_core/i_tv80_core/i_reg/n34 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[7][4] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[7][5]  ( .D(
        \z80_core/i_tv80_core/i_reg/n26 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[7][5] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[7][6]  ( .D(
        \z80_core/i_tv80_core/i_reg/n18 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[7][6] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[7][7]  ( .D(
        \z80_core/i_tv80_core/i_reg/n10 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[7][7] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[6][0]  ( .D(
        \z80_core/i_tv80_core/i_reg/n67 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[6][0] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[6][1]  ( .D(
        \z80_core/i_tv80_core/i_reg/n59 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[6][1] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[6][2]  ( .D(
        \z80_core/i_tv80_core/i_reg/n51 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[6][2] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[6][3]  ( .D(
        \z80_core/i_tv80_core/i_reg/n43 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[6][3] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[6][4]  ( .D(
        \z80_core/i_tv80_core/i_reg/n35 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[6][4] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[6][5]  ( .D(
        \z80_core/i_tv80_core/i_reg/n27 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[6][5] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[6][6]  ( .D(
        \z80_core/i_tv80_core/i_reg/n19 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[6][6] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[6][7]  ( .D(
        \z80_core/i_tv80_core/i_reg/n11 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[6][7] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[5][0]  ( .D(
        \z80_core/i_tv80_core/i_reg/n68 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[5][0] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[5][1]  ( .D(
        \z80_core/i_tv80_core/i_reg/n60 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[5][1] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[5][2]  ( .D(
        \z80_core/i_tv80_core/i_reg/n52 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[5][2] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[5][3]  ( .D(
        \z80_core/i_tv80_core/i_reg/n44 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[5][3] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[5][4]  ( .D(
        \z80_core/i_tv80_core/i_reg/n36 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[5][4] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[5][5]  ( .D(
        \z80_core/i_tv80_core/i_reg/n28 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[5][5] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[5][6]  ( .D(
        \z80_core/i_tv80_core/i_reg/n20 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[5][6] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[5][7]  ( .D(
        \z80_core/i_tv80_core/i_reg/n12 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[5][7] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[4][0]  ( .D(
        \z80_core/i_tv80_core/i_reg/n69 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[4][0] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[4][1]  ( .D(
        \z80_core/i_tv80_core/i_reg/n61 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[4][1] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[4][2]  ( .D(
        \z80_core/i_tv80_core/i_reg/n53 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[4][2] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[4][3]  ( .D(
        \z80_core/i_tv80_core/i_reg/n45 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[4][3] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[4][4]  ( .D(
        \z80_core/i_tv80_core/i_reg/n37 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[4][4] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[4][5]  ( .D(
        \z80_core/i_tv80_core/i_reg/n29 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[4][5] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[4][6]  ( .D(
        \z80_core/i_tv80_core/i_reg/n21 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[4][6] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[4][7]  ( .D(
        \z80_core/i_tv80_core/i_reg/n13 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[4][7] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[3][0]  ( .D(
        \z80_core/i_tv80_core/i_reg/n70 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[3][0] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[3][1]  ( .D(
        \z80_core/i_tv80_core/i_reg/n62 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[3][1] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[3][2]  ( .D(
        \z80_core/i_tv80_core/i_reg/n54 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[3][2] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[3][3]  ( .D(
        \z80_core/i_tv80_core/i_reg/n46 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[3][3] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[3][4]  ( .D(
        \z80_core/i_tv80_core/i_reg/n38 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[3][4] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[3][5]  ( .D(
        \z80_core/i_tv80_core/i_reg/n30 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[3][5] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[3][6]  ( .D(
        \z80_core/i_tv80_core/i_reg/n22 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[3][6] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[3][7]  ( .D(
        \z80_core/i_tv80_core/i_reg/n14 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[3][7] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[2][0]  ( .D(
        \z80_core/i_tv80_core/i_reg/n71 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[2][0] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[2][1]  ( .D(
        \z80_core/i_tv80_core/i_reg/n63 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[2][1] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[2][2]  ( .D(
        \z80_core/i_tv80_core/i_reg/n55 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[2][2] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[2][3]  ( .D(
        \z80_core/i_tv80_core/i_reg/n47 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[2][3] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[2][4]  ( .D(
        \z80_core/i_tv80_core/i_reg/n39 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[2][4] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[2][5]  ( .D(
        \z80_core/i_tv80_core/i_reg/n31 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[2][5] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[2][6]  ( .D(
        \z80_core/i_tv80_core/i_reg/n23 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[2][6] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[2][7]  ( .D(
        \z80_core/i_tv80_core/i_reg/n15 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[2][7] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[1][0]  ( .D(
        \z80_core/i_tv80_core/i_reg/n72 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[1][0] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[1][1]  ( .D(
        \z80_core/i_tv80_core/i_reg/n64 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[1][1] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[1][2]  ( .D(
        \z80_core/i_tv80_core/i_reg/n56 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[1][2] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[1][3]  ( .D(
        \z80_core/i_tv80_core/i_reg/n48 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[1][3] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[1][4]  ( .D(
        \z80_core/i_tv80_core/i_reg/n40 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[1][4] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[1][5]  ( .D(
        \z80_core/i_tv80_core/i_reg/n32 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[1][5] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[1][6]  ( .D(
        \z80_core/i_tv80_core/i_reg/n24 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[1][6] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[1][7]  ( .D(
        \z80_core/i_tv80_core/i_reg/n16 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[1][7] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[0][0]  ( .D(
        \z80_core/i_tv80_core/i_reg/n73 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[0][0] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[0][1]  ( .D(
        \z80_core/i_tv80_core/i_reg/n65 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[0][1] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[0][2]  ( .D(
        \z80_core/i_tv80_core/i_reg/n57 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[0][2] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[0][3]  ( .D(
        \z80_core/i_tv80_core/i_reg/n49 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[0][3] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[0][4]  ( .D(
        \z80_core/i_tv80_core/i_reg/n41 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[0][4] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[0][5]  ( .D(
        \z80_core/i_tv80_core/i_reg/n33 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[0][5] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[0][6]  ( .D(
        \z80_core/i_tv80_core/i_reg/n25 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[0][6] ) );
  DFFHQNx1_ASAP7_75t_L \z80_core/i_tv80_core/i_reg/RegsL_reg[0][7]  ( .D(
        \z80_core/i_tv80_core/i_reg/n17 ), .CLK(clk_i), .QN(
        \z80_core/i_tv80_core/i_reg/RegsL[0][7] ) );
  XNOR2xp5_ASAP7_75t_L \z80_core/i_tv80_core/add_614/U29  ( .A(
        \z80_core/i_tv80_core/add_614/n29 ), .B(
        \z80_core/i_tv80_core/TmpAddr [15]), .Y(\z80_core/i_tv80_core/N316 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/add_614/U28  ( .A(
        \z80_core/i_tv80_core/add_614/n56 ), .Y(\z80_core/i_tv80_core/N302 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/add_614/U27  ( .A(
        \z80_core/i_tv80_core/add_614/n55 ), .Y(
        \z80_core/i_tv80_core/add_614/n27 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/add_614/U26  ( .A(
        \z80_core/i_tv80_core/add_614/n54 ), .Y(\z80_core/i_tv80_core/N303 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/add_614/U25  ( .A(
        \z80_core/i_tv80_core/add_614/n53 ), .Y(
        \z80_core/i_tv80_core/add_614/n25 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/add_614/U24  ( .A(
        \z80_core/i_tv80_core/add_614/n52 ), .Y(\z80_core/i_tv80_core/N304 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/add_614/U23  ( .A(
        \z80_core/i_tv80_core/add_614/n51 ), .Y(
        \z80_core/i_tv80_core/add_614/n23 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/add_614/U22  ( .A(
        \z80_core/i_tv80_core/add_614/n50 ), .Y(\z80_core/i_tv80_core/N305 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/add_614/U21  ( .A(
        \z80_core/i_tv80_core/add_614/n49 ), .Y(
        \z80_core/i_tv80_core/add_614/n21 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/add_614/U20  ( .A(
        \z80_core/i_tv80_core/add_614/n48 ), .Y(\z80_core/i_tv80_core/N306 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/add_614/U19  ( .A(
        \z80_core/i_tv80_core/add_614/n47 ), .Y(
        \z80_core/i_tv80_core/add_614/n19 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/add_614/U18  ( .A(
        \z80_core/i_tv80_core/add_614/n46 ), .Y(\z80_core/i_tv80_core/N307 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/add_614/U17  ( .A(
        \z80_core/i_tv80_core/add_614/n45 ), .Y(
        \z80_core/i_tv80_core/add_614/n17 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/add_614/U16  ( .A(
        \z80_core/i_tv80_core/add_614/n44 ), .Y(\z80_core/i_tv80_core/N308 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/add_614/U15  ( .A(
        \z80_core/i_tv80_core/add_614/n43 ), .Y(
        \z80_core/i_tv80_core/add_614/n15 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/add_614/U14  ( .A(
        \z80_core/i_tv80_core/add_614/n42 ), .Y(\z80_core/i_tv80_core/N309 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/add_614/U13  ( .A(
        \z80_core/i_tv80_core/add_614/n41 ), .Y(
        \z80_core/i_tv80_core/add_614/n13 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/add_614/U12  ( .A(
        \z80_core/i_tv80_core/add_614/n40 ), .Y(\z80_core/i_tv80_core/N310 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/add_614/U11  ( .A(
        \z80_core/i_tv80_core/add_614/n39 ), .Y(
        \z80_core/i_tv80_core/add_614/n11 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/add_614/U10  ( .A(
        \z80_core/i_tv80_core/add_614/n38 ), .Y(\z80_core/i_tv80_core/N311 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/add_614/U9  ( .A(
        \z80_core/i_tv80_core/add_614/n37 ), .Y(
        \z80_core/i_tv80_core/add_614/n9 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/add_614/U8  ( .A(
        \z80_core/i_tv80_core/add_614/n36 ), .Y(\z80_core/i_tv80_core/N312 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/add_614/U7  ( .A(
        \z80_core/i_tv80_core/add_614/n35 ), .Y(
        \z80_core/i_tv80_core/add_614/n7 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/add_614/U6  ( .A(
        \z80_core/i_tv80_core/add_614/n34 ), .Y(\z80_core/i_tv80_core/N313 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/add_614/U5  ( .A(
        \z80_core/i_tv80_core/add_614/n33 ), .Y(
        \z80_core/i_tv80_core/add_614/n5 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/add_614/U4  ( .A(
        \z80_core/i_tv80_core/add_614/n32 ), .Y(\z80_core/i_tv80_core/N314 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/add_614/U3  ( .A(
        \z80_core/i_tv80_core/add_614/n31 ), .Y(
        \z80_core/i_tv80_core/add_614/n3 ) );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/add_614/U2  ( .A(
        \z80_core/i_tv80_core/add_614/n30 ), .Y(\z80_core/i_tv80_core/N315 )
         );
  INVx1_ASAP7_75t_L \z80_core/i_tv80_core/add_614/U1  ( .A(
        \z80_core/i_tv80_core/TmpAddr [0]), .Y(\z80_core/i_tv80_core/N301 ) );
  HAxp5_ASAP7_75t_L \z80_core/i_tv80_core/add_614/U1_1_1  ( .A(
        \z80_core/i_tv80_core/TmpAddr [1]), .B(
        \z80_core/i_tv80_core/TmpAddr [0]), .CON(
        \z80_core/i_tv80_core/add_614/n55 ), .SN(
        \z80_core/i_tv80_core/add_614/n56 ) );
  HAxp5_ASAP7_75t_L \z80_core/i_tv80_core/add_614/U1_1_2  ( .A(
        \z80_core/i_tv80_core/TmpAddr [2]), .B(
        \z80_core/i_tv80_core/add_614/n27 ), .CON(
        \z80_core/i_tv80_core/add_614/n53 ), .SN(
        \z80_core/i_tv80_core/add_614/n54 ) );
  HAxp5_ASAP7_75t_L \z80_core/i_tv80_core/add_614/U1_1_3  ( .A(
        \z80_core/i_tv80_core/TmpAddr [3]), .B(
        \z80_core/i_tv80_core/add_614/n25 ), .CON(
        \z80_core/i_tv80_core/add_614/n51 ), .SN(
        \z80_core/i_tv80_core/add_614/n52 ) );
  HAxp5_ASAP7_75t_L \z80_core/i_tv80_core/add_614/U1_1_4  ( .A(
        \z80_core/i_tv80_core/TmpAddr [4]), .B(
        \z80_core/i_tv80_core/add_614/n23 ), .CON(
        \z80_core/i_tv80_core/add_614/n49 ), .SN(
        \z80_core/i_tv80_core/add_614/n50 ) );
  HAxp5_ASAP7_75t_L \z80_core/i_tv80_core/add_614/U1_1_5  ( .A(
        \z80_core/i_tv80_core/TmpAddr [5]), .B(
        \z80_core/i_tv80_core/add_614/n21 ), .CON(
        \z80_core/i_tv80_core/add_614/n47 ), .SN(
        \z80_core/i_tv80_core/add_614/n48 ) );
  HAxp5_ASAP7_75t_L \z80_core/i_tv80_core/add_614/U1_1_6  ( .A(
        \z80_core/i_tv80_core/TmpAddr [6]), .B(
        \z80_core/i_tv80_core/add_614/n19 ), .CON(
        \z80_core/i_tv80_core/add_614/n45 ), .SN(
        \z80_core/i_tv80_core/add_614/n46 ) );
  HAxp5_ASAP7_75t_L \z80_core/i_tv80_core/add_614/U1_1_7  ( .A(
        \z80_core/i_tv80_core/TmpAddr [7]), .B(
        \z80_core/i_tv80_core/add_614/n17 ), .CON(
        \z80_core/i_tv80_core/add_614/n43 ), .SN(
        \z80_core/i_tv80_core/add_614/n44 ) );
  HAxp5_ASAP7_75t_L \z80_core/i_tv80_core/add_614/U1_1_8  ( .A(
        \z80_core/i_tv80_core/TmpAddr [8]), .B(
        \z80_core/i_tv80_core/add_614/n15 ), .CON(
        \z80_core/i_tv80_core/add_614/n41 ), .SN(
        \z80_core/i_tv80_core/add_614/n42 ) );
  HAxp5_ASAP7_75t_L \z80_core/i_tv80_core/add_614/U1_1_9  ( .A(
        \z80_core/i_tv80_core/TmpAddr [9]), .B(
        \z80_core/i_tv80_core/add_614/n13 ), .CON(
        \z80_core/i_tv80_core/add_614/n39 ), .SN(
        \z80_core/i_tv80_core/add_614/n40 ) );
  HAxp5_ASAP7_75t_L \z80_core/i_tv80_core/add_614/U1_1_10  ( .A(
        \z80_core/i_tv80_core/TmpAddr [10]), .B(
        \z80_core/i_tv80_core/add_614/n11 ), .CON(
        \z80_core/i_tv80_core/add_614/n37 ), .SN(
        \z80_core/i_tv80_core/add_614/n38 ) );
  HAxp5_ASAP7_75t_L \z80_core/i_tv80_core/add_614/U1_1_11  ( .A(
        \z80_core/i_tv80_core/TmpAddr [11]), .B(
        \z80_core/i_tv80_core/add_614/n9 ), .CON(
        \z80_core/i_tv80_core/add_614/n35 ), .SN(
        \z80_core/i_tv80_core/add_614/n36 ) );
  HAxp5_ASAP7_75t_L \z80_core/i_tv80_core/add_614/U1_1_12  ( .A(
        \z80_core/i_tv80_core/TmpAddr [12]), .B(
        \z80_core/i_tv80_core/add_614/n7 ), .CON(
        \z80_core/i_tv80_core/add_614/n33 ), .SN(
        \z80_core/i_tv80_core/add_614/n34 ) );
  HAxp5_ASAP7_75t_L \z80_core/i_tv80_core/add_614/U1_1_13  ( .A(
        \z80_core/i_tv80_core/TmpAddr [13]), .B(
        \z80_core/i_tv80_core/add_614/n5 ), .CON(
        \z80_core/i_tv80_core/add_614/n31 ), .SN(
        \z80_core/i_tv80_core/add_614/n32 ) );
  HAxp5_ASAP7_75t_L \z80_core/i_tv80_core/add_614/U1_1_14  ( .A(
        \z80_core/i_tv80_core/TmpAddr [14]), .B(
        \z80_core/i_tv80_core/add_614/n3 ), .CON(
        \z80_core/i_tv80_core/add_614/n29 ), .SN(
        \z80_core/i_tv80_core/add_614/n30 ) );
endmodule

