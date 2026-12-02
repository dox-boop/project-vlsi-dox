* Post-Layout Extracted 8-bit Baseline & SIMD Subcircuits from Magic

.subckt CARRY_GATE_POST cout_0 simd_mode cin_1 vdd gnd
M1000 cin_1 a_17_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1001 cin_1 simd_mode a_53_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1002 a_53_64# a_17_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1003 a_17_n12# cout_0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1004 a_17_n12# cout_0 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1005 gnd simd_mode cin_1 gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
C0 a_17_n12# cin_1 0.05177f
C1 gnd cin_1 0.03483f
C2 vdd a_53_64# 0
C3 gnd simd_mode 0.07194f
C4 a_53_64# cin_1 0
C5 cout_0 a_17_n12# 0.05338f
C6 gnd cout_0 0.06219f
C7 vdd cin_1 0.1049f
C8 gnd a_17_n12# 0.11242f
C9 simd_mode vdd 0.08754f
C10 cout_0 vdd 0.09979f
C11 simd_mode cin_1 0.0971f
C12 a_17_n12# vdd 0.16912f
C13 cin_1 0 0.24826f
C14 simd_mode 0 0.32245f
C15 a_17_n12# 0 0.53774f
C16 cout_0 0 0.32245f
C17 gnd 0 0.31783f
C18 vdd 0 7.9412f

.ends CARRY_GATE_POST

.subckt CLA8_BASE_POST a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin s0 s1 s2 s3 s4 s5 s6 s7 cout c4_inter vdd gnd
M1000 a_393_1314# a_157_1318# a_341_1314# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1001 a_289_1314# a_157_938# a_237_1314# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1002 a_105_444# a2 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1003 a_253_1394# a_69_748# a_210_1394# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1004 a_237_1314# a_157_748# a_221_1314# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1005 a_157_1318# a_69_1318# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1006 a_613_1318# s7 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1007 a_341_178# a_289_174# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1008 a_105_1318# a7 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1009 gnd a_393_1128# a_493_1318# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1010 a_237_934# a_157_748# a_221_934# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1011 a_105_368# a2 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1012 a_157_938# a_105_938# a_157_1014# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1013 a_105_n12# a0 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1014 a_289_364# a_157_178# a_237_364# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1015 s5 a_493_938# a_534_1014# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1016 a_341_178# a_289_174# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1017 gnd a_69_n12# a_237_174# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1018 gnd a_493_368# s2 gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1019 a_157_n12# a_105_n12# a_157_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1020 a_341_1124# a_157_1128# a_289_1124# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1021 a_253_634# a_157_178# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1022 s3 a_493_558# a_534_634# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1023 a_341_554# a_157_368# a_289_554# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1024 a_253_444# a_69_n12# a_210_444# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1025 vdd a_157_1318# a_534_1394# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1026 a_17_1124# a6 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1027 a_17_254# a1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1028 gnd a_69_178# a_289_364# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1029 a_253_1204# a_69_748# a_210_1204# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1030 a_157_444# a_69_368# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1031 gnd a_493_1318# s7 gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1032 vdd a_157_178# a_534_254# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1033 cout a_393_1314# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1034 a_105_938# a5 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1035 a_305_634# a_69_178# a_253_634# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1036 a_289_934# a_157_938# a_237_934# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1037 gnd a_493_938# s5 gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1038 a_393_554# a_157_558# a_341_554# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1039 a_157_368# a_69_368# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1040 a_69_1318# a_17_1394# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1041 a_493_1318# a_157_1318# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1042 gnd a_69_748# a_237_744# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1043 a_157_n12# a_69_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1044 a_17_554# a3 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1045 a_105_178# b1 a_105_254# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1046 vdd a_157_1128# a_534_1204# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1047 vdd b5 a_17_1014# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1048 a_289_934# a_69_938# a_253_1014# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1049 a_493_634# a_157_558# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1050 a_545_554# a_157_558# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1051 gnd a_69_938# a_289_934# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1052 a_17_824# a4 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1053 gnd b1 a_105_178# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1054 a_69_178# a_17_254# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1055 gnd a_69_368# a_341_364# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1056 vdd c4_inter a_210_1394# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1057 vdd a_157_748# a_534_824# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1058 a_493_558# a_157_558# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1059 a_17_n16# a0 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1060 a_157_178# a_105_178# a_157_254# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1061 gnd a_69_1128# a_341_1314# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1062 a_157_938# a_69_938# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1063 a_357_634# a_69_368# a_305_634# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1064 gnd a_69_558# a_393_554# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1065 a_545_n16# a_157_n12# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1066 a_69_178# a_17_254# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1067 a_17_1394# b7 a_17_1314# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1068 gnd a_69_938# a_289_1314# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1069 a_221_364# cin gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1070 gnd b7 a_105_1318# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1071 gnd a_105_178# a_157_178# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1072 a_105_748# b4 a_105_824# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1073 a_69_n12# a_17_64# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1074 vdd cin a_210_634# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1075 a_493_558# a_393_368# a_493_634# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1076 a_613_178# s1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1077 a_17_444# b2 a_17_364# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1078 a_69_748# a_17_824# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1079 gnd b4 a_105_748# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1080 a_157_1394# a_69_1318# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1081 vdd c4_inter a_210_1204# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1082 vdd b3 a_17_634# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1083 a_613_178# s1 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1084 a_105_1394# a7 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1085 a_534_1394# a_393_1128# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1086 a_613_1318# s7 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1087 a_157_748# a_105_748# a_157_824# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1088 gnd a_393_368# a_493_558# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1089 a_493_1318# a_393_1128# a_493_1394# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1090 a_69_748# a_17_824# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1091 a_221_934# c4_inter gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1092 gnd a_105_748# a_157_748# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1093 s2 a_341_178# a_545_364# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1094 a_237_174# a_157_n12# a_221_174# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1095 a_17_1014# b5 a_17_934# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1096 a_613_748# s4 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1097 a_534_634# a_393_368# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1098 a_210_444# a_157_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1099 a_157_1204# a_69_1128# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1100 a_613_748# s4 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1101 a_105_1204# a6 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1102 a_534_1204# a_341_938# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1103 a_613_1128# s6 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1104 cout a_393_1314# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1105 a_493_1128# a_341_938# a_493_1204# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1106 a_289_1124# a_157_938# a_237_1124# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1107 a_105_254# a1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1108 a_69_1318# a_17_1394# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1109 a_305_1394# a_157_1128# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1110 a_157_1128# a_69_1128# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1111 a_237_1124# a_157_748# a_221_1124# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1112 a_17_1394# a7 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1113 a_493_1394# a_157_1318# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1114 a_105_1128# a6 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1115 a_613_1128# s6 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1116 s5 a_289_748# a_545_934# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1117 gnd a_341_938# a_493_1128# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1118 a_237_744# a_157_748# a_221_744# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1119 a_105_178# a1 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1120 gnd a_493_178# s1 gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1121 a_289_174# a_157_178# a_237_174# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1122 a_253_444# a_157_178# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1123 a_341_364# a_157_368# a_289_364# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1124 s2 a_493_368# a_534_444# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1125 a_105_824# a4 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1126 a_17_64# a0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1127 gnd a_69_178# a_289_174# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1128 a_253_254# a_69_n12# a_210_254# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1129 a_305_1204# a_157_1128# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1130 a_534_64# cin vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1131 a_69_1128# a_17_1204# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1132 gnd a_493_1128# s6 gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1133 a_253_1014# a_69_748# a_210_1014# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1134 a_305_634# a_157_368# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1135 a_157_254# a_69_178# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1136 a_105_1318# b7 a_105_1394# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1137 a_17_1204# a6 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1138 a_493_1204# a_157_1128# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1139 a_305_444# a_69_178# a_253_444# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1140 a_289_n12# a_237_n16# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1141 a_105_748# a4 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1142 gnd a_493_748# s4 gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1143 a_157_178# a_69_178# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1144 a_69_1128# a_17_1204# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1145 a_493_1128# a_157_1128# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1146 gnd a_69_n12# a_237_554# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1147 vdd a_157_n12# a_534_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1148 a_357_634# a_157_558# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1149 a_17_364# a2 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1150 gnd a_105_1318# a_157_1318# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1151 gnd a_69_748# a_237_1314# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1152 a_237_n16# a_69_n12# a_210_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1153 vdd cin a_210_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1154 vdd a_157_938# a_534_1014# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1155 a_237_744# a_69_748# a_210_824# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1156 a_493_444# a_157_368# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1157 a_545_364# a_157_368# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1158 a_157_824# a_69_748# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1159 a_17_634# a3 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1160 gnd a_69_n12# a_237_n16# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1161 a_105_1128# b6 a_105_1204# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1162 vdd a_157_558# a_534_634# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1163 a_493_368# a_157_368# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1164 gnd a_69_1128# a_341_1124# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1165 a_341_364# a_69_368# a_305_444# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1166 a_493_n12# a_157_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1167 a_393_1314# a_69_1318# a_357_1394# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1168 gnd a_69_938# a_289_1124# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1169 a_157_748# a_69_748# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1170 a_545_1314# a_157_1318# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1171 a_17_1204# b6 a_17_1124# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1172 a_221_174# cin gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1173 gnd b6 a_105_1128# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1174 a_17_934# a5 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1175 a_105_558# b3 a_105_634# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1176 a_393_554# a_69_558# a_357_634# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1177 a_545_934# a_157_938# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1178 vdd cin a_210_444# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1179 a_493_368# a_341_178# a_493_444# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1180 a_17_254# b1 a_17_174# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1181 a_69_558# a_17_634# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1182 gnd b3 a_105_558# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1183 vdd c4_inter a_210_1014# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1184 a_493_938# a_157_938# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1185 a_157_558# a_105_558# a_157_634# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1186 vdd b2 a_17_444# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1187 gnd a_341_178# a_493_368# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1188 gnd cin a_493_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1189 a_157_64# a_69_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1190 a_69_558# a_17_634# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1191 a_221_744# c4_inter gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1192 a_493_n12# cin a_493_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1193 a_357_1394# a_157_1318# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1194 gnd a_105_558# a_157_558# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1195 s1 a_289_n12# a_545_174# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1196 a_253_1394# a_157_938# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1197 a_613_558# s3 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1198 a_210_1394# a_157_748# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1199 a_221_1314# c4_inter gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1200 a_649_1318# cout gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1201 a_17_824# b4 a_17_744# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1202 a_534_444# a_341_178# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1203 a_210_254# a_157_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1204 a_157_1014# a_69_938# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1205 a_534_1014# a_289_748# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1206 a_613_938# s5 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1207 gnd a_289_748# a_493_938# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1208 a_613_558# s3 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1209 a_105_1014# a5 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1210 a_493_938# a_289_748# a_493_1014# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1211 a_393_1128# a_341_1124# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1212 s4 c4_inter a_545_744# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1213 a_493_64# a_157_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1214 a_253_1204# a_157_938# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1215 a_237_554# a_157_n12# a_221_554# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1216 a_157_1318# a_105_1318# a_157_1394# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1217 s7 a_493_1318# a_534_1394# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1218 s7 a_393_1128# a_545_1314# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1219 a_210_1204# a_157_748# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1220 a_393_1128# a_341_1124# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1221 a_210_824# a_157_748# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1222 a_237_n16# a_157_n12# a_221_n16# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1223 s1 a_493_178# a_534_254# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1224 a_253_254# a_157_178# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1225 a_105_634# a3 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1226 a_341_938# a_289_934# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1227 a_105_n12# b0 a_105_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1228 a_69_938# a_17_1014# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1229 a_493_1014# a_157_938# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1230 a_305_444# a_157_368# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1231 a_613_n12# s0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1232 a_17_1014# a5 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1233 a_105_558# a3 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1234 a_289_174# a_69_178# a_253_254# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1235 a_157_1128# a_105_1128# a_157_1204# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1236 s6 a_493_1128# a_534_1204# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1237 a_289_554# a_157_178# a_237_554# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1238 gnd a_493_558# s3 gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1239 a_105_64# a0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1240 gnd a_69_n12# a_237_364# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1241 a_357_1394# a_69_1128# a_305_1394# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1242 a_341_1314# a_157_1128# a_289_1314# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1243 gnd a_69_748# a_237_1124# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1244 a_393_368# a_341_364# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1245 a_17_174# a1 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1246 a_305_1394# a_69_938# a_253_1394# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1247 gnd a_105_1128# a_157_1128# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1248 a_289_748# a_237_744# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1249 s4 a_493_748# a_534_824# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1250 a_253_634# a_69_n12# a_210_634# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1251 a_493_254# a_157_178# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1252 vdd b7 a_17_1394# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1253 a_17_1314# a7 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1254 gnd a_69_178# a_289_554# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1255 a_17_444# a2 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1256 gnd a_493_n12# s0 gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1257 a_289_n12# a_237_n16# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1258 a_545_174# a_157_178# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1259 a_157_634# a_69_558# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1260 c4_inter a_393_554# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1261 a_393_368# a_341_364# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1262 a_289_748# a_237_744# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1263 a_105_938# b5 a_105_1014# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1264 vdd a_157_368# a_534_444# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1265 a_493_178# a_157_178# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1266 a_157_558# a_69_558# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1267 a_649_1318# cout vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1268 gnd a_69_748# a_237_934# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1269 a_341_938# a_289_934# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1270 c4_inter a_393_554# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1271 a_545_1124# a_157_1128# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1272 a_17_744# a4 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1273 a_341_1124# a_69_1128# a_305_1204# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1274 a_105_368# b2 a_105_444# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1275 a_305_1204# a_69_938# a_253_1204# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1276 a_493_824# a_157_748# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1277 vdd b6 a_17_1204# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1278 a_545_744# a_157_748# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1279 a_493_178# a_289_n12# a_493_254# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1280 vdd cin a_210_254# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1281 gnd a_69_368# a_341_554# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1282 a_69_368# a_17_444# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1283 gnd b2 a_105_368# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1284 a_493_748# a_157_748# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1285 vdd b1 a_17_254# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1286 a_157_368# a_105_368# a_157_444# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1287 gnd b0 a_105_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1288 gnd a_289_n12# a_493_178# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1289 a_69_368# a_17_444# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1290 a_221_554# cin gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1291 a_69_n12# a_17_64# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1292 vdd b0 a_17_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1293 gnd a_105_368# a_157_368# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1294 gnd a_105_n12# a_157_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1295 s0 a_493_n12# a_534_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1296 vdd c4_inter a_210_824# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1297 a_17_634# b3 a_17_554# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1298 a_613_368# s2 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1299 a_221_1124# c4_inter gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1300 a_493_748# c4_inter a_493_824# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1301 gnd a_69_1318# a_393_1314# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1302 gnd b5 a_105_938# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1303 a_221_n16# cin gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1304 a_534_254# a_289_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1305 vdd b4 a_17_824# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1306 a_613_368# s2 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1307 gnd c4_inter a_493_748# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1308 a_613_n12# s0 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1309 a_69_938# a_17_1014# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1310 a_17_64# b0 a_17_n16# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1311 a_210_64# a_157_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1312 gnd a_105_938# a_157_938# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1313 a_253_1014# a_157_938# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1314 s3 a_393_368# a_545_554# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1315 a_237_364# a_157_n12# a_221_364# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1316 a_210_1014# a_157_748# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1317 s6 a_341_938# a_545_1124# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1318 a_534_824# c4_inter vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1319 a_210_634# a_157_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1320 a_613_938# s5 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1321 s0 cin a_545_n16# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
C0 vdd a_105_1128# 0.24844f
C1 vdd s3 0.19844f
C2 gnd a_17_1204# 0.10501f
C3 a_545_n16# gnd 0
C4 a_493_558# gnd 0.08454f
C5 a_534_634# a_157_558# 0.00627f
C6 vdd a_157_n12# 0.95654f
C7 a_210_824# a_157_748# 0.02854f
C8 a_305_1394# a_69_938# 0.00273f
C9 a2 a_69_368# 0.01033f
C10 a_493_558# s3 0.06257f
C11 a_545_744# gnd 0
C12 a_493_444# a_157_368# 0.00628f
C13 a_157_748# a_237_744# 0.00273f
C14 vdd a_493_938# 0.25651f
C15 a_157_444# a_157_368# 0
C16 a_237_1314# gnd 0.07746f
C17 gnd a_289_748# 0.28172f
C18 vdd a_393_554# 0.15375f
C19 a_237_n16# a_210_64# 0
C20 a_493_178# gnd 0.08454f
C21 b2 gnd 0.19958f
C22 a_157_558# gnd 0.21792f
C23 a_157_938# a_253_1394# 0.01017f
C24 a_157_64# a_157_n12# 0
C25 a_289_934# a_237_934# 0
C26 a_289_174# a_69_178# 0.07868f
C27 s7 a_393_1128# 0.05154f
C28 a_253_254# a_69_n12# 0.01295f
C29 a_17_1124# b6 0
C30 a_341_364# a_305_444# 0
C31 a_493_368# a_157_368# 0.07256f
C32 vdd a_493_748# 0.25651f
C33 b4 a_105_748# 0.10539f
C34 a_17_254# a_69_178# 0.05344f
C35 a_289_174# a_157_178# 0.00273f
C36 a_357_1394# a_393_1314# 0
C37 vdd a_534_444# 0.06721f
C38 c4_inter a_534_824# 0.00494f
C39 gnd a_237_744# 0.16224f
C40 a_210_1394# a_69_748# 0.00338f
C41 a_341_554# a_157_368# 0.01295f
C42 a_210_254# vdd 0.06941f
C43 a_210_1014# vdd 0.06941f
C44 a_237_934# a_69_748# 0.02613f
C45 a_237_1314# a_289_1314# 0
C46 a_237_554# a_289_554# 0
C47 a_289_748# a_493_938# 0.10663f
C48 a_357_634# a_69_368# 0.00273f
C49 vdd a_289_174# 0.15375f
C50 a4 a_17_824# 0.04691f
C51 a_493_1128# vdd 0.25651f
C52 b3 gnd 0.19958f
C53 b4 gnd 0.19958f
C54 a0 b0 0.00309f
C55 a_69_938# a5 0.01033f
C56 a_157_558# a_393_554# 0.00273f
C57 a_341_938# gnd 0.28172f
C58 a_493_1318# a_157_1318# 0.07256f
C59 vdd a_17_254# 0.18781f
C60 vdd a_17_1394# 0.18781f
C61 a_105_824# vdd 0
C62 a_493_368# gnd 0.08454f
C63 a0 a_69_n12# 0.01033f
C64 a_534_824# a_157_748# 0.00627f
C65 a_357_634# a_69_558# 0.0111f
C66 a_493_1318# vdd 0.25651f
C67 a_534_1394# a_393_1128# 0.00494f
C68 vdd a4 0.23342f
C69 a_341_554# gnd 0.06376f
C70 a_17_n16# gnd 0
C71 a_545_934# gnd 0
C72 a_210_634# a_69_n12# 0.00338f
C73 c4_inter a_69_1128# 0.00847f
C74 a_305_1204# a_69_1128# 0.0111f
C75 a_493_1204# a_157_1128# 0.00628f
C76 vdd a_253_1394# 0.07716f
C77 gnd a_613_1318# 0.03509f
C78 a_305_634# a_69_178# 0.00273f
C79 vdd a_493_n12# 0.25651f
C80 a_157_1394# a_157_1318# 0
C81 a_69_938# a_157_1128# 0.00847f
C82 a_237_n16# gnd 0.16224f
C83 vdd a_613_748# 0.05419f
C84 vdd a_157_634# 0
C85 vdd a_341_364# 0.15375f
C86 a_221_934# c4_inter 0.00632f
C87 cin a_210_64# 0.02613f
C88 a_157_938# a_253_1014# 0.02854f
C89 vdd a_157_1394# 0
C90 b0 a_105_n12# 0.10539f
C91 a_105_1318# b7 0.10539f
C92 a_221_554# cin 0.00632f
C93 a_289_934# a_157_938# 0.00273f
C94 a_493_1394# a_157_1318# 0.00628f
C95 a_341_554# a_393_554# 0
C96 a_69_748# a_157_1128# 0.00847f
C97 a_157_938# a_69_938# 0.65202f
C98 a_157_748# a_69_1128# 0.00847f
C99 a_237_n16# a_157_n12# 0.00273f
C100 a_105_n12# a_69_n12# 0.0183f
C101 vdd a_305_634# 0.07716f
C102 a_17_744# b4 0
C103 vdd a_493_1394# 0
C104 a_157_1204# a_157_1128# 0
C105 gnd a_17_174# 0
C106 a_253_1204# a_69_938# 0.0111f
C107 a_253_444# a_305_444# 0
C108 a_305_444# a_69_368# 0.0111f
C109 a_493_368# a_534_444# 0.00504f
C110 a_237_364# gnd 0.07746f
C111 a_17_1014# a_69_938# 0.05344f
C112 a1 gnd 0.13627f
C113 a_157_1128# a_393_1128# 0.36341f
C114 a_221_934# a_157_748# 0.0032f
C115 a_69_748# a_157_938# 0.00847f
C116 b1 a_69_178# 0.00999f
C117 vdd a_17_64# 0.18781f
C118 a_289_364# a_69_178# 0.02613f
C119 a_105_368# a_157_368# 0.48044f
C120 a_17_444# a_69_368# 0.05344f
C121 a_210_1204# a_69_748# 0.0111f
C122 a_237_554# a_157_178# 0.0111f
C123 a_341_938# a_493_1128# 0.10663f
C124 a_157_558# a_157_634# 0
C125 a_253_1204# a_69_748# 0.01295f
C126 vdd b6 0.17701f
C127 a_157_178# a_534_254# 0.00627f
C128 c4_inter a_157_748# 0.01284f
C129 a_69_1128# gnd 0.23362f
C130 cin a_210_444# 0.02613f
C131 a_237_364# a_157_n12# 0.01295f
C132 s1 a_534_254# 0
C133 cin a_157_368# 0.00847f
C134 vdd a_613_1128# 0.05419f
C135 a_69_1318# a_105_1318# 0.0183f
C136 vdd a_493_64# 0
C137 a_157_178# a_289_364# 0.01295f
C138 a4 b4 0.00309f
C139 a_69_1128# a_105_1128# 0.0183f
C140 a_157_1128# a_341_1124# 0.00273f
C141 b6 a_17_1204# 0.07623f
C142 vdd a_534_254# 0.06721f
C143 a_105_64# a_105_n12# 0
C144 cin a_221_174# 0.00632f
C145 a_534_824# a_493_748# 0.00504f
C146 a3 gnd 0.13627f
C147 a_221_554# gnd 0
C148 a_221_934# gnd 0
C149 vdd b1 0.17701f
C150 vdd b7 0.17701f
C151 a_253_444# a_69_178# 0.0111f
C152 a_534_1014# a_493_938# 0.00504f
C153 a_69_178# a_69_368# 0.00847f
C154 vdd a_493_1204# 0
C155 vdd a_253_1014# 0.07716f
C156 a_69_558# a_105_558# 0.0183f
C157 a_105_368# gnd 0.11072f
C158 c4_inter gnd 0.66929f
C159 a_157_n12# a_210_64# 0.02854f
C160 a_289_934# vdd 0.15375f
C161 a5 b5 0.00309f
C162 a_341_1314# a_157_1128# 0.01295f
C163 a_253_444# a_157_178# 0.02854f
C164 a_69_748# a_17_824# 0.05344f
C165 a_157_748# a_105_748# 0.48044f
C166 vdd a_69_938# 0.64203f
C167 a_221_554# a_157_n12# 0.0032f
C168 a_157_178# a_69_368# 0.00847f
C169 a_105_938# gnd 0.11072f
C170 s7 a_534_1394# 0
C171 cin gnd 0.6329f
C172 a_157_178# a_237_174# 0.00338f
C173 vdd a_253_444# 0.07716f
C174 a_649_1318# gnd 0.03508f
C175 vdd a_69_368# 0.50014f
C176 a_69_558# a_17_634# 0.05344f
C177 a_69_1318# a_157_1318# 1.07291f
C178 a_493_178# a_534_254# 0.00504f
C179 a_613_938# vdd 0.05419f
C180 vdd a_69_748# 0.78391f
C181 cin a_157_n12# 0.01284f
C182 gnd a_157_368# 0.29787f
C183 a_69_748# a_237_1124# 0.02613f
C184 vdd a_613_558# 0.05419f
C185 a_157_748# gnd 0.45888f
C186 vdd a_157_1204# 0
C187 a_105_178# a_105_254# 0
C188 b2 a_17_364# 0
C189 a_305_634# a_253_634# 0
C190 a_157_1318# a_393_1128# 0.00437f
C191 a_69_1318# vdd 0.39078f
C192 a0 a_105_n12# 0.05731f
C193 s2 a_613_368# 0.05338f
C194 a_105_1318# a7 0.05731f
C195 a_105_748# gnd 0.11072f
C196 gnd a_221_174# 0
C197 c4_inter a_393_554# 0.11064f
C198 cout a_157_1318# 0.19546f
C199 vdd a_393_1128# 0.26713f
C200 vdd a_69_558# 0.39078f
C201 a_17_254# a1 0.04691f
C202 a_210_444# a_157_n12# 0.02854f
C203 a_105_1204# a_105_1128# 0
C204 a_534_634# s3 0
C205 a_69_n12# a_69_178# 0.00847f
C206 a_157_n12# a_157_368# 0.00847f
C207 gnd a_393_1314# 0.14854f
C208 cout vdd 0.23931f
C209 c4_inter a_493_748# 0.10663f
C210 a_341_938# a_545_1124# 0
C211 a_157_n12# a_221_174# 0.0032f
C212 a_17_934# b5 0
C213 a_69_n12# a_157_178# 0.00847f
C214 gnd a_289_1124# 0.06376f
C215 a_493_1128# a_534_1204# 0.00504f
C216 a_210_1014# c4_inter 0.02613f
C217 a_237_1314# a_69_748# 0.02613f
C218 vdd b0 0.17701f
C219 b2 a_69_368# 0.00999f
C220 vdd a_341_1124# 0.15375f
C221 s0 a_613_n12# 0.05338f
C222 vdd a6 0.23342f
C223 gnd a_105_1128# 0.11072f
C224 s3 gnd 0.11355f
C225 a_210_254# cin 0.02613f
C226 a_17_1014# b5 0.07623f
C227 a_289_n12# a_545_174# 0
C228 a_545_1314# gnd 0
C229 vdd a_69_n12# 0.78391f
C230 a_210_824# a_69_748# 0.0111f
C231 a_341_1314# a_157_1318# 0.00338f
C232 a_157_n12# gnd 0.45888f
C233 a_305_1394# a_157_1128# 0.01017f
C234 a_341_178# a_545_364# 0
C235 a6 a_17_1204# 0.04691f
C236 a_289_934# a_341_938# 0.11064f
C237 a_157_558# a_69_558# 1.07291f
C238 a_69_748# a_237_744# 0.07868f
C239 a_157_748# a_493_748# 0.07256f
C240 a_534_444# a_157_368# 0.00627f
C241 a_17_444# a2 0.04691f
C242 vdd s5 0.19844f
C243 a_253_254# a_69_178# 0.0111f
C244 vdd a7 0.23342f
C245 a_289_1314# gnd 0.06376f
C246 gnd a_493_938# 0.08454f
C247 a_210_1014# a_157_748# 0.02854f
C248 vdd a_393_368# 0.26713f
C249 a_341_178# s2 0.05154f
C250 a_393_554# gnd 0.14854f
C251 cin a_221_n16# 0.00632f
C252 s0 a_534_64# 0
C253 a_253_254# a_157_178# 0.02854f
C254 a_69_1318# a_357_1394# 0.0111f
C255 a_69_748# b4 0.00999f
C256 a_393_368# a_493_558# 0.10663f
C257 vdd s4 0.19844f
C258 a_105_178# a_69_178# 0.0183f
C259 vdd a_613_368# 0.05419f
C260 a_289_n12# a_157_178# 0.00437f
C261 vdd a_105_64# 0
C262 gnd a_493_748# 0.08454f
C263 a_341_554# a_69_368# 0.02613f
C264 a_253_254# vdd 0.07716f
C265 a_289_n12# s1 0.05154f
C266 a_17_744# gnd 0
C267 vdd b5 0.17701f
C268 cin a_493_n12# 0.10663f
C269 a_105_824# a_105_748# 0
C270 a_69_558# b3 0.00999f
C271 a_105_178# a_157_178# 0.48044f
C272 a_237_934# a_157_938# 0.00338f
C273 a_289_748# s5 0.05154f
C274 vdd a_289_n12# 0.26713f
C275 a4 a_105_748# 0.05731f
C276 s6 vdd 0.19844f
C277 b6 a_69_1128# 0.00999f
C278 a_289_174# gnd 0.14854f
C279 b1 a_17_174# 0
C280 a_157_558# a_393_368# 0.00437f
C281 a_493_1128# gnd 0.08454f
C282 vdd a_105_178# 0.24844f
C283 a_157_824# vdd 0
C284 a_237_364# a_289_364# 0
C285 a_210_254# a_157_n12# 0.02854f
C286 b1 a1 0.00309f
C287 a_17_254# gnd 0.10501f
C288 a_17_1394# gnd 0.10501f
C289 vdd a2 0.23342f
C290 s7 vdd 0.19844f
C291 a_341_364# a_157_368# 0.00273f
C292 a_545_554# gnd 0
C293 a4 gnd 0.13627f
C294 a_493_1318# gnd 0.08454f
C295 a_221_n16# gnd 0
C296 a_105_1014# vdd 0
C297 vdd a_105_444# 0
C298 a_253_634# a_69_n12# 0.00273f
C299 vdd a_305_1394# 0.07716f
C300 a_341_178# a_157_178# 0.57785f
C301 a_17_n16# b0 0
C302 vdd a0 0.23342f
C303 a_305_634# a_157_368# 0.01017f
C304 a_289_n12# a_493_178# 0.10663f
C305 a_17_1014# a5 0.04691f
C306 a_69_938# a_69_1128# 0.00847f
C307 a_493_n12# gnd 0.08454f
C308 vdd a_210_634# 0.06941f
C309 vdd a_341_178# 0.26713f
C310 a_613_748# gnd 0.03509f
C311 a_157_938# a_493_1014# 0.00628f
C312 vdd a_210_1394# 0.06941f
C313 a_341_364# gnd 0.14854f
C314 a_534_1394# a_157_1318# 0.00627f
C315 b2 a2 0.00309f
C316 vdd a_613_n12# 0.05419f
C317 a_69_748# a_69_1128# 0.00847f
C318 a_157_938# a_157_1128# 0.00847f
C319 a_493_n12# a_157_n12# 0.07256f
C320 a_237_n16# a_69_n12# 0.07868f
C321 vdd a_357_634# 0.07716f
C322 vdd a_534_1394# 0.06721f
C323 c4_inter a_69_938# 0.00847f
C324 a_305_1204# a_69_938# 0.01295f
C325 a_289_554# a_69_178# 0.02613f
C326 a_105_938# a_69_938# 0.0183f
C327 vdd a_105_n12# 0.24844f
C328 vdd a_493_824# 0
C329 a_105_368# a_69_368# 0.0183f
C330 a_289_364# a_157_368# 0.00338f
C331 vdd s0 0.19844f
C332 a_289_554# a_157_178# 0.01295f
C333 a_341_938# s6 0.05154f
C334 c4_inter a_69_748# 0.00847f
C335 a_17_64# gnd 0.10501f
C336 a_253_1204# a_157_938# 0.02854f
C337 vdd a5 0.23342f
C338 a_237_364# a_69_n12# 0.02613f
C339 a_69_558# a3 0.01033f
C340 b6 gnd 0.19958f
C341 s1 a_613_178# 0.05338f
C342 a_210_1204# a_253_1204# 0
C343 cin a_69_368# 0.00847f
C344 gnd a_545_1124# 0
C345 vdd a_534_64# 0.06721f
C346 a_613_1128# gnd 0.03509f
C347 vdd a_105_254# 0
C348 a_157_748# a_69_938# 0.00847f
C349 a_69_1128# a_341_1124# 0.07868f
C350 b6 a_105_1128# 0.10539f
C351 vdd a_613_178# 0.05419f
C352 a6 a_69_1128# 0.01033f
C353 a_305_1394# a_357_1394# 0
C354 a_534_824# s4 0
C355 a_237_554# gnd 0.07746f
C356 a_357_634# a_157_558# 0.02854f
C357 a_210_444# a_253_444# 0
C358 a_305_444# a_69_178# 0.01295f
C359 a_157_368# a_69_368# 0.86646f
C360 a_17_364# gnd 0
C361 a_534_1014# s5 0
C362 vdd a_493_1014# 0
C363 b1 gnd 0.19958f
C364 b7 gnd 0.19958f
C365 a_289_364# gnd 0.06376f
C366 a_289_n12# a_237_n16# 0.11064f
C367 a_157_748# a_69_748# 0.43759f
C368 a_157_n12# a_493_64# 0.00628f
C369 a_69_n12# a_210_64# 0.0111f
C370 a_341_1314# a_69_1128# 0.02613f
C371 a_289_934# gnd 0.14854f
C372 a_237_554# a_157_n12# 0.01295f
C373 a_69_748# a_105_748# 0.0183f
C374 vdd a_157_1128# 0.65976f
C375 a_305_1204# a_341_1124# 0
C376 s7 a_613_1318# 0.05338f
C377 a_69_938# a_289_1124# 0.02613f
C378 vdd s2 0.19844f
C379 a_210_634# a_253_634# 0
C380 a_69_938# gnd 0.32065f
C381 a_649_1318# cout 0.07331f
C382 a_341_178# a_493_368# 0.10663f
C383 vdd a_305_444# 0.07716f
C384 a_17_1314# gnd 0
C385 a_105_1318# a_157_1318# 0.48044f
C386 a_69_1318# a_393_1314# 0.07868f
C387 vdd a_157_938# 0.80815f
C388 gnd a_69_368# 0.23362f
C389 cin a_69_n12# 0.00847f
C390 a_157_938# a_237_1124# 0.0111f
C391 a_69_748# gnd 0.41155f
C392 a_613_938# gnd 0.03509f
C393 vdd a_210_1204# 0.06941f
C394 vdd a_17_444# 0.18781f
C395 vdd a_253_1204# 0.07716f
C396 a_105_1318# vdd 0.24844f
C397 a_613_558# gnd 0.03509f
C398 c4_inter a_221_1124# 0.00632f
C399 gnd a_237_174# 0.07746f
C400 a_69_1318# gnd 0.14659f
C401 a_17_1014# vdd 0.18781f
C402 cout a_393_1314# 0.11064f
C403 vdd a_105_558# 0.24844f
C404 a_210_444# a_69_n12# 0.0111f
C405 a_289_1314# a_69_938# 0.02613f
C406 a_105_178# a1 0.05731f
C407 a_157_178# a_69_178# 0.65202f
C408 a_157_n12# a_69_368# 0.00847f
C409 a_69_n12# a_157_368# 0.00847f
C410 gnd a_393_1128# 0.28172f
C411 a_613_558# s3 0.05338f
C412 a_493_1318# a_493_1394# 0
C413 a_69_558# gnd 0.14659f
C414 cout gnd 0.10007f
C415 a_157_n12# a_237_174# 0.01295f
C416 c4_inter s4 0.05154f
C417 s6 a_534_1204# 0
C418 a_221_744# c4_inter 0.00632f
C419 a_545_1314# a_393_1128# 0
C420 vdd a_69_178# 0.64203f
C421 a_237_1314# a_157_938# 0.0111f
C422 a_157_938# a_289_748# 0.00437f
C423 a_210_1014# a_253_1014# 0
C424 a_393_368# a_157_368# 0.36341f
C425 a_157_748# a_221_1124# 0.0032f
C426 b0 gnd 0.19958f
C427 a_289_1124# a_341_1124# 0
C428 gnd a_341_1124# 0.14854f
C429 vdd a_17_824# 0.18781f
C430 vdd a_17_634# 0.18781f
C431 a_105_938# b5 0.10539f
C432 vdd a_157_178# 0.80815f
C433 a_534_634# a_393_368# 0.00494f
C434 a6 gnd 0.13627f
C435 b2 a_17_444# 0.07623f
C436 a_493_1128# a_493_1204# 0
C437 a_69_n12# gnd 0.41155f
C438 a_305_1394# a_69_1128# 0.00338f
C439 a_289_554# a_341_554# 0
C440 a_341_1314# a_393_1314# 0
C441 vdd s1 0.19844f
C442 vdd a_157_1318# 0.55799f
C443 b1 a_17_254# 0.07623f
C444 b7 a_17_1394# 0.07623f
C445 a6 a_105_1128# 0.05731f
C446 a_157_558# a_105_558# 0.48044f
C447 a_393_554# a_69_558# 0.07868f
C448 a_105_368# a2 0.05731f
C449 a_341_938# a_157_1128# 0.00437f
C450 a_341_1314# gnd 0.06376f
C451 gnd s5 0.11355f
C452 a_157_1014# a_157_938# 0
C453 a_210_1014# a_69_748# 0.0111f
C454 a_493_n12# a_493_64# 0
C455 a7 gnd 0.13627f
C456 a_157_n12# a_69_n12# 0.43759f
C457 a_493_368# s2 0.06257f
C458 gnd a_221_1124# 0
C459 a_393_368# gnd 0.28172f
C460 a_105_368# a_105_444# 0
C461 a_493_254# a_157_178# 0.00628f
C462 vdd a_17_1204# 0.18781f
C463 vdd a_493_558# 0.25651f
C464 a_105_1014# a_105_938# 0
C465 a_341_938# a_157_938# 0.57785f
C466 a_393_368# s3 0.05154f
C467 a_17_554# b3 0
C468 a_289_174# a_237_174# 0
C469 a_493_178# a_157_178# 0.07256f
C470 vdd a_157_64# 0
C471 gnd s4 0.11355f
C472 a_157_824# a_157_748# 0
C473 a_253_1394# a_69_938# 0.00338f
C474 a_493_254# vdd 0
C475 a_613_368# gnd 0.03509f
C476 a_341_364# a_289_364# 0
C477 a_493_178# s1 0.06257f
C478 a_221_744# gnd 0
C479 a_105_558# b3 0.10539f
C480 a_69_1318# a_17_1394# 0.05344f
C481 c4_inter a_210_1394# 0.0105f
C482 a_289_1314# a_341_1314# 0
C483 a4 a_69_748# 0.01033f
C484 a_493_938# s5 0.06257f
C485 gnd b5 0.19958f
C486 vdd a_289_748# 0.26713f
C487 cin a_210_634# 0.0105f
C488 vdd a_493_178# 0.25651f
C489 vdd b2 0.17701f
C490 vdd a_157_558# 0.55799f
C491 a_289_n12# gnd 0.28172f
C492 a_69_748# a_253_1394# 0.00273f
C493 s6 gnd 0.11355f
C494 a_493_1318# a_393_1128# 0.10663f
C495 a_210_824# vdd 0.06941f
C496 a_210_254# a_69_n12# 0.0111f
C497 a_105_178# gnd 0.11072f
C498 a_253_634# a_69_178# 0.00338f
C499 a_157_558# a_493_558# 0.07256f
C500 a_341_178# a_157_368# 0.00437f
C501 a_341_364# a_69_368# 0.07868f
C502 b4 a_17_824# 0.07623f
C503 b3 a_17_634# 0.07623f
C504 vdd a_237_744# 0.15375f
C505 a2 gnd 0.13627f
C506 a_289_n12# a_157_n12# 0.79228f
C507 a_357_1394# a_157_1318# 0.02854f
C508 s7 gnd 0.11355f
C509 vdd a_493_444# 0
C510 a_210_1394# a_157_748# 0.01017f
C511 a_157_1014# vdd 0
C512 vdd a_157_444# 0
C513 a_253_634# a_157_178# 0.01017f
C514 a_493_254# a_493_178# 0
C515 vdd a_357_1394# 0.07716f
C516 a_105_1318# a_105_1394# 0
C517 a_237_934# a_157_748# 0.01295f
C518 a_305_634# a_69_368# 0.00338f
C519 cin s0 0.05154f
C520 a0 gnd 0.13627f
C521 vdd b4 0.17701f
C522 vdd b3 0.17701f
C523 a_105_938# a5 0.05731f
C524 a_493_748# s4 0.06257f
C525 a_157_1128# a_69_1128# 0.86646f
C526 a_341_938# vdd 0.26713f
C527 vdd a_253_634# 0.07716f
C528 vdd a_493_368# 0.25651f
C529 cin a_534_64# 0.00494f
C530 a_157_938# a_534_1014# 0.00627f
C531 a_534_1204# a_157_1128# 0.00627f
C532 a_341_178# gnd 0.28172f
C533 a7 a_17_1394# 0.04691f
C534 a_210_254# a_253_254# 0
C535 a_493_824# a_157_748# 0.00628f
C536 a_237_744# a_289_748# 0.11064f
C537 a_545_554# a_393_368# 0
C538 a_157_938# a_69_1128# 0.00847f
C539 cin a_221_364# 0.00632f
C540 a_613_n12# gnd 0.03509f
C541 a_237_934# gnd 0.07746f
C542 a_289_934# a_253_1014# 0
C543 vdd a_493_634# 0
C544 vdd a_613_1318# 0.05419f
C545 a_210_634# a_157_n12# 0.01017f
C546 a_253_254# a_289_174# 0
C547 c4_inter a_157_1128# 0.00847f
C548 a_305_1204# a_157_1128# 0.02854f
C549 a_69_938# a_253_1014# 0.0111f
C550 a_210_824# a_237_744# 0
C551 a_289_554# a_157_368# 0.0111f
C552 a_289_934# a_69_938# 0.07868f
C553 a_105_634# a_105_558# 0
C554 vdd a_237_n16# 0.15375f
C555 a_17_1314# b7 0
C556 a_221_1314# c4_inter 0.00632f
C557 a_493_634# a_493_558# 0
C558 vdd a_534_824# 0.06721f
C559 a_105_n12# gnd 0.11072f
C560 a_157_254# a_157_178# 0
C561 a1 a_69_178# 0.01033f
C562 a_493_1128# s6 0.06257f
C563 c4_inter a_157_938# 0.00847f
C564 a_69_748# a_253_1014# 0.01295f
C565 s0 gnd 0.11355f
C566 vdd a_105_1394# 0
C567 a_341_364# a_393_368# 0.11064f
C568 a_237_364# a_157_178# 0.0111f
C569 a_105_558# a3 0.05731f
C570 c4_inter a_210_1204# 0.02613f
C571 a_69_1318# b7 0.00999f
C572 a_105_938# a_157_938# 0.48044f
C573 gnd a5 0.13627f
C574 b0 a_17_64# 0.07623f
C575 a_545_934# a_289_748# 0
C576 a_253_1204# a_305_1204# 0
C577 a_341_554# a_157_558# 0.00338f
C578 a_17_1124# gnd 0
C579 vdd a_157_254# 0
C580 a_69_748# a_69_938# 0.00847f
C581 a_157_748# a_157_1128# 0.00847f
C582 a_105_n12# a_157_n12# 0.48044f
C583 a_613_748# s4 0.05338f
C584 a_17_64# a_69_n12# 0.05344f
C585 a6 b6 0.00309f
C586 a_289_554# gnd 0.06376f
C587 a_493_634# a_157_558# 0.00628f
C588 a_357_634# a_393_554# 0
C589 gnd a_613_178# 0.03509f
C590 a_221_1314# a_157_748# 0.0032f
C591 a_305_444# a_157_368# 0.02854f
C592 vdd a1 0.23342f
C593 a_221_364# gnd 0
C594 a_493_368# a_493_444# 0
C595 a_341_178# a_534_444# 0.00494f
C596 vdd a_534_1014# 0.06721f
C597 a_545_364# gnd 0
C598 a_493_1318# s7 0.06257f
C599 a_157_748# a_157_938# 0.00847f
C600 a_157_n12# a_534_64# 0.00627f
C601 a3 a_17_634# 0.04691f
C602 vdd a_105_634# 0
C603 a_210_1204# a_157_748# 0.02854f
C604 a_237_554# a_69_n12# 0.02613f
C605 vdd a_69_1128# 0.50014f
C606 a_341_178# a_289_174# 0.11064f
C607 a_157_1128# a_289_1124# 0.00338f
C608 a_157_1128# gnd 0.29787f
C609 a_221_364# a_157_n12# 0.0032f
C610 s2 gnd 0.11355f
C611 vdd a_534_1204# 0.06721f
C612 cin a_69_178# 0.00847f
C613 vdd a_210_64# 0.06941f
C614 vdd a3 0.23342f
C615 a_69_1128# a_17_1204# 0.05344f
C616 a_157_1128# a_105_1128# 0.48044f
C617 a_221_1314# gnd 0
C618 a_493_824# a_493_748# 0
C619 a_253_1394# a_305_1394# 0
C620 cin a_157_178# 0.00847f
C621 a_157_938# a_289_1124# 0.01295f
C622 a_17_934# gnd 0
C623 a_157_938# gnd 0.37782f
C624 vdd a_105_368# 0.24844f
C625 a_493_1014# a_493_938# 0
C626 a_534_1014# a_289_748# 0.00494f
C627 c4_inter vdd 0.78419f
C628 vdd a_305_1204# 0.07716f
C629 a7 b7 0.00309f
C630 a_69_178# a_157_368# 0.00847f
C631 a_17_554# gnd 0
C632 a_17_444# gnd 0.10501f
C633 a_105_1318# gnd 0.11072f
C634 gnd a_545_174# 0
C635 a_105_938# vdd 0.24844f
C636 vdd cin 0.69432f
C637 a_289_1314# a_157_1128# 0.0111f
C638 a_253_444# a_69_n12# 0.01295f
C639 a_210_1394# a_253_1394# 0
C640 a_69_n12# a_69_368# 0.00847f
C641 a_17_1014# gnd 0.10501f
C642 a_157_178# a_157_368# 0.00847f
C643 a_105_558# gnd 0.11072f
C644 a_493_1318# a_534_1394# 0.00504f
C645 a_69_n12# a_237_174# 0.02613f
C646 a_341_1124# a_393_1128# 0.11064f
C647 a_649_1318# vdd 0.05417f
C648 cin a_545_n16# 0
C649 s6 a_613_1128# 0.05338f
C650 a_545_744# c4_inter 0
C651 vdd a_210_444# 0.06941f
C652 vdd a_157_368# 0.65976f
C653 a_613_938# s5 0.05338f
C654 a_289_1314# a_157_938# 0.01295f
C655 a_157_938# a_493_938# 0.07256f
C656 vdd a_157_748# 0.95654f
C657 a_289_n12# a_534_254# 0.00494f
C658 gnd a_69_178# 0.32065f
C659 a_157_748# a_237_1124# 0.01295f
C660 vdd a_105_1204# 0
C661 vdd a_534_634# 0.06721f
C662 vdd a_105_748# 0.24844f
C663 a_157_1318# a_393_1314# 0.00273f
C664 s2 a_534_444# 0
C665 b2 a_105_368# 0.10539f
C666 a_69_1318# a7 0.01033f
C667 a_17_824# gnd 0.10501f
C668 a_17_634# gnd 0.10501f
C669 c4_inter a_157_558# 1.11564f
C670 a0 a_17_64# 0.04691f
C671 a_69_938# b5 0.00999f
C672 a_157_178# gnd 0.37782f
C673 a_357_1394# a_69_1128# 0.00273f
C674 vdd a_393_1314# 0.15375f
C675 b1 a_105_178# 0.10539f
C676 s0 a_493_n12# 0.06257f
C677 a_157_n12# a_69_178# 0.00847f
C678 s1 gnd 0.11355f
C679 a_534_634# a_493_558# 0.00504f
C680 a_210_824# c4_inter 0.02613f
C681 gnd a_157_1318# 0.21792f
C682 b0 a_69_n12# 0.00999f
C683 a_493_1128# a_157_1128# 0.07256f
C684 a_305_634# a_357_634# 0
C685 vdd gnd 0.44629f
C686 a_237_1124# a_289_1124# 0
C687 a_493_n12# a_534_64# 0.00504f
C688 a_157_n12# a_157_178# 0.00847f
C689 gnd a_237_1124# 0.07746f
C690 a_341_938# a_534_1204# 0.00494f
C691 a3 b3 0.00309f
C692 a_237_1314# a_157_748# 0.01295f
C693 a_157_748# a_289_748# 0.79228f
C694 a_613_n12# 0 0.17844f
C695 a_534_64# 0 0.57593f
C696 a_210_64# 0 0.15904f
C697 s0 0 0.83198f
C698 a_493_n12# 0 1.24106f
C699 a_237_n16# 0 0.58429f
C700 a_105_n12# 0 1.04329f
C701 a_17_64# 0 0.5746f
C702 b0 0 1.59207f
C703 a0 0 1.62269f
C704 a_237_174# 0 0.1668f
C705 a_613_178# 0 0.17844f
C706 a_534_254# 0 0.57593f
C707 a_253_254# 0 0.1668f
C708 a_210_254# 0 0.15904f
C709 s1 0 0.83198f
C710 a_493_178# 0 1.24106f
C711 a_289_n12# 0 4.00358f
C712 a_289_174# 0 0.58817f
C713 a_105_178# 0 1.04329f
C714 a_17_254# 0 0.5746f
C715 b1 0 1.59207f
C716 a1 0 1.62269f
C717 a_289_364# 0 0.17068f
C718 a_237_364# 0 0.1668f
C719 a_613_368# 0 0.17844f
C720 a_534_444# 0 0.57593f
C721 a_305_444# 0 0.1668f
C722 a_253_444# 0 0.1668f
C723 a_210_444# 0 0.15904f
C724 s2 0 0.83198f
C725 a_493_368# 0 1.24106f
C726 a_341_178# 0 3.88513f
C727 a_341_364# 0 0.58817f
C728 a_105_368# 0 1.04329f
C729 a_17_444# 0 0.5746f
C730 b2 0 1.59207f
C731 a2 0 1.62269f
C732 a_341_554# 0 0.17068f
C733 a_289_554# 0 0.17068f
C734 a_237_554# 0 0.1668f
C735 a_613_558# 0 0.17844f
C736 a_534_634# 0 0.57593f
C737 a_357_634# 0 0.1668f
C738 a_305_634# 0 0.1668f
C739 a_253_634# 0 0.1668f
C740 a_210_634# 0 0.15904f
C741 s3 0 0.83198f
C742 a_493_558# 0 1.24106f
C743 a_393_368# 0 3.76639f
C744 a_393_554# 0 0.58817f
C745 a_157_558# 0 5.15885f
C746 a_69_368# 0 5.56924f
C747 a_157_368# 0 6.75117f
C748 a_69_178# 0 7.76584f
C749 a_157_178# 0 9.06621f
C750 a_69_n12# 0 9.95891f
C751 a_157_n12# 0 11.3777f
C752 cin 0 10.7677f
C753 a_105_558# 0 1.04329f
C754 a_69_558# 0 4.10388f
C755 a_17_634# 0 0.5746f
C756 b3 0 1.59207f
C757 a3 0 1.62269f
C758 a_613_748# 0 0.17844f
C759 a_534_824# 0 0.57593f
C760 a_210_824# 0 0.15904f
C761 s4 0 0.83198f
C762 a_493_748# 0 1.24106f
C763 a_237_744# 0 0.58429f
C764 a_105_748# 0 1.04329f
C765 a_17_824# 0 0.5746f
C766 b4 0 1.59207f
C767 a4 0 1.62269f
C768 a_237_934# 0 0.1668f
C769 a_613_938# 0 0.17844f
C770 a_534_1014# 0 0.57593f
C771 a_253_1014# 0 0.1668f
C772 a_210_1014# 0 0.15904f
C773 s5 0 0.83198f
C774 a_493_938# 0 1.24106f
C775 a_289_748# 0 4.00358f
C776 a_289_934# 0 0.58817f
C777 a_105_938# 0 1.04329f
C778 a_17_1014# 0 0.5746f
C779 b5 0 1.59207f
C780 a5 0 1.62269f
C781 a_289_1124# 0 0.17068f
C782 a_237_1124# 0 0.1668f
C783 a_613_1128# 0 0.17844f
C784 a_534_1204# 0 0.57593f
C785 a_305_1204# 0 0.1668f
C786 a_253_1204# 0 0.1668f
C787 a_210_1204# 0 0.15904f
C788 s6 0 0.83198f
C789 a_493_1128# 0 1.24106f
C790 a_341_938# 0 3.88513f
C791 a_341_1124# 0 0.58817f
C792 a_105_1128# 0 1.04329f
C793 a_17_1204# 0 0.5746f
C794 b6 0 1.59207f
C795 a6 0 1.62269f
C796 a_341_1314# 0 0.17068f
C797 a_289_1314# 0 0.17068f
C798 a_237_1314# 0 0.1668f
C799 a_649_1318# 0 0.17844f
C800 a_613_1318# 0 0.17844f
C801 a_534_1394# 0 0.57593f
C802 a_357_1394# 0 0.1668f
C803 a_305_1394# 0 0.1668f
C804 a_253_1394# 0 0.1668f
C805 a_210_1394# 0 0.15904f
C806 cout 0 3.39658f
C807 s7 0 0.83198f
C808 a_493_1318# 0 1.24106f
C809 a_393_1128# 0 3.76639f
C810 a_393_1314# 0 0.58817f
C811 a_157_1318# 0 5.37781f
C812 a_69_1128# 0 5.56924f
C813 a_157_1128# 0 6.75117f
C814 a_69_938# 0 7.76584f
C815 a_157_938# 0 9.06621f
C816 a_69_748# 0 9.95891f
C817 a_157_748# 0 11.3777f
C818 c4_inter 0 12.2994f
C819 a_105_1318# 0 1.04329f
C820 a_69_1318# 0 4.10388f
C821 a_17_1394# 0 0.5746f
C822 b7 0 1.59207f
C823 a7 0 1.62269f
C824 gnd 0 20.0346f
C825 vdd 0 0.43738p

.ends CLA8_BASE_POST

.subckt CLA8_SIMD_POST a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin simd_mode s0 s1 s2 s3 s4 s5 s6 s7 cout cout_0 cin_1 vdd gnd
M1000 a_393_1314# a_157_1318# a_341_1314# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1001 a_289_1314# a_157_938# a_237_1314# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1002 a_105_444# a2 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1003 a_253_1394# a_69_748# a_210_1394# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1004 a_237_1314# a_157_748# a_221_1314# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1005 a_157_1318# a_69_1318# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1006 a_613_1318# s7 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1007 a_341_178# a_289_174# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1008 a_105_1318# a7 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1009 gnd a_393_1128# a_493_1318# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1010 a_237_934# a_157_748# a_221_934# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1011 a_105_368# a2 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1012 a_157_938# a_105_938# a_157_1014# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1013 a_105_n12# a0 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1014 a_289_364# a_157_178# a_237_364# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1015 s5 a_493_938# a_534_1014# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1016 a_341_178# a_289_174# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1017 gnd a_69_n12# a_237_174# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1018 gnd a_493_368# s2 gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1019 a_157_n12# a_105_n12# a_157_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1020 a_341_1124# a_157_1128# a_289_1124# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1021 a_253_634# a_157_178# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1022 s3 a_493_558# a_534_634# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1023 a_341_554# a_157_368# a_289_554# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1024 a_253_444# a_69_n12# a_210_444# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1025 vdd a_157_1318# a_534_1394# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1026 a_17_1124# a6 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1027 a_17_254# a1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1028 gnd a_69_178# a_289_364# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1029 a_253_1204# a_69_748# a_210_1204# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1030 a_157_444# a_69_368# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1031 gnd a_493_1318# s7 gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1032 vdd a_157_178# a_534_254# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1033 cout a_393_1314# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1034 a_105_938# a5 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1035 a_305_634# a_69_178# a_253_634# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1036 a_289_934# a_157_938# a_237_934# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1037 gnd a_493_938# s5 gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1038 a_393_554# a_157_558# a_341_554# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1039 a_157_368# a_69_368# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1040 a_69_1318# a_17_1394# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1041 a_493_1318# a_157_1318# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1042 gnd a_69_748# a_237_744# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1043 a_157_n12# a_69_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1044 a_17_554# a3 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1045 a_105_178# b1 a_105_254# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1046 vdd a_157_1128# a_534_1204# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1047 vdd b5 a_17_1014# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1048 a_289_934# a_69_938# a_253_1014# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1049 a_493_634# a_157_558# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1050 a_545_554# a_157_558# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1051 gnd a_69_938# a_289_934# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1052 a_17_824# a4 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1053 gnd b1 a_105_178# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1054 a_69_178# a_17_254# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1055 gnd a_69_368# a_341_364# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1056 vdd cin_1 a_210_1394# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1057 vdd a_157_748# a_534_824# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1058 a_493_558# a_157_558# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1059 a_17_n16# a0 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1060 a_157_178# a_105_178# a_157_254# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1061 gnd a_69_1128# a_341_1314# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1062 a_157_938# a_69_938# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1063 a_357_634# a_69_368# a_305_634# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1064 gnd a_69_558# a_393_554# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1065 a_545_n16# a_157_n12# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1066 a_69_178# a_17_254# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1067 a_17_1394# b7 a_17_1314# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1068 gnd a_69_938# a_289_1314# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1069 a_221_364# cin gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1070 gnd b7 a_105_1318# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1071 gnd a_105_178# a_157_178# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1072 a_105_748# b4 a_105_824# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1073 a_69_n12# a_17_64# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1074 vdd cin a_210_634# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1075 a_493_558# a_393_368# a_493_634# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1076 a_613_178# s1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1077 a_17_444# b2 a_17_364# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1078 a_69_748# a_17_824# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1079 gnd b4 a_105_748# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1080 a_157_1394# a_69_1318# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1081 vdd cin_1 a_210_1204# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1082 vdd b3 a_17_634# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1083 a_613_178# s1 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1084 a_105_1394# a7 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1085 a_534_1394# a_393_1128# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1086 a_613_1318# s7 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1087 a_157_748# a_105_748# a_157_824# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1088 gnd a_393_368# a_493_558# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1089 a_493_1318# a_393_1128# a_493_1394# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1090 a_69_748# a_17_824# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1091 a_221_934# cin_1 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1092 gnd a_105_748# a_157_748# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1093 s2 a_341_178# a_545_364# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1094 a_237_174# a_157_n12# a_221_174# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1095 a_17_1014# b5 a_17_934# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1096 a_613_748# s4 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1097 a_534_634# a_393_368# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1098 a_210_444# a_157_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1099 a_157_1204# a_69_1128# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1100 a_613_748# s4 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1101 a_105_1204# a6 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1102 a_534_1204# a_341_938# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1103 a_613_1128# s6 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1104 cout a_393_1314# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1105 a_493_1128# a_341_938# a_493_1204# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1106 a_289_1124# a_157_938# a_237_1124# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1107 a_105_254# a1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1108 a_69_1318# a_17_1394# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1109 a_305_1394# a_157_1128# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1110 a_157_1128# a_69_1128# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1111 a_237_1124# a_157_748# a_221_1124# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1112 a_17_1394# a7 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1113 a_493_1394# a_157_1318# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1114 a_105_1128# a6 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1115 a_613_1128# s6 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1116 s5 a_289_748# a_545_934# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1117 gnd a_341_938# a_493_1128# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1118 a_237_744# a_157_748# a_221_744# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1119 a_105_178# a1 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1120 gnd a_493_178# s1 gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1121 a_289_174# a_157_178# a_237_174# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1122 a_253_444# a_157_178# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1123 a_341_364# a_157_368# a_289_364# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1124 s2 a_493_368# a_534_444# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1125 a_105_824# a4 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1126 a_17_64# a0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1127 gnd a_69_178# a_289_174# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1128 a_253_254# a_69_n12# a_210_254# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1129 a_305_1204# a_157_1128# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1130 a_534_64# cin vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1131 a_69_1128# a_17_1204# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1132 gnd a_493_1128# s6 gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1133 a_253_1014# a_69_748# a_210_1014# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1134 a_305_634# a_157_368# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1135 a_157_254# a_69_178# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1136 a_105_1318# b7 a_105_1394# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1137 a_17_1204# a6 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1138 a_493_1204# a_157_1128# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1139 a_305_444# a_69_178# a_253_444# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1140 a_289_n12# a_237_n16# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1141 a_105_748# a4 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1142 gnd a_493_748# s4 gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1143 a_157_178# a_69_178# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1144 a_69_1128# a_17_1204# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1145 a_493_1128# a_157_1128# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1146 gnd a_69_n12# a_237_554# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1147 vdd a_157_n12# a_534_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1148 a_357_634# a_157_558# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1149 a_17_364# a2 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1150 gnd a_105_1318# a_157_1318# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1151 gnd a_69_748# a_237_1314# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1152 a_237_n16# a_69_n12# a_210_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1153 vdd cin a_210_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1154 vdd a_157_938# a_534_1014# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1155 a_237_744# a_69_748# a_210_824# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1156 a_493_444# a_157_368# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1157 a_545_364# a_157_368# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1158 a_157_824# a_69_748# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1159 a_17_634# a3 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1160 gnd a_69_n12# a_237_n16# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1161 a_105_1128# b6 a_105_1204# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1162 vdd a_157_558# a_534_634# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1163 a_493_368# a_157_368# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1164 gnd a_69_1128# a_341_1124# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1165 a_341_364# a_69_368# a_305_444# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1166 a_493_n12# a_157_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1167 a_393_1314# a_69_1318# a_357_1394# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1168 gnd a_69_938# a_289_1124# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1169 a_157_748# a_69_748# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1170 a_545_1314# a_157_1318# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1171 a_17_1204# b6 a_17_1124# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1172 a_221_174# cin gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1173 gnd b6 a_105_1128# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1174 a_17_934# a5 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1175 a_105_558# b3 a_105_634# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1176 a_393_554# a_69_558# a_357_634# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1177 a_545_934# a_157_938# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1178 vdd cin a_210_444# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1179 a_493_368# a_341_178# a_493_444# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1180 a_17_254# b1 a_17_174# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1181 a_69_558# a_17_634# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1182 gnd b3 a_105_558# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1183 vdd cin_1 a_210_1014# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1184 a_493_938# a_157_938# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1185 a_157_558# a_105_558# a_157_634# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1186 vdd b2 a_17_444# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1187 gnd a_341_178# a_493_368# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1188 gnd cin a_493_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1189 a_157_64# a_69_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1190 a_653_558# cout_0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1191 a_69_558# a_17_634# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1192 a_221_744# cin_1 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1193 a_493_n12# cin a_493_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1194 a_357_1394# a_157_1318# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1195 gnd a_105_558# a_157_558# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1196 s1 a_289_n12# a_545_174# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1197 a_253_1394# a_157_938# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1198 a_613_558# s3 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1199 a_210_1394# a_157_748# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1200 a_221_1314# cin_1 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1201 a_649_1318# cout gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1202 a_17_824# b4 a_17_744# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1203 a_653_558# cout_0 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1204 a_534_444# a_341_178# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1205 a_210_254# a_157_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1206 a_157_1014# a_69_938# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1207 a_534_1014# a_289_748# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1208 a_613_938# s5 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1209 gnd a_289_748# a_493_938# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1210 a_613_558# s3 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1211 a_105_1014# a5 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1212 a_493_938# a_289_748# a_493_1014# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1213 a_393_1128# a_341_1124# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1214 s4 cin_1 a_545_744# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1215 a_493_64# a_157_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1216 a_253_1204# a_157_938# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1217 a_237_554# a_157_n12# a_221_554# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1218 a_157_1318# a_105_1318# a_157_1394# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1219 s7 a_493_1318# a_534_1394# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1220 s7 a_393_1128# a_545_1314# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1221 a_210_1204# a_157_748# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1222 a_393_1128# a_341_1124# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1223 a_210_824# a_157_748# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1224 a_237_n16# a_157_n12# a_221_n16# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1225 s1 a_493_178# a_534_254# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1226 a_253_254# a_157_178# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1227 a_105_634# a3 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1228 a_341_938# a_289_934# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1229 a_105_n12# b0 a_105_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1230 a_69_938# a_17_1014# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1231 a_493_1014# a_157_938# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1232 a_305_444# a_157_368# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1233 a_613_n12# s0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1234 a_17_1014# a5 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1235 a_105_558# a3 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1236 a_289_174# a_69_178# a_253_254# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1237 a_157_1128# a_105_1128# a_157_1204# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1238 s6 a_493_1128# a_534_1204# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1239 a_289_554# a_157_178# a_237_554# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1240 gnd a_493_558# s3 gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1241 a_105_64# a0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1242 gnd a_69_n12# a_237_364# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1243 a_357_1394# a_69_1128# a_305_1394# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1244 a_341_1314# a_157_1128# a_289_1314# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1245 gnd a_69_748# a_237_1124# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1246 a_393_368# a_341_364# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1247 a_17_174# a1 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1248 a_305_1394# a_69_938# a_253_1394# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1249 gnd a_105_1128# a_157_1128# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1250 a_289_748# a_237_744# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1251 s4 a_493_748# a_534_824# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1252 a_253_634# a_69_n12# a_210_634# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1253 a_493_254# a_157_178# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1254 vdd b7 a_17_1394# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1255 a_17_1314# a7 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1256 gnd a_69_178# a_289_554# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1257 a_17_444# a2 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1258 gnd a_493_n12# s0 gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1259 a_289_n12# a_237_n16# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1260 a_545_174# a_157_178# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1261 a_157_634# a_69_558# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1262 cout_0 a_393_554# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1263 a_393_368# a_341_364# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1264 a_289_748# a_237_744# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1265 a_105_938# b5 a_105_1014# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1266 vdd a_157_368# a_534_444# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1267 a_493_178# a_157_178# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1268 a_157_558# a_69_558# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1269 a_649_1318# cout vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1270 gnd a_69_748# a_237_934# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1271 a_341_938# a_289_934# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1272 cout_0 a_393_554# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1273 a_545_1124# a_157_1128# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1274 a_17_744# a4 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1275 a_341_1124# a_69_1128# a_305_1204# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1276 a_105_368# b2 a_105_444# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1277 a_305_1204# a_69_938# a_253_1204# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1278 a_493_824# a_157_748# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1279 vdd b6 a_17_1204# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1280 a_545_744# a_157_748# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1281 a_493_178# a_289_n12# a_493_254# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1282 vdd cin a_210_254# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1283 gnd a_69_368# a_341_554# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1284 a_69_368# a_17_444# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1285 gnd b2 a_105_368# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1286 a_493_748# a_157_748# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1287 vdd b1 a_17_254# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1288 a_157_368# a_105_368# a_157_444# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1289 gnd b0 a_105_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1290 gnd a_289_n12# a_493_178# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1291 a_689_634# a_653_558# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1292 a_69_368# a_17_444# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1293 a_221_554# cin gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1294 a_69_n12# a_17_64# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1295 vdd b0 a_17_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1296 gnd a_105_368# a_157_368# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1297 cin_1 a_653_558# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1298 gnd a_105_n12# a_157_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1299 s0 a_493_n12# a_534_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1300 vdd cin_1 a_210_824# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1301 cin_1 simd_mode a_689_634# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1302 a_17_634# b3 a_17_554# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1303 a_613_368# s2 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1304 a_221_1124# cin_1 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1305 a_493_748# cin_1 a_493_824# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1306 gnd a_69_1318# a_393_1314# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1307 gnd b5 a_105_938# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1308 a_221_n16# cin gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1309 a_534_254# a_289_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1310 vdd b4 a_17_824# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1311 a_613_368# s2 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1312 gnd cin_1 a_493_748# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1313 gnd simd_mode cin_1 gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1314 a_613_n12# s0 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1315 a_69_938# a_17_1014# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1316 a_17_64# b0 a_17_n16# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1317 a_210_64# a_157_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1318 gnd a_105_938# a_157_938# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1319 a_253_1014# a_157_938# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1320 s3 a_393_368# a_545_554# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1321 a_237_364# a_157_n12# a_221_364# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1322 a_210_1014# a_157_748# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1323 s6 a_341_938# a_545_1124# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1324 a_534_824# cin_1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1325 a_210_634# a_157_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1326 a_613_938# s5 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1327 s0 cin a_545_n16# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
C0 vdd a_289_n12# 0.26713f
C1 b0 gnd 0.19958f
C2 a_534_1394# s7 0
C3 a_393_1128# a_545_1314# 0
C4 a_157_178# a_237_174# 0.00338f
C5 a_393_554# a_157_558# 0.00273f
C6 a_357_1394# a_69_1128# 0.00273f
C7 a_649_1318# gnd 0.03508f
C8 a3 a_105_558# 0.05731f
C9 a_69_368# a_341_554# 0.02613f
C10 a_69_n12# a_157_n12# 0.43759f
C11 a_69_368# a_341_364# 0.07868f
C12 a_157_368# a_341_178# 0.00437f
C13 vdd a_105_1318# 0.24844f
C14 a_69_368# b2 0.00999f
C15 a_534_1014# s5 0
C16 a_105_368# gnd 0.11072f
C17 a_289_174# a_237_174# 0
C18 a_69_748# a_253_1014# 0.01295f
C19 a_341_938# s6 0.05154f
C20 a_289_1314# a_341_1314# 0
C21 a4 a_69_748# 0.01033f
C22 a_157_748# a_69_1128# 0.00847f
C23 a_341_364# a_305_444# 0
C24 a_17_1124# b6 0
C25 a_534_1204# a_157_1128# 0.00627f
C26 a_613_1128# gnd 0.03509f
C27 b4 a_17_744# 0
C28 a6 a_17_1204# 0.04691f
C29 vdd a2 0.23342f
C30 a_105_1128# a_157_1128# 0.48044f
C31 vdd a_493_368# 0.25651f
C32 a_534_1014# a_289_748# 0.00494f
C33 a_157_938# gnd 0.37782f
C34 b1 gnd 0.19958f
C35 a_393_1314# cout 0.11064f
C36 a_17_1394# a7 0.04691f
C37 a_493_1014# a_157_938# 0.00628f
C38 cin gnd 0.6329f
C39 a_17_1394# gnd 0.10501f
C40 vdd a_69_558# 0.39078f
C41 vdd a_493_634# 0
C42 a_534_1204# a_493_1128# 0.00504f
C43 a_157_178# a_237_554# 0.0111f
C44 a_289_748# a_157_938# 0.00437f
C45 a_237_744# a_157_748# 0.00273f
C46 a_289_934# a_69_938# 0.07868f
C47 a_17_174# b1 0
C48 s4 a_613_748# 0.05338f
C49 vdd a6 0.23342f
C50 vdd a_210_254# 0.06941f
C51 a_237_n16# a_157_n12# 0.00273f
C52 a_393_554# cout_0 0.11064f
C53 a_105_938# gnd 0.11072f
C54 vdd a_17_824# 0.18781f
C55 b3 a_69_558# 0.00999f
C56 a_69_368# a_305_444# 0.0111f
C57 vdd a_393_554# 0.15375f
C58 a_534_64# s0 0
C59 a_69_n12# b0 0.00999f
C60 a_69_748# a_157_938# 0.00847f
C61 a_157_178# gnd 0.37782f
C62 a_69_1128# gnd 0.23362f
C63 vdd a_105_n12# 0.24844f
C64 a_534_1394# a_157_1318# 0.00627f
C65 a_69_1318# a_157_1318# 1.07291f
C66 a_305_634# a_69_178# 0.00273f
C67 a_237_934# a_157_938# 0.00338f
C68 a_289_174# gnd 0.14854f
C69 a_210_1204# vdd 0.06941f
C70 a_17_934# gnd 0
C71 cin_1 a_157_938# 0.00847f
C72 a_545_n16# gnd 0
C73 s1 gnd 0.11355f
C74 cin s0 0.05154f
C75 a4 a_105_748# 0.05731f
C76 s6 gnd 0.11355f
C77 a_210_634# cin 0.0105f
C78 a_341_554# a_289_554# 0
C79 a_69_368# a_157_n12# 0.00847f
C80 a_210_634# a_253_634# 0
C81 a_393_1314# vdd 0.15375f
C82 a_69_1318# a_105_1318# 0.0183f
C83 a_534_254# a_493_178# 0.00504f
C84 vdd b7 0.17701f
C85 a0 gnd 0.13627f
C86 vdd a_613_558# 0.05419f
C87 a_69_748# a_69_1128# 0.00847f
C88 a_157_938# a_157_1128# 0.00847f
C89 vdd a_613_748# 0.05419f
C90 a_237_744# gnd 0.16224f
C91 a_237_1314# a_157_748# 0.01295f
C92 a_493_558# gnd 0.08454f
C93 b5 a_105_938# 0.10539f
C94 a_157_178# a_493_178# 0.07256f
C95 a_221_364# gnd 0
C96 a_653_558# gnd 0.11241f
C97 a_545_554# gnd 0
C98 vdd a_157_368# 0.65976f
C99 vdd a_105_444# 0
C100 a_210_444# a_253_444# 0
C101 vdd a_105_1014# 0
C102 a_69_n12# cin 0.00847f
C103 a_341_178# s2 0.05154f
C104 a_341_178# gnd 0.28172f
C105 a_493_n12# gnd 0.08454f
C106 a_253_634# a_69_n12# 0.00273f
C107 a_289_1124# gnd 0.06376f
C108 cin_1 a_69_1128# 0.00847f
C109 a_105_1318# a_157_1318# 0.48044f
C110 vdd a_253_444# 0.07716f
C111 a_237_744# a_289_748# 0.11064f
C112 a4 b4 0.00309f
C113 s1 a_493_178# 0.06257f
C114 b2 a_105_368# 0.10539f
C115 a_17_634# gnd 0.10501f
C116 b5 a_17_934# 0
C117 cin a_221_n16# 0.00632f
C118 a6 b6 0.00309f
C119 a_69_n12# a_157_178# 0.00847f
C120 a_157_748# a_534_824# 0.00627f
C121 vdd a_341_938# 0.26713f
C122 a_237_744# a_69_748# 0.07868f
C123 a_493_n12# a_493_64# 0
C124 a_157_1128# a_69_1128# 0.86646f
C125 a_493_178# a_493_254# 0
C126 a_157_n12# a_157_64# 0
C127 a_493_1318# gnd 0.08454f
C128 a_17_554# gnd 0
C129 vdd a_357_1394# 0.07716f
C130 a_157_748# a_493_824# 0.00628f
C131 a_157_938# a_237_1124# 0.0111f
C132 cout gnd 0.10007f
C133 b0 a_17_64# 0.07623f
C134 vdd a_157_1394# 0
C135 a_157_558# gnd 0.21792f
C136 vdd a_105_64# 0
C137 a_237_1314# gnd 0.07746f
C138 gnd a1 0.13627f
C139 a_493_n12# s0 0.06257f
C140 vdd a_157_824# 0
C141 a_289_1314# gnd 0.06376f
C142 a_17_1014# vdd 0.18781f
C143 a_253_1204# a_157_938# 0.02854f
C144 a_653_558# cin_1 0.05177f
C145 a_305_1394# a_357_1394# 0
C146 vdd a_157_748# 0.95654f
C147 a_157_178# a_253_254# 0.02854f
C148 s4 gnd 0.11355f
C149 a_69_368# a_105_368# 0.0183f
C150 a_105_824# a_105_748# 0
C151 a_69_n12# a0 0.01033f
C152 vdd a_493_1204# 0
C153 vdd a_105_634# 0
C154 a_289_174# a_253_254# 0
C155 a_341_1314# a_157_1318# 0.00338f
C156 a_289_1124# a_157_1128# 0.00338f
C157 a_393_1314# a_69_1318# 0.07868f
C158 a_493_1128# s6 0.06257f
C159 a_237_1314# a_69_748# 0.02613f
C160 a_105_178# gnd 0.11072f
C161 a_17_1204# gnd 0.10501f
C162 a_69_1318# b7 0.00999f
C163 vdd a_210_1014# 0.06941f
C164 a_493_558# a_534_634# 0.00504f
C165 a_69_368# cin 0.00847f
C166 a_157_558# a_105_558# 0.48044f
C167 s3 a_613_558# 0.05338f
C168 vdd a7 0.23342f
C169 a_493_444# vdd 0
C170 a_305_634# a_157_368# 0.01017f
C171 a_105_1128# a_105_1204# 0
C172 a5 a_105_938# 0.05731f
C173 a_393_1314# a_157_1318# 0.00273f
C174 a_393_368# a_493_558# 0.10663f
C175 cout_0 gnd 0.10007f
C176 vdd s2 0.19844f
C177 vdd gnd 0.44629f
C178 vdd s5 0.19844f
C179 a_393_368# a_545_554# 0
C180 a_341_1124# gnd 0.14854f
C181 a_613_1318# vdd 0.05419f
C182 s4 cin_1 0.05154f
C183 a_157_368# a_69_178# 0.00847f
C184 a_69_368# a_157_178# 0.00847f
C185 b1 a_17_254# 0.07623f
C186 a_157_n12# a_534_64# 0.00627f
C187 a_69_178# a_289_364# 0.02613f
C188 a_289_1314# a_157_1128# 0.0111f
C189 a_253_1394# a_69_748# 0.00273f
C190 a_493_1014# vdd 0
C191 vdd a_17_444# 0.18781f
C192 a_221_174# gnd 0
C193 b3 gnd 0.19958f
C194 a_69_178# a_253_444# 0.0111f
C195 a_17_1014# a_69_938# 0.05344f
C196 a_393_554# a_69_558# 0.07868f
C197 a_157_1204# a_157_1128# 0
C198 a_237_1124# a_289_1124# 0
C199 a_105_1318# b7 0.10539f
C200 vdd a_289_748# 0.26713f
C201 a_69_1318# a_357_1394# 0.0111f
C202 vdd a_493_64# 0
C203 cin_1 a_534_824# 0.00494f
C204 a_289_934# a_341_938# 0.11064f
C205 a_157_748# a_69_938# 0.00847f
C206 a_613_368# s2 0.05338f
C207 a_613_368# gnd 0.03509f
C208 a_157_558# a_534_634# 0.00627f
C209 cin a_157_n12# 0.01284f
C210 vdd a_69_748# 0.78391f
C211 a0 a_17_64# 0.04691f
C212 s7 gnd 0.11355f
C213 vdd a_493_178# 0.25651f
C214 vdd s0 0.19844f
C215 a_613_1318# s7 0.05338f
C216 simd_mode gnd 0.07194f
C217 a_357_1394# a_157_1318# 0.02854f
C218 a_221_744# gnd 0
C219 a_393_368# a_157_558# 0.00437f
C220 b5 vdd 0.17701f
C221 vdd a_105_558# 0.24844f
C222 a_157_1394# a_157_1318# 0
C223 a_237_364# a_289_364# 0
C224 cout_0 cin_1 0.85262f
C225 vdd a_210_634# 0.06941f
C226 a_157_558# a_341_554# 0.00338f
C227 a_157_178# a_157_n12# 0.00847f
C228 a_157_368# a_493_368# 0.07256f
C229 vdd cin_1 0.83199f
C230 a_613_938# gnd 0.03509f
C231 a_613_938# s5 0.05338f
C232 a_341_178# a_545_364# 0
C233 a_157_938# a_253_1014# 0.02854f
C234 a_69_n12# a_210_444# 0.0111f
C235 b3 a_105_558# 0.10539f
C236 a_613_n12# gnd 0.03509f
C237 a_393_1128# a_493_1318# 0.10663f
C238 a_221_554# gnd 0
C239 vdd a_69_n12# 0.78391f
C240 vdd a_157_1128# 0.65976f
C241 a_17_1124# gnd 0
C242 a_69_368# a_357_634# 0.00273f
C243 a_105_1128# a_69_1128# 0.0183f
C244 a_341_1124# a_157_1128# 0.00273f
C245 a_69_938# gnd 0.32065f
C246 b6 gnd 0.19958f
C247 a_69_1318# a7 0.01033f
C248 a_17_n16# gnd 0
C249 a_221_934# a_157_748# 0.0032f
C250 a_341_938# a_545_1124# 0
C251 a_493_938# gnd 0.08454f
C252 a_393_1314# a_341_1314# 0
C253 a_493_938# s5 0.06257f
C254 a_305_1394# a_157_1128# 0.01017f
C255 a_534_1014# a_157_938# 0.00627f
C256 a_237_744# a_210_824# 0
C257 a_69_1318# gnd 0.14659f
C258 a_157_n12# a_221_364# 0.0032f
C259 vdd a_534_634# 0.06721f
C260 a_534_1204# s6 0
C261 a_157_178# a_289_554# 0.01295f
C262 vdd a_493_1128# 0.25651f
C263 a_493_1014# a_493_938# 0
C264 simd_mode cin_1 0.09716f
C265 a_221_744# cin_1 0.00632f
C266 s3 gnd 0.11355f
C267 vdd a_253_254# 0.07716f
C268 a_493_n12# a_157_n12# 0.07256f
C269 a_289_934# gnd 0.14854f
C270 a_613_178# gnd 0.03509f
C271 a_289_748# a_493_938# 0.10663f
C272 vdd a_105_748# 0.24844f
C273 vdd a_393_368# 0.26713f
C274 a_613_n12# s0 0.05338f
C275 a_305_1204# a_157_1128# 0.02854f
C276 a_69_748# a_69_938# 0.00847f
C277 a_69_178# gnd 0.32065f
C278 cin a_534_64# 0.00494f
C279 a_157_1318# gnd 0.21792f
C280 vdd a_341_364# 0.15375f
C281 vdd a_237_n16# 0.15375f
C282 vdd b2 0.17701f
C283 a_493_1318# a_493_1394# 0
C284 a_493_748# s4 0.06257f
C285 b5 a_69_938# 0.00999f
C286 a_17_1314# b7 0
C287 a_289_n12# gnd 0.28172f
C288 a_105_1318# a7 0.05731f
C289 a_253_1204# vdd 0.07716f
C290 a_221_934# gnd 0
C291 cin_1 a_69_938# 0.00847f
C292 a_17_254# a1 0.04691f
C293 a3 a_17_634# 0.04691f
C294 a_105_1318# gnd 0.11072f
C295 a_157_368# a_289_364# 0.00338f
C296 a_105_n12# a_105_64# 0
C297 a_105_938# a_157_938# 0.48044f
C298 a_493_748# a_534_824# 0.00504f
C299 b4 vdd 0.17701f
C300 a_393_1128# vdd 0.26713f
C301 a0 b0 0.00309f
C302 vdd a_689_634# 0
C303 a_393_1128# a_341_1124# 0.11064f
C304 a_493_444# a_493_368# 0
C305 a_534_444# a_341_178# 0.00494f
C306 a_157_938# a_69_1128# 0.00847f
C307 a_69_938# a_157_1128# 0.00847f
C308 a_237_934# a_289_934# 0
C309 a_237_364# gnd 0.07746f
C310 a5 vdd 0.23342f
C311 a_493_748# a_493_824# 0
C312 vdd a_17_64# 0.18781f
C313 a2 gnd 0.13627f
C314 vdd a_69_368# 0.50014f
C315 vdd a_157_444# 0
C316 a_157_178# cin 0.00847f
C317 a_493_368# s2 0.06257f
C318 a_493_368# gnd 0.08454f
C319 a_393_1314# a_357_1394# 0
C320 a_210_1204# a_157_748# 0.02854f
C321 a_157_634# a_157_558# 0
C322 a_253_634# a_157_178# 0.01017f
C323 a_545_1124# gnd 0
C324 a_289_n12# a_493_178# 0.10663f
C325 a_613_1128# s6 0.05338f
C326 a_253_1204# a_305_1204# 0
C327 vdd a_305_444# 0.07716f
C328 a2 a_17_444# 0.04691f
C329 vdd a_493_748# 0.25651f
C330 a_157_178# a_534_254# 0.00627f
C331 a_69_558# gnd 0.14659f
C332 a_69_n12# a_210_64# 0.0111f
C333 a_210_1394# a_253_1394# 0
C334 cin a_545_n16# 0
C335 a_69_n12# a_69_178# 0.00847f
C336 a_393_1128# s7 0.05154f
C337 a_493_n12# a_534_64# 0.00504f
C338 a6 gnd 0.13627f
C339 a_221_934# cin_1 0.00632f
C340 a_17_824# gnd 0.10501f
C341 a_393_554# gnd 0.14854f
C342 vdd a_17_254# 0.18781f
C343 a_157_178# a_289_174# 0.00273f
C344 vdd a_493_1394# 0
C345 a_210_444# a_157_n12# 0.02854f
C346 s1 a_534_254# 0
C347 a_534_634# s3 0
C348 a_157_938# a_289_1124# 0.01295f
C349 vdd a_210_1394# 0.06941f
C350 cin a_221_364# 0.00632f
C351 a_649_1318# cout 0.07331f
C352 a_105_n12# gnd 0.11072f
C353 vdd a_157_64# 0
C354 vdd a_210_824# 0.06941f
C355 a_253_1204# a_69_938# 0.0111f
C356 a_341_1314# gnd 0.06376f
C357 vdd a_157_n12# 0.95654f
C358 a_493_n12# cin 0.10663f
C359 a_393_368# s3 0.05154f
C360 a_69_178# a_253_254# 0.0111f
C361 a_157_178# a_493_254# 0.00628f
C362 a7 b7 0.00309f
C363 vdd a_534_1204# 0.06721f
C364 a_105_254# a_105_178# 0
C365 a_69_n12# a_237_364# 0.02613f
C366 a_157_n12# a_221_174# 0.0032f
C367 a_69_558# a_105_558# 0.0183f
C368 vdd a_157_634# 0
C369 vdd a_105_1128# 0.24844f
C370 a_237_n16# a_210_64# 0
C371 a_17_824# a_69_748# 0.05344f
C372 vdd a3 0.23342f
C373 a_393_1314# gnd 0.14854f
C374 a_157_178# a_341_178# 0.57785f
C375 a5 a_69_938# 0.01033f
C376 gnd b7 0.19958f
C377 a_493_444# a_157_368# 0.00628f
C378 a_613_558# gnd 0.03509f
C379 a_534_1394# a_393_1128# 0.00494f
C380 gnd a_613_748# 0.03509f
C381 a_237_1314# a_157_938# 0.0111f
C382 a_157_748# a_157_824# 0
C383 a_289_1314# a_157_938# 0.01295f
C384 b1 a1 0.00309f
C385 a3 b3 0.00309f
C386 a_341_178# a_289_174# 0.11064f
C387 a_237_n16# a_289_n12# 0.11064f
C388 a_17_1314# gnd 0
C389 a_157_368# gnd 0.29787f
C390 vdd a_253_1014# 0.07716f
C391 gnd a_289_364# 0.06376f
C392 a_210_1204# a_69_748# 0.0111f
C393 vdd a_105_254# 0
C394 a4 vdd 0.23342f
C395 a_534_444# vdd 0.06721f
C396 a_305_634# a_69_368# 0.00338f
C397 vdd a_105_1204# 0
C398 a_69_n12# a_210_254# 0.0111f
C399 a_393_1128# a_157_1318# 0.00437f
C400 vdd b0 0.17701f
C401 a_210_1204# cin_1 0.02613f
C402 a_341_938# gnd 0.28172f
C403 a_649_1318# vdd 0.05417f
C404 a_69_n12# a_105_n12# 0.0183f
C405 a_69_368# a_69_178# 0.00847f
C406 b1 a_105_178# 0.10539f
C407 a_157_n12# a_221_554# 0.0032f
C408 a_341_1314# a_157_1128# 0.01295f
C409 a_253_1394# a_157_938# 0.01017f
C410 a_534_1014# vdd 0.06721f
C411 a2 b2 0.00309f
C412 a_157_748# a_210_1014# 0.02854f
C413 vdd a_105_368# 0.24844f
C414 a_237_174# gnd 0.07746f
C415 a_69_178# a_305_444# 0.01295f
C416 a_221_1124# a_157_748# 0.0032f
C417 vdd a_534_64# 0.06721f
C418 a_210_254# a_253_254# 0
C419 a_17_1014# gnd 0.10501f
C420 a_613_1128# vdd 0.05419f
C421 a_157_748# gnd 0.45888f
C422 vdd a_157_938# 0.80815f
C423 vdd b1 0.17701f
C424 a_210_444# cin 0.02613f
C425 b6 a_105_1128# 0.10539f
C426 a_157_178# a_105_178# 0.48044f
C427 a_69_178# a_17_254# 0.05344f
C428 a_393_554# a_341_554# 0
C429 a_17_1204# a_69_1128# 0.05344f
C430 a_545_744# gnd 0
C431 a_493_558# a_157_558# 0.07256f
C432 a_493_1394# a_157_1318# 0.00628f
C433 a_157_368# a_69_n12# 0.00847f
C434 vdd cin 0.69432f
C435 vdd a_17_1394# 0.18781f
C436 vdd a_105_1394# 0
C437 a_157_n12# a_210_64# 0.02854f
C438 vdd a_253_634# 0.07716f
C439 a_69_368# a2 0.01033f
C440 a_289_748# a_157_748# 0.79228f
C441 a_69_178# a_157_n12# 0.00847f
C442 a_289_n12# a_545_174# 0
C443 a_69_938# a_253_1014# 0.0111f
C444 a_69_n12# a_253_444# 0.01295f
C445 vdd a_534_254# 0.06721f
C446 vdd a_105_938# 0.24844f
C447 cin a_221_174# 0.00632f
C448 vdd a_105_824# 0
C449 a_289_n12# a_157_n12# 0.79228f
C450 a_157_748# a_69_748# 0.43759f
C451 a_237_554# gnd 0.07746f
C452 a_545_934# gnd 0
C453 vdd a_157_178# 0.80815f
C454 b4 a_17_824# 0.07623f
C455 a_221_1124# gnd 0
C456 vdd a_69_1128# 0.50014f
C457 gnd a7 0.13627f
C458 b5 a_17_1014# 0.07623f
C459 a_157_558# a_357_634# 0.02854f
C460 a_341_1124# a_69_1128# 0.07868f
C461 a_341_938# a_157_1128# 0.00437f
C462 a_210_1204# a_253_1204# 0
C463 b0 a_17_n16# 0
C464 a_237_934# a_157_748# 0.01295f
C465 vdd a_289_174# 0.15375f
C466 a_69_n12# a_237_174# 0.02613f
C467 s2 gnd 0.11355f
C468 s5 gnd 0.11355f
C469 a_289_934# a_253_1014# 0
C470 a_305_1394# a_69_1128# 0.00338f
C471 cin_1 a_157_748# 0.01284f
C472 a_393_368# a_157_368# 0.36341f
C473 a_613_1318# gnd 0.03509f
C474 a_545_934# a_289_748# 0
C475 vdd s1 0.19844f
C476 a_105_634# a_105_558# 0
C477 a_157_368# a_341_554# 0.01295f
C478 a_157_n12# a_237_364# 0.01295f
C479 a_157_368# a_341_364# 0.00273f
C480 a_69_178# a_289_554# 0.02613f
C481 a_157_178# a_157_254# 0
C482 vdd s6 0.19844f
C483 a_534_1014# a_493_938# 0.00504f
C484 a_341_364# a_289_364# 0
C485 a_17_444# gnd 0.10501f
C486 a_69_748# a_210_1014# 0.0111f
C487 a_157_938# a_157_1014# 0
C488 a_237_1314# a_289_1314# 0
C489 a_341_938# a_493_1128# 0.10663f
C490 a_545_744# cin_1 0
C491 vdd a_493_254# 0
C492 vdd a0 0.23342f
C493 a_157_748# a_157_1128# 0.00847f
C494 a_17_174# gnd 0
C495 a_289_748# gnd 0.28172f
C496 cout_0 a_653_558# 0.07331f
C497 vdd a_237_744# 0.15375f
C498 a_289_748# s5 0.05154f
C499 vdd a_493_558# 0.25651f
C500 a_157_938# a_69_938# 0.65202f
C501 vdd a_653_558# 0.16911f
C502 a_305_1204# a_69_1128# 0.0111f
C503 a_493_1204# a_157_1128# 0.00628f
C504 cin a_221_554# 0.00632f
C505 vdd a_341_178# 0.26713f
C506 vdd a_493_n12# 0.25651f
C507 a_69_748# gnd 0.41155f
C508 a_493_938# a_157_938# 0.07256f
C509 cin_1 a_210_1014# 0.02613f
C510 a_341_1124# a_289_1124# 0
C511 a_493_178# gnd 0.08454f
C512 a_221_1124# cin_1 0.00632f
C513 gnd s0 0.11355f
C514 a_157_n12# a_210_254# 0.02854f
C515 a_237_934# gnd 0.07746f
C516 b5 gnd 0.19958f
C517 vdd a_17_634# 0.18781f
C518 a_105_558# gnd 0.11072f
C519 a_105_178# a1 0.05731f
C520 a3 a_69_558# 0.01033f
C521 vdd a_357_634# 0.07716f
C522 a_493_1204# a_493_1128# 0
C523 a_69_n12# a_237_554# 0.02613f
C524 a_157_368# a_69_368# 0.86646f
C525 a_157_368# a_157_444# 0
C526 a_17_1394# a_69_1318# 0.05344f
C527 cin_1 gnd 0.66769f
C528 a_105_938# a_69_938# 0.0183f
C529 a_289_934# a_157_938# 0.00273f
C530 a_105_748# a_157_748# 0.48044f
C531 s4 a_534_824# 0
C532 a_493_1318# vdd 0.25651f
C533 a_105_n12# a_157_n12# 0.48044f
C534 a_253_634# a_305_634# 0
C535 a6 a_105_1128# 0.05731f
C536 b3 a_17_634# 0.07623f
C537 a_69_178# b1 0.00999f
C538 a_534_444# a_493_368# 0.00504f
C539 a_69_938# a_69_1128# 0.00847f
C540 a_157_368# a_305_444# 0.02854f
C541 b6 a_69_1128# 0.00999f
C542 a_69_n12# gnd 0.41155f
C543 a_157_558# cout_0 0.19546f
C544 a_157_748# a_237_1124# 0.01295f
C545 vdd cout 0.23931f
C546 cin a_210_64# 0.02613f
C547 a_157_1128# gnd 0.29787f
C548 a_253_444# a_305_444# 0
C549 vdd a_157_558# 0.55799f
C550 a_69_178# cin 0.00847f
C551 vdd a1 0.23342f
C552 a_253_634# a_69_178# 0.00338f
C553 a_237_934# a_69_748# 0.02613f
C554 b3 a_17_554# 0
C555 a_157_1204# vdd 0
C556 a2 a_105_368# 0.05731f
C557 vdd s4 0.19844f
C558 a_221_n16# gnd 0
C559 cin_1 a_69_748# 0.00847f
C560 a4 a_17_824# 0.04691f
C561 a5 a_17_1014# 0.04691f
C562 a_157_178# a_69_178# 0.65202f
C563 a_493_1128# gnd 0.08454f
C564 a_493_1318# s7 0.06257f
C565 a_157_368# a_157_n12# 0.00847f
C566 a_534_254# a_289_n12# 0.00494f
C567 a_105_1394# a_105_1318# 0
C568 a_69_748# a_157_1128# 0.00847f
C569 a_221_1314# a_157_748# 0.0032f
C570 vdd a_534_824# 0.06721f
C571 a_105_748# gnd 0.11072f
C572 a_393_368# gnd 0.28172f
C573 a_17_364# gnd 0
C574 a_157_178# a_289_n12# 0.00437f
C575 a_69_178# a_289_174# 0.07868f
C576 vdd a_105_178# 0.24844f
C577 vdd a_17_1204# 0.18781f
C578 s1 a_613_178# 0.05338f
C579 a_69_938# a_289_1124# 0.02613f
C580 a_341_554# gnd 0.06376f
C581 vdd a_253_1394# 0.07716f
C582 a_105_n12# b0 0.10539f
C583 a_341_364# gnd 0.14854f
C584 a_237_n16# gnd 0.16224f
C585 b2 gnd 0.19958f
C586 a_493_748# a_157_748# 0.07256f
C587 a_210_634# a_69_n12# 0.00338f
C588 vdd a_493_824# 0
C589 a_545_1314# gnd 0
C590 a_237_1124# gnd 0.07746f
C591 a_493_558# s3 0.06257f
C592 cin_1 a_157_1128# 0.00847f
C593 vdd a_210_444# 0.06941f
C594 a_253_1394# a_305_1394# 0
C595 b2 a_17_444# 0.07623f
C596 s1 a_289_n12# 0.05154f
C597 vdd cout_0 0.23931f
C598 a_157_178# a_237_364# 0.0111f
C599 a_157_n12# a_237_174# 0.01295f
C600 a_341_938# a_534_1204# 0.00494f
C601 a_105_748# a_69_748# 0.0183f
C602 vdd a_341_1124# 0.15375f
C603 a_157_368# a_289_554# 0.0111f
C604 b4 gnd 0.19958f
C605 a_305_634# a_357_634# 0
C606 a_393_1128# gnd 0.28172f
C607 a_534_444# a_157_368# 0.00627f
C608 a_157_748# a_210_1394# 0.01017f
C609 a_534_1394# a_493_1318# 0.00504f
C610 gnd a_17_744# 0
C611 cin a_210_254# 0.02613f
C612 vdd a_305_1394# 0.07716f
C613 a_157_748# a_210_824# 0.02854f
C614 a5 gnd 0.13627f
C615 vdd b3 0.17701f
C616 a_289_1314# a_69_938# 0.02613f
C617 a_69_748# a_237_1124# 0.02613f
C618 a_17_64# gnd 0.10501f
C619 a_69_368# gnd 0.23362f
C620 a_221_1314# gnd 0
C621 gnd a_545_364# 0
C622 a_253_1204# a_69_748# 0.01295f
C623 vdd a_157_254# 0
C624 a_613_368# vdd 0.05419f
C625 a_493_1128# a_157_1128# 0.07256f
C626 a_157_368# a_105_368# 0.48044f
C627 a6 a_69_1128# 0.01033f
C628 a_493_748# gnd 0.08454f
C629 a_69_368# a_17_444# 0.05344f
C630 a_105_444# a_105_368# 0
C631 a_69_n12# a_253_254# 0.01295f
C632 a_493_1318# a_157_1318# 0.07256f
C633 vdd s7 0.19844f
C634 vdd a_305_1204# 0.07716f
C635 b4 a_69_748# 0.00999f
C636 a_341_1124# a_305_1204# 0
C637 vdd simd_mode 0.08754f
C638 cout a_157_1318# 0.19546f
C639 a_69_n12# a_237_n16# 0.07868f
C640 a_69_178# a1 0.01033f
C641 b6 a_17_1204# 0.07623f
C642 a_157_n12# a_237_554# 0.01295f
C643 a_253_1394# a_69_938# 0.00338f
C644 a_341_1314# a_69_1128# 0.02613f
C645 a_613_938# vdd 0.05419f
C646 a_341_178# a_493_368# 0.10663f
C647 a_17_254# gnd 0.10501f
C648 a_17_1394# b7 0.07623f
C649 a_545_174# gnd 0
C650 a5 b5 0.00309f
C651 vdd a_157_1014# 0
C652 a_393_368# a_534_634# 0.00494f
C653 a_493_558# a_493_634# 0
C654 vdd a_613_n12# 0.05419f
C655 a_689_634# cin_1 0
C656 a_157_n12# gnd 0.45888f
C657 a_157_368# cin 0.00847f
C658 a_221_1314# cin_1 0.00632f
C659 vdd a_69_938# 0.64203f
C660 vdd b6 0.17701f
C661 a_393_1128# a_157_1128# 0.36341f
C662 a_157_938# a_341_938# 0.57785f
C663 a_69_178# a_105_178# 0.0183f
C664 a_17_634# a_69_558# 0.05344f
C665 vdd a_493_938# 0.25651f
C666 a_105_938# a_105_1014# 0
C667 a_105_n12# a0 0.05731f
C668 a_105_1128# gnd 0.11072f
C669 a_210_1014# a_253_1014# 0
C670 a_493_748# cin_1 0.10663f
C671 a_393_368# a_341_364# 0.11064f
C672 a_534_1394# vdd 0.06721f
C673 a_357_634# a_69_558# 0.0111f
C674 a3 gnd 0.13627f
C675 a_69_n12# a_17_64# 0.05344f
C676 vdd a_69_1318# 0.39078f
C677 a_69_368# a_69_n12# 0.00847f
C678 a_157_368# a_157_178# 0.00847f
C679 b2 a_17_364# 0
C680 a_157_n12# a_493_64# 0.00628f
C681 a_157_178# a_289_364# 0.01295f
C682 a_69_938# a_305_1394# 0.00273f
C683 vdd a_305_634# 0.07716f
C684 a_237_554# a_289_554# 0
C685 a_210_1394# a_69_748# 0.00338f
C686 a_210_824# a_69_748# 0.0111f
C687 a_157_178# a_253_444# 0.02854f
C688 vdd s3 0.19844f
C689 vdd a_289_934# 0.15375f
C690 vdd a_613_178# 0.05419f
C691 vdd a_210_64# 0.06941f
C692 a_393_554# a_357_634# 0
C693 a_157_748# a_157_938# 0.00847f
C694 a_289_554# gnd 0.06376f
C695 a_157_558# a_69_558# 1.07291f
C696 vdd a_69_178# 0.64203f
C697 a4 gnd 0.13627f
C698 b4 a_105_748# 0.10539f
C699 vdd a_157_1318# 0.55799f
C700 a_534_444# s2 0
C701 a_157_558# a_493_634# 0.00628f
C702 cin_1 a_210_1394# 0.0105f
C703 a_69_938# a_305_1204# 0.01295f
C704 a_210_634# a_157_n12# 0.01017f
C705 cin_1 a_210_824# 0.02613f
C706 a_613_n12# 0 0.17844f
C707 a_534_64# 0 0.57593f
C708 a_210_64# 0 0.15904f
C709 s0 0 0.83198f
C710 a_493_n12# 0 1.24106f
C711 a_237_n16# 0 0.58429f
C712 a_105_n12# 0 1.04329f
C713 a_17_64# 0 0.5746f
C714 b0 0 1.59207f
C715 a0 0 1.62269f
C716 a_237_174# 0 0.1668f
C717 a_613_178# 0 0.17844f
C718 a_534_254# 0 0.57593f
C719 a_253_254# 0 0.1668f
C720 a_210_254# 0 0.15904f
C721 s1 0 0.83198f
C722 a_493_178# 0 1.24106f
C723 a_289_n12# 0 4.00358f
C724 a_289_174# 0 0.58817f
C725 a_105_178# 0 1.04329f
C726 a_17_254# 0 0.5746f
C727 b1 0 1.59207f
C728 a1 0 1.62269f
C729 a_289_364# 0 0.17068f
C730 a_237_364# 0 0.1668f
C731 a_613_368# 0 0.17844f
C732 a_534_444# 0 0.57593f
C733 a_305_444# 0 0.1668f
C734 a_253_444# 0 0.1668f
C735 a_210_444# 0 0.15904f
C736 s2 0 0.83198f
C737 a_493_368# 0 1.24106f
C738 a_341_178# 0 3.88513f
C739 a_341_364# 0 0.58817f
C740 a_105_368# 0 1.04329f
C741 a_17_444# 0 0.5746f
C742 b2 0 1.59207f
C743 a2 0 1.62269f
C744 a_341_554# 0 0.17068f
C745 a_289_554# 0 0.17068f
C746 a_237_554# 0 0.1668f
C747 a_613_558# 0 0.17844f
C748 a_534_634# 0 0.57593f
C749 a_357_634# 0 0.1668f
C750 a_305_634# 0 0.1668f
C751 a_253_634# 0 0.1668f
C752 a_210_634# 0 0.15904f
C753 simd_mode 0 0.32245f
C754 a_653_558# 0 0.53774f
C755 cout_0 0 3.16843f
C756 s3 0 0.83198f
C757 a_493_558# 0 1.24106f
C758 a_393_368# 0 3.76639f
C759 a_393_554# 0 0.58817f
C760 a_157_558# 0 5.37781f
C761 a_69_368# 0 5.56924f
C762 a_157_368# 0 6.75117f
C763 a_69_178# 0 7.76584f
C764 a_157_178# 0 9.06621f
C765 a_69_n12# 0 9.95891f
C766 a_157_n12# 0 11.3777f
C767 cin 0 10.7677f
C768 a_105_558# 0 1.04329f
C769 a_69_558# 0 4.10388f
C770 a_17_634# 0 0.5746f
C771 b3 0 1.59207f
C772 a3 0 1.62269f
C773 a_613_748# 0 0.17844f
C774 a_534_824# 0 0.57593f
C775 a_210_824# 0 0.15904f
C776 s4 0 0.83198f
C777 a_493_748# 0 1.24106f
C778 a_237_744# 0 0.58429f
C779 a_105_748# 0 1.04329f
C780 a_17_824# 0 0.5746f
C781 b4 0 1.59207f
C782 a4 0 1.62269f
C783 a_237_934# 0 0.1668f
C784 a_613_938# 0 0.17844f
C785 a_534_1014# 0 0.57593f
C786 a_253_1014# 0 0.1668f
C787 a_210_1014# 0 0.15904f
C788 s5 0 0.83198f
C789 a_493_938# 0 1.24106f
C790 a_289_748# 0 4.00358f
C791 a_289_934# 0 0.58817f
C792 a_105_938# 0 1.04329f
C793 a_17_1014# 0 0.5746f
C794 b5 0 1.59207f
C795 a5 0 1.62269f
C796 a_289_1124# 0 0.17068f
C797 a_237_1124# 0 0.1668f
C798 a_613_1128# 0 0.17844f
C799 a_534_1204# 0 0.57593f
C800 a_305_1204# 0 0.1668f
C801 a_253_1204# 0 0.1668f
C802 a_210_1204# 0 0.15904f
C803 s6 0 0.83198f
C804 a_493_1128# 0 1.24106f
C805 a_341_938# 0 3.88513f
C806 a_341_1124# 0 0.58817f
C807 a_105_1128# 0 1.04329f
C808 a_17_1204# 0 0.5746f
C809 b6 0 1.59207f
C810 a6 0 1.62269f
C811 a_341_1314# 0 0.17068f
C812 a_289_1314# 0 0.17068f
C813 a_237_1314# 0 0.1668f
C814 a_649_1318# 0 0.17844f
C815 a_613_1318# 0 0.17844f
C816 a_534_1394# 0 0.57593f
C817 a_357_1394# 0 0.1668f
C818 a_305_1394# 0 0.1668f
C819 a_253_1394# 0 0.1668f
C820 a_210_1394# 0 0.15904f
C821 cout 0 3.39658f
C822 s7 0 0.83198f
C823 a_493_1318# 0 1.24106f
C824 a_393_1128# 0 3.76639f
C825 a_393_1314# 0 0.58817f
C826 a_157_1318# 0 5.37781f
C827 a_69_1128# 0 5.56924f
C828 a_157_1128# 0 6.75117f
C829 a_69_938# 0 7.76584f
C830 a_157_938# 0 9.06621f
C831 a_69_748# 0 9.95891f
C832 a_157_748# 0 11.3777f
C833 cin_1 0 13.0219f
C834 a_105_1318# 0 1.04329f
C835 a_69_1318# 0 4.10388f
C836 a_17_1394# 0 0.5746f
C837 b7 0 1.59207f
C838 a7 0 1.62269f
C839 gnd 0 21.0238f
C840 vdd 0 0.47256p

.ends CLA8_SIMD_POST
