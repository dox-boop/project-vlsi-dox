* Post-Layout Extracted 8-bit Baseline & SIMD Subcircuits from Magic

.subckt CARRY_GATE_POST cout_0 simd_mode cin_1 vdd gnd
M1000 gnd simd_mode cin_1 gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1001 a_43_32# a_15_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1002 cin_1 a_15_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1003 a_15_n12# cout_0 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1004 cin_1 simd_mode a_43_32# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1005 a_15_n12# cout_0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
C0 a_43_32# cin_1 0
C1 cin_1 a_15_n12# 0.02861f
C2 simd_mode cin_1 0.09904f
C3 gnd cout_0 0.07068f
C4 simd_mode a_15_n12# 0.00647f
C5 vdd cout_0 0.03461f
C6 gnd cin_1 0.08485f
C7 gnd a_15_n12# 0.15305f
C8 vdd cin_1 0.02749f
C9 simd_mode gnd 0.06021f
C10 a_43_32# vdd 0
C11 cout_0 a_15_n12# 0.02747f
C12 vdd a_15_n12# 0.10755f
C13 simd_mode vdd 0.03181f
C14 cin_1 0 0.12122f
C15 simd_mode 0 0.19083f
C16 a_15_n12# 0 0.31773f
C17 cout_0 0 0.20607f
C18 gnd 0 0.24369f
C19 vdd 0 3.65227f

.ends CARRY_GATE_POST

.subckt CLA8_BASE_POST a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin s0 s1 s2 s3 s4 s5 s6 s7 cout c4_inter vdd gnd
M1000 s6 a_269_608# a_423_728# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1001 gnd b3 a_81_360# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1002 a_193_356# a_119_n12# a_167_356# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1003 a_167_528# a_119_484# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1004 a_231_484# a_193_480# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1005 gnd a_53_n12# a_193_356# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1006 a_81_856# b7 a_81_900# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1007 a_231_852# a_119_608# a_193_852# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1008 a_193_480# a_53_484# a_167_528# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1009 a_119_32# a_53_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1010 a_414_280# a_269_112# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1011 a_385_528# a_119_484# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1012 a_269_112# a_231_108# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1013 s1 a_385_112# a_414_156# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1014 gnd a_53_608# a_231_728# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1015 a_119_732# a_81_732# a_119_776# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1016 a_385_732# a_119_732# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1017 a_471_608# s5 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1018 a_241_280# a_53_112# a_203_280# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1019 a_119_236# a_53_236# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1020 gnd a_231_484# a_385_608# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1021 a_167_232# cin gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1022 s7 a_385_856# a_414_900# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1023 a_81_856# a7 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1024 a_167_404# cin vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1025 a_15_356# a3 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1026 a_53_236# a_15_280# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1027 a_53_n12# a_15_32# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1028 vdd a_119_732# a_414_776# vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1029 a_471_n12# s0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1030 a_385_n12# cin a_385_32# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1031 a_15_528# a4 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1032 a_81_608# b5 a_81_652# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1033 a_81_112# a1 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1034 a_279_900# a_119_856# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1035 a_193_852# a_119_484# a_167_852# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1036 gnd a_53_484# a_193_852# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1037 a_203_776# a_119_608# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1038 a_269_232# a_119_236# a_231_232# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1039 a_385_484# a_119_484# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1040 gnd a_385_484# s4 gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1041 a_241_404# a_119_236# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1042 s5 a_385_608# a_414_652# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1043 a_119_528# a_53_484# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1044 gnd a_385_n12# s0 gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1045 a_167_156# cin vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1046 a_53_856# a_15_900# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1047 a_119_732# a_53_732# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1048 a_385_236# a_269_112# a_385_280# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1049 gnd cin a_385_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1050 gnd a_81_608# a_119_608# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1051 a_167_900# c4_inter vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1052 a_15_852# a7 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1053 gnd a_53_360# a_307_356# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1054 a_15_776# b6 a_15_728# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1055 a_81_404# a3 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1056 a_53_112# a_15_156# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1057 a_167_776# a_119_484# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1058 a_203_776# a_53_484# a_167_776# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1059 vdd b2 a_15_280# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1060 a_269_112# a_231_108# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1061 a_385_776# a_119_732# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1062 a_119_n12# a_81_n12# a_119_32# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1063 s2 a_269_112# a_423_232# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1064 a_241_900# a_119_732# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1065 a_119_484# a_53_484# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1066 a_414_404# a_307_236# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1067 gnd a_385_112# s1 gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1068 gnd a_307_732# a_385_856# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1069 a_167_480# c4_inter gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1070 a_167_n16# cin gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1071 a_471_236# s2 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1072 a_167_652# c4_inter vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1073 gnd a_53_112# a_231_232# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1074 a_241_404# a_53_112# a_203_404# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1075 a_15_776# a6 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1076 a_119_236# a_81_236# a_119_280# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1077 gnd a_81_n12# a_119_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1078 gnd a_231_n12# a_385_112# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1079 a_81_156# a1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1080 a_423_728# a_119_732# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1081 a_53_360# a_15_404# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1082 a_81_360# a3 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1083 gnd a_53_856# a_307_852# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1084 gnd b2 a_81_236# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1085 a_81_900# a7 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1086 vdd a_119_236# a_414_280# vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1087 a_231_728# a_119_608# a_193_728# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1088 a_269_608# a_231_604# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1089 gnd a_53_236# a_269_356# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1090 a_414_156# a_231_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1091 a_119_776# a_53_732# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1092 a_203_280# a_119_112# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1093 a_231_n12# a_193_n16# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1094 a_385_608# a_119_608# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1095 a_471_484# s4 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1096 a_414_900# a_307_732# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1097 gnd a_385_608# s5 gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1098 a_167_108# cin gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1099 a_231_108# a_53_112# a_203_156# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1100 gnd a_81_856# a_119_856# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1101 a_471_732# s6 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1102 a_53_112# a_15_156# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1103 a_241_900# a_53_608# a_203_900# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1104 a_385_360# a_307_236# a_385_404# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1105 a_81_652# a5 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1106 a_53_360# a_15_404# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1107 a_307_236# a_269_232# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1108 a_81_484# b4 a_81_528# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1109 gnd a_81_112# a_119_112# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1110 a_53_856# a_15_900# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1111 gnd b6 a_81_732# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1112 a_193_728# a_119_484# a_167_728# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1113 gnd a_53_484# a_193_728# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1114 s4 c4_inter a_423_480# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1115 s0 cin a_423_n16# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1116 a_15_280# b2 a_15_232# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1117 gnd a_53_732# a_269_852# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1118 a_414_652# a_231_484# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1119 vdd b3 a_15_404# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1120 gnd a_385_360# s3 gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1121 a_167_280# a_119_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1122 a_203_280# a_53_n12# a_167_280# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1123 s4 a_385_484# a_414_528# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1124 a_471_484# s4 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1125 a_385_280# a_119_236# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1126 a_385_n12# a_119_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1127 a_231_604# a_53_608# a_203_652# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1128 a_119_608# a_53_608# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1129 a_385_112# a_231_n12# a_385_156# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1130 a_167_604# c4_inter gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1131 gnd a_307_236# a_385_360# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1132 a_307_356# a_119_360# a_269_356# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1133 a_385_856# a_307_732# a_385_900# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1134 a_15_728# a6 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1135 a_53_608# a_15_652# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1136 a_307_732# a_269_728# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1137 gnd b4 a_81_484# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1138 a_119_360# a_81_360# a_119_404# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1139 a_15_280# a2 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1140 vdd b1 a_15_156# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1141 a_269_728# a_53_732# a_241_776# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1142 a_423_232# a_119_236# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1143 a_385_856# a_119_856# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1144 vdd a_119_360# a_414_404# vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1145 s1 a_231_n12# a_423_108# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1146 a_471_732# s6 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1147 a_53_n12# a_15_32# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1148 vdd b7 a_15_900# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1149 gnd a_385_856# s7 gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1150 a_167_356# cin gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1151 a_231_232# a_119_112# a_193_232# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1152 cout a_307_852# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1153 a_167_528# c4_inter vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1154 a_203_404# a_119_112# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1155 gnd a_53_112# a_231_108# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1156 a_385_608# a_231_484# a_385_652# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1157 a_119_280# a_53_236# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1158 a_119_n12# a_53_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1159 a_385_112# a_119_112# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1160 a_119_112# a_81_112# a_119_156# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1161 a_307_852# a_119_856# a_269_852# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1162 gnd a_81_360# a_119_360# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1163 a_81_732# b6 a_81_776# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1164 a_81_236# a2 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1165 a_119_856# a_81_856# a_119_900# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1166 a_269_356# a_119_236# a_231_356# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1167 vdd a_119_112# a_414_156# vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1168 a_15_528# b4 a_15_480# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1169 a_15_32# b0 a_15_n16# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1170 a_81_32# a0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1171 vdd b5 a_15_652# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1172 s6 a_385_732# a_414_776# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1173 a_203_156# a_119_112# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1174 a_193_232# a_119_n12# a_167_232# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1175 vdd a_119_856# a_414_900# vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1176 s5 a_231_484# a_423_604# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1177 gnd a_53_n12# a_193_232# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1178 a_119_856# a_53_856# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1179 a_167_852# c4_inter gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1180 a_167_404# a_119_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1181 a_203_404# a_53_n12# a_167_404# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1182 a_471_608# s5 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1183 a_385_404# a_119_360# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1184 a_203_900# a_119_608# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1185 gnd a_53_608# a_231_604# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1186 a_307_732# a_269_728# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1187 a_119_112# a_53_112# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1188 a_119_608# a_81_608# a_119_652# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1189 a_81_528# a4 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1190 c4_inter a_307_356# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1191 a_53_236# a_15_280# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1192 a_81_732# a6 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1193 a_423_480# a_119_484# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1194 a_499_856# cout gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1195 gnd b5 a_81_608# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1196 a_423_n16# a_119_n12# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1197 a_15_232# a2 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1198 a_269_852# a_119_732# a_231_852# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1199 vdd a_119_608# a_414_652# vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1200 a_15_404# a3 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1201 s3 a_307_236# a_423_356# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1202 vdd a_119_n12# a_414_32# vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1203 a_15_156# b1 a_15_108# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1204 gnd a_53_732# a_269_728# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1205 a_414_528# c4_inter vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1206 a_203_156# a_53_n12# a_167_156# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1207 a_167_156# a_119_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1208 a_167_32# a_119_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1209 a_385_156# a_119_112# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1210 a_167_776# c4_inter vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1211 a_203_652# a_119_608# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1212 gnd a_53_112# a_231_356# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1213 a_269_232# a_53_236# a_241_280# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1214 a_167_900# a_119_484# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1215 a_385_360# a_119_360# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1216 a_203_900# a_53_484# a_167_900# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1217 a_471_n12# s0 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1218 gnd a_269_112# a_385_236# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1219 a_471_236# s2 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1220 a_385_900# a_119_856# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1221 a_53_484# a_15_528# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1222 a_81_484# a4 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1223 a_119_404# a_53_360# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1224 c4_inter a_307_356# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1225 a_15_32# a0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1226 a_53_732# a_15_776# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1227 cout a_307_852# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1228 a_15_156# a1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1229 a_241_776# a_119_732# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1230 a_81_236# b2 a_81_280# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1231 gnd b0 a_81_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1232 a_81_n12# b0 a_81_32# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1233 a_423_108# a_119_112# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1234 s7 a_307_732# a_423_852# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1235 a_193_480# a_119_484# a_167_480# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1236 gnd a_53_484# a_193_480# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1237 a_307_356# a_53_360# a_279_404# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1238 a_15_900# a7 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1239 a_167_652# a_119_484# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1240 a_15_652# b5 a_15_604# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1241 gnd a_53_n12# a_193_n16# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1242 a_193_n16# a_119_n12# a_167_n16# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1243 gnd a_385_732# s6 gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1244 a_203_652# a_53_484# a_167_652# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1245 a_231_108# a_119_112# a_193_108# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1246 a_471_856# s7 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1247 a_385_652# a_119_608# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1248 s2 a_385_236# a_414_280# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1249 gnd a_53_608# a_231_852# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1250 a_385_484# c4_inter a_385_528# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1251 a_119_156# a_53_112# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1252 a_53_484# a_15_528# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1253 a_119_360# a_53_360# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1254 a_81_776# a6 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1255 gnd a_269_608# a_385_732# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1256 a_471_112# s1 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1257 gnd a_81_236# a_119_236# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1258 a_119_900# a_53_856# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1259 a_15_480# a4 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1260 a_307_236# a_269_232# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1261 a_193_n16# a_53_n12# a_167_32# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1262 gnd b7 a_81_856# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1263 a_15_n16# a0 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1264 a_15_652# a5 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1265 a_15_404# b3 a_15_356# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1266 a_414_776# a_269_608# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1267 a_423_604# a_119_608# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1268 vdd b4 a_15_528# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1269 a_414_32# cin vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1270 a_269_608# a_231_604# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1271 a_193_108# a_119_n12# a_167_108# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1272 gnd b1 a_81_112# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1273 a_307_852# a_53_856# a_279_900# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1274 gnd a_53_n12# a_193_108# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1275 a_499_856# cout vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1276 a_241_776# a_53_608# a_203_776# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1277 a_167_728# c4_inter gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1278 a_231_604# a_119_608# a_193_604# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1279 gnd c4_inter a_385_484# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1280 gnd a_53_236# a_269_232# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1281 a_119_652# a_53_608# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1282 a_279_404# a_53_236# a_241_404# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1283 a_167_280# cin vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1284 a_53_732# a_15_776# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1285 a_231_n12# a_193_n16# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1286 a_119_484# a_81_484# a_119_528# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1287 a_471_360# s3 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1288 vdd b0 a_15_32# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1289 gnd a_81_732# a_119_732# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1290 a_81_608# a5 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1291 a_423_356# a_119_360# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1292 a_385_32# a_119_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1293 a_15_108# a1 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1294 a_15_900# b7 a_15_852# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1295 a_269_728# a_119_732# a_231_728# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1296 vdd a_119_484# a_414_528# vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1297 a_81_360# b3 a_81_404# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1298 a_231_356# a_119_112# a_193_356# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1299 a_241_280# a_119_236# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1300 a_193_604# a_119_484# a_167_604# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1301 a_231_484# a_193_480# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1302 a_385_732# a_269_608# a_385_776# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1303 gnd a_53_484# a_193_604# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1304 a_385_236# a_119_236# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1305 a_471_112# s1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1306 gnd a_385_236# s2 gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1307 gnd a_81_484# a_119_484# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1308 s3 a_385_360# a_414_404# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1309 a_471_360# s3 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1310 a_279_900# a_53_732# a_241_900# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1311 a_471_856# s7 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1312 a_53_608# a_15_652# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1313 a_81_280# a2 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1314 a_167_32# cin vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1315 a_81_n12# a0 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1316 a_423_852# a_119_856# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1317 vdd b6 a_15_776# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1318 a_15_604# a5 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1319 a_279_404# a_119_360# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1320 s0 a_385_n12# a_414_32# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1321 a_81_112# b1 a_81_156# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
C0 a_193_356# a_119_112# 0.04048f
C1 b5 a_15_652# 0.04261f
C2 vdd a_167_528# 0.17567f
C3 a_53_608# a_193_852# 0
C4 a_119_608# a_231_852# 0.0039f
C5 a_269_112# a_119_236# 0.09889f
C6 a_15_404# gnd 0.11258f
C7 vdd a_119_156# 0
C8 b0 a_15_32# 0.04261f
C9 b1 a_53_112# 0.00714f
C10 a_241_900# a_119_732# 0.0218f
C11 a_241_404# a_53_112# 0.00323f
C12 a_193_604# a_231_604# 0.07945f
C13 a_269_852# a_119_856# 0.01365f
C14 a_15_n16# b0 0
C15 a_81_528# a_53_484# 0
C16 a_119_528# a_119_484# 0
C17 a_414_32# vdd 0.12442f
C18 a_423_852# gnd 0
C19 a_119_608# a_53_732# 0.00641f
C20 a_15_604# a_15_652# 0
C21 vdd s2 0.05223f
C22 vdd a_119_n12# 0.44551f
C23 a_203_404# a_241_404# 0.08288f
C24 a_167_776# a_119_484# 0.02947f
C25 a_385_484# gnd 0.12911f
C26 vdd a_119_652# 0
C27 a_269_608# a_385_732# 0.12204f
C28 s4 a_385_484# 0.03243f
C29 vdd a_414_776# 0.12442f
C30 a_231_728# a_119_608# 0.0039f
C31 a_119_608# gnd 0.45466f
C32 a_53_484# a_167_528# 0.03999f
C33 vdd a_167_280# 0.17567f
C34 a_119_484# a_385_528# 0
C35 a_119_112# a_385_156# 0
C36 a_53_112# a_203_156# 0.03999f
C37 a_269_852# a_119_732# 0.0039f
C38 c4_inter a_119_360# 1.48549f
C39 a_119_n12# a_167_32# 0.02947f
C40 a_15_232# a_15_280# 0
C41 a_167_900# gnd 0
C42 vdd b2 0.0658f
C43 a_241_776# a_269_728# 0.08288f
C44 a_119_n12# a_193_232# 0.0039f
C45 a_53_732# a_81_776# 0
C46 a_119_608# a_53_608# 1.1162f
C47 a_414_156# a_119_112# 0.00225f
C48 a_119_360# a_414_404# 0.00225f
C49 a_414_404# a_385_360# 0.00133f
C50 a_203_900# a_119_608# 0.0218f
C51 a_167_776# a_203_776# 0.08288f
C52 a_53_n12# a_119_236# 0.00672f
C53 vdd a_307_356# 0.05187f
C54 a_193_356# a_119_n12# 0.0039f
C55 a_167_356# a_53_n12# 0
C56 vdd a_167_404# 0.17567f
C57 a_167_900# a_203_900# 0.08288f
C58 gnd s5 0.17056f
C59 vdd s3 0.05223f
C60 a_119_484# a_167_604# 0.04048f
C61 b3 a_81_360# 0.19355f
C62 gnd b7 0.15401f
C63 b2 a_15_280# 0.04261f
C64 a_167_156# a_203_156# 0.08288f
C65 a_385_608# gnd 0.12911f
C66 a_119_112# a_119_156# 0
C67 a_15_728# b6 0
C68 a_193_108# a_53_n12# 0.05211f
C69 vdd a_53_360# 1.55279f
C70 c4_inter a_385_484# 0.12204f
C71 c4_inter a_119_608# 0.00687f
C72 a_119_856# a_414_900# 0.00225f
C73 a_81_732# a_53_732# 0.02634f
C74 vdd a_53_732# 1.38956f
C75 vdd a_241_280# 0.12282f
C76 a_119_856# a_307_732# 0.09889f
C77 a_81_732# gnd 0.22367f
C78 a_167_900# c4_inter 0.00323f
C79 vdd gnd 0.44246f
C80 a_53_n12# a_203_156# 0.00511f
C81 vdd s4 0.05223f
C82 a_53_856# gnd 0.19355f
C83 a_385_856# gnd 0.12911f
C84 a_119_n12# a_119_112# 0.00672f
C85 a_81_n12# a_119_n12# 0.24962f
C86 a_15_32# a_53_n12# 0.02712f
C87 a6 vdd 0.07161f
C88 a_414_776# s6 0.05556f
C89 a6 a_81_732# 0.02472f
C90 a_423_852# s7 0
C91 a_279_404# a_307_356# 0.08288f
C92 vdd a_81_112# 0.06187f
C93 a_269_112# a_385_236# 0.12204f
C94 gnd a_167_32# 0
C95 vdd a_53_608# 1.24737f
C96 vdd a_15_528# 0.17301f
C97 a_193_232# gnd 0.12723f
C98 a_119_732# a_307_732# 0.4608f
C99 a0 a_15_32# 0.03159f
C100 a_203_900# vdd 0.12282f
C101 a_385_280# a_119_236# 0
C102 a_385_112# s1 0.03243f
C103 a_53_484# a_53_732# 0.00641f
C104 a1 a_53_112# 0.04764f
C105 a_119_856# a_119_900# 0
C106 a_193_728# a_231_728# 0.07945f
C107 a_193_728# gnd 0.12723f
C108 a_119_236# a_231_356# 0.04048f
C109 a_53_360# a_279_404# 0.03999f
C110 a_193_356# gnd 0.12723f
C111 a_167_604# a_193_604# 0.07945f
C112 a_53_484# gnd 0.44282f
C113 vdd a_119_776# 0
C114 a_269_112# a_414_280# 0.00225f
C115 gnd a_15_280# 0.11258f
C116 a_53_732# a_279_900# 0.00323f
C117 a_53_236# a_119_236# 1.24003f
C118 a_193_480# a_231_484# 0.02736f
C119 a_119_608# a_231_604# 0.00299f
C120 a_193_n16# a_231_n12# 0.02736f
C121 a_307_236# a_119_236# 0.4608f
C122 a_15_604# b5 0
C123 a_279_900# gnd 0
C124 vdd cin 0.35507f
C125 a_193_728# a_53_608# 0
C126 a_279_404# gnd 0
C127 a_53_484# a_53_608# 0.00641f
C128 a_119_484# a_119_732# 0.00672f
C129 a_471_484# gnd 0.0573f
C130 a_119_484# a_167_852# 0.04048f
C131 a_167_652# gnd 0
C132 s4 a_471_484# 0.02707f
C133 a_53_484# a_15_528# 0.02712f
C134 a_241_776# a_53_732# 0.03999f
C135 a_167_n16# a_119_n12# 0.01365f
C136 a_241_404# a_53_236# 0.01224f
C137 vdd a_81_484# 0.06187f
C138 vdd c4_inter 0.44824f
C139 a_203_900# a_53_484# 0.00323f
C140 a_15_232# b2 0
C141 cin a_167_32# 0.00541f
C142 vdd a2 0.07161f
C143 a_414_32# a_119_n12# 0.00225f
C144 a_167_480# a_193_480# 0.07945f
C145 a_241_776# gnd 0
C146 a_81_856# b7 0.19355f
C147 a_119_732# a_385_732# 0.07462f
C148 a_203_652# a_119_608# 0.02947f
C149 a_471_608# s5 0.02707f
C150 a_193_108# a_231_108# 0.07945f
C151 a_15_356# a_15_404# 0
C152 vdd a_414_404# 0.12442f
C153 s6 gnd 0.17056f
C154 a_119_n12# a_167_108# 0.04048f
C155 a_471_112# s1 0.02707f
C156 a_167_280# a_119_n12# 0.02947f
C157 a_241_776# a_53_608# 0.00511f
C158 a_119_112# gnd 0.45466f
C159 a_81_n12# gnd 0.22367f
C160 a_499_856# gnd 0.0573f
C161 a_269_232# a_241_280# 0.08288f
C162 vdd a_81_856# 0.06187f
C163 vdd s7 0.05223f
C164 a_231_108# a_203_156# 0.08288f
C165 a_269_232# gnd 0.20545f
C166 a_269_728# a_53_732# 0.05043f
C167 a_53_856# a_81_856# 0.02634f
C168 a_385_856# s7 0.03243f
C169 a_81_112# a_119_112# 0.24962f
C170 a3 a_81_360# 0.02472f
C171 a_119_484# a_193_480# 0.00299f
C172 a_53_484# a_81_484# 0.02634f
C173 c4_inter a_53_484# 0.00656f
C174 a_231_728# a_269_728# 0.07945f
C175 gnd a7 0.15344f
C176 a_269_728# gnd 0.20545f
C177 a_53_236# a_81_236# 0.02634f
C178 a2 a_15_280# 0.03159f
C179 vdd a_471_608# 0.07244f
C180 a_423_604# gnd 0
C181 b1 a_15_156# 0.04261f
C182 a_167_404# a_119_n12# 0.0218f
C183 vdd a_231_604# 0.05187f
C184 a_231_n12# a_385_112# 0.12204f
C185 c4_inter a_167_652# 0.00541f
C186 a_119_608# a_269_608# 0.72197f
C187 a_167_528# gnd 0
C188 a_193_232# a_231_232# 0.07945f
C189 a_15_232# gnd 0
C190 a_15_652# a5 0.03159f
C191 cin a_119_112# 0.00687f
C192 vdd b0 0.0658f
C193 a_385_484# a_385_528# 0
C194 vdd a_385_900# 0
C195 a_167_n16# gnd 0.08679f
C196 a_307_732# a_414_900# 0.00225f
C197 a_385_856# a_385_900# 0
C198 vdd a_203_652# 0.12282f
C199 vdd b4 0.0658f
C200 a_385_236# a_385_280# 0
C201 s3 a_423_356# 0
C202 a_15_852# b7 0
C203 s2 gnd 0.17056f
C204 vdd a_81_32# 0
C205 a_119_n12# gnd 0.53586f
C206 a_119_484# a_231_484# 0.98314f
C207 a_167_108# gnd 0.08679f
C208 a_307_852# cout 0.02736f
C209 a_167_280# gnd 0
C210 a_119_856# a_307_852# 0.00299f
C211 vdd s0 0.05223f
C212 a_81_528# a_81_484# 0
C213 gnd b2 0.15401f
C214 vdd a_53_112# 1.24737f
C215 vdd a_193_n16# 0.05187f
C216 a_423_108# gnd 0
C217 a_385_776# a_119_732# 0
C218 a_81_360# a_119_360# 0.24962f
C219 a_53_360# a_307_356# 0.05043f
C220 vdd a_81_900# 0
C221 a_119_484# a_167_480# 0.01365f
C222 a_53_856# a_81_900# 0
C223 a_53_484# a_203_652# 0.00511f
C224 vdd a_269_112# 0.15854f
C225 a_53_484# b4 0.00714f
C226 a_423_356# gnd 0
C227 c4_inter a_167_528# 0.00541f
C228 a_231_356# a_269_356# 0.07945f
C229 a_167_n16# cin 0.00506f
C230 a_193_n16# a_167_32# 0.08288f
C231 a_307_356# gnd 0.20545f
C232 a_193_232# a_53_112# 0
C233 a_231_232# a_119_112# 0.0039f
C234 vdd a_203_404# 0.12282f
C235 a_53_732# a_231_852# 0
C236 vdd a_269_608# 0.15854f
C237 a_53_236# a_269_356# 0.05211f
C238 vdd a_119_528# 0
C239 a_167_404# gnd 0
C240 a_414_32# cin 0.00225f
C241 a_81_856# a7 0.02472f
C242 s3 gnd 0.17056f
C243 a_231_852# gnd 0.12723f
C244 a_167_652# a_203_652# 0.08288f
C245 a_269_232# a_231_232# 0.07945f
C246 cin a_119_n12# 0.10576f
C247 a_385_32# a_385_n12# 0
C248 a_119_360# a_307_236# 0.09889f
C249 a_167_776# vdd 0.17567f
C250 a_193_356# a_53_112# 0
C251 cin a_167_108# 0.00506f
C252 b5 a_81_608# 0.19355f
C253 a_307_236# a_385_360# 0.12204f
C254 a_167_728# a_119_484# 0.04048f
C255 vdd a_385_528# 0
C256 a_167_280# cin 0.00541f
C257 a_53_608# a_231_852# 0.05211f
C258 a_167_852# a_193_852# 0.07945f
C259 a_53_360# gnd 0.19355f
C260 b0 a_81_n12# 0.19355f
C261 vdd a_167_156# 0.17567f
C262 a_15_156# a_15_108# 0
C263 a_241_404# a_119_236# 0.0218f
C264 a_53_732# gnd 0.27619f
C265 a_241_280# gnd 0
C266 a_269_852# a_307_852# 0.07945f
C267 a6 a_53_732# 0.04764f
C268 a_231_728# gnd 0.12723f
C269 a_471_n12# vdd 0.07244f
C270 a2 b2 0.12891f
C271 s4 gnd 0.17056f
C272 a_167_232# a_193_232# 0.07945f
C273 a3 b3 0.12891f
C274 a6 gnd 0.15344f
C275 a_81_n12# a_81_32# 0
C276 a_53_608# a_53_732# 0.00641f
C277 a1 a_15_156# 0.03159f
C278 vdd a_53_n12# 1.10518f
C279 a_167_404# cin 0.00323f
C280 a_167_776# a_53_484# 0.03999f
C281 vdd a_385_112# 0.10113f
C282 a_81_112# gnd 0.22367f
C283 vdd a_471_732# 0.07244f
C284 a_231_728# a_53_608# 0.05211f
C285 a_53_608# gnd 0.3595f
C286 vdd a_203_280# 0.12282f
C287 a_119_484# a_414_528# 0.00225f
C288 a_15_528# gnd 0.11258f
C289 c4_inter a_307_356# 0.02736f
C290 a_119_112# a_53_112# 1.1162f
C291 a_53_n12# a_167_32# 0.03999f
C292 a_203_900# gnd 0
C293 b5 a5 0.12891f
C294 a_53_n12# a_193_232# 0.05211f
C295 vdd a0 0.07161f
C296 a_119_608# a_119_732# 0.00672f
C297 a_81_236# a_119_236# 0.24962f
C298 a_269_112# a_119_112# 0.72197f
C299 b6 a_15_776# 0.04261f
C300 vdd a_15_652# 0.17301f
C301 a_269_608# s6 0.00577f
C302 a_414_404# s3 0.05556f
C303 vdd a4 0.07161f
C304 a_203_404# a_119_112# 0.0218f
C305 a_203_900# a_53_608# 0.01224f
C306 a_193_356# a_53_n12# 0.05211f
C307 cin gnd 1.3706f
C308 a_53_484# a_167_604# 0
C309 a_119_484# a_193_604# 0.0039f
C310 c4_inter a_53_732# 0.00656f
C311 a_81_484# gnd 0.22367f
C312 c4_inter gnd 0.68909f
C313 s4 c4_inter 0.00577f
C314 gnd a2 0.15344f
C315 vdd a_471_112# 0.07244f
C316 vdd a_81_360# 0.06187f
C317 vdd cout 0.17789f
C318 a_167_n16# a_193_n16# 0.07945f
C319 c4_inter a_53_608# 0.00656f
C320 a_53_484# a4 0.04764f
C321 vdd a_119_856# 0.24803f
C322 a_414_32# s0 0.05556f
C323 vdd a_385_280# 0
C324 a_53_856# a_119_856# 1.40362f
C325 a_119_856# a_385_856# 0.07462f
C326 a_15_n16# a_15_32# 0
C327 a_385_156# a_385_112# 0
C328 a_81_856# gnd 0.22367f
C329 a_385_236# a_119_236# 0.07462f
C330 s7 gnd 0.17056f
C331 a_471_732# s6 0.02707f
C332 a_119_n12# a_53_112# 0.00641f
C333 a_53_n12# a_119_112# 0.00672f
C334 a_193_n16# a_119_n12# 0.00299f
C335 a_119_112# a_385_112# 0.07462f
C336 a_81_n12# a_53_n12# 0.02634f
C337 vdd a_53_236# 1.38956f
C338 a_203_280# a_119_112# 0.02947f
C339 a_119_280# a_119_236# 0
C340 vdd a_81_404# 0
C341 vdd a_231_108# 0.05187f
C342 vdd a_307_236# 0.15854f
C343 a_269_112# s2 0.00577f
C344 a_81_732# a_119_732# 0.24962f
C345 vdd a_119_732# 0.28317f
C346 a_414_156# a_385_112# 0.00133f
C347 a_231_232# gnd 0.12723f
C348 a_471_608# gnd 0.0573f
C349 b3 a_15_404# 0.04261f
C350 a_241_900# vdd 0.12282f
C351 a0 a_81_n12# 0.02472f
C352 b1 a_15_108# 0
C353 a_414_280# a_119_236# 0.00225f
C354 a_231_604# gnd 0.20545f
C355 a_385_776# a_385_732# 0
C356 a_414_776# a_269_608# 0.00225f
C357 a_53_236# a_81_280# 0
C358 a_119_236# a_269_356# 0.0039f
C359 a_119_856# a_279_900# 0.02947f
C360 a_193_356# a_231_356# 0.07945f
C361 b0 gnd 0.15401f
C362 a_119_608# a_231_484# 0.09889f
C363 a_53_608# a_231_604# 0.05043f
C364 a1 b1 0.12891f
C365 a_119_n12# a_167_232# 0.04048f
C366 a_53_236# a_15_280# 0.02712f
C367 a_119_n12# a_167_156# 0.02947f
C368 a_15_480# gnd 0
C369 a_53_484# a_119_732# 0.00672f
C370 a_119_484# a_193_852# 0.0039f
C371 a_53_484# a_167_852# 0
C372 a_203_652# gnd 0
C373 b4 gnd 0.15401f
C374 a_423_852# a_307_732# 0
C375 vdd a_15_156# 0.17301f
C376 a_279_404# a_53_236# 0.00323f
C377 vdd a_193_480# 0.05187f
C378 a_167_404# a_203_404# 0.08288f
C379 a_15_480# a_15_528# 0
C380 a_203_652# a_53_608# 0.03999f
C381 a_385_652# a_119_608# 0
C382 a_499_856# cout 0.03052f
C383 a_241_900# a_279_900# 0.08288f
C384 b4 a_15_528# 0.04261f
C385 a_119_n12# a_53_n12# 0.99238f
C386 vdd a_471_360# 0.07244f
C387 a_241_280# a_53_112# 0.00511f
C388 vdd b5 0.0658f
C389 a_423_728# s6 0
C390 gnd s0 0.17056f
C391 a_53_n12# a_167_108# 0
C392 a_231_484# s5 0.00577f
C393 a_53_112# gnd 0.3595f
C394 a_167_280# a_53_n12# 0.03999f
C395 a_241_776# a_119_732# 0.02947f
C396 a_15_728# gnd 0
C397 a_193_n16# gnd 0.20545f
C398 a_119_112# a_231_356# 0.0039f
C399 a_15_356# gnd 0
C400 a_15_852# gnd 0
C401 a_167_280# a_203_280# 0.08288f
C402 a_53_236# a_119_112# 0.00641f
C403 a_269_112# gnd 0.24644f
C404 a_231_108# a_119_112# 0.00299f
C405 a_81_112# a_53_112# 0.02634f
C406 a_231_484# a_385_608# 0.12204f
C407 a_53_484# a_193_480# 0.05043f
C408 a_119_484# a_385_484# 0.07462f
C409 a_203_404# gnd 0
C410 a_269_608# gnd 0.24644f
C411 a_53_236# a_269_232# 0.05043f
C412 a_119_484# a_119_608# 0.00672f
C413 a_81_608# a_81_652# 0
C414 a_269_232# a_307_236# 0.02736f
C415 a_167_900# a_119_484# 0.0218f
C416 a_167_404# a_53_n12# 0.01224f
C417 vdd a_81_156# 0
C418 a_15_900# b7 0.04261f
C419 a_167_776# gnd 0
C420 a_231_n12# s1 0.00577f
C421 vdd a_231_484# 0.15854f
C422 a_119_732# a_269_728# 0.00299f
C423 a_81_484# b4 0.19355f
C424 a_385_652# a_385_608# 0
C425 vdd b3 0.0658f
C426 a_167_232# gnd 0.08679f
C427 cin s0 0.00577f
C428 a_167_156# gnd 0
C429 a_81_608# a5 0.02472f
C430 a_203_776# a_119_608# 0.02947f
C431 cin a_53_112# 0.00656f
C432 a_385_484# a_414_528# 0.00133f
C433 vdd a_414_900# 0.12442f
C434 a_414_652# a_231_484# 0.00225f
C435 vdd a_15_776# 0.17301f
C436 a_385_856# a_414_900# 0.00133f
C437 vdd a_15_900# 0.17301f
C438 vdd a_307_732# 0.15854f
C439 vdd a_385_652# 0
C440 a_471_n12# gnd 0.0573f
C441 a_15_900# a_53_856# 0.02712f
C442 a_307_732# a_385_856# 0.12204f
C443 a_385_236# a_414_280# 0.00133f
C444 a3 a_15_404# 0.03159f
C445 vdd a_119_32# 0
C446 a_53_n12# gnd 0.44282f
C447 gnd a_385_112# 0.12911f
C448 a_203_280# a_241_280# 0.08288f
C449 a_471_732# gnd 0.0573f
C450 a_167_604# gnd 0.08679f
C451 a_203_280# gnd 0
C452 a_119_n12# a_53_236# 0.00641f
C453 a_423_480# gnd 0
C454 a_423_480# s4 0
C455 a_385_32# vdd 0
C456 vdd a_119_236# 0.28317f
C457 vdd a_385_n12# 0.10113f
C458 a_203_652# a_231_604# 0.08288f
C459 a_414_776# a_119_732# 0.00225f
C460 a0 gnd 0.15344f
C461 a_119_608# a_193_604# 0.01365f
C462 cin a_167_232# 0.00506f
C463 vdd a_119_484# 0.44551f
C464 a_53_236# b2 0.00714f
C465 vdd a_119_900# 0
C466 cin a_167_156# 0.00541f
C467 a_167_776# c4_inter 0.00541f
C468 a_15_652# gnd 0.11258f
C469 a_81_856# a_81_900# 0
C470 a_193_480# a_167_528# 0.08288f
C471 a4 gnd 0.15344f
C472 vdd b1 0.0658f
C473 a_231_232# a_53_112# 0.05211f
C474 vdd a_241_404# 0.12282f
C475 vdd a_385_732# 0.10113f
C476 a_119_360# a_269_356# 0.01365f
C477 a_15_652# a_53_608# 0.02712f
C478 a_81_608# a_119_608# 0.24962f
C479 a_307_236# a_423_356# 0
C480 a_15_480# b4 0
C481 a_53_360# a_81_360# 0.02634f
C482 cin a_53_n12# 0.00656f
C483 a4 a_15_528# 0.03159f
C484 a_119_404# a_119_360# 0
C485 a_119_360# a_385_360# 0.07462f
C486 a_203_776# vdd 0.12282f
C487 a_167_728# a_193_728# 0.07945f
C488 a_471_112# gnd 0.0573f
C489 a_307_236# s3 0.00577f
C490 a_193_728# a_119_484# 0.0039f
C491 a_167_728# a_53_484# 0
C492 vdd a_414_528# 0.12442f
C493 a_167_356# a_193_356# 0.07945f
C494 a_119_732# a_231_852# 0.04048f
C495 a_119_484# a_53_484# 0.99238f
C496 a_81_360# gnd 0.22367f
C497 vdd a_203_156# 0.12282f
C498 cout gnd 0.13261f
C499 a_231_604# a_269_608# 0.02736f
C500 vdd a_15_32# 0.17301f
C501 c4_inter a_167_604# 0.00506f
C502 a_119_856# gnd 0.29295f
C503 a_471_856# vdd 0.07244f
C504 a_423_480# c4_inter 0
C505 a_423_604# a_231_484# 0
C506 a_53_360# a_81_404# 0
C507 a_423_728# gnd 0
C508 a_119_484# a_167_652# 0.02947f
C509 vdd a_81_236# 0.06187f
C510 a_231_356# gnd 0.12723f
C511 a_53_236# a_241_280# 0.03999f
C512 a_119_732# a_53_732# 1.24003f
C513 a_53_236# gnd 0.27619f
C514 a_241_404# a_279_404# 0.08288f
C515 vdd s1 0.05223f
C516 a_203_776# a_53_484# 0.00511f
C517 a_231_108# gnd 0.20545f
C518 a_15_900# a7 0.03159f
C519 a_269_728# a_307_732# 0.02736f
C520 a_307_236# gnd 0.24644f
C521 a_231_728# a_119_732# 0.01365f
C522 a_119_732# gnd 0.37346f
C523 a_241_900# a_53_732# 0.01224f
C524 a_81_484# a4 0.02472f
C525 a_167_852# gnd 0.08679f
C526 vdd a3 0.07161f
C527 a_423_n16# gnd 0
C528 a_119_112# a_119_236# 0.00672f
C529 a_269_852# a_231_852# 0.07945f
C530 a_241_900# gnd 0
C531 a_81_236# a_81_280# 0
C532 s2 a_423_232# 0
C533 a_53_608# a_119_732# 0.00672f
C534 a_119_608# a_193_852# 0.04048f
C535 vdd a_471_236# 0.07244f
C536 vdd b6 0.0658f
C537 a_269_232# a_119_236# 0.00299f
C538 b6 a_81_732# 0.19355f
C539 vdd a_81_608# 0.06187f
C540 a_385_732# s6 0.03243f
C541 a_471_360# s3 0.02707f
C542 a_203_404# a_53_112# 0.01224f
C543 a_241_900# a_53_608# 0.00323f
C544 a_203_776# a_241_776# 0.08288f
C545 a_269_852# a_53_732# 0.05211f
C546 a_193_108# a_119_112# 0.01365f
C547 a_203_900# a_241_900# 0.08288f
C548 a_53_484# a_193_604# 0.05211f
C549 a_119_732# a_119_776# 0
C550 b0 a_53_n12# 0.00714f
C551 a_269_852# gnd 0.12723f
C552 vdd a_385_236# 0.10113f
C553 cin a_53_236# 0.00656f
C554 a_15_156# gnd 0.11258f
C555 vdd a_81_652# 0
C556 a_193_480# gnd 0.20545f
C557 vdd a_385_776# 0
C558 a_119_484# a_167_528# 0.02947f
C559 vdd a_119_280# 0
C560 a_119_112# a_203_156# 0.02947f
C561 a_423_n16# cin 0
C562 a_53_236# a2 0.04764f
C563 a_53_n12# a_81_32# 0
C564 a_119_n12# a_119_32# 0
C565 a0 b0 0.12891f
C566 a_471_360# gnd 0.0573f
C567 b5 gnd 0.15401f
C568 c4_inter a_119_732# 0.00687f
C569 vdd a_307_852# 0.05187f
C570 c4_inter a_167_852# 0.00506f
C571 a_471_n12# s0 0.02707f
C572 a_53_856# a_307_852# 0.05043f
C573 vdd a_414_280# 0.12442f
C574 a_81_856# a_119_856# 0.24962f
C575 vdd a1 0.07161f
C576 a_119_360# a_385_404# 0
C577 a_414_32# a_385_n12# 0.00133f
C578 vdd a5 0.07161f
C579 a_385_404# a_385_360# 0
C580 a_414_404# a_307_236# 0.00225f
C581 a_385_32# a_119_n12# 0
C582 a_53_n12# a_53_112# 0.00641f
C583 a_119_n12# a_119_236# 0.00672f
C584 b5 a_53_608# 0.00714f
C585 a_385_n12# a_119_n12# 0.07462f
C586 a_193_n16# a_53_n12# 0.05043f
C587 a_167_356# a_119_n12# 0.04048f
C588 vdd a_119_360# 0.24803f
C589 a4 b4 0.12891f
C590 vdd a_119_404# 0
C591 a_203_280# a_53_112# 0.03999f
C592 vdd a_231_n12# 0.15854f
C593 vdd a_385_360# 0.10113f
C594 a_414_156# s1 0.05556f
C595 a_423_232# gnd 0
C596 b3 a_53_360# 0.00714f
C597 a_15_604# gnd 0
C598 a_203_404# a_53_n12# 0.00323f
C599 a_414_776# a_385_732# 0.00133f
C600 a_231_484# gnd 0.24644f
C601 a_193_108# a_119_n12# 0.0039f
C602 vdd a_15_404# 0.17301f
C603 b3 gnd 0.15401f
C604 a_193_108# a_167_108# 0.07945f
C605 a_81_112# a_81_156# 0
C606 a_307_852# a_279_900# 0.08288f
C607 a_119_856# a_385_900# 0
C608 a_15_776# a_53_732# 0.02712f
C609 a_119_608# a_385_608# 0.07462f
C610 a_53_n12# a_167_232# 0
C611 a_15_776# gnd 0.11258f
C612 a_53_n12# a_167_156# 0.03999f
C613 a_15_900# gnd 0.11258f
C614 a_307_732# gnd 0.24644f
C615 a_167_480# gnd 0.08679f
C616 a_53_484# a_193_852# 0.05211f
C617 a6 a_15_776# 0.03159f
C618 a_279_404# a_119_360# 0.02947f
C619 vdd a_385_484# 0.10113f
C620 vdd a_119_608# 0.36434f
C621 a_167_900# vdd 0.17567f
C622 a_241_280# a_119_236# 0.02947f
C623 a_119_484# a_53_732# 0.00641f
C624 a_81_236# b2 0.19355f
C625 a_385_608# s5 0.03243f
C626 a_203_280# a_53_n12# 0.00511f
C627 a_119_236# gnd 0.37346f
C628 a_385_n12# gnd 0.12911f
C629 a_167_728# gnd 0.08679f
C630 a_414_652# a_119_608# 0.00225f
C631 a_53_112# a_231_356# 0.05211f
C632 a_167_356# gnd 0.08679f
C633 a_81_732# a_81_776# 0
C634 a_119_484# gnd 0.53586f
C635 vdd a_81_776# 0
C636 a_53_236# a_53_112# 0.00641f
C637 a0 a_53_n12# 0.04764f
C638 a_231_n12# a_119_112# 0.09889f
C639 a_231_108# a_53_112# 0.05043f
C640 a_423_108# s1 0
C641 a_471_236# s2 0.02707f
C642 a_423_n16# s0 0
C643 b1 gnd 0.15401f
C644 a_193_728# a_119_608# 0.04048f
C645 vdd s5 0.05223f
C646 a_241_404# gnd 0
C647 a_423_728# a_269_608# 0
C648 a_385_732# gnd 0.12911f
C649 a_119_484# a_53_608# 0.00641f
C650 a_53_484# a_119_608# 0.00672f
C651 a_231_108# a_269_112# 0.02736f
C652 a_231_n12# a_414_156# 0.00225f
C653 a_193_108# gnd 0.12723f
C654 a_81_112# b1 0.19355f
C655 vdd b7 0.0658f
C656 a_167_900# a_53_484# 0.01224f
C657 a_53_856# b7 0.00714f
C658 c4_inter a_167_480# 0.00506f
C659 a_203_776# gnd 0
C660 vdd a_385_608# 0.10113f
C661 a_119_732# a_269_608# 0.09889f
C662 a_385_236# s2 0.03243f
C663 a_414_652# s5 0.05556f
C664 s4 a_414_528# 0.05556f
C665 vdd a_385_404# 0
C666 a_203_156# gnd 0
C667 cin a_119_236# 0.00687f
C668 a_203_776# a_53_608# 0.03999f
C669 a_385_n12# cin 0.12204f
C670 a_15_32# gnd 0.11258f
C671 a_471_856# gnd 0.0573f
C672 a_167_356# cin 0.00506f
C673 a_414_652# a_385_608# 0.00133f
C674 vdd a_81_732# 0.06187f
C675 s7 a_414_900# 0.05556f
C676 vdd a_53_856# 1.55279f
C677 vdd a_385_856# 0.10113f
C678 a_15_156# a_53_112# 0.02712f
C679 a_81_236# gnd 0.22367f
C680 a_15_n16# gnd 0
C681 a_307_732# s7 0.00577f
C682 s2 a_414_280# 0.05556f
C683 a_167_728# c4_inter 0.00506f
C684 a3 a_53_360# 0.04764f
C685 c4_inter a_119_484# 0.10576f
C686 a_119_484# a_81_484# 0.24962f
C687 vdd a_167_32# 0.17567f
C688 gnd s1 0.17056f
C689 vdd a_414_652# 0.12442f
C690 a_193_604# gnd 0.12723f
C691 vdd a_81_280# 0
C692 a_53_n12# a_53_236# 0.00641f
C693 a3 gnd 0.15344f
C694 a_119_n12# a_231_n12# 0.98314f
C695 b6 a_53_732# 0.00714f
C696 vdd a_53_484# 1.10518f
C697 b6 gnd 0.15401f
C698 a_471_236# gnd 0.0573f
C699 vdd a_15_280# 0.17301f
C700 a_81_608# gnd 0.22367f
C701 a6 b6 0.12891f
C702 c4_inter a_414_528# 0.00225f
C703 vdd a_279_900# 0.12282f
C704 a_423_108# a_231_n12# 0
C705 a_53_856# a_279_900# 0.03999f
C706 a_231_232# a_119_236# 0.01365f
C707 vdd a_279_404# 0.12282f
C708 vdd a_471_484# 0.07244f
C709 vdd a_167_652# 0.17567f
C710 a_307_356# a_269_356# 0.07945f
C711 a_81_608# a_53_608# 0.02634f
C712 a_53_112# a_81_156# 0
C713 a_119_360# a_307_356# 0.00299f
C714 a_385_236# gnd 0.12911f
C715 a_269_112# a_423_232# 0
C716 a_241_776# vdd 0.12282f
C717 a_81_236# a2 0.02472f
C718 a_15_108# gnd 0
C719 a_193_728# a_53_484# 0.05211f
C720 a_385_360# s3 0.03243f
C721 a_119_856# cout 0.24773f
C722 a_423_604# s5 0
C723 a_15_356# b3 0
C724 a_193_852# a_231_852# 0.07945f
C725 vdd s6 0.05223f
C726 a7 b7 0.12891f
C727 vdd a_385_156# 0
C728 a_53_608# a_81_652# 0
C729 a_119_608# a_119_652# 0
C730 vdd a_119_112# 0.36434f
C731 vdd a_81_n12# 0.06187f
C732 a_15_728# a_15_776# 0
C733 a_307_852# gnd 0.20545f
C734 a_499_856# vdd 0.07244f
C735 a_53_360# a_119_360# 1.40362f
C736 a1 gnd 0.15344f
C737 a_81_360# a_81_404# 0
C738 a_15_852# a_15_900# 0
C739 a_471_856# s7 0.02707f
C740 a5 gnd 0.15344f
C741 a_53_484# a_167_652# 0.03999f
C742 vdd a_269_232# 0.05187f
C743 vdd a_414_156# 0.12442f
C744 a_269_356# gnd 0.12723f
C745 a_193_232# a_119_112# 0.04048f
C746 a_81_112# a1 0.02472f
C747 a_119_360# gnd 0.29295f
C748 vdd a7 0.07161f
C749 vdd a_269_728# 0.05187f
C750 vdd a_81_528# 0
C751 a_53_236# a_231_356# 0
C752 a_231_n12# gnd 0.24644f
C753 a_53_856# a7 0.04764f
C754 a_385_360# gnd 0.12911f
C755 a5 a_53_608# 0.04764f
C756 a_193_852# gnd 0.12723f
C757 a_15_404# a_53_360# 0.02712f
C758 a_385_n12# s0 0.03243f
C759 a_53_112# a_119_236# 0.00672f
C760 a_167_n16# 0 0.07952f
C761 a_471_n12# 0 0.09892f
C762 a_414_32# 0 0.27024f
C763 a_167_32# 0 0.07855f
C764 s0 0 0.67099f
C765 a_385_n12# 0 0.60494f
C766 a_193_n16# 0 0.30596f
C767 a_81_n12# 0 0.69259f
C768 a_15_32# 0 0.34378f
C769 b0 0 0.77762f
C770 a0 0 0.69586f
C771 a_193_108# 0 0.07273f
C772 a_167_108# 0 0.07952f
C773 a_471_112# 0 0.09892f
C774 a_414_156# 0 0.27024f
C775 a_203_156# 0 0.07467f
C776 a_167_156# 0 0.07855f
C777 s1 0 0.67099f
C778 a_385_112# 0 0.60494f
C779 a_231_n12# 0 2.41955f
C780 a_231_108# 0 0.30596f
C781 a_81_112# 0 0.69259f
C782 a_15_156# 0 0.34378f
C783 b1 0 0.77762f
C784 a1 0 0.69586f
C785 a_231_232# 0 0.07273f
C786 a_193_232# 0 0.07273f
C787 a_167_232# 0 0.07952f
C788 a_471_236# 0 0.09892f
C789 a_414_280# 0 0.27024f
C790 a_241_280# 0 0.07467f
C791 a_203_280# 0 0.07467f
C792 a_167_280# 0 0.07855f
C793 s2 0 0.67099f
C794 a_385_236# 0 0.60494f
C795 a_269_112# 0 2.333f
C796 a_269_232# 0 0.30596f
C797 a_81_236# 0 0.69259f
C798 a_15_280# 0 0.34378f
C799 b2 0 0.77762f
C800 a2 0 0.69586f
C801 a_269_356# 0 0.07273f
C802 a_231_356# 0 0.07273f
C803 a_193_356# 0 0.07273f
C804 a_167_356# 0 0.07952f
C805 a_471_360# 0 0.09892f
C806 a_414_404# 0 0.27024f
C807 a_279_404# 0 0.07467f
C808 a_241_404# 0 0.07467f
C809 a_203_404# 0 0.07467f
C810 a_167_404# 0 0.07855f
C811 s3 0 0.67099f
C812 a_385_360# 0 0.60494f
C813 a_307_236# 0 2.24476f
C814 a_307_356# 0 0.30596f
C815 a_119_360# 0 2.79129f
C816 a_53_236# 0 2.55668f
C817 a_119_236# 0 3.41899f
C818 a_53_112# 0 3.27098f
C819 a_119_112# 0 4.19715f
C820 a_53_n12# 0 3.97213f
C821 a_119_n12# 0 4.97301f
C822 cin 0 6.90671f
C823 a_81_360# 0 0.69259f
C824 a_53_360# 0 2.11472f
C825 a_15_404# 0 0.34378f
C826 b3 0 0.77762f
C827 a3 0 0.69586f
C828 a_167_480# 0 0.07952f
C829 a_471_484# 0 0.09892f
C830 a_414_528# 0 0.27024f
C831 a_167_528# 0 0.07855f
C832 s4 0 0.67099f
C833 a_385_484# 0 0.60494f
C834 a_193_480# 0 0.30596f
C835 a_81_484# 0 0.69259f
C836 a_15_528# 0 0.34378f
C837 b4 0 0.77762f
C838 a4 0 0.69586f
C839 a_193_604# 0 0.07273f
C840 a_167_604# 0 0.07952f
C841 a_471_608# 0 0.09892f
C842 a_414_652# 0 0.27024f
C843 a_203_652# 0 0.07467f
C844 a_167_652# 0 0.07855f
C845 s5 0 0.67099f
C846 a_385_608# 0 0.60494f
C847 a_231_484# 0 2.41955f
C848 a_231_604# 0 0.30596f
C849 a_81_608# 0 0.69259f
C850 a_15_652# 0 0.34378f
C851 b5 0 0.77762f
C852 a5 0 0.69586f
C853 a_231_728# 0 0.07273f
C854 a_193_728# 0 0.07273f
C855 a_167_728# 0 0.07952f
C856 a_471_732# 0 0.09892f
C857 a_414_776# 0 0.27024f
C858 a_241_776# 0 0.07467f
C859 a_203_776# 0 0.07467f
C860 a_167_776# 0 0.07855f
C861 s6 0 0.67099f
C862 a_385_732# 0 0.60494f
C863 a_269_608# 0 2.333f
C864 a_269_728# 0 0.30596f
C865 a_81_732# 0 0.69259f
C866 a_15_776# 0 0.34378f
C867 b6 0 0.77762f
C868 a6 0 0.69586f
C869 a_269_852# 0 0.07273f
C870 a_231_852# 0 0.07273f
C871 a_193_852# 0 0.07273f
C872 a_167_852# 0 0.07952f
C873 a_499_856# 0 0.09892f
C874 a_471_856# 0 0.09892f
C875 a_414_900# 0 0.27024f
C876 a_279_900# 0 0.07467f
C877 a_241_900# 0 0.07467f
C878 a_203_900# 0 0.07467f
C879 a_167_900# 0 0.07855f
C880 cout 0 2.32156f
C881 s7 0 0.67099f
C882 a_385_856# 0 0.60494f
C883 a_307_732# 0 2.24476f
C884 a_307_852# 0 0.30596f
C885 a_119_856# 0 2.96947f
C886 a_53_732# 0 2.55668f
C887 a_119_732# 0 3.41899f
C888 a_53_608# 0 3.27098f
C889 a_119_608# 0 4.19715f
C890 a_53_484# 0 3.97213f
C891 a_119_484# 0 4.97301f
C892 c4_inter 0 7.86068f
C893 a_81_856# 0 0.69259f
C894 a_53_856# 0 2.11472f
C895 a_15_900# 0 0.34378f
C896 b7 0 0.77762f
C897 a7 0 0.69586f
C898 gnd 0 14.7308f
C899 vdd 0 0.20644p

.ends CLA8_BASE_POST

.subckt CLA8_SIMD_POST a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin simd_mode s0 s1 s2 s3 s4 s5 s6 s7 cout cout_0 cin_1 vdd gnd
M1000 s6 a_269_608# a_423_728# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1001 gnd b3 a_81_360# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1002 a_193_356# a_119_n12# a_167_356# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1003 a_167_528# a_119_484# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1004 a_231_484# a_193_480# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1005 gnd a_53_n12# a_193_356# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1006 a_81_856# b7 a_81_900# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1007 a_231_852# a_119_608# a_193_852# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1008 a_193_480# a_53_484# a_167_528# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1009 a_119_32# a_53_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1010 a_414_280# a_269_112# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1011 a_385_528# a_119_484# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1012 a_269_112# a_231_108# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1013 s1 a_385_112# a_414_156# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1014 gnd a_53_608# a_231_728# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1015 a_119_732# a_81_732# a_119_776# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1016 a_385_732# a_119_732# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1017 a_471_608# s5 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1018 a_241_280# a_53_112# a_203_280# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1019 a_119_236# a_53_236# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1020 gnd a_231_484# a_385_608# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1021 a_167_232# cin gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1022 s7 a_385_856# a_414_900# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1023 a_81_856# a7 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1024 a_167_404# cin vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1025 a_15_356# a3 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1026 a_53_236# a_15_280# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1027 a_53_n12# a_15_32# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1028 vdd a_119_732# a_414_776# vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1029 a_471_n12# s0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1030 a_385_n12# cin a_385_32# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1031 a_15_528# a4 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1032 a_81_608# b5 a_81_652# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1033 a_81_112# a1 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1034 a_279_900# a_119_856# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1035 a_193_852# a_119_484# a_167_852# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1036 gnd a_53_484# a_193_852# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1037 a_203_776# a_119_608# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1038 a_269_232# a_119_236# a_231_232# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1039 a_385_484# a_119_484# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1040 gnd a_385_484# s4 gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1041 a_241_404# a_119_236# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1042 s5 a_385_608# a_414_652# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1043 a_119_528# a_53_484# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1044 gnd a_385_n12# s0 gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1045 a_167_156# cin vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1046 a_53_856# a_15_900# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1047 a_119_732# a_53_732# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1048 a_385_236# a_269_112# a_385_280# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1049 gnd cin a_385_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1050 gnd a_81_608# a_119_608# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1051 a_167_900# cin_1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1052 a_15_852# a7 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1053 gnd a_53_360# a_307_356# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1054 a_15_776# b6 a_15_728# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1055 a_81_404# a3 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1056 a_53_112# a_15_156# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1057 a_167_776# a_119_484# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1058 a_203_776# a_53_484# a_167_776# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1059 vdd b2 a_15_280# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1060 a_269_112# a_231_108# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1061 a_385_776# a_119_732# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1062 a_119_n12# a_81_n12# a_119_32# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1063 s2 a_269_112# a_423_232# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1064 a_241_900# a_119_732# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1065 a_119_484# a_53_484# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1066 a_414_404# a_307_236# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1067 gnd a_385_112# s1 gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1068 gnd a_307_732# a_385_856# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1069 a_167_480# cin_1 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1070 a_167_n16# cin gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1071 a_471_236# s2 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1072 a_167_652# cin_1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1073 gnd a_53_112# a_231_232# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1074 a_241_404# a_53_112# a_203_404# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1075 a_15_776# a6 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1076 a_119_236# a_81_236# a_119_280# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1077 gnd a_81_n12# a_119_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1078 gnd a_231_n12# a_385_112# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1079 a_81_156# a1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1080 a_423_728# a_119_732# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1081 a_53_360# a_15_404# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1082 a_81_360# a3 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1083 gnd a_53_856# a_307_852# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1084 gnd b2 a_81_236# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1085 a_81_900# a7 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1086 vdd a_119_236# a_414_280# vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1087 a_231_728# a_119_608# a_193_728# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1088 a_269_608# a_231_604# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1089 gnd a_53_236# a_269_356# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1090 a_414_156# a_231_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1091 a_119_776# a_53_732# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1092 a_203_280# a_119_112# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1093 a_231_n12# a_193_n16# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1094 a_385_608# a_119_608# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1095 a_471_484# s4 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1096 a_414_900# a_307_732# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1097 gnd a_385_608# s5 gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1098 a_167_108# cin gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1099 a_231_108# a_53_112# a_203_156# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1100 gnd a_81_856# a_119_856# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1101 a_471_732# s6 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1102 a_53_112# a_15_156# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1103 a_241_900# a_53_608# a_203_900# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1104 a_385_360# a_307_236# a_385_404# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1105 a_81_652# a5 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1106 a_53_360# a_15_404# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1107 a_307_236# a_269_232# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1108 a_81_484# b4 a_81_528# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1109 gnd a_81_112# a_119_112# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1110 a_53_856# a_15_900# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1111 gnd b6 a_81_732# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1112 a_193_728# a_119_484# a_167_728# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1113 gnd a_53_484# a_193_728# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1114 s4 cin_1 a_423_480# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1115 s0 cin a_423_n16# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1116 a_15_280# b2 a_15_232# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1117 gnd a_53_732# a_269_852# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1118 a_414_652# a_231_484# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1119 vdd b3 a_15_404# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1120 gnd a_385_360# s3 gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1121 a_167_280# a_119_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1122 a_203_280# a_53_n12# a_167_280# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1123 s4 a_385_484# a_414_528# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1124 a_471_484# s4 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1125 a_385_280# a_119_236# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1126 a_385_n12# a_119_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1127 a_231_604# a_53_608# a_203_652# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1128 a_119_608# a_53_608# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1129 a_385_112# a_231_n12# a_385_156# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1130 a_167_604# cin_1 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1131 gnd a_307_236# a_385_360# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1132 a_307_356# a_119_360# a_269_356# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1133 a_385_856# a_307_732# a_385_900# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1134 a_15_728# a6 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1135 a_53_608# a_15_652# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1136 a_307_732# a_269_728# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1137 gnd b4 a_81_484# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1138 a_119_360# a_81_360# a_119_404# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1139 a_15_280# a2 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1140 vdd b1 a_15_156# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1141 a_269_728# a_53_732# a_241_776# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1142 a_423_232# a_119_236# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1143 a_385_856# a_119_856# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1144 vdd a_119_360# a_414_404# vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1145 s1 a_231_n12# a_423_108# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1146 a_471_732# s6 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1147 a_53_n12# a_15_32# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1148 vdd b7 a_15_900# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1149 gnd a_385_856# s7 gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1150 a_167_356# cin gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1151 a_231_232# a_119_112# a_193_232# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1152 cout a_307_852# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1153 a_167_528# cin_1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1154 a_203_404# a_119_112# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1155 gnd a_53_112# a_231_108# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1156 a_385_608# a_231_484# a_385_652# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1157 a_119_280# a_53_236# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1158 a_119_n12# a_53_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1159 a_385_112# a_119_112# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1160 a_119_112# a_81_112# a_119_156# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1161 a_307_852# a_119_856# a_269_852# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1162 gnd a_81_360# a_119_360# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1163 a_81_732# b6 a_81_776# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1164 a_81_236# a2 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1165 a_119_856# a_81_856# a_119_900# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1166 a_269_356# a_119_236# a_231_356# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1167 vdd a_119_112# a_414_156# vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1168 a_15_528# b4 a_15_480# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1169 a_15_32# b0 a_15_n16# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1170 a_81_32# a0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1171 vdd b5 a_15_652# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1172 s6 a_385_732# a_414_776# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1173 a_203_156# a_119_112# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1174 a_193_232# a_119_n12# a_167_232# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1175 vdd a_119_856# a_414_900# vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1176 s5 a_231_484# a_423_604# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1177 gnd a_53_n12# a_193_232# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1178 a_119_856# a_53_856# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1179 a_167_852# cin_1 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1180 a_167_404# a_119_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1181 a_203_404# a_53_n12# a_167_404# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1182 a_471_608# s5 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1183 a_385_404# a_119_360# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1184 a_203_900# a_119_608# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1185 gnd a_53_608# a_231_604# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1186 a_307_732# a_269_728# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1187 a_119_112# a_53_112# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1188 a_119_608# a_81_608# a_119_652# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1189 a_81_528# a4 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1190 cout_0 a_307_356# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1191 a_53_236# a_15_280# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1192 a_81_732# a6 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1193 a_423_480# a_119_484# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1194 cin_1 simd_mode a_527_404# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1195 a_499_856# cout gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1196 gnd b5 a_81_608# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1197 a_423_n16# a_119_n12# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1198 a_15_232# a2 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1199 a_269_852# a_119_732# a_231_852# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1200 vdd a_119_608# a_414_652# vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1201 a_15_404# a3 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1202 s3 a_307_236# a_423_356# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1203 vdd a_119_n12# a_414_32# vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1204 a_15_156# b1 a_15_108# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1205 gnd a_53_732# a_269_728# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1206 a_414_528# cin_1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1207 a_203_156# a_53_n12# a_167_156# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1208 a_167_156# a_119_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1209 a_167_32# a_119_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1210 a_385_156# a_119_112# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1211 a_167_776# cin_1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1212 a_203_652# a_119_608# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1213 gnd a_53_112# a_231_356# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1214 a_269_232# a_53_236# a_241_280# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1215 a_167_900# a_119_484# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1216 a_385_360# a_119_360# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1217 a_203_900# a_53_484# a_167_900# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1218 a_471_n12# s0 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1219 gnd a_269_112# a_385_236# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1220 a_471_236# s2 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1221 a_385_900# a_119_856# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1222 a_53_484# a_15_528# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1223 a_81_484# a4 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1224 a_119_404# a_53_360# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1225 cout_0 a_307_356# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1226 a_15_32# a0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1227 a_53_732# a_15_776# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1228 cout a_307_852# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1229 gnd simd_mode cin_1 gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1230 a_15_156# a1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1231 a_241_776# a_119_732# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1232 a_81_236# b2 a_81_280# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1233 gnd b0 a_81_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1234 a_81_n12# b0 a_81_32# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1235 a_423_108# a_119_112# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1236 s7 a_307_732# a_423_852# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1237 a_193_480# a_119_484# a_167_480# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1238 gnd a_53_484# a_193_480# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1239 a_307_356# a_53_360# a_279_404# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1240 a_15_900# a7 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1241 a_167_652# a_119_484# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1242 a_15_652# b5 a_15_604# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1243 gnd a_53_n12# a_193_n16# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1244 a_193_n16# a_119_n12# a_167_n16# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1245 gnd a_385_732# s6 gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1246 a_203_652# a_53_484# a_167_652# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1247 a_499_360# cout_0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1248 a_231_108# a_119_112# a_193_108# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1249 a_471_856# s7 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1250 a_385_652# a_119_608# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1251 s2 a_385_236# a_414_280# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1252 gnd a_53_608# a_231_852# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1253 a_385_484# cin_1 a_385_528# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1254 a_119_156# a_53_112# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1255 a_53_484# a_15_528# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1256 a_119_360# a_53_360# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1257 a_81_776# a6 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1258 gnd a_269_608# a_385_732# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1259 a_471_112# s1 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1260 gnd a_81_236# a_119_236# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1261 a_119_900# a_53_856# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1262 a_15_480# a4 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1263 a_307_236# a_269_232# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1264 a_193_n16# a_53_n12# a_167_32# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1265 gnd b7 a_81_856# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1266 a_15_n16# a0 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1267 a_15_652# a5 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1268 a_15_404# b3 a_15_356# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1269 a_414_776# a_269_608# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1270 a_423_604# a_119_608# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1271 vdd b4 a_15_528# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1272 a_414_32# cin vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1273 a_269_608# a_231_604# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1274 a_499_360# cout_0 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1275 a_193_108# a_119_n12# a_167_108# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1276 gnd b1 a_81_112# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1277 a_307_852# a_53_856# a_279_900# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1278 gnd a_53_n12# a_193_108# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1279 a_499_856# cout vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1280 a_241_776# a_53_608# a_203_776# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1281 a_167_728# cin_1 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1282 a_231_604# a_119_608# a_193_604# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1283 gnd cin_1 a_385_484# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1284 gnd a_53_236# a_269_232# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1285 a_119_652# a_53_608# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1286 a_279_404# a_53_236# a_241_404# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1287 a_167_280# cin vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1288 a_53_732# a_15_776# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1289 a_231_n12# a_193_n16# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1290 a_119_484# a_81_484# a_119_528# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1291 a_471_360# s3 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1292 vdd b0 a_15_32# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1293 gnd a_81_732# a_119_732# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1294 a_527_404# a_499_360# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1295 a_81_608# a5 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1296 a_423_356# a_119_360# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1297 a_385_32# a_119_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1298 a_15_108# a1 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1299 a_15_900# b7 a_15_852# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1300 a_269_728# a_119_732# a_231_728# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1301 vdd a_119_484# a_414_528# vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1302 a_81_360# b3 a_81_404# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1303 a_231_356# a_119_112# a_193_356# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1304 a_241_280# a_119_236# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1305 a_193_604# a_119_484# a_167_604# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1306 a_231_484# a_193_480# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1307 a_385_732# a_269_608# a_385_776# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1308 gnd a_53_484# a_193_604# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1309 a_385_236# a_119_236# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1310 a_471_112# s1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1311 gnd a_385_236# s2 gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1312 gnd a_81_484# a_119_484# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1313 s3 a_385_360# a_414_404# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1314 a_471_360# s3 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1315 a_279_900# a_53_732# a_241_900# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1316 cin_1 a_499_360# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1317 a_471_856# s7 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1318 a_53_608# a_15_652# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1319 a_81_280# a2 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1320 a_167_32# cin vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1321 a_81_n12# a0 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1322 a_423_852# a_119_856# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1323 vdd b6 a_15_776# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1324 a_15_604# a5 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1325 a_279_404# a_119_360# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1326 s0 a_385_n12# a_414_32# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1327 a_81_112# b1 a_81_156# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
C0 a_231_728# gnd 0.12723f
C1 cin a_167_232# 0.00506f
C2 vdd a_15_528# 0.17301f
C3 a_385_608# s5 0.03243f
C4 a_53_732# a_81_776# 0
C5 a_193_232# a_167_232# 0.07945f
C6 b5 gnd 0.15401f
C7 a_119_484# a_167_652# 0.02947f
C8 a_119_360# a_307_236# 0.09889f
C9 a_15_652# a_53_608# 0.02712f
C10 a_385_732# a_385_776# 0
C11 a_119_484# gnd 0.53586f
C12 a_193_852# a_231_852# 0.07945f
C13 cin_1 a_527_404# 0
C14 a_119_484# a_414_528# 0.00225f
C15 b2 a_81_236# 0.19355f
C16 a_119_n12# a_119_112# 0.00672f
C17 a_193_232# a_231_232# 0.07945f
C18 a_203_652# a_53_484# 0.00511f
C19 a_119_484# a_167_480# 0.01365f
C20 cin_1 a_167_652# 0.00541f
C21 gnd a_119_608# 0.45466f
C22 cin_1 gnd 3.35077f
C23 cin_1 a_414_528# 0.00225f
C24 a_471_n12# gnd 0.0573f
C25 a_167_604# gnd 0.08679f
C26 a_15_728# gnd 0
C27 a_53_732# a_231_852# 0
C28 a_119_732# a_269_852# 0.0039f
C29 a_119_112# a_53_112# 1.1162f
C30 cin_1 a_167_480# 0.00506f
C31 a_193_480# a_167_528# 0.08288f
C32 a_385_900# a_385_856# 0
C33 a_167_108# cin 0.00506f
C34 a_385_n12# gnd 0.12911f
C35 a_167_356# a_193_356# 0.07945f
C36 a_81_856# vdd 0.06187f
C37 a_231_108# gnd 0.20545f
C38 vdd s6 0.05223f
C39 a_53_360# a3 0.04764f
C40 a_203_776# a_241_776# 0.08288f
C41 a_15_528# a_53_484# 0.02712f
C42 a_231_108# a_269_112# 0.02736f
C43 gnd a_471_856# 0.0573f
C44 gnd a_231_n12# 0.24644f
C45 s0 gnd 0.17056f
C46 a_167_528# gnd 0
C47 a6 gnd 0.15344f
C48 a_385_236# a_385_280# 0
C49 a_119_856# gnd 0.29295f
C50 a_119_236# gnd 0.37346f
C51 a_414_900# a_307_732# 0.00225f
C52 a_423_232# s2 0
C53 a_414_156# a_385_112# 0.00133f
C54 cin_1 s4 0.00577f
C55 a_53_236# a_269_232# 0.05043f
C56 a_119_236# a_269_112# 0.09889f
C57 vdd a_241_776# 0.12282f
C58 a_119_856# a_307_852# 0.00299f
C59 a_385_112# s1 0.03243f
C60 a_385_236# a_414_280# 0.00133f
C61 a_81_360# gnd 0.22367f
C62 a_279_900# gnd 0
C63 a_81_608# a5 0.02472f
C64 b3 a_81_360# 0.19355f
C65 vdd a_203_776# 0.12282f
C66 gnd a7 0.15344f
C67 a_81_652# a_81_608# 0
C68 a_279_900# a_307_852# 0.08288f
C69 a_167_404# a_203_404# 0.08288f
C70 a_15_404# gnd 0.11258f
C71 a_15_900# a7 0.03159f
C72 a_15_32# gnd 0.11258f
C73 a_15_852# gnd 0
C74 vdd a_53_n12# 1.10518f
C75 b3 a_15_404# 0.04261f
C76 a_53_n12# a0 0.04764f
C77 a_119_n12# a_385_n12# 0.07462f
C78 a_15_852# a_15_900# 0
C79 a_385_484# a_385_528# 0
C80 a_471_236# s2 0.02707f
C81 a_231_852# a_269_852# 0.07945f
C82 a_471_732# s6 0.02707f
C83 s7 a_471_856# 0.02707f
C84 a_203_900# gnd 0
C85 a_231_356# gnd 0.12723f
C86 a_203_280# gnd 0
C87 a_119_732# a_81_732# 0.24962f
C88 vdd a0 0.07161f
C89 a_119_n12# a_231_n12# 0.98314f
C90 a_269_232# a_241_280# 0.08288f
C91 a_53_n12# a_167_32# 0.03999f
C92 a_385_32# a_385_n12# 0
C93 a_231_108# a_53_112# 0.05043f
C94 a4 a_81_484# 0.02472f
C95 a_119_236# a_119_n12# 0.00672f
C96 a_203_156# gnd 0
C97 vdd a_81_156# 0
C98 a_119_484# a_167_776# 0.02947f
C99 vdd a_167_32# 0.17567f
C100 a_231_728# a_53_608# 0.05211f
C101 a_119_156# a_119_112# 0
C102 a_241_404# gnd 0
C103 gnd s2 0.17056f
C104 a_119_236# a_53_112# 0.00672f
C105 a_53_236# a_119_112# 0.00641f
C106 a_423_852# gnd 0
C107 cout gnd 0.13261f
C108 a_203_776# a_53_484# 0.00511f
C109 a5 gnd 0.15344f
C110 b5 a_53_608# 0.00714f
C111 a_269_112# s2 0.00577f
C112 cin_1 a_167_776# 0.00541f
C113 a_423_604# gnd 0
C114 a_119_484# a_53_608# 0.00641f
C115 cout a_307_852# 0.02736f
C116 a_119_360# vdd 0.24803f
C117 cin a_119_112# 0.00687f
C118 vdd a_499_360# 0.10755f
C119 a_119_484# a_193_604# 0.0039f
C120 a_423_232# gnd 0
C121 a_119_484# a_167_728# 0.04048f
C122 a_81_776# a_81_732# 0
C123 a_193_232# a_119_112# 0.04048f
C124 a_119_608# a_53_608# 1.1162f
C125 s5 a_414_652# 0.05556f
C126 a_423_232# a_269_112# 0
C127 vdd a_53_484# 1.10518f
C128 cin_1 a_53_608# 0.00656f
C129 a_307_236# a_385_360# 0.12204f
C130 a_119_732# a_385_776# 0
C131 vdd a_81_236# 0.06187f
C132 a_53_732# a_241_776# 0.03999f
C133 a_193_604# a_119_608# 0.01365f
C134 vdd a_414_32# 0.12442f
C135 a_53_n12# a_193_n16# 0.05043f
C136 a_81_608# gnd 0.22367f
C137 vdd a_471_732# 0.07244f
C138 cin_1 a_167_728# 0.00506f
C139 a_119_360# a_269_356# 0.01365f
C140 a_167_604# a_193_604# 0.07945f
C141 a_119_236# a_119_280# 0
C142 a_53_236# a_81_280# 0
C143 a_231_356# a_53_112# 0.05211f
C144 vdd a_193_n16# 0.05187f
C145 a_53_112# a_203_280# 0.03999f
C146 a_193_728# a_53_484# 0.05211f
C147 a_119_484# a_385_528# 0
C148 vdd a_81_112# 0.06187f
C149 s7 a_423_852# 0
C150 a_307_732# a_385_856# 0.12204f
C151 a_471_236# gnd 0.0573f
C152 vdd a_414_900# 0.12442f
C153 vdd a_385_280# 0
C154 a_423_108# a_231_n12# 0
C155 a_385_156# a_119_112# 0
C156 a_203_156# a_53_112# 0.03999f
C157 vdd a_119_528# 0
C158 a_167_32# a_193_n16# 0.08288f
C159 a_81_112# a_81_156# 0
C160 a_193_480# gnd 0.20545f
C161 a_15_528# a_15_480# 0
C162 a_53_732# vdd 1.38956f
C163 a_423_604# s5 0
C164 a_53_112# a_241_404# 0.00323f
C165 a_193_480# a_167_480# 0.07945f
C166 vdd a_81_404# 0
C167 vdd a_414_280# 0.12442f
C168 a_269_728# gnd 0.20545f
C169 a_167_652# gnd 0
C170 a_167_852# a_119_484# 0.04048f
C171 gnd a_307_356# 0.20545f
C172 vdd a_241_900# 0.12282f
C173 a_119_732# a_231_728# 0.01365f
C174 a_269_232# a_307_236# 0.02736f
C175 b3 gnd 0.15401f
C176 a_15_900# gnd 0.11258f
C177 b7 a7 0.12891f
C178 a_269_112# gnd 0.24644f
C179 a_193_356# a_53_n12# 0.05211f
C180 a_167_480# gnd 0.08679f
C181 a_193_852# a_53_484# 0.05211f
C182 a_119_732# a_119_776# 0
C183 gnd a_307_852# 0.20545f
C184 a_53_n12# a_167_280# 0.03999f
C185 a_167_852# cin_1 0.00506f
C186 cin a_385_n12# 0.12204f
C187 a_15_n16# a_15_32# 0
C188 a_15_852# b7 0
C189 a_471_112# gnd 0.0573f
C190 vdd a_385_652# 0
C191 a_119_732# a_119_484# 0.00672f
C192 a_119_236# a_53_236# 1.24003f
C193 a_203_900# a_53_608# 0.01224f
C194 vdd a_167_900# 0.17567f
C195 vdd a_167_280# 0.17567f
C196 a_119_112# a_385_112# 0.07462f
C197 a_167_156# a_53_n12# 0.03999f
C198 cin s0 0.00577f
C199 a_81_32# a_81_n12# 0
C200 a_53_732# a_53_484# 0.00641f
C201 a_119_732# a_119_608# 0.00672f
C202 vdd a_231_484# 0.15854f
C203 a_119_732# cin_1 0.00687f
C204 vdd a_414_156# 0.12442f
C205 a_119_236# cin 0.00687f
C206 a_53_n12# a_203_404# 0.00323f
C207 a_119_856# a_385_900# 0
C208 vdd s1 0.05223f
C209 a_167_156# vdd 0.17567f
C210 cin_1 simd_mode 0.09908f
C211 a_53_n12# a_167_232# 0
C212 a_15_776# vdd 0.17301f
C213 s4 gnd 0.17056f
C214 s4 a_414_528# 0.05556f
C215 vdd a_203_404# 0.12282f
C216 s7 gnd 0.17056f
C217 a5 a_53_608# 0.04764f
C218 vdd a_385_404# 0
C219 a_307_236# s3 0.00577f
C220 a_119_n12# gnd 0.53586f
C221 s5 gnd 0.17056f
C222 a_53_236# a_231_356# 0
C223 a_81_652# a_53_608# 0
C224 a_119_236# a_241_280# 0.02947f
C225 a_53_360# a_81_360# 0.02634f
C226 vdd cout_0 0.17789f
C227 a_53_112# gnd 0.3595f
C228 a_167_900# a_53_484# 0.01224f
C229 a_385_732# gnd 0.12911f
C230 a_15_404# a_53_360# 0.02712f
C231 a_81_608# a_53_608# 0.02634f
C232 vdd a_385_360# 0.10113f
C233 a_231_604# a_119_608# 0.00299f
C234 cout a_499_856# 0.03052f
C235 a_167_108# a_53_n12# 0
C236 a_53_236# a_241_404# 0.01224f
C237 a_53_732# a_241_900# 0.01224f
C238 vdd a3 0.07161f
C239 vdd a_385_856# 0.10113f
C240 a_119_360# a_385_404# 0
C241 a_167_n16# gnd 0.08679f
C242 a_423_356# a_307_236# 0
C243 a_231_852# a_119_608# 0.0039f
C244 a_119_360# cout_0 0.24773f
C245 a2 gnd 0.15344f
C246 a_423_728# gnd 0
C247 a_203_280# a_241_280# 0.08288f
C248 cout_0 a_499_360# 0.03092f
C249 a_119_856# a_119_900# 0
C250 vdd a_81_484# 0.06187f
C251 a_167_776# gnd 0
C252 a_119_360# a_385_360# 0.07462f
C253 a_231_n12# a_385_112# 0.12204f
C254 a_385_732# a_414_776# 0.00133f
C255 vdd a_15_652# 0.17301f
C256 b4 gnd 0.15401f
C257 a_81_900# a_53_856# 0
C258 vdd a_471_360# 0.07244f
C259 a_269_608# a_119_608# 0.72197f
C260 a_119_n12# a_53_112# 0.00641f
C261 a_203_652# a_119_608# 0.02947f
C262 vdd a_81_732# 0.06187f
C263 vdd a_119_652# 0
C264 a_385_32# a_119_n12# 0
C265 a_15_776# a_53_732# 0.02712f
C266 gnd a_53_608# 0.3595f
C267 a_423_108# gnd 0
C268 b7 gnd 0.15401f
C269 a_15_n16# gnd 0
C270 a_193_604# gnd 0.12723f
C271 a_167_728# gnd 0.08679f
C272 a_53_732# a_269_852# 0.05211f
C273 vdd a_269_232# 0.05187f
C274 a_53_n12# a_193_108# 0.05211f
C275 cin_1 a_423_480# 0
C276 b7 a_15_900# 0.04261f
C277 a_167_n16# a_119_n12# 0.01365f
C278 a_81_484# a_53_484# 0.02634f
C279 gnd a_499_856# 0.0573f
C280 a_119_236# a_307_236# 0.4608f
C281 a_53_236# gnd 0.27619f
C282 b6 vdd 0.0658f
C283 a_15_604# a_15_652# 0
C284 a_414_900# a_385_856# 0.00133f
C285 a_414_156# s1 0.05556f
C286 vdd a_385_484# 0.10113f
C287 a_119_236# a_385_236# 0.07462f
C288 a_119_856# a_53_856# 1.40362f
C289 vdd a_385_776# 0
C290 a_119_856# a_307_732# 0.09889f
C291 a_81_900# a_81_856# 0
C292 a_15_280# gnd 0.11258f
C293 cin gnd 1.3706f
C294 a_15_404# a_15_356# 0
C295 vdd a_385_608# 0.10113f
C296 a_53_n12# a_119_112# 0.00672f
C297 vdd s3 0.05223f
C298 a_193_232# gnd 0.12723f
C299 a_53_856# a_279_900# 0.03999f
C300 a_53_360# a_307_356# 0.05043f
C301 a_53_360# gnd 0.19355f
C302 a_81_n12# gnd 0.22367f
C303 a_167_852# gnd 0.08679f
C304 a_53_856# a7 0.04764f
C305 vdd a_119_112# 0.36434f
C306 a_15_156# gnd 0.11258f
C307 b3 a_53_360# 0.00714f
C308 b0 a_15_32# 0.04261f
C309 a_119_n12# a_119_32# 0
C310 a_471_608# gnd 0.0573f
C311 a_279_404# a_241_404# 0.08288f
C312 a_119_732# a_269_728# 0.00299f
C313 a_241_280# gnd 0
C314 a_53_732# a_81_732# 0.02634f
C315 b1 gnd 0.15401f
C316 a_119_732# gnd 0.37346f
C317 a_53_236# a_119_n12# 0.00641f
C318 simd_mode gnd 0.06021f
C319 a_53_236# a_53_112# 0.00641f
C320 a_119_856# a_81_856# 0.24962f
C321 a_385_404# a_385_360# 0
C322 a_414_404# a_307_236# 0.00225f
C323 cin a_119_n12# 0.10576f
C324 vdd a_81_280# 0
C325 a_203_776# a_119_608# 0.02947f
C326 a_385_236# s2 0.03243f
C327 vdd a_119_776# 0
C328 a_81_900# vdd 0
C329 vdd b5 0.0658f
C330 a4 gnd 0.15344f
C331 a_193_232# a_119_n12# 0.0039f
C332 a_423_852# a_307_732# 0
C333 a_119_484# vdd 0.44551f
C334 a_193_728# a_231_728# 0.07945f
C335 a_119_n12# a_81_n12# 0.24962f
C336 cin a_53_112# 0.00656f
C337 a1 gnd 0.15344f
C338 b6 a_53_732# 0.00714f
C339 a_167_356# gnd 0.08679f
C340 a_193_232# a_53_112# 0
C341 s5 a_471_608# 0.02707f
C342 a_81_856# a7 0.02472f
C343 vdd a_119_608# 0.36434f
C344 cin_1 vdd 0.40202f
C345 a_119_732# a_414_776# 0.00225f
C346 vdd a_471_n12# 0.07244f
C347 a_231_604# gnd 0.20545f
C348 a_53_n12# a_81_32# 0
C349 a_119_484# a_193_728# 0.0039f
C350 a_81_112# a_119_112# 0.24962f
C351 a_15_156# a_53_112# 0.02712f
C352 a_53_236# a2 0.04764f
C353 gnd a_385_112# 0.12911f
C354 a_167_n16# cin 0.00506f
C355 a_53_112# a_241_280# 0.00511f
C356 vdd a_385_n12# 0.10113f
C357 vdd a_81_32# 0
C358 a_193_728# a_119_608# 0.04048f
C359 vdd a_231_108# 0.05187f
C360 a_15_280# a2 0.03159f
C361 a_167_404# gnd 0
C362 b1 a_53_112# 0.00714f
C363 a_119_236# a_53_n12# 0.00672f
C364 a_279_404# a_307_356# 0.08288f
C365 a_119_732# a_385_732# 0.07462f
C366 a_81_236# a_81_280# 0
C367 a_231_852# gnd 0.12723f
C368 a_15_232# gnd 0
C369 vdd a_471_856# 0.07244f
C370 vdd a_231_n12# 0.15854f
C371 a_279_404# gnd 0
C372 vdd a_167_528# 0.17567f
C373 vdd s0 0.05223f
C374 a6 vdd 0.07161f
C375 a_119_484# a_53_484# 0.99238f
C376 a_15_604# b5 0
C377 a_119_236# vdd 0.28317f
C378 a_119_856# vdd 0.24803f
C379 cin_1 a_499_360# 0.02861f
C380 a_15_356# gnd 0
C381 vdd a_119_404# 0
C382 a_167_652# a_203_652# 0.08288f
C383 b2 gnd 0.15401f
C384 a_385_608# a_385_652# 0
C385 a_53_484# a_119_608# 0.00672f
C386 a_231_232# a_269_232# 0.07945f
C387 cin_1 a_53_484# 0.00656f
C388 a_269_608# gnd 0.24644f
C389 b3 a_15_356# 0
C390 a_119_n12# a_167_356# 0.04048f
C391 a_203_652# gnd 0
C392 vdd a_81_360# 0.06187f
C393 gnd a_307_236# 0.24644f
C394 vdd a_279_900# 0.12282f
C395 a_167_604# a_53_484# 0
C396 b6 a_15_776# 0.04261f
C397 a_193_852# a_119_484# 0.0039f
C398 a_53_n12# a_15_32# 0.02712f
C399 a_119_236# a_269_356# 0.0039f
C400 a_471_484# gnd 0.0573f
C401 a_385_608# a_231_484# 0.12204f
C402 a_269_728# a_307_732# 0.02736f
C403 vdd a7 0.07161f
C404 a1 a_53_112# 0.04764f
C405 a_385_236# gnd 0.12911f
C406 b0 gnd 0.15401f
C407 a_53_856# gnd 0.19355f
C408 a_193_356# a_119_112# 0.04048f
C409 a_423_480# gnd 0
C410 a_193_852# a_119_608# 0.04048f
C411 vdd a_15_404# 0.17301f
C412 vdd a_15_32# 0.17301f
C413 a_53_n12# a_203_280# 0.00511f
C414 gnd a_307_732# 0.24644f
C415 a_119_484# a_119_528# 0
C416 a_269_112# a_385_236# 0.12204f
C417 a0 a_15_32# 0.03159f
C418 a_414_32# a_385_n12# 0.00133f
C419 a_15_900# a_53_856# 0.02712f
C420 a_15_108# gnd 0
C421 vdd a_414_652# 0.12442f
C422 a_53_856# a_307_852# 0.05043f
C423 a_53_732# a_119_484# 0.00641f
C424 a_414_156# a_119_112# 0.00225f
C425 a_119_n12# a_167_404# 0.0218f
C426 vdd a_203_900# 0.12282f
C427 vdd a_203_280# 0.12282f
C428 a_167_528# a_53_484# 0.03999f
C429 a_119_360# a_119_404# 0
C430 a_203_156# a_53_n12# 0.00511f
C431 a_15_528# gnd 0.11258f
C432 a_414_32# s0 0.05556f
C433 a_119_732# a_53_608# 0.00672f
C434 a_53_732# a_119_608# 0.00641f
C435 a_53_732# cin_1 0.00656f
C436 a_53_236# a_15_280# 0.02712f
C437 a_119_236# a_81_236# 0.24962f
C438 a_119_360# a_81_360# 0.24962f
C439 a_119_112# a_203_404# 0.0218f
C440 a_53_236# cin 0.00656f
C441 a_167_108# a_193_108# 0.07945f
C442 a_203_156# vdd 0.12282f
C443 a_269_608# a_414_776# 0.00225f
C444 a_193_n16# a_231_n12# 0.02736f
C445 a_231_356# a_269_356# 0.07945f
C446 a4 b4 0.12891f
C447 vdd a_241_404# 0.12282f
C448 s4 a_471_484# 0.02707f
C449 vdd a_81_528# 0
C450 vdd s2 0.05223f
C451 s4 a_423_480# 0
C452 cout vdd 0.17789f
C453 vdd a5 0.07161f
C454 a_423_n16# s0 0
C455 a_231_232# a_119_112# 0.0039f
C456 vdd a_414_404# 0.12442f
C457 a_385_360# s3 0.03243f
C458 a_119_484# a_167_900# 0.0218f
C459 a_119_856# a_414_900# 0.00225f
C460 s7 a_307_732# 0.00577f
C461 vdd a_81_652# 0
C462 a_119_236# a_385_280# 0
C463 a_53_236# a_241_280# 0.03999f
C464 a6 a_53_732# 0.04764f
C465 a_385_732# a_269_608# 0.12204f
C466 a_385_652# a_119_608# 0
C467 a_119_484# a_231_484# 0.98314f
C468 a_81_856# gnd 0.22367f
C469 a_203_900# a_53_484# 0.00323f
C470 s6 gnd 0.17056f
C471 cin_1 a_167_900# 0.00323f
C472 a_119_236# a_414_280# 0.00225f
C473 a_231_604# a_53_608# 0.05043f
C474 a_231_484# a_119_608# 0.09889f
C475 vdd a_81_608# 0.06187f
C476 b6 a_81_732# 0.19355f
C477 a_193_604# a_231_604# 0.07945f
C478 a_53_732# a_279_900# 0.00323f
C479 a_269_728# a_241_776# 0.08288f
C480 a_81_360# a_81_404# 0
C481 b2 a2 0.12891f
C482 a_119_360# a_414_404# 0.00225f
C483 a_423_728# a_269_608# 0
C484 gnd a_241_776# 0
C485 a_81_528# a_53_484# 0
C486 a_471_360# s3 0.02707f
C487 a_15_776# a_15_728# 0
C488 b1 a_15_156# 0.04261f
C489 a_241_900# a_279_900# 0.08288f
C490 a_231_852# a_53_608# 0.05211f
C491 vdd a_471_236# 0.07244f
C492 a_414_156# a_231_n12# 0.00225f
C493 vdd a_193_480# 0.05187f
C494 a_203_776# gnd 0
C495 cin_1 cout_0 1.025f
C496 a_231_n12# s1 0.00577f
C497 s6 a_414_776# 0.05556f
C498 vdd a_527_404# 0
C499 a_53_n12# gnd 0.44282f
C500 cin a_167_356# 0.00506f
C501 a_203_652# a_53_608# 0.03999f
C502 vdd a_269_728# 0.05187f
C503 a6 a_15_776# 0.03159f
C504 a_203_900# a_241_900# 0.08288f
C505 vdd a_167_652# 0.17567f
C506 vdd a_307_356# 0.05187f
C507 vdd gnd 0.44246f
C508 vdd a_414_528# 0.12442f
C509 a0 gnd 0.15344f
C510 a1 a_15_156# 0.03159f
C511 vdd b3 0.0658f
C512 vdd a_15_900# 0.17301f
C513 vdd a_269_112# 0.15854f
C514 a_119_856# a_269_852# 0.01365f
C515 a_119_112# a_193_108# 0.01365f
C516 a_15_n16# b0 0
C517 vdd a_307_852# 0.05187f
C518 b7 a_53_856# 0.00714f
C519 a_385_732# s6 0.03243f
C520 a_53_236# a_279_404# 0.00323f
C521 a_414_280# s2 0.05556f
C522 vdd a_471_112# 0.07244f
C523 b4 a_15_528# 0.04261f
C524 a_119_484# a_81_484# 0.24962f
C525 a_269_356# a_307_356# 0.07945f
C526 cin a_167_404# 0.00323f
C527 a_193_356# a_231_356# 0.07945f
C528 b5 a_15_652# 0.04261f
C529 a_167_900# a_203_900# 0.08288f
C530 a_167_32# gnd 0
C531 a1 b1 0.12891f
C532 a_269_356# gnd 0.12723f
C533 a_193_728# gnd 0.12723f
C534 a_414_652# a_231_484# 0.00225f
C535 a_167_280# a_203_280# 0.08288f
C536 a_15_280# a_15_232# 0
C537 a_119_236# a_231_232# 0.01365f
C538 a_193_480# a_53_484# 0.05043f
C539 a_53_236# b2 0.00714f
C540 a_119_360# a_307_356# 0.00299f
C541 a_119_360# gnd 0.29295f
C542 a_53_360# a_279_404# 0.03999f
C543 a_423_728# s6 0
C544 b2 a_15_280# 0.04261f
C545 gnd a_499_360# 0.15305f
C546 a_167_652# a_53_484# 0.03999f
C547 vdd s4 0.05223f
C548 a_119_n12# a_53_n12# 0.99238f
C549 a_119_652# a_119_608# 0
C550 vdd a_414_776# 0.12442f
C551 a_119_856# a_385_856# 0.07462f
C552 gnd a_53_484# 0.44282f
C553 a_385_156# a_385_112# 0
C554 s7 vdd 0.05223f
C555 a_81_236# gnd 0.22367f
C556 a_167_156# a_203_156# 0.08288f
C557 a_15_604# gnd 0
C558 vdd s5 0.05223f
C559 a_119_732# a_231_852# 0.04048f
C560 a_53_n12# a_53_112# 0.00641f
C561 vdd a_119_n12# 0.44551f
C562 a_471_732# gnd 0.0573f
C563 a_423_604# a_231_484# 0
C564 a_81_360# a3 0.02472f
C565 a_203_404# a_241_404# 0.08288f
C566 a_193_n16# gnd 0.20545f
C567 a_193_852# gnd 0.12723f
C568 vdd a_53_112# 1.24737f
C569 a_81_112# gnd 0.22367f
C570 vdd a_385_732# 0.10113f
C571 vdd a_385_32# 0
C572 b0 a_81_n12# 0.19355f
C573 a_81_856# b7 0.19355f
C574 a_15_404# a3 0.03159f
C575 a_119_n12# a_167_32# 0.02947f
C576 a6 a_81_732# 0.02472f
C577 a_423_n16# gnd 0
C578 a_423_356# s3 0
C579 a_53_732# a_269_728# 0.05043f
C580 a_119_732# a_269_608# 0.09889f
C581 a_119_484# a_385_484# 0.07462f
C582 a_15_108# a_15_156# 0
C583 a_53_112# a_81_156# 0
C584 a_53_732# gnd 0.27619f
C585 a_231_108# a_193_108# 0.07945f
C586 a_167_776# a_203_776# 0.08288f
C587 b6 a_15_728# 0
C588 a_119_236# a_269_232# 0.00299f
C589 a_53_608# a_241_776# 0.00511f
C590 cin_1 a_385_484# 0.12204f
C591 a_15_108# b1 0
C592 a_119_732# a_307_732# 0.4608f
C593 vdd a2 0.07161f
C594 a_269_112# a_414_280# 0.00225f
C595 a_241_900# gnd 0
C596 a_385_608# a_119_608# 0.07462f
C597 a_414_404# a_385_360# 0.00133f
C598 vdd a_119_280# 0
C599 a_414_32# a_119_n12# 0.00225f
C600 a_203_776# a_53_608# 0.03999f
C601 vdd a_167_776# 0.17567f
C602 a_193_480# a_231_484# 0.02736f
C603 vdd b4 0.0658f
C604 a6 b6 0.12891f
C605 a_119_n12# a_193_n16# 0.00299f
C606 s7 a_414_900# 0.05556f
C607 a_193_356# gnd 0.12723f
C608 a_167_900# gnd 0
C609 a_231_604# a_269_608# 0.02736f
C610 vdd a_53_608# 1.24737f
C611 a_203_652# a_231_604# 0.08288f
C612 a_167_280# gnd 0
C613 a_81_484# a_81_528# 0
C614 vdd b7 0.0658f
C615 a_231_484# gnd 0.24644f
C616 a_81_112# a_53_112# 0.02634f
C617 a_231_108# a_119_112# 0.00299f
C618 a4 a_15_528# 0.03159f
C619 gnd s1 0.17056f
C620 a5 a_15_652# 0.03159f
C621 a_167_156# gnd 0
C622 a_15_776# gnd 0.11258f
C623 a_119_112# a_231_n12# 0.09889f
C624 b2 a_15_232# 0
C625 a_231_728# a_119_608# 0.0039f
C626 a_193_728# a_53_608# 0
C627 vdd a_119_32# 0
C628 a_81_236# a2 0.02472f
C629 a_203_404# gnd 0
C630 a_471_112# s1 0.02707f
C631 a_53_236# a_53_n12# 0.00641f
C632 a_167_728# a_193_728# 0.07945f
C633 a_119_236# a_119_112# 0.00672f
C634 a_269_852# gnd 0.12723f
C635 a_167_232# gnd 0.08679f
C636 a_167_776# a_53_484# 0.03999f
C637 vdd a_499_856# 0.07244f
C638 a_167_n16# a_193_n16# 0.07945f
C639 a_119_156# vdd 0
C640 vdd a_385_528# 0
C641 a_307_356# cout_0 0.02736f
C642 b4 a_53_484# 0.00714f
C643 a_119_484# a_119_608# 0.00672f
C644 a_269_852# a_307_852# 0.07945f
C645 gnd cout_0 0.13261f
C646 a_53_236# vdd 1.38956f
C647 cin_1 a_119_484# 0.10576f
C648 cin a_53_n12# 0.00656f
C649 a_119_484# a_167_604# 0.04048f
C650 a_231_232# gnd 0.12723f
C651 a_385_608# a_414_652# 0.00133f
C652 a_53_484# a_53_608# 0.00641f
C653 a_193_232# a_53_n12# 0.05211f
C654 cin_1 a_119_608# 0.00687f
C655 vdd a_15_280# 0.17301f
C656 a_119_732# a_241_776# 0.02947f
C657 a_119_n12# a_193_356# 0.0039f
C658 vdd cin 0.35507f
C659 a_193_604# a_53_484# 0.05211f
C660 a_119_n12# a_167_280# 0.02947f
C661 a_167_728# a_53_484# 0
C662 gnd a_385_360# 0.12911f
C663 vdd a_385_900# 0
C664 a_53_n12# a_81_n12# 0.02634f
C665 cin_1 a_167_604# 0.00506f
C666 a_53_236# a_269_356# 0.05211f
C667 a_15_480# gnd 0
C668 s5 a_231_484# 0.00577f
C669 a_231_356# a_119_112# 0.0039f
C670 a_193_356# a_53_112# 0
C671 a3 gnd 0.15344f
C672 a_193_852# a_53_608# 0
C673 vdd a_53_360# 1.55279f
C674 vdd a_81_n12# 0.06187f
C675 a_119_112# a_203_280# 0.02947f
C676 gnd a_385_856# 0.12911f
C677 a_167_156# a_119_n12# 0.02947f
C678 a0 a_81_n12# 0.02472f
C679 cin a_167_32# 0.00541f
C680 vdd a_15_156# 0.17301f
C681 b3 a3 0.12891f
C682 a_119_484# a_167_528# 0.02947f
C683 a_167_108# gnd 0.08679f
C684 vdd a_471_608# 0.07244f
C685 vdd a_241_280# 0.12282f
C686 a_203_156# a_119_112# 0.02947f
C687 a_119_n12# a_167_232# 0.04048f
C688 cin_1 a_167_528# 0.00541f
C689 vdd b1 0.0658f
C690 a_53_732# a_53_608# 0.00641f
C691 a_471_n12# s0 0.02707f
C692 a_81_484# gnd 0.22367f
C693 a_53_236# a_81_236# 0.02634f
C694 a_119_732# vdd 0.28317f
C695 a_414_404# s3 0.05556f
C696 a_53_112# a_203_404# 0.01224f
C697 a_15_652# gnd 0.11258f
C698 vdd simd_mode 0.03181f
C699 a_385_156# vdd 0
C700 a_471_360# gnd 0.0573f
C701 s0 a_385_n12# 0.03243f
C702 a_81_732# gnd 0.22367f
C703 a_241_900# a_53_608# 0.00323f
C704 a_119_360# a_53_360# 1.40362f
C705 a_414_32# cin 0.00225f
C706 a_231_232# a_53_112# 0.05211f
C707 a_269_232# gnd 0.20545f
C708 vdd a4 0.07161f
C709 a_167_356# a_53_n12# 0
C710 a_167_852# a_53_484# 0
C711 s7 a_385_856# 0.03243f
C712 s6 a_269_608# 0.00577f
C713 a_414_652# a_119_608# 0.00225f
C714 vdd a1 0.07161f
C715 a_203_900# a_119_608# 0.0218f
C716 a_167_108# a_119_n12# 0.04048f
C717 a_193_108# gnd 0.12723f
C718 vdd a_119_900# 0
C719 a_423_n16# cin 0
C720 a_81_856# a_53_856# 0.02634f
C721 vdd a_81_776# 0
C722 a_167_852# a_193_852# 0.07945f
C723 vdd a_231_604# 0.05187f
C724 a_119_732# a_53_484# 0.00672f
C725 simd_mode a_499_360# 0.00647f
C726 a_53_n12# a_167_404# 0.01224f
C727 a_119_856# a_279_900# 0.02947f
C728 a5 b5 0.12891f
C729 vdd a_385_112# 0.10113f
C730 b6 gnd 0.15401f
C731 a_423_108# s1 0
C732 a_385_484# gnd 0.12911f
C733 vdd a_167_404# 0.17567f
C734 a_385_484# a_414_528# 0.00133f
C735 b1 a_81_112# 0.19355f
C736 a_53_360# a_81_404# 0
C737 vdd a_279_404# 0.12282f
C738 a4 a_53_484# 0.04764f
C739 a_385_608# gnd 0.12911f
C740 a_203_156# a_231_108# 0.08288f
C741 a_119_236# a_231_356# 0.04048f
C742 gnd s3 0.17056f
C743 a_81_608# b5 0.19355f
C744 a_119_732# a_53_732# 1.24003f
C745 b4 a_15_480# 0
C746 a_119_112# gnd 0.45466f
C747 vdd b2 0.0658f
C748 vdd a_269_608# 0.15854f
C749 cin a_167_280# 0.00541f
C750 a_53_n12# b0 0.00714f
C751 a_269_112# a_119_112# 0.72197f
C752 vdd a_203_652# 0.12282f
C753 a_119_n12# a_193_108# 0.0039f
C754 a_81_608# a_119_608# 0.24962f
C755 vdd a_307_236# 0.15854f
C756 a_119_236# a_241_404# 0.0218f
C757 vdd a_471_484# 0.07244f
C758 a_119_732# a_241_900# 0.0218f
C759 a1 a_81_112# 0.02472f
C760 a_385_484# s4 0.03243f
C761 vdd b0 0.0658f
C762 vdd a_53_856# 1.55279f
C763 vdd a_385_236# 0.10113f
C764 cout a_119_856# 0.24773f
C765 a_167_156# cin 0.00541f
C766 a0 b0 0.12891f
C767 vdd a_307_732# 0.15854f
C768 a_119_360# a_279_404# 0.02947f
C769 a_231_728# a_269_728# 0.07945f
C770 b4 a_81_484# 0.19355f
C771 a_119_484# a_193_480# 0.00299f
C772 a_423_356# gnd 0
C773 a_167_n16# 0 0.07952f
C774 a_471_n12# 0 0.09892f
C775 a_414_32# 0 0.27024f
C776 a_167_32# 0 0.07855f
C777 s0 0 0.67099f
C778 a_385_n12# 0 0.60494f
C779 a_193_n16# 0 0.30596f
C780 a_81_n12# 0 0.69259f
C781 a_15_32# 0 0.34378f
C782 b0 0 0.77762f
C783 a0 0 0.69586f
C784 a_193_108# 0 0.07273f
C785 a_167_108# 0 0.07952f
C786 a_471_112# 0 0.09892f
C787 a_414_156# 0 0.27024f
C788 a_203_156# 0 0.07467f
C789 a_167_156# 0 0.07855f
C790 s1 0 0.67099f
C791 a_385_112# 0 0.60494f
C792 a_231_n12# 0 2.41955f
C793 a_231_108# 0 0.30596f
C794 a_81_112# 0 0.69259f
C795 a_15_156# 0 0.34378f
C796 b1 0 0.77762f
C797 a1 0 0.69586f
C798 a_231_232# 0 0.07273f
C799 a_193_232# 0 0.07273f
C800 a_167_232# 0 0.07952f
C801 a_471_236# 0 0.09892f
C802 a_414_280# 0 0.27024f
C803 a_241_280# 0 0.07467f
C804 a_203_280# 0 0.07467f
C805 a_167_280# 0 0.07855f
C806 s2 0 0.67099f
C807 a_385_236# 0 0.60494f
C808 a_269_112# 0 2.333f
C809 a_269_232# 0 0.30596f
C810 a_81_236# 0 0.69259f
C811 a_15_280# 0 0.34378f
C812 b2 0 0.77762f
C813 a2 0 0.69586f
C814 a_269_356# 0 0.07273f
C815 a_231_356# 0 0.07273f
C816 a_193_356# 0 0.07273f
C817 a_167_356# 0 0.07952f
C818 a_471_360# 0 0.09892f
C819 a_414_404# 0 0.27024f
C820 a_279_404# 0 0.07467f
C821 a_241_404# 0 0.07467f
C822 a_203_404# 0 0.07467f
C823 a_167_404# 0 0.07855f
C824 simd_mode 0 0.19083f
C825 a_499_360# 0 0.31773f
C826 cout_0 0 2.1404f
C827 s3 0 0.67099f
C828 a_385_360# 0 0.60494f
C829 a_307_236# 0 2.24476f
C830 a_307_356# 0 0.30596f
C831 a_119_360# 0 2.96947f
C832 a_53_236# 0 2.55668f
C833 a_119_236# 0 3.41899f
C834 a_53_112# 0 3.27098f
C835 a_119_112# 0 4.19715f
C836 a_53_n12# 0 3.97213f
C837 a_119_n12# 0 4.97301f
C838 cin 0 6.90671f
C839 a_81_360# 0 0.69259f
C840 a_53_360# 0 2.11472f
C841 a_15_404# 0 0.34378f
C842 b3 0 0.77762f
C843 a3 0 0.69586f
C844 a_167_480# 0 0.07952f
C845 a_471_484# 0 0.09892f
C846 a_414_528# 0 0.27024f
C847 a_167_528# 0 0.07855f
C848 s4 0 0.67099f
C849 a_385_484# 0 0.60494f
C850 a_193_480# 0 0.30596f
C851 a_81_484# 0 0.69259f
C852 a_15_528# 0 0.34378f
C853 b4 0 0.77762f
C854 a4 0 0.69586f
C855 a_193_604# 0 0.07273f
C856 a_167_604# 0 0.07952f
C857 a_471_608# 0 0.09892f
C858 a_414_652# 0 0.27024f
C859 a_203_652# 0 0.07467f
C860 a_167_652# 0 0.07855f
C861 s5 0 0.67099f
C862 a_385_608# 0 0.60494f
C863 a_231_484# 0 2.41955f
C864 a_231_604# 0 0.30596f
C865 a_81_608# 0 0.69259f
C866 a_15_652# 0 0.34378f
C867 b5 0 0.77762f
C868 a5 0 0.69586f
C869 a_231_728# 0 0.07273f
C870 a_193_728# 0 0.07273f
C871 a_167_728# 0 0.07952f
C872 a_471_732# 0 0.09892f
C873 a_414_776# 0 0.27024f
C874 a_241_776# 0 0.07467f
C875 a_203_776# 0 0.07467f
C876 a_167_776# 0 0.07855f
C877 s6 0 0.67099f
C878 a_385_732# 0 0.60494f
C879 a_269_608# 0 2.333f
C880 a_269_728# 0 0.30596f
C881 a_81_732# 0 0.69259f
C882 a_15_776# 0 0.34378f
C883 b6 0 0.77762f
C884 a6 0 0.69586f
C885 a_269_852# 0 0.07273f
C886 a_231_852# 0 0.07273f
C887 a_193_852# 0 0.07273f
C888 a_167_852# 0 0.07952f
C889 a_499_856# 0 0.09892f
C890 a_471_856# 0 0.09892f
C891 a_414_900# 0 0.27024f
C892 a_279_900# 0 0.07467f
C893 a_241_900# 0 0.07467f
C894 a_203_900# 0 0.07467f
C895 a_167_900# 0 0.07855f
C896 cout 0 2.32156f
C897 s7 0 0.67099f
C898 a_385_856# 0 0.60494f
C899 a_307_732# 0 2.24476f
C900 a_307_852# 0 0.30596f
C901 a_119_856# 0 2.96947f
C902 a_53_732# 0 2.55668f
C903 a_119_732# 0 3.41899f
C904 a_53_608# 0 3.27098f
C905 a_119_608# 0 4.19715f
C906 a_53_484# 0 3.97213f
C907 a_119_484# 0 4.97301f
C908 cin_1 0 7.94794f
C909 a_81_856# 0 0.69259f
C910 a_53_856# 0 2.11472f
C911 a_15_900# 0 0.34378f
C912 b7 0 0.77762f
C913 a7 0 0.69586f
C914 gnd 0 15.1292f
C915 vdd 0 0.22347p

.ends CLA8_SIMD_POST
