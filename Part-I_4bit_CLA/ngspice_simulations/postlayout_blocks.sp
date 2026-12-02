* Post-Layout Extracted Subcircuits from Magic (SCN6M_DEEP.09.tech27)

.subckt INV_POST in out vdd gnd
M1000 y a vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1001 y a gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
C0 y vdd 0.05419f
C1 a y 0.05338f
C2 a vdd 0.09979f
C3 y gnd 0.03509f
C4 a gnd 0.06219f
C5 y 0 0.17844f
C6 a 0 0.32245f
C7 gnd 0 0.14276f
C8 vdd 0 3.82003f

.ends INV_POST

.subckt PG_CELL_POST a b p g vdd gnd
M1000 p a_105_n12# a_157_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1001 a_105_n12# a gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1002 p g gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1003 a_17_n16# a gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1004 g a_17_64# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1005 a_17_64# a vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1006 a_157_64# g vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1007 a_105_n12# b a_105_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1008 a_105_64# a vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1009 gnd b a_105_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1010 vdd b a_17_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1011 g a_17_64# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1012 gnd a_105_n12# p gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1013 a_17_64# b a_17_n16# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
C0 vdd a_105_n12# 0.24865f
C1 g b 0.00999f
C2 a_105_64# a_105_n12# 0
C3 vdd a_105_64# 0
C4 gnd b 0.19958f
C5 a_105_n12# b 0.10539f
C6 p a_157_64# 0
C7 a_17_n16# b 0
C8 vdd b 0.17701f
C9 a_17_64# a 0.04691f
C10 a_17_64# g 0.05338f
C11 p g 0.0937f
C12 a_17_64# gnd 0.10501f
C13 vdd a_17_64# 0.18781f
C14 p gnd 0.03476f
C15 p a_105_n12# 0.47345f
C16 g a 0.01033f
C17 p vdd 0.10431f
C18 vdd a_157_64# 0
C19 gnd a 0.13627f
C20 a_105_n12# a 0.05731f
C21 a_17_64# b 0.07623f
C22 vdd a 0.23342f
C23 gnd g 0.09727f
C24 g a_105_n12# 0.0183f
C25 vdd g 0.22392f
C26 gnd a_105_n12# 0.11072f
C27 gnd a_17_n16# 0
C28 a b 0.00309f
C29 p 0 0.17844f
C30 a_105_n12# 0 1.06898f
C31 g 0 1.40863f
C32 a_17_64# 0 0.5746f
C33 b 0 1.59207f
C34 a 0 1.62269f
C35 gnd 0 0.64053f
C36 vdd 0 16.2333f

.ends PG_CELL_POST

.subckt SUM_CELL_POST p c s vdd gnd
M1000 s c a_69_n16# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1001 vdd p a_58_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1002 a_69_n16# p gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1003 a_17_64# p vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1004 gnd c a_17_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1005 s a_17_n12# a_58_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1006 a_58_64# c vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1007 a_17_n12# p gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1008 gnd a_17_n12# s gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1009 a_17_n12# c a_17_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
C0 a_17_n12# gnd 0.08454f
C1 a_58_64# p 0.00627f
C2 a_17_n12# p 0.06731f
C3 c vdd 0.17725f
C4 c a_69_n16# 0
C5 a_58_64# s 0
C6 a_17_n12# s 0.06257f
C7 a_17_64# vdd 0
C8 c gnd 0.19735f
C9 a_17_n12# a_58_64# 0.00504f
C10 c p 0.00433f
C11 gnd a_69_n16# 0
C12 p vdd 0.22494f
C13 c s 0.05154f
C14 s vdd 0.0668f
C15 c a_58_64# 0.00494f
C16 c a_17_n12# 0.10663f
C17 gnd p 0.13227f
C18 a_58_64# vdd 0.06721f
C19 a_17_n12# vdd 0.25651f
C20 gnd s 0.03689f
C21 a_17_n12# a_17_64# 0
C22 s 0 0.47416f
C23 a_58_64# 0 0.57593f
C24 a_17_n12# 0 1.24106f
C25 c 0 1.48952f
C26 p 0 1.25252f
C27 gnd 0 0.43543f
C28 vdd 0 10.4462f

.ends SUM_CELL_POST

.subckt CLA_GEN_POST p0 p1 p2 p3 g0 g1 g2 g3 c0 c1 c2 c3 c4 vdd gnd
M1000 gnd g0 a_33_364# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1001 a_49_634# g0 a_6_634# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1002 a_189_554# p3 a_137_554# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1003 gnd g2 a_137_364# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1004 a_153_634# g2 a_101_634# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1005 gnd g3 a_189_554# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1006 vdd c0 a_6_254# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1007 gnd g1 a_85_364# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1008 a_101_634# g1 a_49_634# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1009 a_17_554# c0 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1010 a_17_n16# c0 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1011 a_33_364# p0 a_17_364# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1012 a_6_634# p0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1013 a_137_364# p2 a_85_364# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1014 a_101_634# p2 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1015 a_85_364# p1 a_33_364# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1016 a_49_634# p1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1017 gnd g0 a_33_174# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1018 a_153_634# p3 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1019 a_49_444# g0 a_6_444# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1020 a_189_554# g3 a_153_634# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1021 a_137_364# g2 a_101_444# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1022 vdd c0 a_6_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1023 gnd g1 a_85_174# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1024 vdd c0 a_6_634# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1025 a_101_444# g1 a_49_444# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1026 a_17_364# c0 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1027 a_33_174# p0 a_17_174# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1028 a_6_444# p0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1029 a_101_444# p2 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1030 a_85_174# p1 a_33_174# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1031 a_49_444# p1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1032 c3 a_137_364# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1033 a_49_254# g0 a_6_254# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1034 c1 a_33_n16# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1035 c4 a_189_554# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1036 c3 a_137_364# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1037 c1 a_33_n16# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1038 gnd g0 a_33_554# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1039 gnd g2 a_137_554# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1040 c4 a_189_554# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1041 a_85_174# g1 a_49_254# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1042 vdd c0 a_6_444# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1043 a_17_174# c0 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1044 gnd g0 a_33_n16# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1045 gnd g1 a_85_554# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1046 a_6_254# p0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1047 a_33_n16# g0 a_6_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1048 a_33_554# p0 a_17_554# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1049 a_6_64# p0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1050 a_49_254# p1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1051 c2 a_85_174# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1052 c2 a_85_174# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1053 a_137_554# p2 a_85_554# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1054 a_33_n16# p0 a_17_n16# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1055 a_85_554# p1 a_33_554# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
C0 a_6_444# g0 0.0111f
C1 g1 gnd 0.22338f
C2 g2 a_153_634# 0.00273f
C3 p3 a_153_634# 0.01017f
C4 g3 gnd 0.04932f
C5 a_85_364# g1 0.02613f
C6 a_85_364# gnd 0.06376f
C7 vdd p2 0.25016f
C8 a_137_364# c3 0.10999f
C9 vdd a_6_444# 0.06941f
C10 c0 a_17_174# 0.00632f
C11 a_137_554# gnd 0.06376f
C12 a_49_444# a_101_444# 0
C13 a_33_n16# c1 0.10999f
C14 c0 gnd 0.35952f
C15 a_85_554# g1 0.02613f
C16 a_85_554# gnd 0.06376f
C17 a_49_634# g1 0.00338f
C18 p0 a_33_364# 0.01295f
C19 a_33_554# p0 0.01295f
C20 vdd c3 0.05419f
C21 p0 a_6_254# 0.02854f
C22 c0 a_6_64# 0.02613f
C23 a_189_554# gnd 0.14854f
C24 a_33_364# g0 0.02613f
C25 p1 a_33_364# 0.0111f
C26 a_17_364# gnd 0
C27 g2 a_101_444# 0.0111f
C28 a_33_554# g0 0.02613f
C29 vdd p0 0.54693f
C30 a_33_174# a_85_174# 0
C31 gnd a_33_n16# 0.16224f
C32 a_49_444# g1 0.0111f
C33 a_33_554# p1 0.0111f
C34 g0 a_6_254# 0.0111f
C35 c4 gnd 0.03503f
C36 g3 a_189_554# 0.06644f
C37 vdd a_101_634# 0.07716f
C38 a_33_n16# a_6_64# 0
C39 gnd a_33_174# 0.07746f
C40 a_85_554# a_137_554# 0
C41 vdd g0 0.52884f
C42 vdd a_137_364# 0.15375f
C43 vdd p1 0.39855f
C44 p0 a_17_554# 0.0032f
C45 g2 gnd 0.13635f
C46 p3 gnd 0.05089f
C47 a_137_554# a_189_554# 0
C48 p2 a_101_444# 0.02854f
C49 c0 a_6_634# 0.0105f
C50 a_6_634# a_49_634# 0
C51 c0 a_17_364# 0.00632f
C52 vdd a_6_254# 0.06941f
C53 a_101_634# a_153_634# 0
C54 p2 gnd 0.13084f
C55 a_137_554# g2 0.02613f
C56 p3 a_137_554# 0.00338f
C57 c4 a_189_554# 0.10999f
C58 vdd a_153_634# 0.07716f
C59 a_85_364# p2 0.00338f
C60 p3 a_189_554# 0.00273f
C61 p0 a_17_174# 0.0032f
C62 gnd c3 0.03503f
C63 a_137_364# a_101_444# 0
C64 g0 a_49_254# 0.01295f
C65 p1 a_49_254# 0.02854f
C66 p2 a_137_554# 0.01295f
C67 p2 a_85_554# 0.0111f
C68 p0 gnd 0.29185f
C69 c0 a_6_444# 0.02613f
C70 p1 a_85_174# 0.00273f
C71 p0 a_6_64# 0.02854f
C72 g1 a_101_634# 0.00273f
C73 a_49_254# a_6_254# 0
C74 g0 gnd 0.31428f
C75 a_137_364# gnd 0.14854f
C76 p1 gnd 0.21079f
C77 vdd a_101_444# 0.07716f
C78 vdd a_49_254# 0.07716f
C79 vdd c1 0.05419f
C80 a_49_444# a_6_444# 0
C81 vdd c2 0.05419f
C82 a_33_364# gnd 0.07746f
C83 g0 a_6_64# 0.0111f
C84 a_33_554# gnd 0.07746f
C85 vdd a_85_174# 0.15375f
C86 a_85_364# a_137_364# 0
C87 a_85_364# p1 0.01295f
C88 a_85_364# a_33_364# 0
C89 vdd gnd 0.19127f
C90 vdd g1 0.38654f
C91 a_6_634# p0 0.01017f
C92 a_49_634# a_101_634# 0
C93 a_49_634# g0 0.00273f
C94 p1 a_49_634# 0.01017f
C95 p1 a_85_554# 0.01295f
C96 p0 a_17_364# 0.0032f
C97 vdd a_6_64# 0.06941f
C98 p0 a_33_n16# 0.00273f
C99 vdd g3 0.10255f
C100 a_6_634# g0 0.00338f
C101 a_17_554# gnd 0
C102 a_33_554# a_85_554# 0
C103 p0 a_33_174# 0.01295f
C104 a_49_444# g0 0.01295f
C105 g0 a_33_n16# 0.07868f
C106 a_49_444# p1 0.02854f
C107 c0 a_6_254# 0.02613f
C108 c0 vdd 0.51706f
C109 vdd a_49_634# 0.07716f
C110 a_17_n16# gnd 0
C111 g0 a_33_174# 0.02613f
C112 g3 a_153_634# 0.00338f
C113 p1 a_33_174# 0.00338f
C114 g2 a_101_634# 0.00338f
C115 vdd a_6_634# 0.06941f
C116 vdd a_189_554# 0.15375f
C117 a_137_364# g2 0.07868f
C118 a_85_174# a_49_254# 0
C119 c2 a_85_174# 0.10999f
C120 a_49_444# vdd 0.07716f
C121 vdd a_33_n16# 0.15375f
C122 c0 a_17_554# 0.00632f
C123 c4 vdd 0.05419f
C124 g1 a_101_444# 0.01295f
C125 g1 a_49_254# 0.0111f
C126 gnd c1 0.03503f
C127 a_6_444# p0 0.02854f
C128 c2 gnd 0.03503f
C129 c0 a_17_n16# 0
C130 gnd a_85_174# 0.14854f
C131 g1 a_85_174# 0.07868f
C132 a_189_554# a_153_634# 0
C133 p2 a_101_634# 0.01017f
C134 a_17_174# gnd 0
C135 vdd g2 0.24424f
C136 a_137_364# p2 0.00273f
C137 vdd p3 0.10177f
C138 c1 0 0.16486f
C139 a_6_64# 0 0.15904f
C140 a_33_n16# 0 0.58429f
C141 a_33_174# 0 0.1668f
C142 c2 0 0.16486f
C143 a_49_254# 0 0.1668f
C144 a_6_254# 0 0.15904f
C145 a_85_174# 0 0.58817f
C146 a_85_364# 0 0.17068f
C147 a_33_364# 0 0.1668f
C148 c3 0 0.16486f
C149 a_101_444# 0 0.1668f
C150 a_49_444# 0 0.1668f
C151 a_6_444# 0 0.15904f
C152 a_137_364# 0 0.58817f
C153 a_137_554# 0 0.17068f
C154 a_85_554# 0 0.17068f
C155 a_33_554# 0 0.1668f
C156 c4 0 0.16486f
C157 a_153_634# 0 0.1668f
C158 a_101_634# 0 0.1668f
C159 a_49_634# 0 0.1668f
C160 a_6_634# 0 0.15904f
C161 a_189_554# 0 0.58817f
C162 g3 0 0.38401f
C163 p3 0 0.41424f
C164 g2 0 2.7011f
C165 p2 0 2.73133f
C166 g1 0 5.01589f
C167 p1 0 5.04612f
C168 g0 0 7.34168f
C169 p0 0 7.37191f
C170 c0 0 7.37204f
C171 gnd 0 4.75877f
C172 vdd 0 87.7542f

.ends CLA_GEN_POST

.subckt DFF_POST d clk q vdd gnd
M1000 a_105_n12# a_33_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1001 a_209_n12# a_30_14# a_281_n9# gnd CMOSN w=0.36u l=0.18u
+  ad=0.5022p pd=3.06u as=0.2268p ps=1.62u
M1002 a_141_n9# a_105_n12# gnd gnd CMOSN w=0.36u l=0.18u
+  ad=0.2268p pd=1.62u as=0.405p ps=2.7u
M1003 a_30_14# clk vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1004 q a_209_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1005 a_209_n12# a_30_14# a_193_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1006 a_209_n12# clk a_281_70# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7128p pd=3.42u as=0.4536p ps=1.98u
M1007 a_17_64# d vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1008 a_141_70# a_105_n12# vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.4536p pd=1.98u as=0.5832p ps=3.06u
M1009 a_193_n12# a_105_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1010 a_193_64# a_105_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1011 a_209_n12# clk a_193_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1012 a_33_n12# a_30_14# a_17_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1013 a_281_n9# q gnd gnd CMOSN w=0.36u l=0.18u
+  ad=0.2268p pd=1.62u as=0.405p ps=2.7u
M1014 a_33_n12# clk a_141_n9# gnd CMOSN w=0.36u l=0.18u
+  ad=0.5022p pd=3.06u as=0.2268p ps=1.62u
M1015 a_105_n12# a_33_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1016 q a_209_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1017 a_17_n12# d gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1018 a_281_70# q vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.4536p pd=1.98u as=0.5832p ps=3.06u
M1019 a_33_n12# clk a_17_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1020 a_33_n12# a_30_14# a_141_70# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7128p pd=3.42u as=0.4536p ps=1.98u
M1021 a_30_14# clk gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
C0 a_193_64# a_30_14# 0
C1 q clk 0.01f
C2 vdd d 0.09989f
C3 gnd a_193_n12# 0
C4 vdd q 0.2145f
C5 a_30_14# clk 0.65235f
C6 a_209_n12# clk 0.06284f
C7 vdd a_30_14# 0.2438f
C8 vdd a_209_n12# 0.29635f
C9 a_33_n12# clk 0.08791f
C10 gnd clk 0.23775f
C11 vdd a_33_n12# 0.31504f
C12 a_105_n12# clk 0.17219f
C13 vdd a_105_n12# 0.3138f
C14 q a_30_14# 0.01063f
C15 a_209_n12# q 0.13425f
C16 vdd a_141_70# 0
C17 gnd d 0.06221f
C18 a_193_64# vdd 0
C19 gnd a_281_n9# 0
C20 gnd q 0.13917f
C21 a_209_n12# a_30_14# 0.28297f
C22 gnd a_141_n9# 0
C23 a_17_64# clk 0
C24 a_33_n12# a_30_14# 0.30705f
C25 gnd a_30_14# 0.40594f
C26 gnd a_209_n12# 0.13443f
C27 vdd a_17_64# 0
C28 vdd clk 0.52238f
C29 gnd a_33_n12# 0.13446f
C30 a_105_n12# a_30_14# 0.01934f
C31 gnd a_17_n12# 0
C32 a_33_n12# a_105_n12# 0.11392f
C33 vdd a_281_70# 0
C34 gnd a_105_n12# 0.19668f
C35 q 0 1.04852f
C36 a_209_n12# 0 1.58862f
C37 a_105_n12# 0 1.72015f
C38 a_30_14# 0 3.44575f
C39 a_33_n12# 0 1.96326f
C40 clk 0 3.70104f
C41 d 0 0.33215f
C42 gnd 0 0.90397f
C43 vdd 0 26.0229f

.ends DFF_POST

.subckt CLA4_CORE_POST a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 c4 vdd gnd
M1000 a_105_444# a2 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1001 a_341_178# a_289_174# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1002 a_105_368# a2 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1003 a_105_n12# a0 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1004 a_289_364# a_157_178# a_237_364# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1005 a_341_178# a_289_174# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1006 gnd a_69_n12# a_237_174# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1007 gnd a_493_368# s2 gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1008 a_157_n12# a_105_n12# a_157_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1009 a_253_634# a_157_178# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1010 s3 a_493_558# a_534_634# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1011 a_341_554# a_157_368# a_289_554# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1012 a_253_444# a_69_n12# a_210_444# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1013 a_17_254# a1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1014 gnd a_69_178# a_289_364# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1015 a_157_444# a_69_368# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1016 vdd a_157_178# a_534_254# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1017 a_305_634# a_69_178# a_253_634# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1018 a_393_554# a_157_558# a_341_554# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1019 a_157_368# a_69_368# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1020 a_157_n12# a_69_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1021 a_17_554# a3 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1022 a_105_178# b1 a_105_254# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1023 a_493_634# a_157_558# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1024 a_545_554# a_157_558# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1025 gnd b1 a_105_178# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1026 a_69_178# a_17_254# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1027 gnd a_69_368# a_341_364# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1028 a_493_558# a_157_558# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1029 a_17_n16# a0 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1030 a_157_178# a_105_178# a_157_254# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1031 a_357_634# a_69_368# a_305_634# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1032 gnd a_69_558# a_393_554# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1033 a_545_n16# a_157_n12# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1034 a_69_178# a_17_254# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1035 a_221_364# c0 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1036 gnd a_105_178# a_157_178# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1037 a_69_n12# a_17_64# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1038 vdd c0 a_210_634# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1039 a_493_558# a_393_368# a_493_634# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1040 a_613_178# s1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1041 a_17_444# b2 a_17_364# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1042 vdd b3 a_17_634# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1043 a_613_178# s1 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1044 gnd a_393_368# a_493_558# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1045 s2 a_341_178# a_545_364# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1046 a_237_174# a_157_n12# a_221_174# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1047 a_534_634# a_393_368# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1048 a_210_444# a_157_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1049 a_105_254# a1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1050 a_105_178# a1 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1051 gnd a_493_178# s1 gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1052 a_289_174# a_157_178# a_237_174# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1053 a_253_444# a_157_178# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1054 a_341_364# a_157_368# a_289_364# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1055 s2 a_493_368# a_534_444# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1056 a_17_64# a0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1057 gnd a_69_178# a_289_174# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1058 a_253_254# a_69_n12# a_210_254# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1059 a_534_64# c0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1060 a_305_634# a_157_368# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1061 a_157_254# a_69_178# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1062 a_305_444# a_69_178# a_253_444# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1063 a_289_n12# a_237_n16# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1064 a_157_178# a_69_178# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1065 gnd a_69_n12# a_237_554# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1066 vdd a_157_n12# a_534_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1067 a_357_634# a_157_558# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1068 a_17_364# a2 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1069 a_237_n16# a_69_n12# a_210_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1070 vdd c0 a_210_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1071 a_493_444# a_157_368# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1072 a_545_364# a_157_368# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1073 a_17_634# a3 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1074 gnd a_69_n12# a_237_n16# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1075 vdd a_157_558# a_534_634# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1076 a_493_368# a_157_368# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1077 a_341_364# a_69_368# a_305_444# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1078 a_493_n12# a_157_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1079 a_221_174# c0 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1080 a_105_558# b3 a_105_634# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1081 a_393_554# a_69_558# a_357_634# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1082 vdd c0 a_210_444# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1083 a_493_368# a_341_178# a_493_444# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1084 a_17_254# b1 a_17_174# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1085 a_69_558# a_17_634# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1086 gnd b3 a_105_558# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1087 a_157_558# a_105_558# a_157_634# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1088 vdd b2 a_17_444# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1089 gnd a_341_178# a_493_368# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1090 gnd c0 a_493_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1091 a_157_64# a_69_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1092 a_69_558# a_17_634# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1093 a_493_n12# c0 a_493_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1094 gnd a_105_558# a_157_558# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1095 s1 a_289_n12# a_545_174# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1096 a_613_558# s3 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1097 a_534_444# a_341_178# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1098 a_210_254# a_157_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1099 a_613_558# s3 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1100 a_493_64# a_157_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1101 a_237_554# a_157_n12# a_221_554# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1102 a_237_n16# a_157_n12# a_221_n16# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1103 s1 a_493_178# a_534_254# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1104 a_253_254# a_157_178# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1105 a_105_634# a3 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1106 a_105_n12# b0 a_105_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1107 a_305_444# a_157_368# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1108 a_613_n12# s0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1109 a_105_558# a3 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1110 a_289_174# a_69_178# a_253_254# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1111 a_289_554# a_157_178# a_237_554# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1112 gnd a_493_558# s3 gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1113 a_105_64# a0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1114 gnd a_69_n12# a_237_364# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1115 a_393_368# a_341_364# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1116 a_17_174# a1 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1117 a_253_634# a_69_n12# a_210_634# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1118 a_493_254# a_157_178# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1119 gnd a_69_178# a_289_554# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1120 a_17_444# a2 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1121 gnd a_493_n12# s0 gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1122 a_289_n12# a_237_n16# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1123 a_545_174# a_157_178# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1124 a_157_634# a_69_558# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1125 c4 a_393_554# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1126 a_393_368# a_341_364# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1127 vdd a_157_368# a_534_444# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1128 a_493_178# a_157_178# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1129 a_157_558# a_69_558# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1130 c4 a_393_554# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1131 a_105_368# b2 a_105_444# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1132 a_493_178# a_289_n12# a_493_254# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1133 vdd c0 a_210_254# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1134 gnd a_69_368# a_341_554# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1135 a_69_368# a_17_444# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1136 gnd b2 a_105_368# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1137 vdd b1 a_17_254# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1138 a_157_368# a_105_368# a_157_444# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1139 gnd b0 a_105_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1140 gnd a_289_n12# a_493_178# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1141 a_69_368# a_17_444# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1142 a_221_554# c0 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1143 a_69_n12# a_17_64# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1144 vdd b0 a_17_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1145 gnd a_105_368# a_157_368# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1146 a_649_558# c4 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1147 gnd a_105_n12# a_157_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1148 s0 a_493_n12# a_534_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1149 a_17_634# b3 a_17_554# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1150 a_613_368# s2 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1151 a_649_558# c4 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1152 a_221_n16# c0 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1153 a_534_254# a_289_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1154 a_613_368# s2 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1155 a_613_n12# s0 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1156 a_17_64# b0 a_17_n16# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1157 a_210_64# a_157_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1158 s3 a_393_368# a_545_554# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1159 a_237_364# a_157_n12# a_221_364# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1160 a_210_634# a_157_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1161 s0 c0 a_545_n16# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
C0 gnd a_221_174# 0
C1 vdd a_253_634# 0.07716f
C2 vdd a_17_634# 0.18781f
C3 c4 gnd 0.10007f
C4 a_289_554# a_69_178# 0.02613f
C5 a_69_178# a_289_174# 0.07868f
C6 a1 a_69_178# 0.01033f
C7 vdd a_105_444# 0
C8 a_493_178# gnd 0.08454f
C9 b0 a_105_n12# 0.10539f
C10 gnd a_545_174# 0
C11 a_305_634# a_357_634# 0
C12 a_237_554# a_69_n12# 0.02613f
C13 a_157_368# a_69_368# 0.86646f
C14 vdd a_289_n12# 0.26713f
C15 a_221_n16# c0 0.00632f
C16 a_253_254# a_157_178# 0.02854f
C17 vdd s0 0.19844f
C18 a_69_178# a_69_368# 0.00847f
C19 a2 a_105_368# 0.05731f
C20 a_157_n12# a_105_n12# 0.48044f
C21 a_69_n12# a_17_64# 0.05344f
C22 b3 a_69_558# 0.00999f
C23 c0 a_157_368# 0.00847f
C24 s3 a_613_558# 0.05338f
C25 vdd a_210_254# 0.06941f
C26 a_393_368# s3 0.05154f
C27 a_69_n12# b0 0.00999f
C28 a_237_n16# gnd 0.16224f
C29 a_69_n12# a_157_368# 0.00847f
C30 a_357_634# a_69_558# 0.0111f
C31 a_157_n12# a_69_368# 0.00847f
C32 vdd a_493_444# 0
C33 a_221_554# gnd 0
C34 vdd a_157_634# 0
C35 a_69_178# c0 0.00847f
C36 c4 a_157_558# 0.19546f
C37 gnd a_69_558# 0.14659f
C38 a_534_64# c0 0.00494f
C39 b2 gnd 0.19958f
C40 a_534_634# s3 0
C41 a_17_n16# gnd 0
C42 gnd a_613_368# 0.03509f
C43 a_493_634# a_157_558# 0.00628f
C44 a_69_n12# a_69_178# 0.00847f
C45 a_105_254# a_105_178# 0
C46 a_157_n12# c0 0.01284f
C47 vdd a_393_554# 0.15375f
C48 a_157_368# a_289_364# 0.00338f
C49 vdd a_534_444# 0.06721f
C50 a_493_254# a_493_178# 0
C51 a_534_254# a_289_n12# 0.00494f
C52 a_157_n12# a_69_n12# 0.43759f
C53 gnd a_493_368# 0.08454f
C54 s3 gnd 0.11355f
C55 a_393_368# a_341_364# 0.11064f
C56 vdd a_534_254# 0.06721f
C57 a_253_444# a_157_178# 0.02854f
C58 a_157_n12# a_210_64# 0.02854f
C59 a_69_178# a_289_364# 0.02613f
C60 a_237_174# a_289_174# 0
C61 vdd a_289_174# 0.15375f
C62 vdd a1 0.23342f
C63 a_157_n12# a_221_364# 0.0032f
C64 a_157_444# a_157_368# 0
C65 a_210_444# a_157_n12# 0.02854f
C66 a_69_n12# a_237_364# 0.02613f
C67 s2 a_613_368# 0.05338f
C68 a_157_558# a_69_558# 1.07291f
C69 vdd a_105_n12# 0.24844f
C70 gnd a_341_364# 0.14854f
C71 a_69_n12# a_253_634# 0.00273f
C72 a3 a_69_558# 0.01033f
C73 vdd a_69_368# 0.50014f
C74 s1 a_613_178# 0.05338f
C75 a_237_364# a_289_364# 0
C76 a_493_368# s2 0.06257f
C77 a_105_368# gnd 0.11072f
C78 a_157_n12# a_221_174# 0.0032f
C79 a_305_634# a_157_368# 0.01017f
C80 gnd a_341_554# 0.06376f
C81 a2 gnd 0.13627f
C82 vdd a_613_n12# 0.05419f
C83 s0 a_613_n12# 0.05338f
C84 s0 c0 0.05154f
C85 vdd c0 0.69432f
C86 vdd a_17_444# 0.18781f
C87 a_305_634# a_69_178# 0.00273f
C88 a_305_444# a_341_364# 0
C89 a_69_n12# a_237_174# 0.02613f
C90 gnd a_613_178# 0.03509f
C91 vdd a_69_n12# 0.78391f
C92 c0 a_210_254# 0.02613f
C93 a_157_178# gnd 0.37782f
C94 c4 a_649_558# 0.07331f
C95 a_17_n16# b0 0
C96 a_69_n12# a_210_254# 0.0111f
C97 a_341_178# a_493_368# 0.10663f
C98 vdd a_210_64# 0.06941f
C99 a_393_368# a_534_634# 0.00494f
C100 a_493_558# a_493_634# 0
C101 a_493_n12# a_493_64# 0
C102 vdd a_210_444# 0.06941f
C103 a_157_178# a_157_254# 0
C104 a_237_n16# a_157_n12# 0.00273f
C105 a_105_558# a_69_558# 0.0183f
C106 a_221_554# a_157_n12# 0.0032f
C107 a_341_554# a_157_558# 0.00338f
C108 a_157_368# a_493_368# 0.07256f
C109 gnd a_613_558# 0.03509f
C110 a_253_444# a_305_444# 0
C111 a_393_368# gnd 0.28172f
C112 vdd a_105_254# 0
C113 a_305_634# a_253_634# 0
C114 vdd a_157_444# 0
C115 s1 gnd 0.11355f
C116 gnd a0 0.13627f
C117 a_289_n12# a_493_178# 0.10663f
C118 gnd b3 0.19958f
C119 b2 a_17_364# 0
C120 vdd c4 0.23931f
C121 a_289_n12# a_545_174# 0
C122 vdd a_493_178# 0.25651f
C123 vdd a_493_634# 0
C124 a_545_n16# c0 0
C125 a_253_254# a_69_178# 0.0111f
C126 a_493_254# a_157_178# 0.00628f
C127 a_341_364# a_157_368# 0.00273f
C128 a_157_178# a_105_178# 0.48044f
C129 a_237_554# a_157_178# 0.0111f
C130 gnd a_17_254# 0.10501f
C131 a_69_n12# a_105_n12# 0.0183f
C132 c0 a_69_368# 0.00847f
C133 vdd a_305_634# 0.07716f
C134 a_17_634# a_69_558# 0.05344f
C135 a_157_178# a_341_178# 0.57785f
C136 a_17_444# a_69_368# 0.05344f
C137 a_105_368# a_157_368# 0.48044f
C138 a_341_554# a_157_368# 0.01295f
C139 a_493_558# s3 0.06257f
C140 a_493_n12# gnd 0.08454f
C141 a_69_n12# a_69_368# 0.00847f
C142 a_393_368# a_157_558# 0.00437f
C143 a_237_n16# a_289_n12# 0.11064f
C144 c4 a_393_554# 0.11064f
C145 a_534_634# a_157_558# 0.00627f
C146 vdd a_237_n16# 0.15375f
C147 a_157_178# a_157_368# 0.00847f
C148 a_69_n12# c0 0.00847f
C149 vdd a_69_558# 0.39078f
C150 vdd b2 0.17701f
C151 vdd a_613_368# 0.05419f
C152 a3 b3 0.00309f
C153 a_534_254# a_493_178# 0.00504f
C154 a_357_634# a_157_558# 0.02854f
C155 a_210_64# c0 0.02613f
C156 a_157_178# a_69_178# 0.65202f
C157 gnd s2 0.11355f
C158 gnd a_157_558# 0.21792f
C159 a_221_364# c0 0.00632f
C160 a_253_444# a_69_178# 0.0111f
C161 a_69_n12# a_210_64# 0.0111f
C162 a_210_444# c0 0.02613f
C163 gnd a3 0.13627f
C164 a_157_n12# a_157_178# 0.00847f
C165 a_157_n12# a_493_64# 0.00628f
C166 vdd s3 0.19844f
C167 vdd a_493_368# 0.25651f
C168 a_393_368# a_545_554# 0
C169 a_210_444# a_69_n12# 0.0111f
C170 a_393_368# a_157_368# 0.36341f
C171 a_237_554# gnd 0.07746f
C172 gnd a_105_178# 0.11072f
C173 a_393_554# a_69_558# 0.07868f
C174 a_17_64# a0 0.04691f
C175 a_545_364# gnd 0
C176 a_493_444# a_493_368# 0
C177 gnd a_341_178# 0.28172f
C178 vdd a_253_254# 0.07716f
C179 gnd b1 0.19958f
C180 b0 a0 0.00309f
C181 a_105_444# a_105_368# 0
C182 a_157_178# a_237_364# 0.0111f
C183 c0 a_221_174# 0.00632f
C184 b1 a_17_254# 0.07623f
C185 a_253_254# a_210_254# 0
C186 vdd a_105_64# 0
C187 a_221_n16# gnd 0
C188 gnd a_17_64# 0.10501f
C189 vdd a_341_364# 0.15375f
C190 a_305_634# a_69_368# 0.00338f
C191 gnd a_545_554# 0
C192 a_157_178# a_253_634# 0.01017f
C193 gnd b0 0.19958f
C194 a_493_368# a_534_444# 0.00504f
C195 gnd a_157_368# 0.29787f
C196 b3 a_105_558# 0.10539f
C197 vdd a_105_368# 0.24844f
C198 a_157_n12# a_210_634# 0.01017f
C199 vdd a2 0.23342f
C200 a_69_178# gnd 0.32065f
C201 gnd a_105_558# 0.11072f
C202 a_69_178# a_17_254# 0.05344f
C203 a_393_368# a_493_558# 0.10663f
C204 a_289_n12# a_157_178# 0.00437f
C205 a_341_178# s2 0.05154f
C206 b2 a_69_368# 0.00999f
C207 a_157_178# a_237_174# 0.00338f
C208 a_157_n12# gnd 0.45888f
C209 vdd a_613_178# 0.05419f
C210 a_493_558# a_534_634# 0.00504f
C211 vdd a_157_178# 0.80815f
C212 a_493_n12# a_534_64# 0.00504f
C213 vdd a_493_64# 0
C214 a_305_444# a_157_368# 0.02854f
C215 a_253_254# a_289_174# 0
C216 vdd a_253_444# 0.07716f
C217 a_221_554# c0 0.00632f
C218 a_237_n16# a_69_n12# 0.07868f
C219 a_493_n12# a_157_n12# 0.07256f
C220 b2 a_17_444# 0.07623f
C221 a_341_554# a_393_554# 0
C222 a_210_634# a_253_634# 0
C223 a_17_364# gnd 0
C224 a_305_444# a_69_178# 0.01295f
C225 gnd a_649_558# 0.03508f
C226 b1 a_105_178# 0.10539f
C227 a_105_558# a_105_634# 0
C228 gnd a_237_364# 0.07746f
C229 a_545_364# a_341_178# 0
C230 a_493_558# gnd 0.08454f
C231 b3 a_17_634# 0.07623f
C232 a_237_n16# a_210_64# 0
C233 vdd a_613_558# 0.05419f
C234 a_105_64# a_105_n12# 0
C235 vdd a_393_368# 0.26713f
C236 a_289_n12# s1 0.05154f
C237 a_289_554# a_341_554# 0
C238 a_157_558# a_105_558# 0.48044f
C239 gnd a_17_634# 0.10501f
C240 vdd a_534_634# 0.06721f
C241 a3 a_105_558# 0.05731f
C242 vdd s1 0.19844f
C243 gnd a_17_174# 0
C244 a_534_254# a_157_178# 0.00627f
C245 vdd a_210_634# 0.06941f
C246 a_341_178# a_157_368# 0.00437f
C247 a_341_364# a_69_368# 0.07868f
C248 vdd a0 0.23342f
C249 vdd b3 0.17701f
C250 a_289_554# a_157_178# 0.01295f
C251 a_69_178# a_105_178# 0.0183f
C252 a_157_178# a_289_174# 0.00273f
C253 a_289_n12# gnd 0.28172f
C254 a_69_n12# a_253_254# 0.01295f
C255 b0 a_17_64# 0.07623f
C256 vdd a_357_634# 0.07716f
C257 a_105_368# a_69_368# 0.0183f
C258 a_69_178# b1 0.00999f
C259 gnd a_237_174# 0.07746f
C260 a_341_554# a_69_368# 0.02613f
C261 a2 a_69_368# 0.01033f
C262 a_237_554# a_157_n12# 0.01295f
C263 vdd gnd 0.19127f
C264 s0 gnd 0.11355f
C265 a_493_558# a_157_558# 0.07256f
C266 vdd a_17_254# 0.18781f
C267 vdd a_493_n12# 0.25651f
C268 a_493_n12# s0 0.06257f
C269 a_17_554# b3 0
C270 a_69_178# a_157_368# 0.00847f
C271 a_157_178# a_69_368# 0.00847f
C272 a2 a_17_444# 0.04691f
C273 vdd a_157_254# 0
C274 a_534_254# s1 0
C275 a3 a_17_634# 0.04691f
C276 a_357_634# a_393_554# 0
C277 a_157_n12# a_157_368# 0.00847f
C278 a_341_364# a_289_364# 0
C279 vdd a_305_444# 0.07716f
C280 a_17_554# gnd 0
C281 vdd a_105_634# 0
C282 a_157_178# c0 0.00847f
C283 gnd a_393_554# 0.14854f
C284 a_157_n12# a_69_178# 0.00847f
C285 a_69_n12# a_157_178# 0.00847f
C286 a_157_n12# a_534_64# 0.00627f
C287 vdd s2 0.19844f
C288 a_253_444# a_69_n12# 0.01295f
C289 vdd a_157_558# 0.55799f
C290 a_289_554# gnd 0.06376f
C291 vdd a3 0.23342f
C292 gnd a_289_174# 0.14854f
C293 b1 a_17_174# 0
C294 a_105_n12# a0 0.05731f
C295 a1 gnd 0.13627f
C296 a1 a_17_254# 0.04691f
C297 vdd a_493_254# 0
C298 a_157_558# a_157_634# 0
C299 a_157_n12# a_157_64# 0
C300 a_157_178# a_289_364# 0.01295f
C301 vdd a_105_178# 0.24844f
C302 a_210_444# a_253_444# 0
C303 a_545_n16# gnd 0
C304 gnd a_105_n12# 0.11072f
C305 vdd a_341_178# 0.26713f
C306 vdd b1 0.17701f
C307 a_357_634# a_69_368# 0.00273f
C308 a_157_n12# a_237_364# 0.01295f
C309 a_69_178# a_253_634# 0.00338f
C310 a_157_558# a_393_554# 0.00273f
C311 a_210_634# c0 0.0105f
C312 s2 a_534_444# 0
C313 gnd a_69_368# 0.23362f
C314 vdd a_17_64# 0.18781f
C315 a_69_n12# a_210_634# 0.00338f
C316 a_69_n12# a0 0.01033f
C317 vdd b0 0.17701f
C318 vdd a_157_368# 0.65976f
C319 a_613_n12# gnd 0.03509f
C320 gnd c0 0.6329f
C321 a_17_444# gnd 0.10501f
C322 a_493_178# a_157_178# 0.07256f
C323 a_69_n12# gnd 0.41155f
C324 vdd a_69_178# 0.64203f
C325 vdd a_534_64# 0.06721f
C326 s0 a_534_64# 0
C327 a_305_444# a_69_368# 0.0111f
C328 a_493_444# a_157_368# 0.00628f
C329 a_341_178# a_534_444# 0.00494f
C330 a_157_n12# a_289_n12# 0.79228f
C331 a_493_n12# c0 0.10663f
C332 vdd a_105_558# 0.24844f
C333 a_157_n12# a_237_174# 0.01295f
C334 vdd a_157_n12# 0.95654f
C335 a_237_554# a_289_554# 0
C336 b2 a_105_368# 0.10539f
C337 a1 a_105_178# 0.05731f
C338 a_221_364# gnd 0
C339 a2 b2 0.00309f
C340 a_341_178# a_289_174# 0.11064f
C341 gnd a_289_364# 0.06376f
C342 a_157_n12# a_210_254# 0.02854f
C343 a1 b1 0.00309f
C344 vdd a_157_64# 0
C345 a_157_368# a_534_444# 0.00627f
C346 vdd a_649_558# 0.05417f
C347 vdd a_493_558# 0.25651f
C348 a_493_178# s1 0.06257f
C349 a_289_554# a_157_368# 0.0111f
C350 a_613_n12# 0 0.17844f
C351 a_534_64# 0 0.57593f
C352 a_210_64# 0 0.15904f
C353 s0 0 0.83198f
C354 a_493_n12# 0 1.24106f
C355 a_237_n16# 0 0.58429f
C356 a_105_n12# 0 1.04329f
C357 a_17_64# 0 0.5746f
C358 b0 0 1.59207f
C359 a0 0 1.62269f
C360 a_237_174# 0 0.1668f
C361 a_613_178# 0 0.17844f
C362 a_534_254# 0 0.57593f
C363 a_253_254# 0 0.1668f
C364 a_210_254# 0 0.15904f
C365 s1 0 0.83198f
C366 a_493_178# 0 1.24106f
C367 a_289_n12# 0 4.00358f
C368 a_289_174# 0 0.58817f
C369 a_105_178# 0 1.04329f
C370 a_17_254# 0 0.5746f
C371 b1 0 1.59207f
C372 a1 0 1.62269f
C373 a_289_364# 0 0.17068f
C374 a_237_364# 0 0.1668f
C375 a_613_368# 0 0.17844f
C376 a_534_444# 0 0.57593f
C377 a_305_444# 0 0.1668f
C378 a_253_444# 0 0.1668f
C379 a_210_444# 0 0.15904f
C380 s2 0 0.83198f
C381 a_493_368# 0 1.24106f
C382 a_341_178# 0 3.88513f
C383 a_341_364# 0 0.58817f
C384 a_105_368# 0 1.04329f
C385 a_17_444# 0 0.5746f
C386 b2 0 1.59207f
C387 a2 0 1.62269f
C388 a_341_554# 0 0.17068f
C389 a_289_554# 0 0.17068f
C390 a_237_554# 0 0.1668f
C391 a_649_558# 0 0.17844f
C392 a_613_558# 0 0.17844f
C393 a_534_634# 0 0.57593f
C394 a_357_634# 0 0.1668f
C395 a_305_634# 0 0.1668f
C396 a_253_634# 0 0.1668f
C397 a_210_634# 0 0.15904f
C398 c4 0 3.39658f
C399 s3 0 0.83198f
C400 a_493_558# 0 1.24106f
C401 a_393_368# 0 3.76639f
C402 a_393_554# 0 0.58817f
C403 a_157_558# 0 5.37781f
C404 a_69_368# 0 5.56924f
C405 a_157_368# 0 6.75117f
C406 a_69_178# 0 7.76584f
C407 a_157_178# 0 9.06621f
C408 a_69_n12# 0 9.95891f
C409 a_157_n12# 0 11.3777f
C410 c0 0 10.7677f
C411 a_105_558# 0 1.04329f
C412 a_69_558# 0 4.10388f
C413 a_17_634# 0 0.5746f
C414 b3 0 1.59207f
C415 a3 0 1.62269f
C416 gnd 0 9.74578f
C417 vdd 0 0.21843p

.ends CLA4_CORE_POST

.subckt CLA4_REG_POST clk a0_in a1_in a2_in a3_in b0_in b1_in b2_in b3_in cin_in sum0 sum1 sum2 sum3 cout vdd gnd
M1000 a_1301_n12# a_1298_14# a_1409_70# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7128p pd=3.42u as=0.4536p ps=1.98u
M1001 gnd a_949_n12# a_1153_198# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1002 a_913_274# a_817_198# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1003 a_1205_404# a_817_408# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1004 a_1153_n12# a_878_14# a_1153_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1005 a_361_618# a_358_644# a_469_700# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7128p pd=3.42u as=0.4536p ps=1.98u
M1006 a_1221_n16# a_878_14# a_1205_n16# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1007 a_361_618# clk a_469_621# gnd CMOSN w=0.36u l=0.18u
+  ad=0.5022p pd=3.06u as=0.2268p ps=1.62u
M1008 sum1 a_1477_198# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1009 a_345_618# b3_in gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1010 a_433_n12# a_361_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1011 a_281_280# a_245_198# vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.4536p pd=1.98u as=0.5832p ps=3.06u
M1012 a_358_434# clk gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1013 a_609_201# a_573_198# gnd gnd CMOSN w=0.36u l=0.18u
+  ad=0.2268p pd=1.62u as=0.405p ps=2.7u
M1014 a_1153_408# a_817_408# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1015 a_1409_490# a_1373_408# vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.4536p pd=1.98u as=0.5832p ps=3.06u
M1016 a_33_618# a_30_644# a_141_700# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7128p pd=3.42u as=0.4536p ps=1.98u
M1017 a_1298_14# clk vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1018 a_1461_n12# a_1373_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1019 a_537_198# clk a_609_280# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7128p pd=3.42u as=0.4536p ps=1.98u
M1020 a_33_618# clk a_141_621# gnd CMOSN w=0.36u l=0.18u
+  ad=0.5022p pd=3.06u as=0.2268p ps=1.62u
M1021 a_537_618# clk a_521_618# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1022 a_573_n12# a_537_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1023 cout a_1833_618# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1024 vdd a_878_14# a_870_694# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1025 a_1153_64# a_817_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1026 a_1053_614# a_817_618# a_1001_614# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1027 a_105_n12# a_33_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1028 a_193_274# a_105_198# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1029 a_361_618# clk a_345_694# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1030 a_729_618# a_677_694# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1031 a_817_n12# a_729_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1032 gnd a_573_408# a_765_408# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1033 a_1373_198# a_1301_198# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1034 a_677_484# a_573_408# a_677_404# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1035 a_1153_408# a_1001_198# a_1153_484# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1036 a_817_64# a_729_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1037 a_209_618# clk a_193_618# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1038 sum2 a_1477_408# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1039 a_193_198# a_105_198# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1040 a_1373_198# a_1301_198# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1041 a_1001_198# a_949_194# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1042 a_913_484# a_817_198# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1043 a_1205_614# a_817_618# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1044 a_345_274# b1_in vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1045 a_1833_n12# a_1654_14# a_1905_n9# gnd CMOSN w=0.36u l=0.18u
+  ad=0.5022p pd=3.06u as=0.2268p ps=1.62u
M1046 a_469_201# a_433_198# gnd gnd CMOSN w=0.36u l=0.18u
+  ad=0.2268p pd=1.62u as=0.405p ps=2.7u
M1047 a_1221_194# a_1153_198# a_1194_274# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1048 a_361_198# a_358_224# a_469_280# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7128p pd=3.42u as=0.4536p ps=1.98u
M1049 a_281_490# a_245_408# vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.4536p pd=1.98u as=0.5832p ps=3.06u
M1050 a_358_644# clk gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1051 a_537_198# a_358_224# a_521_274# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1052 a_609_411# a_573_408# gnd gnd CMOSN w=0.36u l=0.18u
+  ad=0.2268p pd=1.62u as=0.405p ps=2.7u
M1053 a_1153_618# a_817_618# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1054 a_33_408# a_30_434# a_17_408# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1055 a_1001_198# a_949_194# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1056 a_345_198# b1_in gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1057 a_537_408# clk a_609_490# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7128p pd=3.42u as=0.4536p ps=1.98u
M1058 a_209_n12# a_30_14# a_281_n9# gnd CMOSN w=0.36u l=0.18u
+  ad=0.5022p pd=3.06u as=0.2268p ps=1.62u
M1059 a_141_201# a_105_198# gnd gnd CMOSN w=0.36u l=0.18u
+  ad=0.2268p pd=1.62u as=0.405p ps=2.7u
M1060 a_729_198# a_677_274# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1061 a_33_198# a_30_224# a_141_280# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7128p pd=3.42u as=0.4536p ps=1.98u
M1062 a_1641_64# cin_in vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1063 a_209_198# a_30_224# a_193_274# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1064 a_193_484# a_105_408# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1065 a_1905_n9# a_878_14# gnd gnd CMOSN w=0.36u l=0.18u
+  ad=0.2268p pd=1.62u as=0.405p ps=2.7u
M1066 a_537_198# clk a_521_198# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1067 gnd a_573_618# a_765_618# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1068 a_1298_14# clk gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1069 a_1301_408# a_1298_434# a_1285_408# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1070 a_1153_618# a_1053_408# a_1153_694# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1071 a_677_694# a_573_618# a_677_614# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1072 a_1373_408# a_1301_408# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1073 vdd a_573_n12# a_677_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1074 a_729_198# a_677_274# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1075 sum3 a_1477_618# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1076 a_1817_n12# a_1729_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1077 a_1729_618# a_1657_618# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1078 a_209_198# clk a_193_198# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1079 a_537_n12# clk a_609_70# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7128p pd=3.42u as=0.4536p ps=1.98u
M1080 a_141_n9# a_105_n12# gnd gnd CMOSN w=0.36u l=0.18u
+  ad=0.2268p pd=1.62u as=0.405p ps=2.7u
M1081 a_913_694# a_817_198# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1082 a_965_484# a_817_408# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1083 a_345_484# b2_in vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1084 a_358_224# clk vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1085 a_1153_274# a_817_198# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1086 a_469_411# a_433_408# gnd gnd CMOSN w=0.36u l=0.18u
+  ad=0.2268p pd=1.62u as=0.405p ps=2.7u
M1087 a_1221_404# a_1153_408# a_1194_484# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1088 a_1205_194# a_817_198# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1089 a_1477_198# a_1298_224# a_1549_201# gnd CMOSN w=0.36u l=0.18u
+  ad=0.5022p pd=3.06u as=0.2268p ps=1.62u
M1090 a_897_404# a_817_n12# a_881_404# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1091 a_609_700# a_573_618# vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.4536p pd=1.98u as=0.5832p ps=3.06u
M1092 a_361_408# a_358_434# a_469_490# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7128p pd=3.42u as=0.4536p ps=1.98u
M1093 a_537_408# a_358_434# a_521_484# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1094 a_609_621# a_573_618# gnd gnd CMOSN w=0.36u l=0.18u
+  ad=0.2268p pd=1.62u as=0.405p ps=2.7u
M1095 a_33_618# a_30_644# a_17_618# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1096 a_537_n12# a_358_14# a_521_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1097 a_521_408# a_433_408# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1098 a_358_224# clk gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1099 a_141_411# a_105_408# gnd gnd CMOSN w=0.36u l=0.18u
+  ad=0.2268p pd=1.62u as=0.405p ps=2.7u
M1100 a_1153_198# a_817_198# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1101 a_729_408# a_677_484# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1102 a_765_198# a_573_198# a_765_274# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1103 a_33_408# a_30_434# a_141_490# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7128p pd=3.42u as=0.4536p ps=1.98u
M1104 a_1205_n16# a_817_n12# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1105 a_245_n12# a_209_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1106 a_209_408# a_30_434# a_193_484# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1107 a_193_694# a_105_618# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1108 gnd a_729_n12# a_897_404# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1109 a_1373_618# a_1301_618# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1110 a_30_14# clk vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1111 a_1301_618# a_1298_644# a_1285_618# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1112 a_1301_n12# clk a_1285_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1113 a_878_14# a_1833_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1114 gnd a_573_198# a_765_198# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1115 a_1477_n12# a_1298_14# a_1549_n9# gnd CMOSN w=0.36u l=0.18u
+  ad=0.5022p pd=3.06u as=0.2268p ps=1.62u
M1116 a_677_274# a_573_198# a_677_194# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1117 a_878_14# a_1833_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1118 a_573_408# a_537_408# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1119 a_965_694# a_817_408# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1120 a_1601_408# sum2 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1121 a_469_700# a_433_618# vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.4536p pd=1.98u as=0.5832p ps=3.06u
M1122 a_345_694# b3_in vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1123 a_361_n12# a_358_14# a_345_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1124 a_469_70# a_433_n12# vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.4536p pd=1.98u as=0.5832p ps=3.06u
M1125 a_765_408# a_245_408# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1126 a_358_434# clk vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1127 a_765_n12# a_573_n12# a_765_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1128 a_1153_484# a_817_408# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1129 a_1221_614# a_1153_618# a_1194_694# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1130 a_469_621# a_433_618# gnd gnd CMOSN w=0.36u l=0.18u
+  ad=0.2268p pd=1.62u as=0.405p ps=2.7u
M1131 a_33_198# clk a_17_274# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1132 a_897_614# a_817_n12# a_881_614# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1133 a_677_64# a_573_n12# a_677_n16# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1134 a_1477_408# a_1298_434# a_1549_411# gnd CMOSN w=0.36u l=0.18u
+  ad=0.5022p pd=3.06u as=0.2268p ps=1.62u
M1135 a_245_408# a_209_408# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1136 a_1285_64# a_1221_n16# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1137 a_537_618# a_358_644# a_521_694# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1138 a_141_700# a_105_618# vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.4536p pd=1.98u as=0.5832p ps=3.06u
M1139 a_609_280# a_573_198# vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.4536p pd=1.98u as=0.5832p ps=3.06u
M1140 a_521_618# a_433_618# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1141 a_1409_n9# a_1373_n12# gnd gnd CMOSN w=0.36u l=0.18u
+  ad=0.2268p pd=1.62u as=0.405p ps=2.7u
M1142 a_141_621# a_105_618# gnd gnd CMOSN w=0.36u l=0.18u
+  ad=0.2268p pd=1.62u as=0.405p ps=2.7u
M1143 a_949_n12# a_897_n16# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1144 a_729_618# a_677_694# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1145 a_33_198# a_30_224# a_17_198# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1146 a_765_408# a_573_408# a_765_484# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1147 a_1301_198# clk a_1285_274# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1148 a_209_618# a_30_644# a_193_694# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1149 a_765_64# a_245_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1150 a_1001_404# a_729_408# a_965_484# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1151 gnd a_729_n12# a_897_614# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1152 a_677_404# a_245_408# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1153 gnd a_729_198# a_949_404# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1154 a_1221_n16# a_1153_n12# a_1194_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1155 a_1301_198# a_1298_224# a_1285_198# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1156 a_573_618# a_537_618# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1157 sum0 a_1477_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1158 a_1601_618# sum3 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1159 a_358_644# clk vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1160 a_765_618# a_245_618# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1161 a_1194_274# a_949_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1162 a_1285_408# a_1221_404# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1163 a_1477_618# clk a_1549_700# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7128p pd=3.42u as=0.4536p ps=1.98u
M1164 a_1153_694# a_817_618# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1165 gnd a_878_14# a_1153_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1166 a_33_408# clk a_17_484# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1167 a_1657_618# a_1654_644# a_1641_618# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1168 a_245_618# a_209_618# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1169 a_469_280# a_433_198# vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.4536p pd=1.98u as=0.5832p ps=3.06u
M1170 a_1477_618# a_1298_644# a_1549_621# gnd CMOSN w=0.36u l=0.18u
+  ad=0.5022p pd=3.06u as=0.2268p ps=1.62u
M1171 a_521_274# a_433_198# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1172 a_1053_408# a_1001_404# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1173 sum0 a_1477_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1174 a_1477_408# clk a_1461_408# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1175 a_17_408# a2_in gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1176 a_1833_n12# clk a_1905_70# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7128p pd=3.42u as=0.4536p ps=1.98u
M1177 a_897_194# a_817_n12# a_881_194# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1178 a_609_490# a_573_408# vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.4536p pd=1.98u as=0.5832p ps=3.06u
M1179 a_949_n12# a_897_n16# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1180 a_209_n12# a_30_14# a_193_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1181 a_765_618# a_573_618# a_765_694# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1182 a_141_280# a_105_198# vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.4536p pd=1.98u as=0.5832p ps=3.06u
M1183 a_1301_408# clk a_1285_484# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1184 a_521_198# a_433_198# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1185 gnd a_765_408# a_817_408# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1186 a_1017_694# a_729_408# a_965_694# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1187 a_209_n12# clk a_281_70# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7128p pd=3.42u as=0.4536p ps=1.98u
M1188 a_677_614# a_245_618# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1189 gnd a_729_198# a_949_614# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1190 a_1729_618# a_1657_618# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1191 a_897_n16# a_817_n12# a_881_n16# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1192 a_573_198# a_537_198# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1193 a_1905_70# a_878_14# vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.4536p pd=1.98u as=0.5832p ps=3.06u
M1194 gnd a_729_n12# a_897_194# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1195 a_1601_198# sum1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1196 a_765_274# a_245_198# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1197 a_193_n12# a_105_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1198 a_17_64# a0_in vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1199 a_245_198# a_209_198# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1200 a_573_198# a_537_198# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1201 a_1373_n12# a_1301_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1202 a_1194_484# a_1001_198# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1203 a_1285_618# a_1221_614# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1204 a_33_618# clk a_17_694# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1205 a_1549_201# sum1 gnd gnd CMOSN w=0.36u l=0.18u
+  ad=0.2268p pd=1.62u as=0.405p ps=2.7u
M1206 a_881_404# a_878_14# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1207 gnd a_729_n12# a_897_n16# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1208 a_1817_64# a_1729_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1209 a_141_70# a_105_n12# vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.4536p pd=1.98u as=0.5832p ps=3.06u
M1210 a_1601_198# sum1 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1211 a_469_490# a_433_408# vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.4536p pd=1.98u as=0.5832p ps=3.06u
M1212 a_521_484# a_433_408# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1213 a_1477_198# clk a_1549_280# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7128p pd=3.42u as=0.4536p ps=1.98u
M1214 a_765_198# a_245_198# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1215 a_17_618# a3_in gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1216 a_1477_618# clk a_1461_618# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1217 a_30_434# clk gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1218 a_609_n9# a_573_n12# gnd gnd CMOSN w=0.36u l=0.18u
+  ad=0.2268p pd=1.62u as=0.405p ps=2.7u
M1219 a_245_198# a_209_198# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1220 a_193_64# a_105_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1221 a_1301_618# clk a_1285_694# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1222 a_729_n12# a_677_64# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1223 a_141_490# a_105_408# vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.4536p pd=1.98u as=0.5832p ps=3.06u
M1224 a_345_n12# b0_in gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1225 a_1957_618# cout gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1226 gnd a_765_618# a_817_618# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1227 a_1053_614# a_729_618# a_1017_694# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1228 a_537_n12# clk a_521_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1229 a_573_408# a_537_408# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1230 a_677_194# a_245_198# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1231 gnd a_729_198# a_949_194# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1232 a_1601_n12# sum0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1233 a_1601_408# sum2 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1234 a_729_n12# a_677_64# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1235 a_1285_274# a_1221_194# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1236 a_765_484# a_245_408# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1237 a_209_n12# clk a_193_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1238 a_1477_n12# clk a_1549_70# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7128p pd=3.42u as=0.4536p ps=1.98u
M1239 a_245_408# a_209_408# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1240 a_1194_694# a_1053_408# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1241 a_1477_198# a_1298_224# a_1461_274# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1242 a_17_274# a1_in vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1243 a_1833_618# clk a_1905_700# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7128p pd=3.42u as=0.4536p ps=1.98u
M1244 a_881_614# a_878_14# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1245 a_1549_411# sum2 gnd gnd CMOSN w=0.36u l=0.18u
+  ad=0.2268p pd=1.62u as=0.405p ps=2.7u
M1246 a_677_n16# a_245_n12# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1247 a_1833_618# a_1654_644# a_1905_621# gnd CMOSN w=0.36u l=0.18u
+  ad=0.5022p pd=3.06u as=0.2268p ps=1.62u
M1248 a_521_694# a_433_618# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1249 a_1654_14# clk vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1250 a_1285_198# a_1221_194# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1251 a_1477_408# clk a_1549_490# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7128p pd=3.42u as=0.4536p ps=1.98u
M1252 a_30_644# clk gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1253 a_870_64# a_817_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1254 a_817_198# a_765_198# a_817_274# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1255 a_1477_n12# a_1298_14# a_1461_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1256 a_361_n12# clk a_469_n9# gnd CMOSN w=0.36u l=0.18u
+  ad=0.5022p pd=3.06u as=0.2268p ps=1.62u
M1257 a_1301_198# clk a_1409_201# gnd CMOSN w=0.36u l=0.18u
+  ad=0.5022p pd=3.06u as=0.2268p ps=1.62u
M1258 a_1477_198# clk a_1461_198# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1259 a_17_198# a1_in gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1260 a_358_14# clk gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1261 vdd a_817_198# a_1194_274# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1262 a_1153_n12# a_817_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1263 a_1409_70# a_1373_n12# vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.4536p pd=1.98u as=0.5832p ps=3.06u
M1264 a_949_404# a_817_198# a_897_404# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1265 a_573_618# a_537_618# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1266 gnd a_765_198# a_817_198# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1267 a_1833_618# clk a_1817_618# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1268 a_1601_618# sum3 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1269 a_765_694# a_245_618# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1270 gnd a_573_n12# a_765_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1271 a_1285_484# a_1221_404# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1272 a_1657_618# a_1654_644# a_1765_700# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7128p pd=3.42u as=0.4536p ps=1.98u
M1273 a_1657_618# clk a_1641_694# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1274 a_245_618# a_209_618# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1275 a_1657_618# clk a_1765_621# gnd CMOSN w=0.36u l=0.18u
+  ad=0.5022p pd=3.06u as=0.2268p ps=1.62u
M1276 a_1053_408# a_1001_404# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1277 a_1549_700# sum3 vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.4536p pd=1.98u as=0.5832p ps=3.06u
M1278 a_1729_n12# a_1657_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1279 a_1477_408# a_1298_434# a_1461_484# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1280 a_17_484# a2_in vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1281 a_1641_618# a_1105_618# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1282 a_30_224# clk vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1283 a_433_408# a_361_408# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1284 a_1549_621# sum3 gnd gnd CMOSN w=0.36u l=0.18u
+  ad=0.2268p pd=1.62u as=0.405p ps=2.7u
M1285 vdd a_573_198# a_677_274# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1286 a_817_n12# a_765_n12# a_817_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1287 a_1461_408# a_1373_408# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1288 a_881_194# a_878_14# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1289 a_209_198# a_30_224# a_281_201# gnd CMOSN w=0.36u l=0.18u
+  ad=0.5022p pd=3.06u as=0.2268p ps=1.62u
M1290 a_817_408# a_765_408# a_817_484# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1291 a_1301_408# clk a_1409_411# gnd CMOSN w=0.36u l=0.18u
+  ad=0.5022p pd=3.06u as=0.2268p ps=1.62u
M1292 a_105_408# a_33_408# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1293 a_30_224# clk gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1294 a_817_408# a_729_408# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1295 vdd a_817_408# a_1194_484# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1296 a_433_n12# a_361_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1297 a_33_n12# a_30_14# a_17_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1298 a_949_614# a_817_198# a_897_614# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1299 a_1654_644# clk gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1300 a_1001_404# a_817_408# a_949_404# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1301 a_881_n16# a_878_14# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1302 gnd a_1153_408# a_1221_404# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1303 a_1285_694# a_1221_614# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1304 a_1301_n12# a_1298_14# a_1285_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1305 a_281_n9# a_245_n12# gnd gnd CMOSN w=0.36u l=0.18u
+  ad=0.2268p pd=1.62u as=0.405p ps=2.7u
M1306 a_1017_694# a_817_618# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1307 a_17_694# a3_in vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1308 a_433_618# a_361_618# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1309 a_1657_n12# clk a_1641_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1310 a_1477_618# a_1298_644# a_1461_694# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1311 a_30_434# clk vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1312 vdd a_573_408# a_677_484# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1313 a_1549_280# sum1 vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.4536p pd=1.98u as=0.5832p ps=3.06u
M1314 a_1461_618# a_1373_618# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1315 a_1301_618# a_1298_644# a_1409_700# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7128p pd=3.42u as=0.4536p ps=1.98u
M1316 a_1957_618# cout vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1317 a_677_64# a_245_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1318 a_209_408# a_30_434# a_281_411# gnd CMOSN w=0.36u l=0.18u
+  ad=0.5022p pd=3.06u as=0.2268p ps=1.62u
M1319 a_817_618# a_765_618# a_817_694# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1320 a_105_618# a_33_618# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1321 a_1301_618# clk a_1409_621# gnd CMOSN w=0.36u l=0.18u
+  ad=0.5022p pd=3.06u as=0.2268p ps=1.62u
M1322 a_817_618# a_729_618# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1323 vdd a_817_618# a_1194_694# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1324 a_33_n12# clk a_141_n9# gnd CMOSN w=0.36u l=0.18u
+  ad=0.5022p pd=3.06u as=0.2268p ps=1.62u
M1325 a_1298_434# clk gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1326 a_609_70# a_573_n12# vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.4536p pd=1.98u as=0.5832p ps=3.06u
M1327 a_1905_700# cout vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.4536p pd=1.98u as=0.5832p ps=3.06u
M1328 a_1001_614# a_817_408# a_949_614# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1329 a_1905_621# cout gnd gnd CMOSN w=0.36u l=0.18u
+  ad=0.2268p pd=1.62u as=0.405p ps=2.7u
M1330 a_521_n12# a_433_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1331 a_870_274# a_817_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1332 a_949_194# a_817_198# a_897_194# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1333 gnd a_1153_618# a_1221_614# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1334 a_1657_n12# clk a_1765_n9# gnd CMOSN w=0.36u l=0.18u
+  ad=0.5022p pd=3.06u as=0.2268p ps=1.62u
M1335 a_521_64# a_433_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1336 a_433_198# a_361_198# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1337 a_1461_274# a_1373_198# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1338 a_30_644# clk vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1339 a_573_n12# a_537_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1340 a_913_274# a_729_n12# a_870_274# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1341 vdd a_573_618# a_677_694# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1342 gnd a_729_408# a_1001_404# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1343 a_1549_490# sum2 vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.4536p pd=1.98u as=0.5832p ps=3.06u
M1344 a_1765_n9# a_1729_n12# gnd gnd CMOSN w=0.36u l=0.18u
+  ad=0.2268p pd=1.62u as=0.405p ps=2.7u
M1345 a_105_198# a_33_198# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1346 a_209_618# clk a_281_700# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7128p pd=3.42u as=0.4536p ps=1.98u
M1347 a_1601_n12# sum0 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1348 a_433_198# a_361_198# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1349 a_817_274# a_729_198# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1350 a_209_618# a_30_644# a_281_621# gnd CMOSN w=0.36u l=0.18u
+  ad=0.5022p pd=3.06u as=0.2268p ps=1.62u
M1351 a_765_n12# a_245_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1352 a_1409_201# a_1373_198# gnd gnd CMOSN w=0.36u l=0.18u
+  ad=0.2268p pd=1.62u as=0.405p ps=2.7u
M1353 a_1765_700# a_1729_618# vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.4536p pd=1.98u as=0.5832p ps=3.06u
M1354 a_1549_n9# sum0 gnd gnd CMOSN w=0.36u l=0.18u
+  ad=0.2268p pd=1.62u as=0.405p ps=2.7u
M1355 a_1657_n12# a_1654_14# a_1641_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1356 a_1461_198# a_1373_198# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1357 a_245_n12# a_209_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1358 a_1765_621# a_1729_618# gnd gnd CMOSN w=0.36u l=0.18u
+  ad=0.2268p pd=1.62u as=0.405p ps=2.7u
M1359 a_1301_198# a_1298_224# a_1409_280# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7128p pd=3.42u as=0.4536p ps=1.98u
M1360 a_1298_644# clk gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1361 a_105_198# a_33_198# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1362 a_361_n12# a_358_14# a_469_70# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7128p pd=3.42u as=0.4536p ps=1.98u
M1363 a_1833_618# a_1654_644# a_1817_694# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1364 a_1105_618# a_1053_614# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1365 a_817_198# a_729_198# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1366 a_105_n12# a_33_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1367 a_870_484# a_817_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1368 a_1817_618# a_1729_618# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1369 a_1729_n12# a_1657_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1370 gnd a_1153_198# a_1221_194# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1371 a_1301_n12# clk a_1409_n9# gnd CMOSN w=0.36u l=0.18u
+  ad=0.5022p pd=3.06u as=0.2268p ps=1.62u
M1372 a_361_408# a_358_434# a_345_408# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1373 a_1641_694# a_1105_618# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1374 a_433_408# a_361_408# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1375 a_358_14# clk vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1376 a_1461_484# a_1373_408# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1377 a_949_194# a_729_198# a_913_274# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1378 a_677_274# a_245_198# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1379 a_913_484# a_729_n12# a_870_484# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1380 gnd a_729_408# a_1001_614# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1381 a_105_408# a_33_408# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1382 gnd a_1153_n12# a_1221_n16# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1383 a_1194_64# a_878_14# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1384 a_281_201# a_245_198# gnd gnd CMOSN w=0.36u l=0.18u
+  ad=0.2268p pd=1.62u as=0.405p ps=2.7u
M1385 a_817_484# a_729_408# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1386 a_1285_n12# a_1221_n16# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1387 a_1298_224# clk vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1388 a_1409_411# a_1373_408# gnd gnd CMOSN w=0.36u l=0.18u
+  ad=0.2268p pd=1.62u as=0.405p ps=2.7u
M1389 a_209_198# clk a_281_280# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7128p pd=3.42u as=0.4536p ps=1.98u
M1390 a_1654_644# clk vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1391 a_537_198# a_358_224# a_609_201# gnd CMOSN w=0.36u l=0.18u
+  ad=0.5022p pd=3.06u as=0.2268p ps=1.62u
M1392 a_1301_408# a_1298_434# a_1409_490# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7128p pd=3.42u as=0.4536p ps=1.98u
M1393 a_17_n12# a0_in gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1394 a_1477_n12# clk a_1461_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1395 a_1298_224# clk gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1396 a_870_694# a_817_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1397 a_1221_404# a_1001_198# a_1205_404# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1398 cout a_1833_618# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1399 vdd a_817_n12# a_1194_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1400 gnd a_765_n12# a_817_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1401 a_433_618# a_361_618# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1402 a_361_618# a_358_644# a_345_618# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1403 gnd a_1001_198# a_1153_408# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1404 a_1461_694# a_1373_618# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1405 sum2 a_1477_408# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1406 a_913_694# a_729_n12# a_870_694# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1407 a_965_484# a_729_198# a_913_484# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1408 a_677_484# a_245_408# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1409 a_281_70# a_245_n12# vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.4536p pd=1.98u as=0.5832p ps=3.06u
M1410 gnd a_729_618# a_1053_614# gnd CMOSN w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1411 a_105_618# a_33_618# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1412 a_1409_700# a_1373_618# vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.4536p pd=1.98u as=0.5832p ps=3.06u
M1413 a_361_198# clk a_469_201# gnd CMOSN w=0.36u l=0.18u
+  ad=0.5022p pd=3.06u as=0.2268p ps=1.62u
M1414 a_817_694# a_729_618# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1415 a_281_411# a_245_408# gnd gnd CMOSN w=0.36u l=0.18u
+  ad=0.2268p pd=1.62u as=0.405p ps=2.7u
M1416 a_1298_434# clk vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1417 a_1409_621# a_1373_618# gnd gnd CMOSN w=0.36u l=0.18u
+  ad=0.2268p pd=1.62u as=0.405p ps=2.7u
M1418 a_209_408# clk a_281_490# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7128p pd=3.42u as=0.4536p ps=1.98u
M1419 a_537_408# a_358_434# a_609_411# gnd CMOSN w=0.36u l=0.18u
+  ad=0.5022p pd=3.06u as=0.2268p ps=1.62u
M1420 a_30_14# clk gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1421 a_33_n12# clk a_17_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1422 a_1373_n12# a_1301_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1423 a_33_198# clk a_141_201# gnd CMOSN w=0.36u l=0.18u
+  ad=0.5022p pd=3.06u as=0.2268p ps=1.62u
M1424 vdd a_878_14# a_870_274# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1425 a_1833_n12# a_1654_14# a_1817_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1426 a_1221_614# a_1053_408# a_1205_614# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1427 a_33_n12# a_30_14# a_141_70# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7128p pd=3.42u as=0.4536p ps=1.98u
M1428 a_361_198# clk a_345_274# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1429 a_361_n12# clk a_345_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1430 a_193_408# a_105_408# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1431 a_537_n12# a_358_14# a_609_n9# gnd CMOSN w=0.36u l=0.18u
+  ad=0.5022p pd=3.06u as=0.2268p ps=1.62u
M1432 a_1657_n12# a_1654_14# a_1765_70# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7128p pd=3.42u as=0.4536p ps=1.98u
M1433 a_1373_408# a_1301_408# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1434 gnd a_1053_408# a_1153_618# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1435 a_1833_n12# clk a_1817_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1436 a_361_198# a_358_224# a_345_198# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1437 a_677_694# a_245_618# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1438 sum3 a_1477_618# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1439 a_965_694# a_729_198# a_913_694# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1440 a_281_700# a_245_618# vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.4536p pd=1.98u as=0.5832p ps=3.06u
M1441 a_361_408# clk a_469_411# gnd CMOSN w=0.36u l=0.18u
+  ad=0.5022p pd=3.06u as=0.2268p ps=1.62u
M1442 a_281_621# a_245_618# gnd gnd CMOSN w=0.36u l=0.18u
+  ad=0.2268p pd=1.62u as=0.405p ps=2.7u
M1443 a_345_64# b0_in vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1444 a_1298_644# clk vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1445 a_897_n16# a_729_n12# a_870_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1446 a_537_618# clk a_609_700# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7128p pd=3.42u as=0.4536p ps=1.98u
M1447 a_1641_n12# cin_in gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1448 a_345_408# b2_in gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1449 a_1765_70# a_1729_n12# vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.4536p pd=1.98u as=0.5832p ps=3.06u
M1450 a_1105_618# a_1053_614# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1451 a_1409_280# a_1373_198# vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.4536p pd=1.98u as=0.5832p ps=3.06u
M1452 a_537_618# a_358_644# a_609_621# gnd CMOSN w=0.36u l=0.18u
+  ad=0.5022p pd=3.06u as=0.2268p ps=1.62u
M1453 a_1817_694# a_1729_618# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1454 a_537_408# clk a_521_408# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1455 a_33_408# clk a_141_411# gnd CMOSN w=0.36u l=0.18u
+  ad=0.5022p pd=3.06u as=0.2268p ps=1.62u
M1456 a_1549_70# sum0 vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.4536p pd=1.98u as=0.5832p ps=3.06u
M1457 vdd a_878_14# a_870_484# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1458 a_729_408# a_677_484# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1459 a_361_408# clk a_345_484# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1460 a_1153_198# a_949_n12# a_1153_274# vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.134p ps=3.06u
M1461 a_1654_14# clk gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1462 a_1221_194# a_949_n12# a_1205_194# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.134p ps=3.06u
M1463 a_209_408# clk a_193_408# gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.567p ps=2.16u
M1464 a_193_618# a_105_618# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=2.16u as=0.729p ps=3.42u
M1465 vdd a_878_14# a_870_64# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1466 a_1461_64# a_1373_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=3.06u as=1.458p ps=5.22u
M1467 sum1 a_1477_198# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.782p pd=5.58u as=1.458p ps=5.22u
M1468 a_1373_618# a_1301_618# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.891p pd=3.78u as=0.729p ps=3.42u
M1469 a_469_n9# a_433_n12# gnd gnd CMOSN w=0.36u l=0.18u
+  ad=0.2268p pd=1.62u as=0.405p ps=2.7u
C0 vdd a_209_n12# 0.29614f
C1 vdd a_1153_n12# 0.25651f
C2 vdd cout 0.32293f
C3 a_677_274# a_729_198# 0.05344f
C4 a_897_194# a_817_n12# 0.01295f
C5 a_193_198# gnd 0
C6 vdd a_765_694# 0
C7 a_765_198# a_573_198# 0.10539f
C8 a_30_224# a_105_198# 0.01934f
C9 a_1373_618# vdd 0.3138f
C10 vdd a_609_490# 0
C11 a_1053_408# gnd 0.28172f
C12 sum2 a_1601_408# 0.05338f
C13 a_949_n12# a_1221_194# 0.05154f
C14 a_1601_198# gnd 0.03509f
C15 a_1153_198# a_1221_194# 0.06257f
C16 vdd a_281_70# 0
C17 a_765_198# a_765_274# 0
C18 gnd a_817_198# 0.37782f
C19 a_870_484# a_913_484# 0
C20 a_30_14# a_209_n12# 0.28297f
C21 vdd a_1221_404# 0.20651f
C22 a_1549_201# gnd 0
C23 a_1765_621# gnd 0
C24 a_765_408# gnd 0.11072f
C25 gnd a_1001_614# 0.06376f
C26 a_897_404# gnd 0.07746f
C27 vdd a_765_618# 0.24844f
C28 sum3 gnd 0.20995f
C29 clk a_878_14# 0.03629f
C30 gnd a_193_408# 0
C31 vdd a_358_224# 0.2438f
C32 clk a_433_198# 0.17219f
C33 vdd a_521_694# 0
C34 vdd a_433_n12# 0.3138f
C35 a_817_408# a_729_198# 0.00847f
C36 a_729_408# a_817_198# 0.00847f
C37 a_573_618# clk 0.01f
C38 clk a_537_n12# 0.06284f
C39 clk a_361_408# 0.08791f
C40 vdd a_1657_n12# 0.31504f
C41 a_729_408# a_765_408# 0.0183f
C42 vdd a_1285_64# 0
C43 vdd a_1833_618# 0.29635f
C44 a_729_408# a_1001_614# 0.02613f
C45 vdd a_105_408# 0.3138f
C46 clk a_1298_14# 0.66272f
C47 vdd a_361_198# 0.31504f
C48 gnd a_1285_n12# 0
C49 vdd a_1905_70# 0
C50 vdd a_1285_484# 0
C51 a_33_198# a_30_224# 0.30705f
C52 a_1298_224# a_1477_198# 0.28297f
C53 a_537_618# a_573_618# 0.13783f
C54 vdd a_33_n12# 0.31504f
C55 vdd sum1 0.32293f
C56 clk a_1298_434# 0.66272f
C57 vdd a_1298_644# 0.2438f
C58 a_433_408# gnd 0.19668f
C59 vdd a_1549_700# 0
C60 gnd a_1461_618# 0
C61 vdd a_1001_404# 0.15375f
C62 a_817_618# vdd 0.55799f
C63 clk a_1001_198# 0.00876f
C64 a_1301_618# gnd 0.13446f
C65 gnd a_677_n16# 0
C66 gnd a_881_614# 0
C67 a_105_n12# gnd 0.19668f
C68 vdd a_573_198# 0.39164f
C69 a_817_n12# a_729_n12# 0.43759f
C70 a_358_644# a_361_618# 0.30705f
C71 a_765_n12# a_765_64# 0
C72 a_30_14# a_33_n12# 0.30705f
C73 vdd a_209_618# 0.29614f
C74 clk a_345_64# 0
C75 vdd a_609_280# 0
C76 vdd a_765_274# 0
C77 a_245_n12# gnd 0.27553f
C78 a_881_404# a_817_n12# 0.0032f
C79 vdd a_1729_618# 0.3138f
C80 clk a_17_484# 0
C81 a_870_64# a_729_n12# 0.0111f
C82 a_729_618# a_245_618# 0.01033f
C83 a_765_198# a_729_198# 0.0183f
C84 a_949_194# a_817_198# 0.00273f
C85 vdd a_1153_694# 0
C86 a1_in gnd 0.06221f
C87 a_209_198# a_30_224# 0.28297f
C88 a_358_224# a_537_198# 0.28297f
C89 a_677_484# a_245_408# 0.05805f
C90 a_949_404# a_817_198# 0.01295f
C91 a_878_14# a_1221_n16# 0.05154f
C92 vdd a_817_n12# 0.95654f
C93 a_1105_618# gnd 0.10011f
C94 a_677_64# a_245_n12# 0.05805f
C95 a_817_408# clk 0.00876f
C96 a_1477_198# gnd 0.13443f
C97 a_1477_618# clk 0.06284f
C98 gnd a_469_n9# 0
C99 vdd a_1601_408# 0.05419f
C100 a_245_198# a_573_198# 0.00309f
C101 a_897_404# a_949_404# 0
C102 a_521_64# vdd 0
C103 gnd a_245_618# 0.27553f
C104 a_573_n12# clk 0.01f
C105 a_817_408# a_965_484# 0.02854f
C106 a_1205_n16# a_878_14# 0
C107 a_1153_618# a_1194_694# 0.00504f
C108 vdd a_870_64# 0.06941f
C109 vdd a_30_224# 0.2438f
C110 a_1153_274# a_1153_198# 0
C111 a_33_408# a_30_434# 0.30705f
C112 a_33_408# gnd 0.13446f
C113 vdd a_949_n12# 0.26713f
C114 a_105_198# clk 0.17219f
C115 vdd a_1729_n12# 0.3138f
C116 vdd a_245_408# 0.56955f
C117 vdd a_1153_198# 0.25651f
C118 vdd a_33_618# 0.31504f
C119 a_1833_n12# clk 0.06284f
C120 a_817_618# a_1017_694# 0.02854f
C121 a_881_n16# a_878_14# 0.00632f
C122 a_209_n12# gnd 0.13443f
C123 clk a_17_694# 0
C124 a_1153_408# a_1221_404# 0.06257f
C125 vdd a_1601_618# 0.05419f
C126 a_1153_n12# gnd 0.08454f
C127 a_1298_224# sum1 0.01063f
C128 a_729_n12# a_729_198# 0.00847f
C129 a_1641_694# clk 0
C130 a_1461_64# a_1298_14# 0
C131 vdd a_1461_484# 0
C132 cout gnd 0.20995f
C133 a_609_411# gnd 0
C134 a_433_n12# a_361_n12# 0.11392f
C135 a_729_618# a_765_618# 0.0183f
C136 clk sum2 0.01f
C137 a_521_198# gnd 0
C138 cout a_1957_618# 0.05338f
C139 a_949_614# a_729_198# 0.02613f
C140 a_897_404# a_817_198# 0.0111f
C141 a_1373_618# gnd 0.19668f
C142 a_573_618# a_677_694# 0.08583f
C143 vdd a_361_618# 0.31504f
C144 a_537_198# a_573_198# 0.13783f
C145 vdd a_1373_408# 0.3138f
C146 clk a_1477_408# 0.06284f
C147 a_1221_404# gnd 0.12155f
C148 a_358_14# a_433_n12# 0.01934f
C149 a_870_694# a_817_n12# 0.01017f
C150 a_1194_274# a_817_198# 0.00627f
C151 a_765_618# gnd 0.11072f
C152 a_870_484# a_817_n12# 0.02854f
C153 a_245_198# a_30_224# 0.01063f
C154 vdd b1_in 0.09989f
C155 a_817_408# a_817_484# 0
C156 a_1194_484# a_1221_404# 0
C157 vdd a_729_198# 0.64203f
C158 a_345_694# vdd 0
C159 a_358_224# gnd 0.40594f
C160 a_1153_n12# a_1194_64# 0.00504f
C161 a_358_644# clk 0.66272f
C162 gnd a_433_n12# 0.19668f
C163 vdd a0_in 0.09989f
C164 a_33_198# clk 0.08791f
C165 a_913_694# a_817_198# 0.01017f
C166 vdd a_209_408# 0.29614f
C167 a_1641_64# clk 0
C168 a_817_408# a_965_694# 0.01017f
C169 a_30_644# a_193_694# 0
C170 a_1654_644# cout 0.01063f
C171 a_1657_n12# gnd 0.13446f
C172 a_817_408# a_878_14# 0.00847f
C173 a_817_618# a_729_618# 1.07291f
C174 a_30_434# a_105_408# 0.01934f
C175 a_1833_618# gnd 0.13443f
C176 a_105_408# gnd 0.19668f
C177 a_345_408# gnd 0
C178 a_361_198# gnd 0.13446f
C179 a_281_201# gnd 0
C180 a_1205_614# gnd 0
C181 a_358_644# a_537_618# 0.28297f
C182 a_897_614# a_729_n12# 0.02613f
C183 vdd a_1285_274# 0
C184 a_33_n12# gnd 0.13446f
C185 sum1 gnd 0.20995f
C186 gnd a_1298_644# 0.40594f
C187 a_573_408# a_677_484# 0.08583f
C188 a_281_621# gnd 0
C189 a_897_n16# a_817_n12# 0.00273f
C190 a_573_n12# a_537_n12# 0.13783f
C191 a_1833_n12# a_878_14# 0.13783f
C192 a_897_614# a_949_614# 0
C193 a_105_618# a_33_618# 0.11392f
C194 a_358_224# a_521_274# 0
C195 a_817_618# gnd 0.21792f
C196 a_17_618# gnd 0
C197 a_245_198# a_729_198# 0.01033f
C198 a_1001_404# gnd 0.14854f
C199 a_573_n12# a_765_n12# 0.10539f
C200 gnd a_1409_411# 0
C201 a_913_274# a_729_n12# 0.01295f
C202 vdd a_30_644# 0.2438f
C203 vdd a_537_408# 0.29635f
C204 a_897_n16# a_870_64# 0
C205 clk a_729_n12# 0.02628f
C206 a_897_n16# a_949_n12# 0.11064f
C207 gnd a_573_198# 0.41357f
C208 a_209_618# gnd 0.13443f
C209 vdd a_573_408# 0.39164f
C210 a_913_484# a_817_198# 0.02854f
C211 a_729_408# a_1001_404# 0.07868f
C212 a_817_408# a_1001_198# 0.00437f
C213 a_209_198# clk 0.06284f
C214 a_1654_644# a_1833_618# 0.28297f
C215 a_1729_618# gnd 0.19668f
C216 a_358_434# a_537_408# 0.28297f
C217 a_1001_198# a_1205_404# 0
C218 a_1641_n12# gnd 0
C219 a_358_434# a_573_408# 0.01063f
C220 a_1298_434# sum2 0.01063f
C221 vdd a_913_274# 0.07716f
C222 a_817_n12# a_870_274# 0.02854f
C223 a_521_64# a_358_14# 0
C224 a_1729_618# a_1657_618# 0.11392f
C225 vdd clk 7.86659f
C226 gnd a_817_n12# 0.45888f
C227 a_358_644# a_573_618# 0.01063f
C228 vdd a_965_484# 0.07716f
C229 gnd a_1601_408# 0.03509f
C230 a_1298_434# a_1477_408# 0.28297f
C231 a_1373_408# a_1301_408# 0.11392f
C232 a_358_434# clk 0.66272f
C233 a_1657_n12# a_1654_14# 0.30705f
C234 a_30_224# gnd 0.40594f
C235 a_1409_280# vdd 0
C236 vdd a_1153_618# 0.25651f
C237 a_949_n12# gnd 0.28172f
C238 vdd a_537_618# 0.29635f
C239 a_1729_n12# gnd 0.19668f
C240 a_30_434# a_245_408# 0.01063f
C241 a_245_408# gnd 0.27553f
C242 gnd a_1153_198# 0.08454f
C243 a_729_408# a_817_n12# 0.00847f
C244 vdd a_17_64# 0
C245 a_33_618# gnd 0.13446f
C246 vdd b3_in 0.09989f
C247 a_30_14# clk 0.66272f
C248 a_1654_644# a_1729_618# 0.01934f
C249 a_1601_618# gnd 0.03509f
C250 gnd a_881_194# 0
C251 vdd a_193_274# 0
C252 a_30_644# a_105_618# 0.01934f
C253 vdd a_765_64# 0
C254 a_1194_64# a_817_n12# 0.00627f
C255 vdd a_141_70# 0
C256 a_245_198# clk 1.54299f
C257 vdd a_1905_700# 0
C258 a_1477_n12# clk 0.06284f
C259 a_878_14# a_729_n12# 0.00847f
C260 a_729_408# a_245_408# 0.01033f
C261 a_1153_618# a_1221_614# 0.06257f
C262 gnd a_361_618# 0.13446f
C263 a_878_14# a_881_404# 0.00632f
C264 a_1373_408# gnd 0.19668f
C265 a_949_404# a_1001_404# 0
C266 vdd a_817_694# 0
C267 vdd a_817_484# 0
C268 a_765_n12# a_729_n12# 0.0183f
C269 vdd a_765_484# 0
C270 a_521_618# gnd 0
C271 a_1205_194# gnd 0
C272 b1_in gnd 0.06221f
C273 gnd a_729_198# 0.32065f
C274 a_1053_408# a_1205_614# 0
C275 a_677_194# a_573_198# 0.00322f
C276 vdd a_965_694# 0.07716f
C277 vdd a_469_280# 0
C278 a0_in gnd 0.06221f
C279 a_30_434# a_209_408# 0.28297f
C280 a_1601_198# sum1 0.05338f
C281 vdd a_1549_490# 0
C282 a_1373_198# clk 0.17219f
C283 a_209_408# gnd 0.13443f
C284 a_1817_618# gnd 0
C285 vdd a_878_14# 0.90895f
C286 a_105_618# clk 0.17219f
C287 gnd a_281_411# 0
C288 vdd a_433_198# 0.3138f
C289 a_1053_408# a_1001_404# 0.11064f
C290 a_1373_618# a_1301_618# 0.11392f
C291 a_817_618# a_1053_408# 0.00437f
C292 clk a_537_198# 0.06284f
C293 a_209_n12# a_245_n12# 0.14613f
C294 vdd a_573_618# 0.39164f
C295 vdd a_537_n12# 0.29635f
C296 a_193_n12# gnd 0
C297 a_1298_224# clk 0.66272f
C298 a_729_408# a_729_198# 0.00847f
C299 sum3 a_1298_644# 0.01063f
C300 vdd a_1221_n16# 0.20651f
C301 vdd a_361_408# 0.31504f
C302 a_817_64# a_817_n12# 0
C303 clk a_1301_n12# 0.08791f
C304 vdd a_765_n12# 0.24844f
C305 vdd a_1549_70# 0
C306 vdd a_1298_14# 0.2438f
C307 a_817_618# a_1001_614# 0.00338f
C308 vdd a_1765_700# 0
C309 clk a_1373_n12# 0.17219f
C310 a_1461_64# vdd 0
C311 vdd a_281_280# 0
C312 a_1461_694# a_1298_644# 0
C313 sum0 clk 0.01f
C314 a_17_198# gnd 0
C315 a_358_434# a_361_408# 0.30705f
C316 sum2 a_1477_408# 0.13425f
C317 gnd a_1409_n9# 0
C318 a_33_198# a_105_198# 0.11392f
C319 vdd a_1298_434# 0.2438f
C320 a_1654_14# a_1729_n12# 0.01934f
C321 a_30_644# gnd 0.40594f
C322 clk a_1301_408# 0.08791f
C323 a_537_408# gnd 0.13443f
C324 clk a_361_n12# 0.08791f
C325 gnd a_1549_621# 0
C326 vdd a_1001_198# 0.26713f
C327 a_1053_614# vdd 0.15375f
C328 a_573_408# gnd 0.41357f
C329 vdd a_677_694# 0.18781f
C330 gnd a_897_614# 0.07746f
C331 a_677_404# gnd 0
C332 gnd a_17_408# 0
C333 clk a_345_274# 0
C334 a_878_14# a_870_694# 0.0105f
C335 vdd a_677_274# 0.18781f
C336 a_870_484# a_878_14# 0.02613f
C337 a_817_n12# a_817_198# 0.00847f
C338 a_1301_618# a_1298_644# 0.30705f
C339 vdd a_345_64# 0
C340 a_433_618# a_361_618# 0.11392f
C341 vdd a_141_700# 0
C342 a_817_408# a_729_n12# 0.00847f
C343 a_105_n12# a_33_n12# 0.11392f
C344 clk a_358_14# 0.66272f
C345 a_913_274# a_870_274# 0
C346 a_1477_n12# a_1298_14# 0.28297f
C347 a_965_694# a_1017_694# 0
C348 a_17_n12# gnd 0
C349 vdd a_817_274# 0
C350 a_573_n12# a_729_n12# 0.00999f
C351 a_729_408# a_573_408# 0.00999f
C352 a_897_404# a_817_n12# 0.01295f
C353 a_817_408# a_949_614# 0.0111f
C354 vdd a_17_484# 0
C355 clk a_30_434# 0.66272f
C356 clk gnd 3.32844f
C357 a_949_194# a_729_198# 0.07868f
C358 a_949_n12# a_817_198# 0.00437f
C359 a_765_618# a_245_618# 0.05731f
C360 a_817_198# a_1153_198# 0.07256f
C361 vdd a_1194_694# 0.06721f
C362 clk a_1285_694# 0
C363 a_765_408# a_245_408# 0.05731f
C364 a_897_194# a_729_n12# 0.02613f
C365 a_949_404# a_729_198# 0.02613f
C366 clk a_1657_618# 0.08791f
C367 a_817_408# vdd 0.65976f
C368 a_1477_618# vdd 0.29635f
C369 a_1153_618# gnd 0.08454f
C370 a_537_618# gnd 0.13443f
C371 a_1601_618# sum3 0.05338f
C372 a_729_408# clk 0.00876f
C373 gnd a_521_n12# 0
C374 a_245_198# a_677_274# 0.05805f
C375 a_573_n12# vdd 0.39164f
C376 gnd b3_in 0.06221f
C377 a_729_408# a_965_484# 0.0111f
C378 a_949_n12# a_1194_274# 0.00494f
C379 a_1477_198# sum1 0.13425f
C380 a_765_618# a_765_694# 0
C381 a_1221_614# a_1194_694# 0
C382 a_1194_274# a_1153_198# 0.00504f
C383 vdd a_1153_64# 0
C384 vdd a_105_198# 0.3138f
C385 a_33_408# a_105_408# 0.11392f
C386 a_1301_n12# a_1298_14# 0.30705f
C387 vdd a_1833_n12# 0.29635f
C388 vdd a_17_694# 0
C389 vdd a_1221_194# 0.20651f
C390 a_817_618# a_1105_618# 0.19546f
C391 a_1053_614# a_1017_694# 0
C392 clk a_1301_198# 0.08791f
C393 a_881_614# a_817_n12# 0.0032f
C394 vdd a_1641_694# 0
C395 a_1298_14# a_1373_n12# 0.01934f
C396 a_817_198# a_729_198# 0.65202f
C397 a_1833_618# cout 0.13425f
C398 a_1654_644# clk 0.66272f
C399 vdd sum2 0.32293f
C400 sum0 a_1298_14# 0.01063f
C401 a_1461_408# gnd 0
C402 a_573_618# a_729_618# 0.00999f
C403 vdd b2_in 0.09989f
C404 a_209_618# a_245_618# 0.14613f
C405 a_1298_434# a_1301_408# 0.30705f
C406 vdd a_1477_408# 0.29635f
C407 a_1373_618# a_1298_644# 0.01934f
C408 a_878_14# a_870_274# 0.02613f
C409 a_358_14# a_537_n12# 0.28297f
C410 a_878_14# gnd 0.82603f
C411 a_433_198# gnd 0.19668f
C412 a_949_194# a_913_274# 0
C413 a_358_644# vdd 0.2438f
C414 a_361_198# a_358_224# 0.30705f
C415 a_433_618# clk 0.17219f
C416 vdd a_33_198# 0.31504f
C417 a_573_618# gnd 0.41357f
C418 gnd a_537_n12# 0.13443f
C419 vdd a_765_198# 0.24844f
C420 vdd a_1641_64# 0
C421 a_17_274# clk 0
C422 vdd a_141_490# 0
C423 a_913_694# a_729_198# 0.00338f
C424 a_1221_n16# gnd 0.12155f
C425 gnd a_361_408# 0.13446f
C426 a_1654_14# clk 0.66272f
C427 a_729_408# a_965_694# 0.00338f
C428 a_1001_198# a_1153_408# 0.10663f
C429 a_765_n12# gnd 0.11072f
C430 a_817_618# a_765_618# 0.48044f
C431 a_729_408# a_878_14# 0.00847f
C432 a_1053_614# a_729_618# 0.07868f
C433 a_1298_14# gnd 0.40594f
C434 a_469_411# gnd 0
C435 a_345_198# gnd 0
C436 a_677_694# a_729_618# 0.05344f
C437 a_1285_618# gnd 0
C438 a_897_614# a_817_198# 0.0111f
C439 a_1205_n16# gnd 0
C440 a_1298_434# gnd 0.40594f
C441 a_878_14# a_1194_64# 0.00494f
C442 a_573_408# a_765_408# 0.10539f
C443 a_345_618# gnd 0
C444 a_1153_n12# a_817_n12# 0.07256f
C445 a_881_n16# gnd 0
C446 a_358_224# a_573_198# 0.01063f
C447 a_1001_198# gnd 0.28172f
C448 a_1053_614# gnd 0.14854f
C449 a_677_694# gnd 0.10501f
C450 a_1221_n16# a_1194_64# 0
C451 a_913_274# a_817_198# 0.02854f
C452 a_765_198# a_245_198# 0.05731f
C453 a_1053_408# clk 0.00876f
C454 a_1194_484# a_1001_198# 0.00494f
C455 vdd a_193_694# 0
C456 vdd a_729_n12# 0.78391f
C457 vdd a_469_490# 0
C458 clk a_817_198# 0.01752f
C459 gnd a_677_274# 0.10501f
C460 vdd a_677_484# 0.18781f
C461 cin_in vdd 0.09989f
C462 a_913_484# a_729_198# 0.0111f
C463 vdd a_209_198# 0.29614f
C464 a_817_408# a_1153_408# 0.07256f
C465 clk sum3 0.01f
C466 a_1053_408# a_1153_618# 0.10663f
C467 a_1765_n9# gnd 0
C468 vdd a_1153_274# 0
C469 a_141_621# gnd 0
C470 a_573_618# a_677_614# 0.00322f
C471 a_573_n12# a_358_14# 0.01063f
C472 a_1654_14# a_878_14# 0.01063f
C473 a_1477_618# gnd 0.13443f
C474 a_817_408# gnd 0.29787f
C475 a_1461_198# gnd 0
C476 gnd a_1205_404# 0
C477 a_573_n12# gnd 0.41357f
C478 a_817_408# a_1194_484# 0.00627f
C479 vdd a_358_434# 0.2438f
C480 a_817_618# a_1153_694# 0.00628f
C481 a_209_198# a_245_198# 0.14613f
C482 a_433_408# clk 0.17219f
C483 a_1657_n12# a_1729_n12# 0.11392f
C484 a_105_198# gnd 0.19668f
C485 a_870_694# a_729_n12# 0.00338f
C486 vdd a3_in 0.09989f
C487 vdd a_1221_614# 0.20651f
C488 a_1833_n12# gnd 0.13443f
C489 a_870_484# a_729_n12# 0.0111f
C490 vdd a_30_14# 0.2438f
C491 gnd a_1221_194# 0.12155f
C492 a_1301_618# clk 0.08791f
C493 a_817_408# a_1153_484# 0.00628f
C494 a_817_408# a_729_408# 0.86646f
C495 a_105_n12# clk 0.17219f
C496 gnd a_897_194# 0.07746f
C497 sum2 gnd 0.20995f
C498 a_765_408# a_765_484# 0
C499 vdd a_245_198# 0.56955f
C500 a_30_644# a_245_618# 0.01063f
C501 vdd a_1477_n12# 0.29635f
C502 a_573_n12# a_677_64# 0.08583f
C503 vdd a_193_64# 0
C504 a_878_14# a_817_198# 0.00847f
C505 a_949_194# a_1001_198# 0.11064f
C506 a_245_n12# clk 1.54299f
C507 gnd b2_in 0.06221f
C508 gnd a_1905_n9# 0
C509 a_1477_408# gnd 0.13443f
C510 vdd a_870_694# 0.06941f
C511 vdd a_870_484# 0.06941f
C512 a_897_n16# a_729_n12# 0.07868f
C513 a_609_621# gnd 0
C514 a_1285_198# gnd 0
C515 a_358_644# gnd 0.40594f
C516 a_913_484# a_965_484# 0
C517 a_30_14# a_193_64# 0
C518 vdd a_1017_694# 0.07716f
C519 a_1373_198# vdd 0.3138f
C520 a_33_198# gnd 0.13446f
C521 a_765_198# gnd 0.11072f
C522 a_1105_618# clk 0.00876f
C523 a_1905_621# gnd 0
C524 a_1477_198# clk 0.06284f
C525 vdd a_105_618# 0.3138f
C526 a_913_694# a_965_694# 0
C527 clk a_245_618# 1.54299f
C528 vdd a_537_198# 0.29635f
C529 gnd a_609_201# 0
C530 a_1298_224# vdd 0.2438f
C531 a_1001_198# a_817_198# 0.57785f
C532 clk a_33_408# 0.08791f
C533 vdd a_281_490# 0
C534 a_281_n9# gnd 0
C535 a_870_64# a_817_n12# 0.02854f
C536 vdd a_1301_n12# 0.31504f
C537 clk a_345_484# 0
C538 a_949_n12# a_817_n12# 0.79228f
C539 a_209_n12# clk 0.06284f
C540 vdd a_897_n16# 0.15375f
C541 vdd a_1601_n12# 0.05419f
C542 vdd a_1373_n12# 0.3138f
C543 vdd a_1817_694# 0
C544 a_1053_614# a_1001_614# 0
C545 sum0 vdd 0.32293f
C546 a_573_198# a_729_198# 0.00999f
C547 clk cout 0.01f
C548 a_878_14# a_881_614# 0.00632f
C549 a_881_194# a_817_n12# 0.0032f
C550 a_433_408# a_361_408# 0.11392f
C551 a_141_201# gnd 0
C552 vdd a_609_700# 0
C553 gnd a_1461_n12# 0
C554 a_817_408# a_949_404# 0.00338f
C555 a_729_n12# a_870_274# 0.0111f
C556 a_817_198# a_817_274# 0
C557 vdd a_1301_408# 0.31504f
C558 a_1373_618# clk 0.17219f
C559 a_1654_14# a_1833_n12# 0.28297f
C560 a_949_n12# a_1153_198# 0.10663f
C561 gnd a_729_n12# 0.41155f
C562 vdd a_361_n12# 0.31504f
C563 gnd a_1641_618# 0
C564 vdd a_1153_408# 0.25651f
C565 a_949_194# a_897_194# 0
C566 a_1053_408# a_1194_694# 0.00494f
C567 a_677_484# gnd 0.10501f
C568 cin_in gnd 0.06221f
C569 a_881_404# gnd 0
C570 vdd a_729_618# 0.39078f
C571 gnd a_949_614# 0.06376f
C572 a_209_198# gnd 0.13443f
C573 gnd a_141_411# 0
C574 vdd a_345_274# 0
C575 a_817_408# a_1053_408# 0.36341f
C576 clk a_358_224# 0.66272f
C577 vdd a_469_700# 0
C578 vdd a_358_14# 0.2438f
C579 a_817_n12# a_729_198# 0.00847f
C580 a_817_408# a_817_198# 0.00847f
C581 a_729_408# a_729_n12# 0.00847f
C582 a_765_n12# a_245_n12# 0.05731f
C583 clk a_433_n12# 0.17219f
C584 a_141_n9# gnd 0
C585 vdd a_870_274# 0.06941f
C586 sum0 a_1477_n12# 0.13425f
C587 a_677_64# a_729_n12# 0.05344f
C588 a_729_408# a_677_484# 0.05344f
C589 a_817_408# a_765_408# 0.48044f
C590 a_817_408# a_1001_614# 0.01295f
C591 vdd a_30_434# 0.2438f
C592 a_1657_n12# clk 0.08791f
C593 a_1477_618# sum3 0.13425f
C594 vdd gnd 0.19127f
C595 clk a_1285_64# 0
C596 clk a_1833_618# 0.06284f
C597 clk a_105_408# 0.17219f
C598 a_1205_194# a_949_n12# 0
C599 a_30_644# a_209_618# 0.28297f
C600 a_358_644# a_433_618# 0.01934f
C601 clk a_361_198# 0.08791f
C602 vdd a_1957_618# 0.05419f
C603 vdd a_1817_64# 0
C604 vdd a_1194_484# 0.06721f
C605 a_1298_224# a_1373_198# 0.01934f
C606 vdd a_1461_274# 0
C607 clk a_1285_484# 0
C608 vdd a_1285_694# 0
C609 clk sum1 0.01f
C610 a_33_n12# clk 0.08791f
C611 clk a_1298_644# 0.66272f
C612 a_573_618# a_245_618# 0.00309f
C613 a_209_408# a_245_408# 0.14613f
C614 a_897_194# a_817_198# 0.00338f
C615 vdd a_1657_618# 0.31504f
C616 a_358_434# gnd 0.40594f
C617 gnd a_1409_621# 0
C618 vdd a_1765_70# 0
C619 a_729_408# vdd 0.50014f
C620 a_1409_700# vdd 0
C621 vdd a_1153_484# 0
C622 a_1153_n12# a_878_14# 0.10663f
C623 gnd a3_in 0.06221f
C624 a_1221_614# gnd 0.12155f
C625 gnd a_609_n9# 0
C626 a_30_14# gnd 0.40594f
C627 a_677_64# vdd 0.18781f
C628 a_965_484# a_1001_404# 0
C629 vdd a_521_274# 0
C630 vdd a_1194_64# 0.06721f
C631 a_1153_n12# a_1221_n16# 0.06257f
C632 a_1194_274# a_1221_194# 0
C633 clk a_573_198# 0.01f
C634 a_1301_n12# a_1373_n12# 0.11392f
C635 vdd a_1301_198# 0.31504f
C636 a_209_618# clk 0.06284f
C637 a_245_198# gnd 0.27553f
C638 a_1477_n12# gnd 0.13443f
C639 a_1053_614# a_1105_618# 0.11064f
C640 a_817_618# a_1153_618# 0.07256f
C641 a_897_614# a_817_n12# 0.01295f
C642 vdd a_1654_644# 0.2438f
C643 a_1017_694# a_729_618# 0.0111f
C644 sum0 a_1601_n12# 0.05338f
C645 a_1729_618# clk 0.17219f
C646 a_573_n12# a_677_n16# 0.00322f
C647 a_765_198# a_817_198# 0.48044f
C648 a_30_644# a_33_618# 0.30705f
C649 a_677_694# a_245_618# 0.05805f
C650 a_1549_411# gnd 0
C651 a_573_618# a_765_618# 0.10539f
C652 a_573_408# a_245_408# 0.00309f
C653 a_358_224# a_433_198# 0.01934f
C654 vdd a_1409_490# 0
C655 clk a_817_n12# 0.02628f
C656 a_573_n12# a_245_n12# 0.00309f
C657 a_1373_198# gnd 0.19668f
C658 a_105_618# gnd 0.19668f
C659 a_469_70# vdd 0
C660 a_817_618# a_817_694# 0
C661 a_433_618# vdd 0.3138f
C662 a_537_198# gnd 0.13443f
C663 a_361_198# a_433_198# 0.11392f
C664 a_1153_618# a_1153_694# 0
C665 vdd a_17_274# 0
C666 vdd a_817_64# 0
C667 vdd a_949_194# 0.15375f
C668 a_1298_224# gnd 0.40594f
C669 a_30_224# clk 0.66272f
C670 vdd a2_in 0.09989f
C671 vdd a_1654_14# 0.2438f
C672 vdd a_193_484# 0
C673 a_1301_n12# gnd 0.13446f
C674 a_949_n12# clk 0.00876f
C675 a_729_408# a_1017_694# 0.00273f
C676 a_1729_n12# clk 0.17219f
C677 vdd b0_in 0.09989f
C678 clk a_245_408# 1.54299f
C679 a_1001_198# a_1221_404# 0.05154f
C680 clk a_33_618# 0.08791f
C681 a_1298_224# a_1461_274# 0
C682 a_897_n16# gnd 0.16224f
C683 a_729_n12# a_817_198# 0.00847f
C684 a_1601_n12# gnd 0.03509f
C685 a_1373_n12# gnd 0.19668f
C686 sum0 gnd 0.20995f
C687 a_521_408# gnd 0
C688 a_469_201# gnd 0
C689 a_358_14# a_361_n12# 0.30705f
C690 a_949_614# a_817_198# 0.01295f
C691 a_897_404# a_729_n12# 0.02613f
C692 gnd a_1301_408# 0.13446f
C693 a_1373_198# a_1301_198# 0.11392f
C694 gnd a_361_n12# 0.13446f
C695 a_1105_618# a_1641_694# 0.00628f
C696 a_949_614# a_1001_614# 0
C697 clk a_361_618# 0.08791f
C698 a_1153_408# gnd 0.08454f
C699 clk a_1373_408# 0.17219f
C700 vdd a_1053_408# 0.26713f
C701 a_193_274# a_30_224# 0
C702 a_1153_274# a_817_198# 0.00628f
C703 a_913_274# a_729_198# 0.0111f
C704 a_1298_224# a_1301_198# 0.30705f
C705 a_729_618# gnd 0.14659f
C706 vdd a_1601_198# 0.05419f
C707 a_1194_484# a_1153_408# 0.00504f
C708 vdd a_817_198# 0.80815f
C709 a_281_700# vdd 0
C710 a_1153_n12# a_1153_64# 0
C711 clk a_729_198# 0.01752f
C712 a_345_694# clk 0
C713 gnd a_358_14# 0.40594f
C714 vdd a_765_408# 0.24844f
C715 a_913_694# a_729_n12# 0.00273f
C716 a_965_484# a_729_198# 0.01295f
C717 clk a_209_408# 0.06284f
C718 vdd sum3 0.32293f
C719 a_817_618# a_1053_614# 0.00273f
C720 a_1153_484# a_1153_408# 0
C721 a_878_14# a_817_n12# 0.01284f
C722 a_1654_644# a_1817_694# 0
C723 a_30_434# gnd 0.40594f
C724 a_1053_408# a_1221_614# 0.05154f
C725 a_1817_n12# gnd 0
C726 a_1957_618# gnd 0.03509f
C727 a_537_408# a_573_408# 0.13783f
C728 vdd a_1461_694# 0
C729 vdd a_1194_274# 0.06721f
C730 a_878_14# a_870_64# 0.02613f
C731 clk a_1285_274# 0
C732 a_765_n12# a_817_n12# 0.48044f
C733 a_677_404# a_573_408# 0.00322f
C734 a_469_621# gnd 0
C735 a_193_618# gnd 0
C736 a_1657_618# gnd 0.13446f
C737 a_573_198# a_677_274# 0.08583f
C738 a_729_408# gnd 0.23362f
C739 vdd a_913_694# 0.07716f
C740 a_245_n12# a_729_n12# 0.01033f
C741 a_878_14# a_881_194# 0.00632f
C742 gnd a_1285_408# 0
C743 a_677_64# gnd 0.10501f
C744 a_30_644# clk 0.66272f
C745 vdd a_433_408# 0.3138f
C746 a_817_618# a_1194_694# 0.00627f
C747 a_1477_618# a_1298_644# 0.28297f
C748 a_537_408# clk 0.06284f
C749 vdd a_1301_618# 0.31504f
C750 vdd a_521_484# 0
C751 a_913_484# a_729_n12# 0.01295f
C752 gnd a_1301_198# 0.13446f
C753 vdd a_105_n12# 0.3138f
C754 clk a_573_408# 0.01f
C755 a_817_408# a_1001_404# 0.00273f
C756 a_1654_644# gnd 0.40594f
C757 a_358_434# a_433_408# 0.01934f
C758 vdd a_1549_280# 0
C759 a_965_694# a_729_198# 0.00273f
C760 a_358_434# a_521_484# 0
C761 a_1549_n9# gnd 0
C762 vdd a_1409_70# 0
C763 vdd a_245_n12# 0.56955f
C764 a_1298_434# a_1461_484# 0
C765 a_878_14# a_729_198# 0.00847f
C766 a_1654_644# a_1657_618# 0.30705f
C767 a_30_14# a_105_n12# 0.01934f
C768 a_358_644# a_521_694# 0
C769 vdd a_913_484# 0.07716f
C770 vdd a1_in 0.09989f
C771 a_1298_434# a_1373_408# 0.01934f
C772 a_677_614# gnd 0
C773 a_1409_201# gnd 0
C774 a_913_694# a_870_694# 0
C775 a_433_618# gnd 0.19668f
C776 a_30_14# a_245_n12# 0.01063f
C777 vdd a_1105_618# 0.24093f
C778 a_1477_198# vdd 0.29635f
C779 a_949_194# gnd 0.14854f
C780 a_30_434# a_193_484# 0
C781 a2_in gnd 0.06221f
C782 a_1654_14# gnd 0.40594f
C783 a_537_618# clk 0.06284f
C784 a_817_408# a_817_n12# 0.00847f
C785 vdd a_245_618# 0.56955f
C786 gnd b0_in 0.06221f
C787 a_17_64# clk 0
C788 a_1654_14# a_1817_64# 0
C789 gnd a_677_194# 0
C790 a_949_404# gnd 0.06376f
C791 vdd a_33_408# 0.31504f
C792 a_345_n12# gnd 0
C793 vdd a_141_280# 0
C794 vdd a_609_70# 0
C795 vdd a_345_484# 0
C796 a_1153_64# a_817_n12# 0.00628f
C797 a_1833_n12# 0 1.58862f
C798 a_1729_n12# 0 1.72015f
C799 a_1654_14# 0 3.44575f
C800 a_1601_n12# 0 0.17844f
C801 a_1657_n12# 0 1.96326f
C802 cin_in 0 0.33215f
C803 sum0 0 1.38856f
C804 a_1477_n12# 0 1.58862f
C805 a_1373_n12# 0 1.72015f
C806 a_1298_14# 0 3.44575f
C807 a_1194_64# 0 0.57593f
C808 a_870_64# 0 0.15904f
C809 a_1301_n12# 0 1.96326f
C810 a_1221_n16# 0 0.86495f
C811 a_1153_n12# 0 1.24106f
C812 a_897_n16# 0 0.58429f
C813 a_765_n12# 0 1.04329f
C814 a_677_64# 0 0.5746f
C815 a_573_n12# 0 4.01868f
C816 a_537_n12# 0 1.58862f
C817 a_433_n12# 0 1.72015f
C818 a_358_14# 0 3.44575f
C819 a_361_n12# 0 1.96326f
C820 b0_in 0 0.33215f
C821 a_245_n12# 0 5.79996f
C822 a_209_n12# 0 1.56315f
C823 a_105_n12# 0 1.72015f
C824 a_30_14# 0 3.44575f
C825 a_33_n12# 0 1.96326f
C826 a0_in 0 0.33215f
C827 a_1601_198# 0 0.17844f
C828 sum1 0 1.38856f
C829 a_897_194# 0 0.1668f
C830 a_1477_198# 0 1.58862f
C831 a_1373_198# 0 1.72015f
C832 a_1298_224# 0 3.44575f
C833 a_1194_274# 0 0.57593f
C834 a_913_274# 0 0.1668f
C835 a_870_274# 0 0.15904f
C836 a_1301_198# 0 1.96326f
C837 a_1221_194# 0 0.86495f
C838 a_1153_198# 0 1.24106f
C839 a_949_n12# 0 4.22272f
C840 a_949_194# 0 0.58817f
C841 a_765_198# 0 1.04329f
C842 a_677_274# 0 0.5746f
C843 a_573_198# 0 4.01868f
C844 a_537_198# 0 1.58862f
C845 a_433_198# 0 1.72015f
C846 a_358_224# 0 3.44575f
C847 a_361_198# 0 1.96326f
C848 b1_in 0 0.33215f
C849 a_245_198# 0 5.79996f
C850 a_209_198# 0 1.56315f
C851 a_105_198# 0 1.72015f
C852 a_30_224# 0 3.44575f
C853 a_33_198# 0 1.96326f
C854 a1_in 0 0.33215f
C855 a_1601_408# 0 0.17844f
C856 sum2 0 1.38856f
C857 a_949_404# 0 0.17068f
C858 a_897_404# 0 0.1668f
C859 a_1477_408# 0 1.58862f
C860 a_1373_408# 0 1.72015f
C861 a_1298_434# 0 3.44575f
C862 a_1194_484# 0 0.57593f
C863 a_965_484# 0 0.1668f
C864 a_913_484# 0 0.1668f
C865 a_870_484# 0 0.15904f
C866 a_1301_408# 0 1.96326f
C867 a_1221_404# 0 0.86495f
C868 a_1153_408# 0 1.24106f
C869 a_1001_198# 0 4.10399f
C870 a_1001_404# 0 0.58817f
C871 a_765_408# 0 1.04329f
C872 a_677_484# 0 0.5746f
C873 a_573_408# 0 4.01868f
C874 a_537_408# 0 1.58862f
C875 a_433_408# 0 1.72015f
C876 a_358_434# 0 3.44575f
C877 a_361_408# 0 1.96326f
C878 b2_in 0 0.33215f
C879 a_245_408# 0 5.79996f
C880 a_209_408# 0 1.56315f
C881 a_105_408# 0 1.72015f
C882 a_30_434# 0 3.44575f
C883 a_33_408# 0 1.96326f
C884 a2_in 0 0.33215f
C885 a_1957_618# 0 0.17844f
C886 cout 0 1.38856f
C887 a_1833_618# 0 1.58862f
C888 a_1729_618# 0 1.72015f
C889 a_1654_644# 0 3.44575f
C890 a_1601_618# 0 0.17844f
C891 a_1657_618# 0 1.96326f
C892 sum3 0 1.38856f
C893 a_1001_614# 0 0.17068f
C894 a_949_614# 0 0.17068f
C895 a_897_614# 0 0.1668f
C896 a_1477_618# 0 1.58862f
C897 a_1373_618# 0 1.72015f
C898 a_1298_644# 0 3.44575f
C899 a_1194_694# 0 0.57593f
C900 a_1105_618# 0 4.51338f
C901 a_1017_694# 0 0.1668f
C902 a_965_694# 0 0.1668f
C903 a_913_694# 0 0.1668f
C904 a_870_694# 0 0.15904f
C905 a_1301_618# 0 1.96326f
C906 a_1221_614# 0 0.86495f
C907 a_1153_618# 0 1.24106f
C908 a_1053_408# 0 3.98287f
C909 a_1053_614# 0 0.58817f
C910 a_817_618# 0 5.3806f
C911 a_729_408# 0 5.79096f
C912 a_817_408# 0 6.97454f
C913 a_729_198# 0 8.20031f
C914 a_817_198# 0 9.50232f
C915 a_729_n12# 0 10.6206f
C916 a_817_n12# 0 12.0411f
C917 a_878_14# 0 15.7446f
C918 a_765_618# 0 1.04329f
C919 a_729_618# 0 4.10503f
C920 a_677_694# 0 0.5746f
C921 a_573_618# 0 4.01868f
C922 a_537_618# 0 1.58862f
C923 a_433_618# 0 1.72015f
C924 a_358_644# 0 3.44575f
C925 a_361_618# 0 1.96326f
C926 b3_in 0 0.33215f
C927 a_245_618# 0 5.79996f
C928 a_209_618# 0 1.56315f
C929 a_105_618# 0 1.72015f
C930 a_30_644# 0 3.44575f
C931 a_33_618# 0 1.96326f
C932 clk 0 93.8414f
C933 a3_in 0 0.33215f
C934 gnd 0 23.6858f
C935 vdd 0 0.63289p

.ends CLA4_REG_POST
