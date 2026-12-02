* Post-Layout Extracted Subcircuits from Magic (SCN6M_DEEP.09.tech27)

.subckt INV_POST in out vdd gnd
M1000 out in gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1001 out in vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
C0 gnd in 0.07068f
C1 out vdd 0.07244f
C2 out in 0.02707f
C3 out gnd 0.0573f
C4 in vdd 0.03461f
C5 out 0 0.09892f
C6 in 0 0.20607f
C7 gnd 0 0.1115f
C8 vdd 0 1.77634f

.ends INV_POST

.subckt PG_CELL_POST a b p g vdd gnd
M1000 a_119_32# g vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1001 g a_15_32# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1002 p a_81_n12# a_119_32# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1003 gnd a_81_n12# p gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1004 g a_15_32# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1005 p g gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1006 a_81_32# a vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1007 a_15_32# b a_15_n16# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1008 a_15_32# a vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1009 a_81_n12# b a_81_32# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1010 gnd b a_81_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1011 a_15_n16# a gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1012 vdd b a_15_32# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1013 a_81_n12# a gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
C0 g a_81_n12# 0.02634f
C1 a_15_32# vdd 0.17301f
C2 a_15_32# b 0.04261f
C3 gnd a 0.15344f
C4 vdd b 0.0658f
C5 gnd a_15_32# 0.11258f
C6 a a_81_n12# 0.02472f
C7 a_81_32# vdd 0
C8 a_15_n16# a_15_32# 0
C9 a g 0.04764f
C10 gnd b 0.15401f
C11 p vdd 0.02743f
C12 a_15_32# g 0.02708f
C13 a_81_n12# vdd 0.06187f
C14 a_15_n16# b 0
C15 a_81_n12# b 0.19355f
C16 a_119_32# vdd 0
C17 g vdd 0.14244f
C18 gnd p 0.0847f
C19 a_15_n16# gnd 0
C20 a_81_32# a_81_n12# 0
C21 g b 0.00714f
C22 a_15_32# a 0.03159f
C23 gnd a_81_n12# 0.22367f
C24 a_81_32# g 0
C25 p a_81_n12# 0.24957f
C26 gnd g 0.13264f
C27 a vdd 0.07161f
C28 a b 0.12891f
C29 p a_119_32# 0
C30 g p 0.05358f
C31 p 0 0.10862f
C32 a_81_n12# 0 0.69259f
C33 g 0 0.83845f
C34 a_15_32# 0 0.34378f
C35 b 0 0.77762f
C36 a 0 0.69586f
C37 gnd 0 0.49224f
C38 vdd 0 7.41922f

.ends PG_CELL_POST

.subckt SUM_CELL_POST p c s vdd gnd
M1000 s c a_53_n16# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1001 gnd c a_15_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1002 a_53_n16# p gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1003 a_15_n12# p gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1004 vdd p a_44_32# vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1005 a_44_32# c vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1006 a_15_32# p vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1007 s a_15_n12# a_44_32# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1008 a_15_n12# c a_15_32# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1009 gnd a_15_n12# s gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
C0 p vdd 0.07022f
C1 c a_15_n12# 0.11602f
C2 s a_53_n16# 0
C3 gnd s 0.08052f
C4 gnd p 0.14821f
C5 gnd a_53_n16# 0
C6 vdd a_15_32# 0
C7 a_44_32# c 0.00225f
C8 vdd a_15_n12# 0.10113f
C9 s a_15_n12# 0.03211f
C10 p a_15_n12# 0.07408f
C11 gnd a_15_n12# 0.12911f
C12 vdd a_44_32# 0.12442f
C13 a_44_32# s 0.05556f
C14 p a_44_32# 0.00225f
C15 a_15_32# a_15_n12# 0
C16 vdd c 0.06537f
C17 s c 0.00577f
C18 p c 0.07323f
C19 c a_53_n16# 0
C20 gnd c 0.14048f
C21 a_44_32# a_15_n12# 0.00133f
C22 vdd s 0.01731f
C23 s 0 0.44324f
C24 a_44_32# 0 0.27024f
C25 a_15_n12# 0 0.60494f
C26 c 0 0.58521f
C27 p 0 0.57242f
C28 gnd 0 0.33018f
C29 vdd 0 4.59946f

.ends SUM_CELL_POST

.subckt CLA_GEN_POST p0 p1 p2 p3 g0 g1 g2 g3 c0 c1 c2 c3 c4 vdd gnd
M1000 a_89_356# g1 a_51_356# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1001 a_41_n16# g0 a_15_32# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1002 c4 a_155_308# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1003 a_79_200# p1 a_41_200# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1004 a_89_248# p2 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1005 a_15_356# c0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1006 gnd g0 a_41_n16# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1007 gnd g0 a_41_92# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1008 a_155_308# g3 a_127_356# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1009 gnd g0 a_41_200# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1010 a_51_140# p1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1011 gnd g1 a_79_308# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1012 a_51_356# p1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1013 a_15_308# c0 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1014 a_51_140# g0 a_15_140# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1015 gnd g3 a_155_308# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1016 a_89_248# g1 a_51_248# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1017 gnd g2 a_117_200# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1018 a_41_n16# p0 a_15_n16# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1019 a_51_356# g0 a_15_356# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1020 a_15_248# c0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1021 a_127_356# p3 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1022 a_41_200# p0 a_15_200# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1023 a_79_308# p1 a_41_308# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1024 a_127_356# g2 a_89_356# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1025 c3 a_117_200# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1026 a_15_140# p0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1027 gnd g0 a_41_308# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1028 a_51_248# p1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1029 a_117_200# p2 a_79_200# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1030 c2 a_79_92# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1031 a_155_308# p3 a_117_308# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1032 a_15_356# p0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1033 c1 a_41_n16# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1034 c1 a_41_n16# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1035 c2 a_79_92# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1036 a_51_248# g0 a_15_248# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1037 c3 a_117_200# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1038 a_15_32# c0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1039 gnd g2 a_117_308# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1040 a_79_92# p1 a_41_92# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1041 a_89_356# p2 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1042 gnd g1 a_79_200# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1043 a_15_n16# c0 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1044 a_41_308# p0 a_15_308# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1045 a_117_200# g2 a_89_248# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1046 a_15_92# c0 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1047 a_15_32# p0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1048 c4 a_155_308# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1049 a_15_200# c0 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1050 a_79_92# g1 a_51_140# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1051 gnd g1 a_79_92# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1052 a_15_248# p0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1053 a_117_308# p2 a_79_308# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1054 a_15_140# c0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1055 a_41_92# p0 a_15_92# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
C0 a_41_200# a_15_200# 0.07945f
C1 gnd a_117_200# 0.20545f
C2 gnd c3 0.0573f
C3 a_79_308# p2 0.04048f
C4 a_79_308# g2 0
C5 a_127_356# a_89_356# 0.08288f
C6 p0 a_41_92# 0.0039f
C7 c0 a_15_32# 0.00541f
C8 g0 a_41_92# 0.05211f
C9 c0 a_15_308# 0.00506f
C10 a_155_308# c4 0.02707f
C11 a_41_n16# a_15_32# 0.08288f
C12 gnd vdd 0.18963f
C13 a_41_200# p0 0.0039f
C14 vdd a_15_356# 0.17567f
C15 a_41_200# g0 0.05211f
C16 a_15_32# p0 0.02947f
C17 g1 a_51_140# 0.03999f
C18 g0 a_15_32# 0.03999f
C19 p0 a_15_308# 0.04048f
C20 g0 a_15_308# 0
C21 p2 a_89_356# 0.0218f
C22 g2 a_89_356# 0.01224f
C23 vdd a_155_308# 0.05187f
C24 vdd g3 0.03296f
C25 a_79_308# g1 0.05211f
C26 a_127_356# vdd 0.12282f
C27 gnd c2 0.0573f
C28 g1 a_79_92# 0.05043f
C29 a_117_200# p2 0.00299f
C30 a_41_n16# c1 0.02707f
C31 a_117_200# g2 0.05043f
C32 a_79_200# p1 0.0039f
C33 vdd a_15_32# 0.17567f
C34 a_79_92# a_51_140# 0.08288f
C35 g1 a_89_356# 0.00323f
C36 vdd p2 0.11662f
C37 a_51_248# g1 0.03999f
C38 vdd g2 0.08708f
C39 a_51_356# p1 0.0218f
C40 g0 a_51_140# 0.00511f
C41 c0 a_15_200# 0.00506f
C42 gnd a_15_140# 0
C43 gnd a_89_248# 0
C44 vdd c1 0.07244f
C45 gnd a_79_200# 0.12723f
C46 vdd g1 0.14138f
C47 gnd a_15_248# 0
C48 p0 a_15_200# 0.04048f
C49 g0 a_15_200# 0
C50 a_41_n16# p0 0.00299f
C51 gnd a_51_356# 0
C52 a_41_308# p1 0.04048f
C53 gnd a_15_n16# 0.08679f
C54 a_41_n16# g0 0.05043f
C55 gnd p1 0.22054f
C56 a_51_356# a_15_356# 0.08288f
C57 vdd a_51_140# 0.12282f
C58 gnd a_15_92# 0.08679f
C59 g0 p0 0.40311f
C60 a_51_248# g0 0.00511f
C61 a_41_200# a_79_200# 0.07945f
C62 vdd a_79_92# 0.05187f
C63 gnd p3 0.05813f
C64 vdd c0 0.29062f
C65 p2 a_89_248# 0.02947f
C66 g2 a_89_248# 0.03999f
C67 p1 a_41_92# 0.01365f
C68 a_79_200# p2 0.01365f
C69 vdd a_41_n16# 0.05187f
C70 a_15_92# a_41_92# 0.07945f
C71 a_41_200# p1 0.04048f
C72 gnd a_41_308# 0.12723f
C73 a_155_308# p3 0.00299f
C74 p3 g3 0.03282f
C75 vdd a_89_356# 0.12282f
C76 a_117_200# c3 0.02707f
C77 vdd p0 0.27958f
C78 vdd a_51_248# 0.12282f
C79 gnd a_15_356# 0
C80 vdd g0 0.19568f
C81 a_127_356# p3 0.0218f
C82 a_79_92# c2 0.02707f
C83 vdd c4 0.07244f
C84 a_117_308# p3 0.01365f
C85 vdd a_117_200# 0.05187f
C86 gnd a_155_308# 0.20545f
C87 g1 a_89_248# 0.00511f
C88 vdd c3 0.07244f
C89 gnd g3 0.06026f
C90 g1 a_79_200# 0.05211f
C91 gnd a_127_356# 0
C92 gnd a_41_92# 0.12723f
C93 gnd a_117_308# 0.12723f
C94 gnd a_41_200# 0.12723f
C95 a_155_308# g3 0.04775f
C96 a_15_140# a_51_140# 0.08288f
C97 g1 a_51_356# 0.01224f
C98 gnd a_15_32# 0
C99 a_127_356# a_155_308# 0.08288f
C100 a_41_308# a_15_308# 0.07945f
C101 a_127_356# g3 0.01224f
C102 g1 p1 0.27968f
C103 gnd a_15_308# 0.08679f
C104 gnd p2 0.13934f
C105 gnd g2 0.14354f
C106 a_117_308# a_155_308# 0.07945f
C107 c0 a_15_140# 0.00541f
C108 vdd c2 0.07244f
C109 p1 a_51_140# 0.02947f
C110 c0 a_15_248# 0.00541f
C111 a_79_308# p1 0.0039f
C112 a_15_140# p0 0.02947f
C113 a_127_356# g2 0.00323f
C114 a_51_248# a_89_248# 0.08288f
C115 g0 a_15_140# 0.03999f
C116 gnd c1 0.0573f
C117 g1 a_41_308# 0
C118 a_79_92# p1 0.00299f
C119 gnd g1 0.22686f
C120 c0 a_15_n16# 0.00299f
C121 a_117_308# p2 0.0039f
C122 a_117_308# g2 0.05211f
C123 p0 a_15_248# 0.02947f
C124 a_51_248# a_15_248# 0.08288f
C125 a_41_n16# a_15_n16# 0.07945f
C126 g0 a_15_248# 0.03999f
C127 a_117_200# a_89_248# 0.08288f
C128 c0 a_15_92# 0.00506f
C129 a_117_200# a_79_200# 0.07945f
C130 a_51_356# a_89_356# 0.08288f
C131 a_15_n16# p0 0.01365f
C132 g0 a_51_356# 0.00323f
C133 g2 p2 0.15625f
C134 gnd a_51_140# 0
C135 a_51_248# p1 0.02947f
C136 a_79_308# a_41_308# 0.07945f
C137 vdd a_15_140# 0.17567f
C138 vdd a_89_248# 0.12282f
C139 gnd a_79_308# 0.12723f
C140 p0 a_15_92# 0.04048f
C141 g0 a_15_92# 0
C142 a_41_200# g1 0
C143 vdd a_15_248# 0.17567f
C144 gnd a_79_92# 0.20545f
C145 gnd a_15_200# 0.08679f
C146 gnd c0 0.39341f
C147 c0 a_15_356# 0.00323f
C148 gnd a_41_n16# 0.20545f
C149 vdd a_51_356# 0.12282f
C150 vdd p1 0.1981f
C151 a_41_308# p0 0.0039f
C152 gnd a_89_356# 0
C153 gnd p0 0.30174f
C154 gnd a_51_248# 0
C155 g0 a_41_308# 0.05211f
C156 gnd g0 0.31018f
C157 a_79_92# a_41_92# 0.07945f
C158 a_117_308# a_79_308# 0.07945f
C159 a_15_356# p0 0.0218f
C160 g0 a_15_356# 0.01224f
C161 gnd c4 0.0573f
C162 vdd p3 0.03513f
C163 a_15_n16# 0 0.07952f
C164 c1 0 0.09892f
C165 a_15_32# 0 0.07855f
C166 a_41_n16# 0 0.30596f
C167 a_41_92# 0 0.07273f
C168 a_15_92# 0 0.07952f
C169 c2 0 0.09892f
C170 a_51_140# 0 0.07467f
C171 a_15_140# 0 0.07855f
C172 a_79_92# 0 0.30596f
C173 a_79_200# 0 0.07273f
C174 a_41_200# 0 0.07273f
C175 a_15_200# 0 0.07952f
C176 c3 0 0.09892f
C177 a_89_248# 0 0.07467f
C178 a_51_248# 0 0.07467f
C179 a_15_248# 0 0.07855f
C180 a_117_200# 0 0.30596f
C181 a_117_308# 0 0.07273f
C182 a_79_308# 0 0.07273f
C183 a_41_308# 0 0.07273f
C184 a_15_308# 0 0.07952f
C185 c4 0 0.09892f
C186 a_127_356# 0 0.07467f
C187 a_89_356# 0 0.07467f
C188 a_51_356# 0 0.07467f
C189 a_15_356# 0 0.07855f
C190 a_155_308# 0 0.30596f
C191 g3 0 0.15299f
C192 p3 0 0.18573f
C193 g2 0 0.82812f
C194 p2 0 0.87314f
C195 g1 0 1.49864f
C196 p1 0 1.56089f
C197 g0 0 2.17787f
C198 p0 0 2.24157f
C199 c0 0 4.18765f
C200 gnd 0 3.29007f
C201 vdd 0 42.8455f

.ends CLA_GEN_POST

.subckt DFF_POST d clk q vdd gnd
M1000 a_87_n12# a_55_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1001 a_231_n10# q gnd gnd CMOSN w=0.54u l=0.18u
+  ad=0.243p pd=1.44u as=0.3402p ps=2.34u
M1002 a_171_n12# clk a_231_34# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7776p pd=3.6u as=0.324p ps=1.62u
M1003 a_43_32# d vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.81p pd=2.7u as=1.134p ps=4.86u
M1004 a_43_n12# d gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.405p pd=1.8u as=0.567p ps=3.06u
M1005 a_115_n10# a_87_n12# gnd gnd CMOSN w=0.54u l=0.18u
+  ad=0.243p pd=1.44u as=0.3402p ps=2.34u
M1006 q a_171_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1007 a_55_n12# clk a_43_32# vdd CMOSP w=1.8u l=0.18u
+  ad=1.944p pd=5.76u as=0.81p ps=2.7u
M1008 a_55_n12# a_15_n12# a_43_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.972p pd=3.96u as=0.405p ps=1.8u
M1009 a_15_n12# clk gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1010 a_55_n12# clk a_115_n10# gnd CMOSN w=0.54u l=0.18u
+  ad=0.5832p pd=3.24u as=0.243p ps=1.44u
M1011 a_159_n12# a_87_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.405p pd=1.8u as=0.567p ps=3.06u
M1012 a_231_34# q vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.324p pd=1.62u as=0.4536p ps=2.7u
M1013 a_171_n12# clk a_159_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.972p pd=3.96u as=0.405p ps=1.8u
M1014 a_15_n12# clk vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1015 a_171_n12# a_15_n12# a_231_n10# gnd CMOSN w=0.54u l=0.18u
+  ad=0.5832p pd=3.24u as=0.243p ps=1.44u
M1016 a_159_32# a_87_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.81p pd=2.7u as=1.134p ps=4.86u
M1017 q a_171_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1018 a_115_34# a_87_n12# vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.324p pd=1.62u as=0.4536p ps=2.7u
M1019 a_171_n12# a_15_n12# a_159_32# vdd CMOSP w=1.8u l=0.18u
+  ad=1.944p pd=5.76u as=0.81p ps=2.7u
M1020 a_87_n12# a_55_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1021 a_55_n12# a_15_n12# a_115_34# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7776p pd=3.6u as=0.324p ps=1.62u
C0 a_115_n10# gnd 0
C1 gnd q 0.15502f
C2 a_87_n12# clk 0.04338f
C3 a_15_n12# a_115_n10# 0
C4 a_15_n12# q 0.01867f
C5 a_231_34# vdd 0
C6 a_115_34# vdd 0
C7 clk vdd 0.37466f
C8 a_87_n12# gnd 0.23555f
C9 a_171_n12# clk 0.12471f
C10 d vdd 0.03461f
C11 a_15_n12# a_87_n12# 0.01493f
C12 clk a_159_32# 0
C13 gnd a_231_n10# 0
C14 a_55_n12# a_87_n12# 0.15541f
C15 a_15_n12# a_231_n10# 0
C16 a_15_n12# vdd 0.19509f
C17 a_55_n12# vdd 0.07063f
C18 a_171_n12# gnd 0.17947f
C19 a_43_32# vdd 0
C20 a_15_n12# a_171_n12# 0.38511f
C21 vdd q 0.13286f
C22 a_171_n12# q 0.06682f
C23 gnd a_159_n12# 0
C24 a_87_n12# vdd 0.16978f
C25 a_15_n12# a_159_n12# 0
C26 a_231_34# clk 0
C27 a_115_34# clk 0
C28 a_171_n12# vdd 0.07063f
C29 vdd a_159_32# 0
C30 d clk 0
C31 a_43_n12# gnd 0
C32 gnd clk 0.22821f
C33 a_15_n12# a_43_n12# 0
C34 a_15_n12# clk 0.31215f
C35 a_55_n12# clk 0.13892f
C36 d gnd 0.07047f
C37 a_43_32# clk 0
C38 a_15_n12# d 0.01179f
C39 a_15_n12# gnd 0.38096f
C40 a_55_n12# gnd 0.17477f
C41 clk q 0.00827f
C42 a_15_n12# a_55_n12# 0.41375f
C43 q 0 0.36917f
C44 a_171_n12# 0 0.8808f
C45 a_87_n12# 0 1.01272f
C46 a_15_n12# 0 2.1927f
C47 a_55_n12# 0 0.55675f
C48 d 0 0.20233f
C49 clk 0 3.20636f
C50 gnd 0 0.76303f
C51 vdd 0 13.1881f

.ends DFF_POST

.subckt CLA4_CORE_POST a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 c4 vdd gnd
M1000 gnd b3 a_81_360# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1001 a_193_356# a_119_n12# a_167_356# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1002 gnd a_53_n12# a_193_356# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1003 a_119_32# a_53_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1004 a_414_280# c2 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1005 c2 a_231_108# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1006 s1 a_385_112# a_414_156# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1007 a_241_280# a_53_112# a_203_280# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1008 a_119_236# a_53_236# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1009 a_167_232# c0 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1010 a_167_404# c0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1011 a_15_356# a3 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1012 a_53_236# a_15_280# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1013 a_53_n12# a_15_32# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1014 a_471_n12# s0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1015 a_385_n12# c0 a_385_32# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1016 a_81_112# a1 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1017 a_269_232# a_119_236# a_231_232# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1018 a_241_404# a_119_236# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1019 gnd a_385_n12# s0 gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1020 a_167_156# c0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1021 a_385_236# c2 a_385_280# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1022 gnd c0 a_385_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1023 gnd a_53_360# a_307_356# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1024 a_81_404# a3 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1025 a_53_112# a_15_156# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1026 vdd b2 a_15_280# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1027 c2 a_231_108# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1028 a_119_n12# a_81_n12# a_119_32# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1029 s2 c2 a_423_232# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1030 a_414_404# c3 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1031 gnd a_385_112# s1 gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1032 a_167_n16# c0 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1033 a_471_236# s2 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1034 gnd a_53_112# a_231_232# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1035 a_241_404# a_53_112# a_203_404# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1036 a_119_236# a_81_236# a_119_280# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1037 gnd a_81_n12# a_119_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1038 gnd c1 a_385_112# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1039 a_81_156# a1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1040 a_53_360# a_15_404# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1041 a_81_360# a3 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1042 gnd b2 a_81_236# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1043 vdd a_119_236# a_414_280# vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1044 gnd a_53_236# a_269_356# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1045 a_414_156# c1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1046 a_203_280# a_119_112# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1047 c1 a_193_n16# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1048 a_167_108# c0 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1049 a_231_108# a_53_112# a_203_156# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1050 a_53_112# a_15_156# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1051 a_385_360# c3 a_385_404# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1052 a_53_360# a_15_404# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1053 c3 a_269_232# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1054 gnd a_81_112# a_119_112# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1055 s0 c0 a_423_n16# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1056 a_15_280# b2 a_15_232# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1057 vdd b3 a_15_404# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1058 gnd a_385_360# s3 gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1059 a_167_280# a_119_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1060 a_203_280# a_53_n12# a_167_280# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1061 a_385_280# a_119_236# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1062 a_385_n12# a_119_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1063 a_385_112# c1 a_385_156# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1064 gnd c3 a_385_360# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1065 a_307_356# a_119_360# a_269_356# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1066 a_119_360# a_81_360# a_119_404# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1067 a_15_280# a2 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1068 vdd b1 a_15_156# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1069 a_423_232# a_119_236# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1070 vdd a_119_360# a_414_404# vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1071 s1 c1 a_423_108# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1072 a_53_n12# a_15_32# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1073 a_167_356# c0 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1074 a_231_232# a_119_112# a_193_232# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1075 a_203_404# a_119_112# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1076 gnd a_53_112# a_231_108# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1077 a_119_280# a_53_236# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1078 a_119_n12# a_53_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1079 a_385_112# a_119_112# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1080 a_119_112# a_81_112# a_119_156# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1081 gnd a_81_360# a_119_360# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1082 a_81_236# a2 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1083 a_269_356# a_119_236# a_231_356# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1084 vdd a_119_112# a_414_156# vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1085 a_15_32# b0 a_15_n16# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1086 a_81_32# a0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1087 a_203_156# a_119_112# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1088 a_193_232# a_119_n12# a_167_232# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1089 gnd a_53_n12# a_193_232# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1090 a_167_404# a_119_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1091 a_203_404# a_53_n12# a_167_404# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1092 a_385_404# a_119_360# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1093 a_119_112# a_53_112# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1094 c4 a_307_356# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1095 a_53_236# a_15_280# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1096 a_423_n16# a_119_n12# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1097 a_15_232# a2 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1098 a_15_404# a3 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1099 s3 c3 a_423_356# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1100 vdd a_119_n12# a_414_32# vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1101 a_15_156# b1 a_15_108# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1102 a_203_156# a_53_n12# a_167_156# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1103 a_167_156# a_119_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1104 a_167_32# a_119_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1105 a_385_156# a_119_112# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1106 gnd a_53_112# a_231_356# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1107 a_269_232# a_53_236# a_241_280# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1108 a_385_360# a_119_360# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1109 a_471_n12# s0 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1110 gnd c2 a_385_236# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1111 a_471_236# s2 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1112 a_119_404# a_53_360# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1113 c4 a_307_356# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1114 a_15_32# a0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1115 a_15_156# a1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1116 a_81_236# b2 a_81_280# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1117 gnd b0 a_81_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1118 a_81_n12# b0 a_81_32# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1119 a_423_108# a_119_112# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1120 a_307_356# a_53_360# a_279_404# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1121 gnd a_53_n12# a_193_n16# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1122 a_193_n16# a_119_n12# a_167_n16# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1123 a_499_360# c4 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1124 a_231_108# a_119_112# a_193_108# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1125 s2 a_385_236# a_414_280# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1126 a_119_156# a_53_112# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1127 a_119_360# a_53_360# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1128 a_471_112# s1 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1129 gnd a_81_236# a_119_236# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1130 c3 a_269_232# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1131 a_193_n16# a_53_n12# a_167_32# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1132 a_15_n16# a0 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1133 a_15_404# b3 a_15_356# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1134 a_414_32# c0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1135 a_499_360# c4 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1136 a_193_108# a_119_n12# a_167_108# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1137 gnd b1 a_81_112# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1138 gnd a_53_n12# a_193_108# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1139 gnd a_53_236# a_269_232# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1140 a_279_404# a_53_236# a_241_404# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1141 a_167_280# c0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1142 c1 a_193_n16# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1143 a_471_360# s3 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1144 vdd b0 a_15_32# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1145 a_423_356# a_119_360# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1146 a_385_32# a_119_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1147 a_15_108# a1 gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1148 a_81_360# b3 a_81_404# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1149 a_231_356# a_119_112# a_193_356# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1150 a_241_280# a_119_236# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1151 a_385_236# a_119_236# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1152 a_471_112# s1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1153 gnd a_385_236# s2 gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1154 s3 a_385_360# a_414_404# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1155 a_471_360# s3 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1156 a_81_280# a2 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1157 a_167_32# c0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1158 a_81_n12# a0 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1159 a_279_404# a_119_360# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1160 s0 a_385_n12# a_414_32# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1161 a_81_112# b1 a_81_156# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
C0 a_15_404# gnd 0.11258f
C1 vdd c0 0.35507f
C2 gnd a_471_360# 0.0573f
C3 a_385_n12# a_119_n12# 0.07462f
C4 a_167_108# a_193_108# 0.07945f
C5 a_53_n12# a_203_280# 0.00511f
C6 a_81_n12# a_119_n12# 0.24962f
C7 a_53_n12# a_167_32# 0.03999f
C8 a_53_112# b1 0.00714f
C9 vdd c3 0.15854f
C10 a_193_232# gnd 0.12723f
C11 vdd a2 0.07161f
C12 a_385_404# a_119_360# 0
C13 a_193_232# a_119_n12# 0.0039f
C14 gnd a_423_n16# 0
C15 a3 b3 0.12891f
C16 a_241_280# a_203_280# 0.08288f
C17 c3 a_423_356# 0
C18 a_385_236# a_119_236# 0.07462f
C19 b3 gnd 0.15401f
C20 a_385_280# a_385_236# 0
C21 a_385_112# s1 0.03243f
C22 a_279_404# a_119_360# 0.02947f
C23 a_53_112# a_193_232# 0
C24 vdd a_203_280# 0.12282f
C25 b0 a_81_n12# 0.19355f
C26 vdd s2 0.05223f
C27 vdd a_167_32# 0.17567f
C28 a_279_404# gnd 0
C29 vdd a_119_280# 0
C30 a_167_404# gnd 0
C31 a_193_108# a_53_n12# 0.05211f
C32 a_279_404# a_53_236# 0.00323f
C33 a_81_156# a_81_112# 0
C34 a_385_n12# s0 0.03243f
C35 vdd a_81_156# 0
C36 a_167_404# a_119_n12# 0.0218f
C37 c0 a_167_32# 0.00541f
C38 gnd a1 0.15344f
C39 a_15_108# gnd 0
C40 a_203_404# a_119_112# 0.0218f
C41 a_414_156# s1 0.05556f
C42 a_119_112# a_385_112# 0.07462f
C43 a_15_404# a_53_360# 0.02712f
C44 a_231_356# gnd 0.12723f
C45 a_119_n12# a_385_32# 0
C46 a_81_236# b2 0.19355f
C47 a_231_356# a_53_236# 0
C48 a_193_356# a_53_n12# 0.05211f
C49 a_53_112# a1 0.04764f
C50 a_231_232# a_119_236# 0.01365f
C51 c0 a_167_n16# 0.00506f
C52 vdd a_241_404# 0.12282f
C53 b3 a_81_360# 0.19355f
C54 s0 a_423_n16# 0
C55 a_231_356# a_53_112# 0.05211f
C56 gnd a_15_232# 0
C57 s3 a_471_360# 0.02707f
C58 a_119_n12# a_414_32# 0.00225f
C59 gnd a_119_360# 0.29295f
C60 a_119_112# a_231_232# 0.0039f
C61 a3 gnd 0.15344f
C62 b3 a_53_360# 0.00714f
C63 vdd a_471_112# 0.07244f
C64 a_167_356# a_53_n12# 0
C65 a_81_404# a_81_360# 0
C66 a_119_236# a_269_232# 0.00299f
C67 a_119_112# a_414_156# 0.00225f
C68 a0 a_81_n12# 0.02472f
C69 vdd a_81_236# 0.06187f
C70 a_53_236# gnd 0.27619f
C71 a_119_n12# gnd 0.53586f
C72 vdd c2 0.15854f
C73 gnd c1 0.24644f
C74 a_279_404# a_53_360# 0.03999f
C75 a_53_360# a_81_404# 0
C76 a_53_236# a_119_n12# 0.00641f
C77 a_119_236# a_53_n12# 0.00672f
C78 c4 a_119_360# 0.24773f
C79 a_119_n12# c1 0.98314f
C80 a_53_112# gnd 0.3595f
C81 vdd s1 0.05223f
C82 a_231_356# a_269_356# 0.07945f
C83 a_53_112# a_53_236# 0.00641f
C84 c4 gnd 0.13261f
C85 vdd a_471_236# 0.07244f
C86 a_53_112# a_119_n12# 0.00641f
C87 a_119_112# a_53_n12# 0.00672f
C88 vdd a_15_156# 0.17301f
C89 a_241_280# a_119_236# 0.02947f
C90 b0 gnd 0.15401f
C91 a_167_156# gnd 0
C92 a_81_236# a2 0.02472f
C93 a_385_156# a_385_112# 0
C94 a_423_232# s2 0
C95 vdd a_119_236# 0.28317f
C96 s0 a_414_32# 0.05556f
C97 vdd a_385_280# 0
C98 a_119_n12# a_119_32# 0
C99 a_167_356# c0 0.00506f
C100 a_269_356# a_119_360# 0.01365f
C101 a_119_360# a_81_360# 0.24962f
C102 a_167_156# a_119_n12# 0.02947f
C103 vdd a_231_108# 0.05187f
C104 a_203_156# a_231_108# 0.08288f
C105 a_15_32# a_15_n16# 0
C106 a3 a_81_360# 0.02472f
C107 a_269_356# gnd 0.12723f
C108 gnd a_81_360# 0.22367f
C109 a_119_112# a_81_112# 0.24962f
C110 a_203_156# a_119_112# 0.02947f
C111 vdd a_119_112# 0.36434f
C112 a_269_356# a_53_236# 0.05211f
C113 a_193_232# a_231_232# 0.07945f
C114 a_53_360# a_119_360# 1.40362f
C115 a_119_236# c0 0.00687f
C116 a_167_404# a_203_404# 0.08288f
C117 s0 gnd 0.17056f
C118 s2 c2 0.00577f
C119 a3 a_53_360# 0.04764f
C120 a_193_n16# gnd 0.20545f
C121 gnd a_499_360# 0.0573f
C122 a_53_360# gnd 0.19355f
C123 a_193_232# a_167_232# 0.07945f
C124 c3 a_119_236# 0.4608f
C125 a_81_n12# a_53_n12# 0.02634f
C126 a_193_n16# a_119_n12# 0.00299f
C127 a_119_112# c0 0.00687f
C128 a_193_n16# c1 0.02736f
C129 vdd a_119_156# 0
C130 s2 a_471_236# 0.02707f
C131 a_15_356# a_15_404# 0
C132 a_414_404# a_119_360# 0.00225f
C133 s3 gnd 0.17056f
C134 gnd a_167_280# 0
C135 c4 a_499_360# 0.03052f
C136 a_193_232# a_53_n12# 0.05211f
C137 a_385_236# gnd 0.12911f
C138 a_81_112# b1 0.19355f
C139 a_414_280# a_385_236# 0.00133f
C140 a_385_360# a_385_404# 0
C141 vdd a_385_n12# 0.10113f
C142 a_119_n12# a_167_280# 0.02947f
C143 vdd b1 0.0658f
C144 a_279_404# a_307_356# 0.08288f
C145 a_53_236# a_81_280# 0
C146 a_119_236# a_119_280# 0
C147 vdd a_81_n12# 0.06187f
C148 a_119_404# a_119_360# 0
C149 a0 gnd 0.15344f
C150 vdd a_471_360# 0.07244f
C151 vdd a_15_404# 0.17301f
C152 a_119_112# a_203_280# 0.02947f
C153 a_423_232# c2 0
C154 a_15_356# b3 0
C155 a_203_404# gnd 0
C156 a_385_n12# c0 0.12204f
C157 gnd a_385_112# 0.12911f
C158 a_167_404# a_53_n12# 0.01224f
C159 a_53_360# a_81_360# 0.02634f
C160 a_385_112# c1 0.12204f
C161 vdd a_385_156# 0
C162 a_167_108# gnd 0.08679f
C163 a_203_404# a_53_112# 0.01224f
C164 a_471_112# s1 0.02707f
C165 vdd b3 0.0658f
C166 vdd a_385_404# 0
C167 a_167_108# a_119_n12# 0.04048f
C168 a_241_404# a_119_236# 0.0218f
C169 a_193_108# a_231_108# 0.07945f
C170 a_231_232# gnd 0.12723f
C171 a0 b0 0.12891f
C172 a_15_280# a_15_232# 0
C173 c0 a_423_n16# 0
C174 vdd a_279_404# 0.12282f
C175 a_119_112# a_193_108# 0.01365f
C176 a_119_360# a_307_356# 0.00299f
C177 vdd a_81_404# 0
C178 vdd a_167_404# 0.17567f
C179 a_167_356# a_193_356# 0.07945f
C180 gnd a_167_232# 0.08679f
C181 a_15_280# gnd 0.11258f
C182 gnd a_307_356# 0.20545f
C183 a_385_360# a_119_360# 0.07462f
C184 a_414_156# c1 0.00225f
C185 a_53_112# a_231_232# 0.05211f
C186 a_15_280# a_53_236# 0.02712f
C187 a_81_112# a1 0.02472f
C188 a_81_236# a_119_236# 0.24962f
C189 gnd a_269_232# 0.20545f
C190 a_119_n12# a_167_232# 0.04048f
C191 a_15_232# b2 0
C192 vdd a1 0.07161f
C193 a_53_236# a_269_232# 0.05043f
C194 a_167_404# c0 0.00323f
C195 a_119_236# c2 0.09889f
C196 a_81_32# a_53_n12# 0
C197 vdd a_385_32# 0
C198 a_385_360# gnd 0.12911f
C199 a_231_108# c2 0.02736f
C200 gnd b2 0.15401f
C201 a_53_n12# gnd 0.44282f
C202 a_53_236# b2 0.00714f
C203 a_53_236# a_53_n12# 0.00641f
C204 a_193_356# a_119_112# 0.04048f
C205 a_119_112# c2 0.72197f
C206 c4 a_307_356# 0.02736f
C207 a_119_n12# a_53_n12# 0.99238f
C208 a_15_356# gnd 0
C209 s3 a_414_404# 0.05556f
C210 vdd a_414_32# 0.12442f
C211 a_53_112# a_53_n12# 0.00641f
C212 vdd a_119_360# 0.24803f
C213 a_241_280# gnd 0
C214 vdd a_81_32# 0
C215 a_15_32# gnd 0.11258f
C216 vdd a3 0.07161f
C217 gnd a_81_112# 0.22367f
C218 a_241_280# a_53_236# 0.03999f
C219 a_385_280# a_119_236# 0
C220 c0 a_414_32# 0.00225f
C221 vdd gnd 0.18963f
C222 a_203_156# gnd 0
C223 gnd a_471_n12# 0.0573f
C224 vdd a_53_236# 1.38956f
C225 vdd a_414_280# 0.12442f
C226 a_269_356# a_307_356# 0.07945f
C227 b0 a_53_n12# 0.00714f
C228 vdd a_119_n12# 0.44551f
C229 a_167_156# a_53_n12# 0.03999f
C230 vdd c1 0.15854f
C231 a_119_112# a_119_236# 0.00672f
C232 a_53_112# a_241_280# 0.00511f
C233 a_423_356# gnd 0
C234 a_423_108# s1 0
C235 gnd c0 1.3706f
C236 a_53_112# a_81_112# 0.02634f
C237 a_119_112# a_231_108# 0.00299f
C238 vdd a_53_112# 1.24737f
C239 a_203_156# a_53_112# 0.03999f
C240 a_53_236# c0 0.00656f
C241 a_53_360# a_307_356# 0.05043f
C242 c3 a_119_360# 0.09889f
C243 vdd c4 0.17789f
C244 a_119_n12# c0 0.10576f
C245 c3 gnd 0.24644f
C246 b0 a_15_32# 0.04261f
C247 a_193_n16# a_53_n12# 0.05043f
C248 a_53_112# c0 0.00656f
C249 gnd a2 0.15344f
C250 vdd a_119_32# 0
C251 a_241_404# a_279_404# 0.08288f
C252 b0 vdd 0.0658f
C253 vdd a_167_156# 0.17567f
C254 a_167_156# a_203_156# 0.08288f
C255 a_53_236# a2 0.04764f
C256 b1 a_15_156# 0.04261f
C257 a_119_156# a_119_112# 0
C258 gnd a_203_280# 0
C259 s3 a_385_360# 0.03243f
C260 s2 gnd 0.17056f
C261 vdd a_81_360# 0.06187f
C262 a_167_156# c0 0.00541f
C263 gnd a_167_32# 0
C264 a_385_360# a_414_404# 0.00133f
C265 a_414_280# s2 0.05556f
C266 vdd s0 0.05223f
C267 a_53_n12# a_167_280# 0.03999f
C268 a_414_156# a_385_112# 0.00133f
C269 s0 a_471_n12# 0.02707f
C270 a_119_n12# a_167_32# 0.02947f
C271 vdd a_193_n16# 0.05187f
C272 vdd a_53_360# 1.55279f
C273 vdd a_499_360# 0.07244f
C274 a_53_112# a_203_280# 0.03999f
C275 a0 a_53_n12# 0.04764f
C276 s0 c0 0.00577f
C277 gnd a_167_n16# 0.08679f
C278 a_203_404# a_53_n12# 0.00323f
C279 a_119_n12# a_167_n16# 0.01365f
C280 a_53_112# a_81_156# 0
C281 a_119_112# a_193_232# 0.04048f
C282 vdd s3 0.05223f
C283 vdd a_167_280# 0.17567f
C284 a_193_356# a_231_356# 0.07945f
C285 a_193_108# gnd 0.12723f
C286 vdd a_385_236# 0.10113f
C287 vdd a_414_404# 0.12442f
C288 a_241_404# gnd 0
C289 vdd a_81_280# 0
C290 a0 a_15_32# 0.03159f
C291 a_119_112# a_385_156# 0
C292 a_231_232# a_269_232# 0.07945f
C293 a_167_108# a_53_n12# 0
C294 a_193_108# a_119_n12# 0.0039f
C295 a_241_404# a_53_236# 0.01224f
C296 a_423_232# gnd 0
C297 s3 a_423_356# 0
C298 a0 vdd 0.07161f
C299 c0 a_167_280# 0.00541f
C300 a1 a_15_156# 0.03159f
C301 vdd a_119_404# 0
C302 a_15_108# a_15_156# 0
C303 a_471_112# gnd 0.0573f
C304 vdd a_203_404# 0.12282f
C305 a_53_112# a_241_404# 0.00323f
C306 vdd a_385_112# 0.10113f
C307 a_81_236# gnd 0.22367f
C308 s3 c3 0.00577f
C309 a_193_n16# a_167_32# 0.08288f
C310 a_193_356# gnd 0.12723f
C311 a_81_236# a_53_236# 0.02634f
C312 gnd c2 0.24644f
C313 a_53_n12# a_167_232# 0
C314 c3 a_414_404# 0.00225f
C315 a_15_280# b2 0.04261f
C316 a_231_356# a_119_236# 0.04048f
C317 a_414_280# c2 0.00225f
C318 a_193_356# a_119_n12# 0.0039f
C319 gnd s1 0.17056f
C320 a_231_356# a_119_112# 0.0039f
C321 gnd a_471_236# 0.0573f
C322 a_193_356# a_53_112# 0
C323 a_167_280# a_203_280# 0.08288f
C324 a_167_356# gnd 0.08679f
C325 a_193_n16# a_167_n16# 0.07945f
C326 s1 c1 0.00577f
C327 a_385_236# s2 0.03243f
C328 a_167_108# c0 0.00506f
C329 gnd a_15_156# 0.11258f
C330 b3 a_15_404# 0.04261f
C331 vdd a_414_156# 0.12442f
C332 a_167_356# a_119_n12# 0.04048f
C333 a_241_280# a_269_232# 0.08288f
C334 vdd a_15_280# 0.17301f
C335 a_119_236# gnd 0.37346f
C336 vdd a_307_356# 0.05187f
C337 vdd a_269_232# 0.05187f
C338 gnd a_231_108# 0.20545f
C339 a_119_236# a_53_236# 1.24003f
C340 a_414_280# a_119_236# 0.00225f
C341 a_53_112# a_15_156# 0.02712f
C342 a_119_236# a_119_n12# 0.00672f
C343 a_15_32# a_53_n12# 0.02712f
C344 vdd a_385_360# 0.10113f
C345 a_167_232# c0 0.00506f
C346 gnd a_15_n16# 0
C347 a_119_112# gnd 0.45466f
C348 vdd b2 0.0658f
C349 vdd a_53_n12# 1.10518f
C350 a_203_156# a_53_n12# 0.00511f
C351 a1 b1 0.12891f
C352 a_385_n12# a_385_32# 0
C353 a_53_112# a_119_236# 0.00672f
C354 a_119_112# a_53_236# 0.00641f
C355 a_15_108# b1 0
C356 a_119_112# a_119_n12# 0.00672f
C357 a_119_112# c1 0.09889f
C358 a_53_112# a_231_108# 0.05043f
C359 a_53_n12# c0 0.00656f
C360 c3 a_269_232# 0.02736f
C361 a_119_112# a_53_112# 1.1162f
C362 a_15_280# a2 0.03159f
C363 c3 a_385_360# 0.12204f
C364 a_385_n12# a_414_32# 0.00133f
C365 vdd a_241_280# 0.12282f
C366 vdd a_15_32# 0.17301f
C367 a_423_108# gnd 0
C368 vdd a_81_112# 0.06187f
C369 vdd a_203_156# 0.12282f
C370 a_203_404# a_241_404# 0.08288f
C371 b0 a_15_n16# 0
C372 a_423_108# c1 0
C373 vdd a_471_n12# 0.07244f
C374 a2 b2 0.12891f
C375 a_81_n12# a_81_32# 0
C376 a_269_356# a_119_236# 0.0039f
C377 a_385_n12# gnd 0.12911f
C378 gnd b1 0.15401f
C379 a_385_236# c2 0.12204f
C380 a_81_236# a_81_280# 0
C381 a3 a_15_404# 0.03159f
C382 a_81_n12# gnd 0.22367f
C383 a_167_n16# 0 0.07952f
C384 a_471_n12# 0 0.09892f
C385 a_414_32# 0 0.27024f
C386 a_167_32# 0 0.07855f
C387 s0 0 0.67099f
C388 a_385_n12# 0 0.60494f
C389 a_193_n16# 0 0.30596f
C390 a_81_n12# 0 0.69259f
C391 a_15_32# 0 0.34378f
C392 b0 0 0.77762f
C393 a0 0 0.69586f
C394 a_193_108# 0 0.07273f
C395 a_167_108# 0 0.07952f
C396 a_471_112# 0 0.09892f
C397 a_414_156# 0 0.27024f
C398 a_203_156# 0 0.07467f
C399 a_167_156# 0 0.07855f
C400 s1 0 0.67099f
C401 a_385_112# 0 0.60494f
C402 c1 0 2.41955f
C403 a_231_108# 0 0.30596f
C404 a_81_112# 0 0.69259f
C405 a_15_156# 0 0.34378f
C406 b1 0 0.77762f
C407 a1 0 0.69586f
C408 a_231_232# 0 0.07273f
C409 a_193_232# 0 0.07273f
C410 a_167_232# 0 0.07952f
C411 a_471_236# 0 0.09892f
C412 a_414_280# 0 0.27024f
C413 a_241_280# 0 0.07467f
C414 a_203_280# 0 0.07467f
C415 a_167_280# 0 0.07855f
C416 s2 0 0.67099f
C417 a_385_236# 0 0.60494f
C418 c2 0 2.333f
C419 a_269_232# 0 0.30596f
C420 a_81_236# 0 0.69259f
C421 a_15_280# 0 0.34378f
C422 b2 0 0.77762f
C423 a2 0 0.69586f
C424 a_269_356# 0 0.07273f
C425 a_231_356# 0 0.07273f
C426 a_193_356# 0 0.07273f
C427 a_167_356# 0 0.07952f
C428 a_499_360# 0 0.09892f
C429 a_471_360# 0 0.09892f
C430 a_414_404# 0 0.27024f
C431 a_279_404# 0 0.07467f
C432 a_241_404# 0 0.07467f
C433 a_203_404# 0 0.07467f
C434 a_167_404# 0 0.07855f
C435 c4 0 2.32156f
C436 s3 0 0.67099f
C437 a_385_360# 0 0.60494f
C438 c3 0 2.24476f
C439 a_307_356# 0 0.30596f
C440 a_119_360# 0 2.96947f
C441 a_53_236# 0 2.55668f
C442 a_119_236# 0 3.41899f
C443 a_53_112# 0 3.27098f
C444 a_119_112# 0 4.19715f
C445 a_53_n12# 0 3.97213f
C446 a_119_n12# 0 4.97301f
C447 c0 0 6.90671f
C448 a_81_360# 0 0.69259f
C449 a_53_360# 0 2.11472f
C450 a_15_404# 0 0.34378f
C451 b3 0 0.77762f
C452 a3 0 0.69586f
C453 gnd 0 7.09248f
C454 vdd 0 0.10305p

.ends CLA4_CORE_POST

.subckt CLA4_REG_POST clk a0_in a1_in a2_in a3_in b0_in b1_in b2_in b3_in cin_in sum0 sum1 sum2 sum3 cout vdd gnd
M1000 a_1324_438# vdd vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1001 a_159_320# a_87_276# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.81p pd=2.7u as=1.134p ps=4.86u
M1002 a_621_176# a1_q vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1003 a_781_464# a_659_276# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1004 a_295_420# vdd a_383_422# gnd CMOSN w=0.54u l=0.18u
+  ad=0.5832p pd=3.24u as=0.243p ps=1.44u
M1005 a_87_n12# a_27_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1006 a_1391_n12# a_1331_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1007 a_1535_n10# cin_q gnd gnd CMOSN w=0.54u l=0.18u
+  ad=0.243p pd=1.44u as=0.3402p ps=2.34u
M1008 a_1031_132# a_1024_150# a_1119_178# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7776p pd=3.6u as=0.324p ps=1.62u
M1009 vdd b0_q a_555_32# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1010 b3_q b3_q vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1011 a_954_320# a_809_132# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1012 a_1119_34# a_1091_n12# vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.324p pd=1.62u as=0.4536p ps=2.7u
M1013 a_383_278# a_355_276# gnd gnd CMOSN w=0.54u l=0.18u
+  ad=0.243p pd=1.44u as=0.3402p ps=2.34u
M1014 a_1024_150# vdd gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1015 a1_q a1_q vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1016 a_27_132# a_20_150# a_15_132# gnd CMOSN w=0.9u l=0.18u
+  ad=0.972p pd=3.96u as=0.405p ps=1.8u
M1017 gnd a_621_276# a_659_276# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1018 s3_d a_847_276# a_963_416# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1019 sum3 a_1024_438# a_1235_422# gnd CMOSN w=0.54u l=0.18u
+  ad=0.5832p pd=3.24u as=0.243p ps=1.44u
M1020 a_1535_422# cout gnd gnd CMOSN w=0.54u l=0.18u
+  ad=0.243p pd=1.44u as=0.3402p ps=2.34u
M1021 a_707_32# a_659_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1022 a_231_n10# a0_q gnd gnd CMOSN w=0.54u l=0.18u
+  ad=0.243p pd=1.44u as=0.3402p ps=2.34u
M1023 a_781_320# a_593_132# a_743_320# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1024 a_27_132# vdd a_115_134# gnd CMOSN w=0.54u l=0.18u
+  ad=0.5832p pd=3.24u as=0.243p ps=1.44u
M1025 a_1235_278# sum2 gnd gnd CMOSN w=0.54u l=0.18u
+  ad=0.243p pd=1.44u as=0.3402p ps=2.34u
M1026 gnd a_593_132# a_771_416# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1027 b0_q b0_q vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1028 a1_q vdd a_159_132# gnd CMOSN w=0.9u l=0.18u
+  ad=0.972p pd=3.96u as=0.405p ps=1.8u
M1029 a_383_466# a_355_420# vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.324p pd=1.62u as=0.4536p ps=2.7u
M1030 a_1024_294# vdd vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1031 vdd a_659_n12# a_954_32# vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1032 gnd a_847_276# a_925_420# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1033 a_659_420# a_621_420# a_659_464# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1034 a_733_272# a_659_n12# a_707_272# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1035 a_27_276# vdd a_15_320# vdd CMOSP w=1.8u l=0.18u
+  ad=1.944p pd=5.76u as=0.81p ps=2.7u
M1036 gnd a_925_132# s1_d gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1037 b1_q a_288_150# a_499_134# gnd CMOSN w=0.54u l=0.18u
+  ad=0.5832p pd=3.24u as=0.243p ps=1.44u
M1038 a_1019_420# s3_d gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.405p pd=1.8u as=0.567p ps=3.06u
M1039 b0_q vdd a_427_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.972p pd=3.96u as=0.405p ps=1.8u
M1040 a_295_132# vdd a_283_176# vdd CMOSP w=1.8u l=0.18u
+  ad=1.944p pd=5.76u as=0.81p ps=2.7u
M1041 a_1331_n12# a_1324_6# a_1319_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.972p pd=3.96u as=0.405p ps=1.8u
M1042 a_555_320# a2_q vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1043 a_27_276# a_20_294# a_115_322# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7776p pd=3.6u as=0.324p ps=1.62u
M1044 cout_d a_847_416# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1045 a_15_176# a1_in vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.81p pd=2.7u as=1.134p ps=4.86u
M1046 a_1235_466# sum3 vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.324p pd=1.62u as=0.4536p ps=2.7u
M1047 a_555_416# a3_q gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1048 gnd b0_q a_621_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1049 a2_q a_20_294# a_159_320# vdd CMOSP w=1.8u l=0.18u
+  ad=1.944p pd=5.76u as=0.81p ps=2.7u
M1050 vdd a_659_420# a_954_464# vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1051 a_1091_132# a_1031_132# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1052 a_963_n16# a_659_n12# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1053 a_115_178# a_87_132# vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.324p pd=1.62u as=0.4536p ps=2.7u
M1054 b2_q vdd a_499_322# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7776p pd=3.6u as=0.324p ps=1.62u
M1055 a_159_176# a_87_132# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.81p pd=2.7u as=1.134p ps=4.86u
M1056 cin_q a_1324_6# a_1535_n10# gnd CMOSN w=0.54u l=0.18u
+  ad=0.5832p pd=3.24u as=0.243p ps=1.44u
M1057 a_743_464# a_659_132# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1058 a_295_276# vdd a_383_278# gnd CMOSN w=0.54u l=0.18u
+  ad=0.5832p pd=3.24u as=0.243p ps=1.44u
M1059 a_707_320# cin_q vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1060 a_20_6# vdd gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1061 a_925_n12# a_659_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1062 a_1031_n12# a_1024_6# a_1119_34# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7776p pd=3.6u as=0.324p ps=1.62u
M1063 a_707_416# cin_q gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1064 cout a_1324_438# a_1535_422# gnd CMOSN w=0.54u l=0.18u
+  ad=0.5832p pd=3.24u as=0.243p ps=1.44u
M1065 a_1287_n12# sum0 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1066 a_555_176# b1_q a_555_128# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1067 a_954_176# a_771_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1068 a_809_132# a_771_128# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1069 a_383_n10# a_355_n12# gnd gnd CMOSN w=0.54u l=0.18u
+  ad=0.243p pd=1.44u as=0.3402p ps=2.34u
M1070 sum2 a_1024_294# a_1235_278# gnd CMOSN w=0.54u l=0.18u
+  ad=0.5832p pd=3.24u as=0.243p ps=1.44u
M1071 a_355_n12# a_295_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1072 a_295_420# a_288_438# a_383_466# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7776p pd=3.6u as=0.324p ps=1.62u
M1073 b1_q b1_q gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1074 a_231_422# a3_q gnd gnd CMOSN w=0.54u l=0.18u
+  ad=0.243p pd=1.44u as=0.3402p ps=2.34u
M1075 a_659_420# a_593_420# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1076 a_771_128# a_593_132# a_743_176# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1077 a_427_420# a_355_420# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.405p pd=1.8u as=0.567p ps=3.06u
M1078 a_593_n12# a_555_32# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1079 a0_q vdd a_231_34# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7776p pd=3.6u as=0.324p ps=1.62u
M1080 a_1031_420# a_1024_438# a_1019_420# gnd CMOSN w=0.9u l=0.18u
+  ad=0.972p pd=3.96u as=0.405p ps=1.8u
M1081 a_1319_420# cout_d gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.405p pd=1.8u as=0.567p ps=3.06u
M1082 a_781_320# a_659_276# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1083 sum0 sum0 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1084 a_1024_150# vdd vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1085 gnd a_809_132# a_925_276# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1086 a_809_416# a_659_276# a_771_416# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1087 a_27_132# vdd a_15_176# vdd CMOSP w=1.8u l=0.18u
+  ad=1.944p pd=5.76u as=0.81p ps=2.7u
M1088 gnd a_925_276# s2_d gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1089 sum3 vdd a_1235_466# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7776p pd=3.6u as=0.324p ps=1.62u
M1090 a_1535_466# cout vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.324p pd=1.62u as=0.4536p ps=2.7u
M1091 a_87_420# a_27_420# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1092 a_1019_276# s2_d gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.405p pd=1.8u as=0.567p ps=3.06u
M1093 b2_q b2_q vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1094 a_383_134# a_355_132# gnd gnd CMOSN w=0.54u l=0.18u
+  ad=0.243p pd=1.44u as=0.3402p ps=2.34u
M1095 gnd a_621_132# a_659_132# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1096 a_555_176# a1_q vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1097 a_27_132# a_20_150# a_115_178# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7776p pd=3.6u as=0.324p ps=1.62u
M1098 a_743_464# a_593_n12# a_707_464# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1099 a_283_32# b0_in vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.81p pd=2.7u as=1.134p ps=4.86u
M1100 gnd a_593_n12# a_733_n16# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1101 cin_q cin_q vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1102 a_733_n16# a_593_n12# a_707_32# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1103 a1_q a_20_150# a_159_176# vdd CMOSP w=1.8u l=0.18u
+  ad=1.944p pd=5.76u as=0.81p ps=2.7u
M1104 a_925_420# a_847_276# a_925_464# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1105 a3_q a_20_438# a_231_422# gnd CMOSN w=0.54u l=0.18u
+  ad=0.5832p pd=3.24u as=0.243p ps=1.44u
M1106 a_1235_134# sum1 gnd gnd CMOSN w=0.54u l=0.18u
+  ad=0.243p pd=1.44u as=0.3402p ps=2.34u
M1107 a_1019_464# s3_d vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.81p pd=2.7u as=1.134p ps=4.86u
M1108 a_1163_n12# a_1091_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.405p pd=1.8u as=0.567p ps=3.06u
M1109 b1_q vdd a_499_178# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7776p pd=3.6u as=0.324p ps=1.62u
M1110 a_383_322# a_355_276# vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.324p pd=1.62u as=0.4536p ps=2.7u
M1111 a_954_32# cin_q vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1112 cout_d a_847_416# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1113 a_707_176# cin_q vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1114 a_659_276# a_621_276# a_659_320# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1115 a_295_n12# vdd a_383_n10# gnd CMOSN w=0.54u l=0.18u
+  ad=0.5832p pd=3.24u as=0.243p ps=1.44u
M1116 a_1419_34# a_1391_n12# vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.324p pd=1.62u as=0.4536p ps=2.7u
M1117 a_20_6# vdd vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1118 a_555_320# b2_q a_555_272# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1119 a_1235_34# sum0 vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.324p pd=1.62u as=0.4536p ps=2.7u
M1120 a_1235_322# sum2 vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.324p pd=1.62u as=0.4536p ps=2.7u
M1121 b3_q vdd a_427_420# gnd CMOSN w=0.9u l=0.18u
+  ad=0.972p pd=3.96u as=0.405p ps=1.8u
M1122 vdd a_659_276# a_954_320# vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1123 a_925_32# a_659_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1124 a_288_6# vdd gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1125 a_1331_420# a_1324_438# a_1319_420# gnd CMOSN w=0.9u l=0.18u
+  ad=0.972p pd=3.96u as=0.405p ps=1.8u
M1126 cin_q cin_q gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1127 a_659_276# a_593_276# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1128 a_231_278# a2_q gnd gnd CMOSN w=0.54u l=0.18u
+  ad=0.243p pd=1.44u as=0.3402p ps=2.34u
M1129 a_963_416# a_659_420# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1130 gnd b3_q a_621_420# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1131 a_771_n12# a_733_n16# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1132 a_427_276# a_355_276# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.405p pd=1.8u as=0.567p ps=3.06u
M1133 cout vdd a_1535_466# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7776p pd=3.6u as=0.324p ps=1.62u
M1134 a_1031_276# a_1024_294# a_1019_276# gnd CMOSN w=0.9u l=0.18u
+  ad=0.972p pd=3.96u as=0.405p ps=1.8u
M1135 a_295_132# vdd a_383_134# gnd CMOSN w=0.54u l=0.18u
+  ad=0.5832p pd=3.24u as=0.243p ps=1.44u
M1136 a_809_132# a_771_128# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1137 a_743_320# a_659_132# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1138 a_771_416# a_659_132# a_733_416# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1139 a_87_276# a_27_276# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1140 a_295_n12# vdd a_283_32# vdd CMOSP w=1.8u l=0.18u
+  ad=1.944p pd=5.76u as=0.81p ps=2.7u
M1141 b1_q b1_q vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1142 a_925_420# a_659_420# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1143 a_659_464# a_593_420# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1144 a_20_438# vdd gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1145 a_231_466# a3_q vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.324p pd=1.62u as=0.4536p ps=2.7u
M1146 s1_d a_771_n12# a_963_128# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1147 a_283_n12# b0_in gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.405p pd=1.8u as=0.567p ps=3.06u
M1148 sum1 a_1024_150# a_1235_134# gnd CMOSN w=0.54u l=0.18u
+  ad=0.5832p pd=3.24u as=0.243p ps=1.44u
M1149 a_1287_420# sum3 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1150 a_427_464# a_355_420# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.81p pd=2.7u as=1.134p ps=4.86u
M1151 sum0 vdd a_1163_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.972p pd=3.96u as=0.405p ps=1.8u
M1152 a_1031_420# vdd a_1019_464# vdd CMOSP w=1.8u l=0.18u
+  ad=1.944p pd=5.76u as=0.81p ps=2.7u
M1153 a_1463_n12# a_1391_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.405p pd=1.8u as=0.567p ps=3.06u
M1154 a_115_n10# a_87_n12# gnd gnd CMOSN w=0.54u l=0.18u
+  ad=0.243p pd=1.44u as=0.3402p ps=2.34u
M1155 a_1319_464# cout_d vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.81p pd=2.7u as=1.134p ps=4.86u
M1156 a_295_276# a_288_294# a_383_322# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7776p pd=3.6u as=0.324p ps=1.62u
M1157 a_499_34# b0_q vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.324p pd=1.62u as=0.4536p ps=2.7u
M1158 a2_q a_20_294# a_231_278# gnd CMOSN w=0.54u l=0.18u
+  ad=0.5832p pd=3.24u as=0.243p ps=1.44u
M1159 a_355_420# a_295_420# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1160 a_355_n12# a_295_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1161 a_621_n12# a0_q gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1162 gnd a_593_132# a_771_128# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1163 gnd a_593_276# a_809_272# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1164 a_87_420# a_27_420# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1165 a_383_178# a_355_132# vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.324p pd=1.62u as=0.4536p ps=2.7u
M1166 a_707_32# cin_q vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1167 a_1331_n12# a_1324_6# a_1419_34# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7776p pd=3.6u as=0.324p ps=1.62u
M1168 gnd a_771_n12# a_925_132# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1169 a_659_132# a_621_132# a_659_176# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1170 a_847_416# a_593_420# a_819_464# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1171 a_593_420# a_555_464# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1172 sum2 vdd a_1235_322# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7776p pd=3.6u as=0.324p ps=1.62u
M1173 sum0 vdd a_1235_34# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7776p pd=3.6u as=0.324p ps=1.62u
M1174 a_1019_132# s1_d gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.405p pd=1.8u as=0.567p ps=3.06u
M1175 a0_q a0_q gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1176 sum3 sum3 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1177 a3_q vdd a_231_466# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7776p pd=3.6u as=0.324p ps=1.62u
M1178 a_743_320# a_593_n12# a_707_320# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1179 a_1235_178# sum1 vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.324p pd=1.62u as=0.4536p ps=2.7u
M1180 a_555_128# a1_q gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1181 gnd a_593_n12# a_733_416# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1182 b2_q vdd a_427_276# gnd CMOSN w=0.9u l=0.18u
+  ad=0.972p pd=3.96u as=0.405p ps=1.8u
M1183 vdd a_659_132# a_954_176# vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1184 a_925_276# a_809_132# a_925_320# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1185 gnd b2_q a_621_276# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1186 a_1287_n12# sum0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1187 b0_q vdd a_499_34# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7776p pd=3.6u as=0.324p ps=1.62u
M1188 a_1019_320# s2_d vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.81p pd=2.7u as=1.134p ps=4.86u
M1189 a_499_422# b3_q gnd gnd CMOSN w=0.54u l=0.18u
+  ad=0.243p pd=1.44u as=0.3402p ps=2.34u
M1190 s0_d a_925_n12# a_954_32# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1191 a_743_176# a_659_132# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1192 a_1163_420# a_1091_420# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.405p pd=1.8u as=0.567p ps=3.06u
M1193 a_295_n12# a_288_6# a_283_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.972p pd=3.96u as=0.405p ps=1.8u
M1194 a_707_128# cin_q gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1195 b3_q a_288_438# a_427_464# vdd CMOSP w=1.8u l=0.18u
+  ad=1.944p pd=5.76u as=0.81p ps=2.7u
M1196 a_15_n12# a0_in gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.405p pd=1.8u as=0.567p ps=3.06u
M1197 cin_q vdd a_1463_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.972p pd=3.96u as=0.405p ps=1.8u
M1198 a_1331_420# vdd a_1319_464# vdd CMOSP w=1.8u l=0.18u
+  ad=1.944p pd=5.76u as=0.81p ps=2.7u
M1199 a_659_32# a_593_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1200 a_925_276# a_659_276# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1201 a_20_294# vdd gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1202 a_27_n12# vdd a_115_n10# gnd CMOSN w=0.54u l=0.18u
+  ad=0.5832p pd=3.24u as=0.243p ps=1.44u
M1203 a_621_420# b3_q a_621_464# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1204 s2_d a_809_132# a_963_272# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1205 a_1091_n12# a_1031_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1206 a_1163_32# a_1091_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.81p pd=2.7u as=1.134p ps=4.86u
M1207 a_1287_276# sum2 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1208 a_1119_422# a_1091_420# gnd gnd CMOSN w=0.54u l=0.18u
+  ad=0.243p pd=1.44u as=0.3402p ps=2.34u
M1209 a_925_n12# cin_q a_925_32# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1210 a_295_132# a_288_150# a_383_178# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7776p pd=3.6u as=0.324p ps=1.62u
M1211 a_659_132# a_593_132# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1212 a_231_134# a1_q gnd gnd CMOSN w=0.54u l=0.18u
+  ad=0.243p pd=1.44u as=0.3402p ps=2.34u
M1213 a_707_464# a_659_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1214 a_159_n12# a_87_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.405p pd=1.8u as=0.567p ps=3.06u
M1215 a_355_276# a_295_276# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1216 a_733_n16# a_659_n12# a_707_n16# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1217 a_427_132# a_355_132# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.405p pd=1.8u as=0.567p ps=3.06u
M1218 a_288_438# vdd gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1219 gnd a_593_132# a_771_272# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1220 a_1031_132# a_1024_150# a_1019_132# gnd CMOSN w=0.9u l=0.18u
+  ad=0.972p pd=3.96u as=0.405p ps=1.8u
M1221 a_925_464# a_659_420# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1222 a_20_438# vdd vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1223 cout cout gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1224 a_427_32# a_355_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.81p pd=2.7u as=1.134p ps=4.86u
M1225 a_1287_420# sum3 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1226 sum1 vdd a_1235_178# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7776p pd=3.6u as=0.324p ps=1.62u
M1227 a_593_276# a_555_320# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1228 a_87_132# a_27_132# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1229 sum2 sum2 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1230 a_1535_34# cin_q vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.324p pd=1.62u as=0.4536p ps=2.7u
M1231 a_659_320# a_593_276# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1232 a_231_322# a2_q vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.324p pd=1.62u as=0.4536p ps=2.7u
M1233 a_355_420# a_295_420# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1234 a_743_176# a_593_n12# a_707_176# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1235 a_427_320# a_355_276# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.81p pd=2.7u as=1.134p ps=4.86u
M1236 a_555_272# a2_q gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1237 a_1031_276# vdd a_1019_320# vdd CMOSP w=1.8u l=0.18u
+  ad=1.944p pd=5.76u as=0.81p ps=2.7u
M1238 a_925_132# a_771_n12# a_925_176# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1239 a_283_420# b3_in gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.405p pd=1.8u as=0.567p ps=3.06u
M1240 a1_q a_20_150# a_231_134# gnd CMOSN w=0.54u l=0.18u
+  ad=0.5832p pd=3.24u as=0.243p ps=1.44u
M1241 a_593_420# a_555_464# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1242 a_1463_420# a_1391_420# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.405p pd=1.8u as=0.567p ps=3.06u
M1243 sum3 vdd a_1163_420# gnd CMOSN w=0.9u l=0.18u
+  ad=0.972p pd=3.96u as=0.405p ps=1.8u
M1244 a_1024_6# vdd gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1245 a_1019_176# s1_d vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.81p pd=2.7u as=1.134p ps=4.86u
M1246 a_87_276# a_27_276# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1247 a_1119_n10# a_1091_n12# gnd gnd CMOSN w=0.54u l=0.18u
+  ad=0.243p pd=1.44u as=0.3402p ps=2.34u
M1248 sum3 sum3 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1249 a_231_34# a0_q vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.324p pd=1.62u as=0.4536p ps=2.7u
M1250 a_27_n12# a_20_6# a_15_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.972p pd=3.96u as=0.405p ps=1.8u
M1251 a_499_278# b2_q gnd gnd CMOSN w=0.54u l=0.18u
+  ad=0.243p pd=1.44u as=0.3402p ps=2.34u
M1252 a_621_420# a3_q gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1253 a_1163_276# a_1091_276# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.405p pd=1.8u as=0.567p ps=3.06u
M1254 a_707_272# cin_q gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1255 a_1391_n12# a_1331_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1256 gnd a_593_420# a_847_416# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1257 a_1031_420# vdd a_1119_422# gnd CMOSN w=0.54u l=0.18u
+  ad=0.5832p pd=3.24u as=0.243p ps=1.44u
M1258 sum0 a_1024_6# a_1163_32# vdd CMOSP w=1.8u l=0.18u
+  ad=1.944p pd=5.76u as=0.81p ps=2.7u
M1259 a_1419_422# a_1391_420# gnd gnd CMOSN w=0.54u l=0.18u
+  ad=0.243p pd=1.44u as=0.3402p ps=2.34u
M1260 a2_q vdd a_231_322# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7776p pd=3.6u as=0.324p ps=1.62u
M1261 a0_q vdd a_159_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.972p pd=3.96u as=0.405p ps=1.8u
M1262 a3_q a3_q gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1263 b1_q vdd a_427_132# gnd CMOSN w=0.9u l=0.18u
+  ad=0.972p pd=3.96u as=0.405p ps=1.8u
M1264 a_1119_278# a_1091_276# gnd gnd CMOSN w=0.54u l=0.18u
+  ad=0.243p pd=1.44u as=0.3402p ps=2.34u
M1265 a_499_466# b3_q vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.324p pd=1.62u as=0.4536p ps=2.7u
M1266 a_963_128# a_659_132# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1267 gnd b1_q a_621_132# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1268 a_847_276# a_809_272# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1269 a_1163_464# a_1091_420# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.81p pd=2.7u as=1.134p ps=4.86u
M1270 s3_d a_925_420# a_954_464# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1271 gnd a_925_n12# s0_d gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1272 a_288_294# vdd gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1273 b0_q a_288_6# a_427_32# vdd CMOSP w=1.8u l=0.18u
+  ad=1.944p pd=5.76u as=0.81p ps=2.7u
M1274 a_1019_32# s0_d vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.81p pd=2.7u as=1.134p ps=4.86u
M1275 cin_q vdd a_1535_34# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7776p pd=3.6u as=0.324p ps=1.62u
M1276 a_771_128# a_659_132# a_733_128# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1277 a_809_272# a_659_276# a_771_272# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1278 b2_q a_288_294# a_427_320# vdd CMOSP w=1.8u l=0.18u
+  ad=1.944p pd=5.76u as=0.81p ps=2.7u
M1279 a_1119_466# a_1091_420# vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.324p pd=1.62u as=0.4536p ps=2.7u
M1280 a_659_n12# a_621_n12# a_659_32# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1281 a_925_132# a_659_132# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1282 a_20_150# vdd gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1283 a_659_176# a_593_132# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1284 a_231_178# a1_q vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.324p pd=1.62u as=0.4536p ps=2.7u
M1285 a_819_464# a_659_420# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1286 a_593_n12# a_555_32# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1287 a_295_420# a_288_438# a_283_420# gnd CMOSN w=0.9u l=0.18u
+  ad=0.972p pd=3.96u as=0.405p ps=1.8u
M1288 a_621_276# b2_q a_621_320# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1289 a_1287_132# sum1 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1290 a_288_438# vdd vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1291 a_15_420# a3_in gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.405p pd=1.8u as=0.567p ps=3.06u
M1292 a_427_176# a_355_132# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.81p pd=2.7u as=1.134p ps=4.86u
M1293 cout vdd a_1463_420# gnd CMOSN w=0.9u l=0.18u
+  ad=0.972p pd=3.96u as=0.405p ps=1.8u
M1294 a_1324_6# vdd gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1295 a_383_34# a_355_n12# vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.324p pd=1.62u as=0.4536p ps=2.7u
M1296 a_1031_132# vdd a_1019_176# vdd CMOSP w=1.8u l=0.18u
+  ad=1.944p pd=5.76u as=0.81p ps=2.7u
M1297 cout cout vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1298 a_1031_n12# vdd a_1119_n10# gnd CMOSN w=0.54u l=0.18u
+  ad=0.5832p pd=3.24u as=0.243p ps=1.44u
M1299 a_707_320# a_659_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1300 a_1091_420# a_1031_420# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1301 a_283_276# b2_in gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.405p pd=1.8u as=0.567p ps=3.06u
M1302 a_355_132# a_295_132# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1303 a_115_422# a_87_420# gnd gnd CMOSN w=0.54u l=0.18u
+  ad=0.243p pd=1.44u as=0.3402p ps=2.34u
M1304 sum2 vdd a_1163_276# gnd CMOSN w=0.9u l=0.18u
+  ad=0.972p pd=3.96u as=0.405p ps=1.8u
M1305 a_733_416# a_659_n12# a_707_416# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1306 vdd b3_q a_555_464# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1307 a_87_132# a_27_132# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1308 a_621_32# a0_q vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1309 a_925_320# a_659_276# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1310 a_555_32# b0_q a_555_n16# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1311 a_20_294# vdd vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1312 a_159_420# a_87_420# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.405p pd=1.8u as=0.567p ps=3.06u
M1313 a_1331_420# vdd a_1419_422# gnd CMOSN w=0.54u l=0.18u
+  ad=0.5832p pd=3.24u as=0.243p ps=1.44u
M1314 a_621_276# a2_q gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1315 a_1287_276# sum2 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1316 a_593_132# a_555_176# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1317 b0_q b0_q gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1318 sum1 sum1 gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1319 a_1031_276# vdd a_1119_278# gnd CMOSN w=0.54u l=0.18u
+  ad=0.5832p pd=3.24u as=0.243p ps=1.44u
M1320 a_283_464# b3_in vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.81p pd=2.7u as=1.134p ps=4.86u
M1321 a1_q vdd a_231_178# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7776p pd=3.6u as=0.324p ps=1.62u
M1322 a_1463_32# a_1391_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.81p pd=2.7u as=1.134p ps=4.86u
M1323 a_15_32# a0_in vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.81p pd=2.7u as=1.134p ps=4.86u
M1324 a_355_276# a_295_276# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1325 sum3 a_1024_438# a_1163_464# vdd CMOSP w=1.8u l=0.18u
+  ad=1.944p pd=5.76u as=0.81p ps=2.7u
M1326 a0_q a_20_6# a_231_n10# gnd CMOSN w=0.54u l=0.18u
+  ad=0.5832p pd=3.24u as=0.243p ps=1.44u
M1327 a2_q a2_q gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1328 a_1463_464# a_1391_420# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.81p pd=2.7u as=1.134p ps=4.86u
M1329 gnd a_593_n12# a_733_128# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1330 a_621_464# a3_q vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1331 a_963_272# a_659_276# gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1332 a_1024_6# vdd vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1333 a_593_276# a_555_320# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1334 a_1031_n12# vdd a_1019_32# vdd CMOSP w=1.8u l=0.18u
+  ad=1.944p pd=5.76u as=0.81p ps=2.7u
M1335 sum2 sum2 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1336 gnd a_621_n12# a_659_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1337 a_1031_420# a_1024_438# a_1119_466# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7776p pd=3.6u as=0.324p ps=1.62u
M1338 a_499_134# b1_q gnd gnd CMOSN w=0.54u l=0.18u
+  ad=0.243p pd=1.44u as=0.3402p ps=2.34u
M1339 a_1419_466# a_1391_420# vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.324p pd=1.62u as=0.4536p ps=2.7u
M1340 a_159_32# a_87_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.81p pd=2.7u as=1.134p ps=4.86u
M1341 a_1583_420# cout gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1342 a_1163_132# a_1091_132# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.405p pd=1.8u as=0.567p ps=3.06u
M1343 a_1024_438# vdd gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1344 a3_q a3_q vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1345 a_771_272# a_659_132# a_733_272# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1346 b1_q a_288_150# a_427_176# vdd CMOSP w=1.8u l=0.18u
+  ad=1.944p pd=5.76u as=0.81p ps=2.7u
M1347 a_27_420# a_20_438# a_15_420# gnd CMOSN w=0.9u l=0.18u
+  ad=0.972p pd=3.96u as=0.405p ps=1.8u
M1348 a_295_n12# a_288_6# a_383_34# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7776p pd=3.6u as=0.324p ps=1.62u
M1349 a_288_6# vdd vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1350 a_295_276# a_288_294# a_283_276# gnd CMOSN w=0.9u l=0.18u
+  ad=0.972p pd=3.96u as=0.405p ps=1.8u
M1351 a_1391_420# a_1331_420# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1352 a_621_132# b1_q a_621_176# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1353 a_819_464# a_593_276# a_781_464# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1354 a_27_420# vdd a_115_422# gnd CMOSN w=0.54u l=0.18u
+  ad=0.5832p pd=3.24u as=0.243p ps=1.44u
M1355 a_15_276# a2_in gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.405p pd=1.8u as=0.567p ps=3.06u
M1356 a_1119_134# a_1091_132# gnd gnd CMOSN w=0.54u l=0.18u
+  ad=0.243p pd=1.44u as=0.3402p ps=2.34u
M1357 a_499_322# b2_q vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.324p pd=1.62u as=0.4536p ps=2.7u
M1358 a3_q vdd a_159_420# gnd CMOSN w=0.9u l=0.18u
+  ad=0.972p pd=3.96u as=0.405p ps=1.8u
M1359 a_1091_276# a_1031_276# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1360 a_707_176# a_659_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1361 a_1163_320# a_1091_276# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.81p pd=2.7u as=1.134p ps=4.86u
M1362 s2_d a_925_276# a_954_320# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1363 a_1419_n10# a_1391_n12# gnd gnd CMOSN w=0.54u l=0.18u
+  ad=0.243p pd=1.44u as=0.3402p ps=2.34u
M1364 a_115_278# a_87_276# gnd gnd CMOSN w=0.54u l=0.18u
+  ad=0.243p pd=1.44u as=0.3402p ps=2.34u
M1365 a_288_150# vdd gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1366 a_771_n12# a_733_n16# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1367 gnd a_925_420# s3_d gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1368 a_925_176# a_659_132# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1369 a_20_150# vdd vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1370 b3_q a_288_438# a_499_422# gnd CMOSN w=0.54u l=0.18u
+  ad=0.5832p pd=3.24u as=0.243p ps=1.44u
M1371 a_1091_n12# a_1031_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1372 a_1235_n10# sum0 gnd gnd CMOSN w=0.54u l=0.18u
+  ad=0.243p pd=1.44u as=0.3402p ps=2.34u
M1373 a_159_276# a_87_276# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.405p pd=1.8u as=0.567p ps=3.06u
M1374 a_295_420# vdd a_283_464# vdd CMOSP w=1.8u l=0.18u
+  ad=1.944p pd=5.76u as=0.81p ps=2.7u
M1375 a0_q a0_q vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1376 a_1287_132# sum1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1377 a_15_464# a3_in vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.81p pd=2.7u as=1.134p ps=4.86u
M1378 cout a_1324_438# a_1463_464# vdd CMOSP w=1.8u l=0.18u
+  ad=1.944p pd=5.76u as=0.81p ps=2.7u
M1379 cin_q a_1324_6# a_1463_32# vdd CMOSP w=1.8u l=0.18u
+  ad=1.944p pd=5.76u as=0.81p ps=2.7u
M1380 a_27_n12# vdd a_15_32# vdd CMOSP w=1.8u l=0.18u
+  ad=1.944p pd=5.76u as=0.81p ps=2.7u
M1381 a_1119_322# a_1091_276# vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.324p pd=1.62u as=0.4536p ps=2.7u
M1382 a_1091_420# a_1031_420# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1383 a_847_276# a_809_272# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1384 a_355_132# a_295_132# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1385 a_115_466# a_87_420# vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.324p pd=1.62u as=0.4536p ps=2.7u
M1386 a_288_294# vdd vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1387 a_847_416# a_659_420# a_809_416# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1388 gnd a_593_n12# a_733_272# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1389 a_159_464# a_87_420# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.81p pd=2.7u as=1.134p ps=4.86u
M1390 a_1331_420# a_1324_438# a_1419_466# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7776p pd=3.6u as=0.324p ps=1.62u
M1391 a_283_132# b1_in gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.405p pd=1.8u as=0.567p ps=3.06u
M1392 a0_q a_20_6# a_159_32# vdd CMOSP w=1.8u l=0.18u
+  ad=1.944p pd=5.76u as=0.81p ps=2.7u
M1393 sum1 vdd a_1163_132# gnd CMOSN w=0.9u l=0.18u
+  ad=0.972p pd=3.96u as=0.405p ps=1.8u
M1394 a_593_132# a_555_176# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1395 a_115_34# a_87_n12# vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.324p pd=1.62u as=0.4536p ps=2.7u
M1396 vdd b2_q a_555_320# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1397 a_1324_438# vdd gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1398 a_621_n12# b0_q a_621_32# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1399 a_1319_32# cin_in vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.81p pd=2.7u as=1.134p ps=4.86u
M1400 sum1 sum1 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1401 a_555_464# b3_q a_555_416# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1402 a_555_32# a0_q vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1403 a_621_132# a1_q gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1404 a_954_464# a_847_276# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1405 a_1024_294# vdd gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1406 s0_d cin_q a_963_n16# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=0.648p ps=2.52u
M1407 a_27_276# a_20_294# a_15_276# gnd CMOSN w=0.9u l=0.18u
+  ad=0.972p pd=3.96u as=0.405p ps=1.8u
M1408 a_499_n10# b0_q gnd gnd CMOSN w=0.54u l=0.18u
+  ad=0.243p pd=1.44u as=0.3402p ps=2.34u
M1409 a_1031_132# vdd a_1119_134# gnd CMOSN w=0.54u l=0.18u
+  ad=0.5832p pd=3.24u as=0.243p ps=1.44u
M1410 a_283_320# b2_in vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.81p pd=2.7u as=1.134p ps=4.86u
M1411 b3_q b3_q gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1412 a_87_n12# a_27_n12# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1413 sum2 a_1024_294# a_1163_320# vdd CMOSP w=1.8u l=0.18u
+  ad=1.944p pd=5.76u as=0.81p ps=2.7u
M1414 a1_q a1_q gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1415 a_781_464# a_593_132# a_743_464# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1416 gnd cin_q a_925_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1417 a_27_276# vdd a_115_278# gnd CMOSN w=0.54u l=0.18u
+  ad=0.5832p pd=3.24u as=0.243p ps=1.44u
M1418 a_1331_n12# vdd a_1419_n10# gnd CMOSN w=0.54u l=0.18u
+  ad=0.5832p pd=3.24u as=0.243p ps=1.44u
M1419 a_499_178# b1_q vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.324p pd=1.62u as=0.4536p ps=2.7u
M1420 a_1583_420# cout vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1421 a2_q vdd a_159_276# gnd CMOSN w=0.9u l=0.18u
+  ad=0.972p pd=3.96u as=0.405p ps=1.8u
M1422 a_621_320# a2_q vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1423 a_1019_n12# s0_d gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.405p pd=1.8u as=0.567p ps=3.06u
M1424 a_1024_438# vdd vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1425 a_1163_176# a_1091_132# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.81p pd=2.7u as=1.134p ps=4.86u
M1426 s1_d a_925_132# a_954_176# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1427 sum0 a_1024_6# a_1235_n10# gnd CMOSN w=0.54u l=0.18u
+  ad=0.5832p pd=3.24u as=0.243p ps=1.44u
M1428 a_27_420# vdd a_15_464# vdd CMOSP w=1.8u l=0.18u
+  ad=1.944p pd=5.76u as=0.81p ps=2.7u
M1429 a_1031_276# a_1024_294# a_1119_322# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7776p pd=3.6u as=0.324p ps=1.62u
M1430 b2_q a_288_294# a_499_278# gnd CMOSN w=0.54u l=0.18u
+  ad=0.5832p pd=3.24u as=0.243p ps=1.44u
M1431 a_383_422# a_355_420# gnd gnd CMOSN w=0.54u l=0.18u
+  ad=0.243p pd=1.44u as=0.3402p ps=2.34u
M1432 a_1391_420# a_1331_420# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1433 a2_q a2_q vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1434 a_27_420# a_20_438# a_115_466# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7776p pd=3.6u as=0.324p ps=1.62u
M1435 a_555_464# a3_q vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1436 gnd a_621_420# a_659_420# gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.324p ps=1.62u
M1437 a_1119_178# a_1091_132# vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.324p pd=1.62u as=0.4536p ps=2.7u
M1438 a_555_n16# a0_q gnd gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1439 a3_q a_20_438# a_159_464# vdd CMOSP w=1.8u l=0.18u
+  ad=1.944p pd=5.76u as=0.81p ps=2.7u
M1440 a_295_132# a_288_150# a_283_132# gnd CMOSN w=0.9u l=0.18u
+  ad=0.972p pd=3.96u as=0.405p ps=1.8u
M1441 b0_q a_288_6# a_499_n10# gnd CMOSN w=0.54u l=0.18u
+  ad=0.5832p pd=3.24u as=0.243p ps=1.44u
M1442 a_809_272# a_593_276# a_781_320# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1443 a_15_132# a1_in gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.405p pd=1.8u as=0.567p ps=3.06u
M1444 a_288_150# vdd vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1445 a_1235_422# sum3 gnd gnd CMOSN w=0.54u l=0.18u
+  ad=0.243p pd=1.44u as=0.3402p ps=2.34u
M1446 gnd a_593_276# a_809_416# gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1447 a_27_n12# a_20_6# a_115_34# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7776p pd=3.6u as=0.324p ps=1.62u
M1448 b3_q vdd a_499_466# vdd CMOSP w=0.72u l=0.18u
+  ad=0.7776p pd=3.6u as=0.324p ps=1.62u
M1449 a_1324_6# vdd vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1450 a_1091_132# a_1031_132# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1451 a_1331_n12# vdd a_1319_32# vdd CMOSP w=1.8u l=0.18u
+  ad=1.944p pd=5.76u as=0.81p ps=2.7u
M1452 a_707_464# cin_q vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1453 a_115_134# a_87_132# gnd gnd CMOSN w=0.54u l=0.18u
+  ad=0.243p pd=1.44u as=0.3402p ps=2.34u
M1454 a_733_128# a_659_n12# a_707_128# gnd CMOSN w=1.8u l=0.18u
+  ad=0.648p pd=2.52u as=1.134p ps=4.86u
M1455 vdd b1_q a_555_176# vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=0.648p ps=2.52u
M1456 a_707_n16# cin_q gnd gnd CMOSN w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1457 a_159_132# a_87_132# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.405p pd=1.8u as=0.567p ps=3.06u
M1458 a_295_276# vdd a_283_320# vdd CMOSP w=1.8u l=0.18u
+  ad=1.944p pd=5.76u as=0.81p ps=2.7u
M1459 a_15_320# a2_in vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.81p pd=2.7u as=1.134p ps=4.86u
M1460 a_659_n12# a_593_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.324p pd=1.62u as=0.567p ps=3.06u
M1461 a_1091_276# a_1031_276# vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1462 a_427_n12# a_355_n12# gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.405p pd=1.8u as=0.567p ps=3.06u
M1463 a_283_176# b1_in vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0.81p pd=2.7u as=1.134p ps=4.86u
M1464 sum0 sum0 vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1465 a_1031_n12# a_1024_6# a_1019_n12# gnd CMOSN w=0.9u l=0.18u
+  ad=0.972p pd=3.96u as=0.405p ps=1.8u
M1466 a_1319_n12# cin_in gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.405p pd=1.8u as=0.567p ps=3.06u
M1467 sum1 a_1024_150# a_1163_176# vdd CMOSP w=1.8u l=0.18u
+  ad=1.944p pd=5.76u as=0.81p ps=2.7u
M1468 b2_q b2_q gnd gnd CMOSN w=0.9u l=0.18u
+  ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1469 a_115_322# a_87_276# vdd vdd CMOSP w=0.72u l=0.18u
+  ad=0.324p pd=1.62u as=0.4536p ps=2.7u
C0 a_1331_n12# gnd 0.19054f
C1 b0_q a0_q 0.12896f
C2 gnd a_1391_n12# 0.23555f
C3 a_20_150# a1_in 0.0108f
C4 a_295_420# a_355_420# 0.15541f
C5 vdd b2_q 0.43221f
C6 a_20_438# a3_in 0.0108f
C7 a_621_132# a1_q 0.02472f
C8 a_283_n12# gnd 0
C9 gnd a_1319_420# 0
C10 vdd a_733_n16# 0.05187f
C11 a_555_32# a_593_n12# 0.02712f
C12 vdd a_499_178# 0
C13 b3_q a_593_420# 0.00714f
C14 a_925_n12# gnd 0.12911f
C15 vdd a_427_176# 0
C16 gnd a2_q 0.52411f
C17 gnd a_555_176# 0.11258f
C18 gnd a_809_416# 0.12723f
C19 a_20_438# gnd 0.37742f
C20 vdd a_659_420# 0.24803f
C21 a_1119_422# gnd 0
C22 a_659_276# a_593_276# 1.25743f
C23 vdd a_1324_6# 0.50822f
C24 gnd a_847_416# 0.20545f
C25 a_925_276# a_925_320# 0
C26 a_355_276# a_295_276# 0.15541f
C27 a_1331_420# gnd 0.19054f
C28 a_659_n12# a_733_128# 0.0039f
C29 vdd a_925_176# 0
C30 a_1024_294# sum2 0.43313f
C31 a_159_420# a_20_438# 0
C32 vdd a_15_32# 0
C33 a_1319_n12# gnd 0
C34 vdd a_555_320# 0.17301f
C35 vdd a_954_32# 0.12442f
C36 sum3 a_1024_438# 0.43313f
C37 a_621_276# gnd 0.22367f
C38 cin_q a_593_132# 0.00656f
C39 vdd a_707_176# 0.17567f
C40 a_771_272# gnd 0.12723f
C41 a_771_272# a_659_132# 0.0039f
C42 a_743_176# a_659_132# 0.02947f
C43 a2_in a_20_294# 0.0108f
C44 gnd a_743_176# 0
C45 a_925_420# a_847_276# 0.12204f
C46 a_659_n12# a_707_32# 0.02947f
C47 vdd a_925_276# 0.10113f
C48 vdd a_1463_32# 0
C49 a_809_132# a_659_276# 0.09889f
C50 gnd s2_d 0.18081f
C51 a_659_n12# a_593_n12# 1.04457f
C52 a_288_150# b1_q 0.43313f
C53 a_771_128# a_593_132# 0.05043f
C54 vdd a_499_466# 0
C55 a_383_422# a_288_438# 0
C56 vdd a_1391_420# 0.21316f
C57 vdd a_1235_34# 0
C58 a_743_464# a_593_132# 0.01224f
C59 a_659_464# a_659_420# 0
C60 cout gnd 0.45215f
C61 a_733_128# a_659_132# 0.01365f
C62 vdd a_1091_420# 0.21316f
C63 gnd a_1287_n12# 0.0573f
C64 gnd a_733_128# 0.12723f
C65 gnd a_383_278# 0
C66 vdd a_283_176# 0
C67 gnd a_288_150# 0.37742f
C68 a_115_134# gnd 0
C69 a_555_n16# gnd 0
C70 vdd a_1024_294# 0.50822f
C71 a_659_276# a_847_276# 0.4608f
C72 gnd a_231_278# 0
C73 a_1091_276# gnd 0.23555f
C74 a_1287_276# sum2 0.02707f
C75 vdd a_1024_6# 0.50822f
C76 gnd a_1091_n12# 0.23555f
C77 a_27_276# vdd 0.22652f
C78 vdd a_659_32# 0
C79 vdd b1_in 0.03461f
C80 vdd a_1119_178# 0
C81 a_1031_n12# a_1091_n12# 0.15541f
C82 a_925_n12# cin_q 0.12204f
C83 gnd a_707_32# 0
C84 vdd a_1024_150# 0.50822f
C85 a_819_464# a_659_420# 0.02947f
C86 a_499_278# a_288_294# 0
C87 gnd a_288_438# 0.37742f
C88 a_593_420# a3_q 0.04764f
C89 a_593_n12# a_659_132# 0.00672f
C90 gnd a_593_n12# 0.44282f
C91 vdd a_499_322# 0
C92 a_809_272# a_659_276# 0.00299f
C93 a_809_272# a_593_276# 0.05043f
C94 a_733_n16# a_771_n12# 0.02736f
C95 vdd sum2 0.40114f
C96 vdd a_1163_32# 0
C97 a_295_420# gnd 0.19054f
C98 a_383_34# vdd 0
C99 a_427_132# a_288_150# 0
C100 cin_in gnd 0.07047f
C101 vdd a_288_294# 0.50822f
C102 s1_d a_954_176# 0.05556f
C103 vdd a_954_464# 0.12442f
C104 b3_q a_288_438# 0.43313f
C105 a_593_132# a_771_416# 0.05211f
C106 vdd a_925_320# 0
C107 a_1463_n12# a_1324_6# 0
C108 sum3 gnd 0.45738f
C109 a_20_294# a_15_276# 0
C110 vdd a_27_132# 0.22652f
C111 a_20_294# a_87_276# 0.01493f
C112 vdd a_355_n12# 0.21316f
C113 vdd a_1287_276# 0.07244f
C114 a_20_438# a3_q 0.43313f
C115 gnd a_963_272# 0
C116 a_115_134# a_20_150# 0
C117 gnd a_555_272# 0
C118 a_771_128# a_743_176# 0.08288f
C119 a_1324_438# cout_d 0.0108f
C120 a_659_132# a_954_176# 0.00225f
C121 a_743_320# a_781_320# 0.08288f
C122 a_20_6# a_87_n12# 0.01493f
C123 a_27_n12# a_87_n12# 0.15541f
C124 a_20_294# a2_q 0.43313f
C125 a_593_420# a_659_420# 1.40362f
C126 a_733_272# a_593_132# 0
C127 sum1 a_1024_150# 0.43313f
C128 a_593_n12# a0_q 0.04764f
C129 vdd a_499_34# 0
C130 a2_q b2_q 0.12896f
C131 a_809_272# a_847_276# 0.02736f
C132 a_659_320# a_659_276# 0
C133 a_1024_294# a_1031_276# 0.46934f
C134 a_1119_134# a_1024_150# 0
C135 a_1331_n12# a_1324_6# 0.46934f
C136 a_771_128# a_733_128# 0.07945f
C137 a_427_464# vdd 0
C138 a_1391_n12# a_1324_6# 0.01493f
C139 a_707_416# a_593_n12# 0
C140 vdd a_707_320# 0.17567f
C141 a_555_464# gnd 0.11258f
C142 cin_q a_707_32# 0.00541f
C143 gnd a_743_320# 0
C144 a_1463_420# a_1324_438# 0
C145 a_659_132# a_743_320# 0.02947f
C146 a_771_416# a_809_416# 0.07945f
C147 a_1019_n12# a_1024_6# 0
C148 cin_q a_593_n12# 0.00656f
C149 a_283_420# gnd 0
C150 a_288_6# a_295_n12# 0.46934f
C151 gnd a_295_276# 0.19054f
C152 a_659_420# a_809_416# 0.01365f
C153 a_87_132# a_27_132# 0.15541f
C154 a_87_420# a_27_420# 0.15541f
C155 a_963_416# a_847_276# 0
C156 a_659_420# a_847_416# 0.00299f
C157 a1_q b1_q 0.12896f
C158 vdd a_115_322# 0
C159 a_621_276# b2_q 0.19355f
C160 a_295_132# a_288_150# 0.46934f
C161 b3_q a_555_464# 0.04506f
C162 a_555_320# a2_q 0.03423f
C163 a_925_n12# a_954_32# 0.00133f
C164 vdd a_659_464# 0
C165 a_743_464# a_593_n12# 0.00323f
C166 gnd a_295_n12# 0.19054f
C167 vdd a_1583_420# 0.07244f
C168 a_1235_134# gnd 0
C169 vdd a_87_132# 0.21316f
C170 a_1319_n12# a_1324_6# 0
C171 a2_in vdd 0.03461f
C172 a_1024_294# a_1119_278# 0
C173 vdd sum1 0.40114f
C174 a1_q gnd 0.52411f
C175 a_621_n12# a_659_n12# 0.24962f
C176 a_427_420# a_288_438# 0
C177 a_20_294# a_231_278# 0
C178 a_1324_438# a_1419_422# 0
C179 a_659_n12# a_659_276# 0.00672f
C180 a_659_n12# a_593_276# 0.00641f
C181 a_115_422# a_20_438# 0
C182 a_621_420# a_621_464# 0
C183 gnd a_1163_132# 0
C184 vdd a_819_464# 0.12282f
C185 a_925_132# s1_d 0.03243f
C186 a_781_464# a_659_276# 0.0218f
C187 a_27_276# a_87_276# 0.15541f
C188 cout_d gnd 0.13249f
C189 a_781_464# a_593_276# 0.01224f
C190 vdd a_159_464# 0
C191 a_733_272# a_771_272# 0.07945f
C192 gnd a_925_420# 0.12911f
C193 a_659_276# a_781_320# 0.02947f
C194 a_781_320# a_593_276# 0.03999f
C195 b3_in gnd 0.07047f
C196 a_159_n12# a_20_6# 0
C197 vdd a_1031_276# 0.22652f
C198 b0_q vdd 0.43221f
C199 a_707_176# a_743_176# 0.08288f
C200 a_383_134# gnd 0
C201 a_1331_420# a_1391_420# 0.15541f
C202 a_1119_n10# gnd 0
C203 vdd a1_in 0.03461f
C204 a_733_n16# a_707_32# 0.08288f
C205 vdd a_771_n12# 0.1658f
C206 a_733_n16# a_593_n12# 0.05043f
C207 a_925_132# gnd 0.12911f
C208 a_1287_420# sum3 0.02707f
C209 a_925_132# a_659_132# 0.07462f
C210 a_621_n12# gnd 0.22367f
C211 gnd a_1535_n10# 0
C212 vdd a_1419_466# 0
C213 a_925_276# s2_d 0.03243f
C214 a_925_420# s3_d 0.03243f
C215 a_1463_420# gnd 0
C216 vdd a_593_132# 1.26157f
C217 a_659_132# a_659_276# 0.00672f
C218 a_659_132# a_593_276# 0.00641f
C219 gnd a_593_276# 0.27619f
C220 gnd a_87_n12# 0.23555f
C221 gnd a_659_276# 0.37346f
C222 a_20_150# a1_q 0.43313f
C223 a_27_n12# a_20_6# 0.46934f
C224 vdd a_231_178# 0
C225 a_659_n12# a_707_464# 0.0218f
C226 a_1024_438# a_1163_420# 0
C227 a_925_464# a_659_420# 0
C228 gnd a_555_416# 0
C229 a_621_132# b1_q 0.19355f
C230 vdd a_1163_176# 0
C231 a_383_n10# a_288_6# 0
C232 vdd a_593_420# 1.55279f
C233 a_1024_294# s2_d 0.0108f
C234 a_733_272# a_593_n12# 0.05211f
C235 a_555_464# a3_q 0.03423f
C236 b2_q a_555_272# 0.0125f
C237 a_621_420# gnd 0.22367f
C238 gnd a_1163_276# 0
C239 cin_in a_1324_6# 0.0108f
C240 a_707_176# a_593_n12# 0.03999f
C241 a_707_128# a_733_128# 0.07945f
C242 vdd a_87_276# 0.21316f
C243 vdd a_1331_n12# 0.22652f
C244 a_427_n12# a_288_6# 0
C245 a_809_132# a_659_132# 0.72197f
C246 vdd a_1391_n12# 0.21316f
C247 gnd a_809_132# 0.24644f
C248 a_621_132# a_659_132# 0.24962f
C249 a_288_6# b0_in 0.0108f
C250 a_621_132# gnd 0.22367f
C251 b3_q a_555_416# 0.0125f
C252 a_383_n10# gnd 0
C253 gnd a_1419_422# 0
C254 a_1024_294# a_1091_276# 0.01493f
C255 b3_q a_621_420# 0.19355f
C256 vdd a2_q 2.56993f
C257 vdd a_925_n12# 0.10113f
C258 a_809_272# a_781_320# 0.08288f
C259 a_707_464# gnd 0
C260 a_621_n12# a0_q 0.02472f
C261 vdd a_555_176# 0.17301f
C262 s0_d gnd 0.18081f
C263 a_707_128# a_593_n12# 0
C264 b1_in a_288_150# 0.0108f
C265 vdd a_20_438# 0.50822f
C266 a_87_420# gnd 0.23555f
C267 a_1024_6# a_1091_n12# 0.01493f
C268 a_555_320# a_555_272# 0
C269 vdd a_847_416# 0.05187f
C270 a_427_n12# gnd 0
C271 a_659_n12# a_733_416# 0.0039f
C272 vdd a_159_32# 0
C273 gnd a_847_276# 0.24644f
C274 gnd b0_in 0.07047f
C275 a_1331_420# vdd 0.22652f
C276 a_771_n12# a_963_128# 0
C277 a_1031_420# a_1024_438# 0.46934f
C278 a_954_320# a_925_276# 0.00133f
C279 a_383_278# a_288_294# 0
C280 a_231_422# a_20_438# 0
C281 vdd a_621_276# 0.06187f
C282 a_659_n12# a_707_n16# 0.01365f
C283 a_1419_n10# gnd 0
C284 a_809_272# gnd 0.20545f
C285 vdd a_743_176# 0.12282f
C286 cin_q a_593_276# 0.00656f
C287 cin_q a_659_276# 0.00687f
C288 a_659_n12# a_707_272# 0.04048f
C289 s3_d a_847_276# 0.00577f
C290 a_659_n12# a_925_32# 0
C291 vdd s2_d 0.05239f
C292 a_593_420# a_819_464# 0.03999f
C293 gnd a_355_276# 0.23555f
C294 gnd a_1163_420# 0
C295 a_283_132# a_288_150# 0
C296 vdd a_1535_34# 0
C297 a_159_n12# gnd 0
C298 gnd a_1031_132# 0.19054f
C299 a_659_132# a_733_416# 0.04048f
C300 gnd a_733_416# 0.12723f
C301 vdd cout 0.40106f
C302 a_963_416# gnd 0
C303 vdd a_1287_n12# 0.07244f
C304 gnd a_27_420# 0.19054f
C305 vdd a_288_150# 0.50822f
C306 gnd a_355_132# 0.23555f
C307 vdd a_1091_276# 0.21316f
C308 a_707_n16# gnd 0.08679f
C309 a_159_132# gnd 0
C310 gnd a_283_276# 0
C311 gnd a_20_6# 0.37742f
C312 vdd a_1091_n12# 0.21316f
C313 a_1163_n12# gnd 0
C314 a0_in a_20_6# 0.0108f
C315 gnd sum0 0.45738f
C316 vdd a_115_178# 0
C317 a_27_n12# gnd 0.19054f
C318 vdd a_707_32# 0.17567f
C319 cin_q a_707_464# 0.00323f
C320 vdd a_621_176# 0
C321 a_707_272# gnd 0.08679f
C322 a_771_128# a_809_132# 0.02736f
C323 s0_d cin_q 0.00577f
C324 vdd a_288_438# 0.50822f
C325 a_659_176# a_659_132# 0
C326 a_819_464# a_847_416# 0.08288f
C327 cout_d a_659_420# 0.24773f
C328 vdd a_593_n12# 1.12648f
C329 gnd a_355_420# 0.23555f
C330 a_621_420# a3_q 0.02472f
C331 a_963_416# s3_d 0
C332 a_925_420# a_659_420# 0.07462f
C333 a_555_128# b1_q 0.0125f
C334 a_15_n12# a_20_6# 0
C335 a_963_n16# s0_d 0
C336 vdd a_621_320# 0
C337 vdd a_925_464# 0
C338 a_1119_466# vdd 0
C339 vdd a_295_420# 0.22652f
C340 a_15_420# gnd 0
C341 gnd a_1031_420# 0.19054f
C342 a_593_n12# a_707_320# 0.03999f
C343 vdd cin_in 0.03461f
C344 b2_q a_593_276# 0.00714f
C345 a_1091_132# a_1031_132# 0.15541f
C346 a_427_32# vdd 0
C347 vdd a_1319_464# 0
C348 a_499_134# a_288_150# 0
C349 a_555_32# gnd 0.11258f
C350 a_707_464# a_743_464# 0.08288f
C351 a_1324_438# gnd 0.37742f
C352 vdd a_1019_464# 0
C353 gnd a_555_128# 0
C354 a_593_132# a_555_176# 0.02712f
C355 sum3 vdd 0.40114f
C356 a_593_276# a_771_416# 0
C357 gnd a_1024_438# 0.37742f
C358 a_659_276# a_771_416# 0.04048f
C359 a_1535_n10# a_1324_6# 0
C360 cout a_1583_420# 0.02707f
C361 vdd a_15_176# 0
C362 vdd a_954_320# 0.12442f
C363 gnd a_115_278# 0
C364 a_925_132# a_925_176# 0
C365 a_159_132# a_20_150# 0
C366 a_707_416# a_733_416# 0.07945f
C367 a_1331_n12# a_1391_n12# 0.15541f
C368 vdd a_954_176# 0.12442f
C369 a_295_276# a_288_294# 0.46934f
C370 a_20_6# a0_q 0.43313f
C371 a_1235_134# a_1024_150# 0
C372 a_555_320# a_593_276# 0.02712f
C373 a_771_272# a_593_132# 0.05211f
C374 s3_d a_1024_438# 0.0108f
C375 a_621_420# a_659_420# 0.24962f
C376 a_593_420# a_847_416# 0.05043f
C377 a_743_176# a_593_132# 0.03999f
C378 vdd a_621_32# 0
C379 cin_q a_707_n16# 0.00506f
C380 b0_q a_555_n16# 0.0125f
C381 a_1091_276# a_1031_276# 0.15541f
C382 a_925_276# a_659_276# 0.07462f
C383 vdd a_231_322# 0
C384 a_659_n12# gnd 0.53586f
C385 a_659_n12# a_659_132# 0.00672f
C386 a_1163_132# a_1024_150# 0
C387 a_555_464# vdd 0.17301f
C388 a_781_464# gnd 0
C389 cin_q a_707_272# 0.00506f
C390 vdd a_743_320# 0.12282f
C391 a_1535_422# a_1324_438# 0
C392 gnd a_781_320# 0
C393 vdd a_283_32# 0
C394 a_1119_n10# a_1024_6# 0
C395 vdd a_1163_320# 0
C396 b0_q a_593_n12# 0.00714f
C397 a_555_32# a0_q 0.03423f
C398 vdd a_295_276# 0.22652f
C399 a_383_422# gnd 0
C400 gnd a_288_6# 0.37742f
C401 a_355_n12# a_295_n12# 0.15541f
C402 gnd s1_d 0.18081f
C403 gnd a_427_276# 0
C404 gnd b1_q 0.83825f
C405 a_847_416# a_809_416# 0.07945f
C406 a_659_420# a_847_276# 0.09889f
C407 a_707_320# a_743_320# 0.08288f
C408 vdd a_159_320# 0
C409 gnd a3_in 0.07047f
C410 gnd b2_in 0.07047f
C411 a_295_132# a_355_132# 0.15541f
C412 a_809_132# a_925_276# 0.12204f
C413 a_925_420# a_954_464# 0.00133f
C414 a_621_276# a2_q 0.02472f
C415 a_621_176# a_593_132# 0
C416 s0_d a_954_32# 0.05556f
C417 a_593_n12# a_593_132# 0.00641f
C418 vdd a_295_n12# 0.22652f
C419 gnd a_659_132# 0.45466f
C420 gnd a_1031_n12# 0.19054f
C421 a0_in gnd 0.07047f
C422 vdd a1_q 2.56993f
C423 a_1419_n10# a_1324_6# 0
C424 a_1024_294# a_1163_276# 0
C425 a_499_422# a_288_438# 0
C426 vdd a_1119_34# 0
C427 a_15_n12# gnd 0
C428 a_733_416# a_771_416# 0.07945f
C429 vdd cout_d 0.18552f
C430 a_159_420# gnd 0
C431 vdd a_231_466# 0
C432 vdd a_925_420# 0.10113f
C433 vdd b3_in 0.03461f
C434 b3_q gnd 0.83825f
C435 gnd s3_d 0.18081f
C436 a_659_276# a_925_320# 0
C437 a_231_n10# a_20_6# 0
C438 a_659_n12# a_707_416# 0.04048f
C439 a_733_n16# a_707_n16# 0.07945f
C440 a_771_n12# a_954_176# 0.00225f
C441 a_427_132# gnd 0
C442 s0_d a_1024_6# 0.0108f
C443 cin_q a_659_n12# 0.10576f
C444 vdd a_925_132# 0.10113f
C445 vdd a_621_n12# 0.06187f
C446 vdd a_1463_464# 0
C447 a_20_150# gnd 0.37742f
C448 a_1535_422# gnd 0
C449 a_1091_132# gnd 0.23555f
C450 vdd a_87_n12# 0.21316f
C451 vdd a_659_276# 0.29027f
C452 vdd a_593_276# 1.39667f
C453 gnd a0_q 0.52411f
C454 a_20_294# a_115_278# 0
C455 gnd a_1019_132# 0
C456 a_1024_438# a_1235_422# 0
C457 a_743_464# a_781_464# 0.08288f
C458 gnd a_707_416# 0.08679f
C459 a_707_272# a_733_272# 0.07945f
C460 vdd a_1235_178# 0
C461 a_593_132# a_743_320# 0.03999f
C462 vdd a_621_420# 0.06187f
C463 gnd a_1287_132# 0.0573f
C464 cin_q gnd 1.03478f
C465 cin_q a_659_132# 0.00687f
C466 a_743_176# a_593_n12# 0.00511f
C467 a_621_276# a_621_320# 0
C468 a_1019_420# a_1024_438# 0
C469 a_847_276# a_954_464# 0.00225f
C470 a_963_n16# gnd 0
C471 vdd a_809_132# 0.1658f
C472 gnd a_1235_278# 0
C473 vdd a_621_132# 0.06187f
C474 a_555_464# a_593_420# 0.02712f
C475 a_771_128# gnd 0.20545f
C476 a_1031_132# a_1024_150# 0.46934f
C477 a_771_128# a_659_132# 0.00299f
C478 vdd a_707_464# 0.17567f
C479 vdd s0_d 0.05239f
C480 a_743_464# a_659_132# 0.0218f
C481 a_743_464# gnd 0
C482 a_733_128# a_593_n12# 0.05211f
C483 vdd a_1163_464# 0
C484 vdd a_87_420# 0.21316f
C485 a_355_276# a_288_294# 0.01493f
C486 a1_q a_593_132# 0.04764f
C487 a3_q gnd 0.52411f
C488 a_1163_n12# a_1024_6# 0
C489 a_733_n16# a_659_n12# 0.00299f
C490 a_1024_6# sum0 0.43313f
C491 gnd a_295_132# 0.19054f
C492 vdd a_847_276# 0.1658f
C493 gnd a_427_420# 0
C494 vdd b0_in 0.03461f
C495 a_954_320# s2_d 0.05556f
C496 a_1235_466# vdd 0
C497 vdd a_159_176# 0
C498 a_963_272# s2_d 0
C499 a_1031_420# a_1091_420# 0.15541f
C500 a_1287_420# gnd 0.0573f
C501 gnd a_1019_276# 0
C502 a_1324_438# a_1391_420# 0.01493f
C503 a_593_n12# a_707_32# 0.03999f
C504 b0_q a_621_n12# 0.19355f
C505 a_819_464# a_593_276# 0.00323f
C506 vdd a_15_320# 0
C507 a_20_294# gnd 0.37742f
C508 vdd a_809_272# 0.05187f
C509 a_1024_438# a_1091_420# 0.01493f
C510 b3_q a3_q 0.12896f
C511 a_283_276# a_288_294# 0
C512 a_771_n12# a_925_132# 0.12204f
C513 a_659_n12# a_733_272# 0.0039f
C514 a_295_420# a_288_438# 0.46934f
C515 vdd a_355_276# 0.21316f
C516 a_659_n12# a_954_32# 0.00225f
C517 a_659_n12# a_707_176# 0.02947f
C518 gnd b2_q 0.83825f
C519 cin_q a_707_416# 0.00506f
C520 gnd a_1235_422# 0
C521 a_231_n10# gnd 0
C522 vdd a_1031_132# 0.22652f
C523 vdd a_383_178# 0
C524 a_733_n16# gnd 0.20545f
C525 a_659_132# a_771_416# 0.0039f
C526 gnd a_771_416# 0.12723f
C527 vdd a_27_420# 0.22652f
C528 a_1019_420# gnd 0
C529 a1_q a_555_176# 0.03423f
C530 a_593_132# a_593_276# 0.00641f
C531 a_593_132# a_659_276# 0.00672f
C532 vdd a_1319_32# 0
C533 gnd a_659_420# 0.29295f
C534 a_963_n16# cin_q 0
C535 gnd a_1324_6# 0.37742f
C536 vdd a_355_132# 0.21316f
C537 a_659_n12# a_707_128# 0.04048f
C538 a_231_134# gnd 0
C539 vdd a_20_6# 0.50822f
C540 a_659_132# a_925_176# 0
C541 vdd sum0 0.40114f
C542 vdd a_27_n12# 0.22652f
C543 vdd a_427_320# 0
C544 a_1235_n10# gnd 0
C545 a_555_320# gnd 0.11258f
C546 vdd a_925_32# 0
C547 vdd a_659_176# 0
C548 a_733_272# a_659_132# 0.04048f
C549 a_733_272# gnd 0.12723f
C550 gnd a_707_176# 0
C551 vdd a_355_420# 0.21316f
C552 cout_d a_847_416# 0.02736f
C553 a_659_n12# a_659_32# 0
C554 a_115_n10# a_20_6# 0
C555 vdd a_659_320# 0
C556 a_621_32# a_593_n12# 0
C557 a_499_n10# a_288_6# 0
C558 vdd a_1419_34# 0
C559 gnd a_925_276# 0.12911f
C560 a_621_132# a_593_132# 0.02634f
C561 vdd a_1031_420# 0.22652f
C562 a_593_420# a_621_420# 0.02634f
C563 a_115_422# gnd 0
C564 a_593_n12# a_743_320# 0.00511f
C565 a_555_32# vdd 0.17301f
C566 vdd a_1324_438# 0.50822f
C567 a_283_420# a_288_438# 0
C568 a2_q a_593_276# 0.04764f
C569 s1_d a_1024_150# 0.0108f
C570 a_1391_420# gnd 0.23555f
C571 vdd a_1024_438# 0.50822f
C572 gnd a_707_128# 0.08679f
C573 a_659_276# a_809_416# 0.0039f
C574 a_593_276# a_809_416# 0.05211f
C575 gnd a_1091_420# 0.23555f
C576 a_15_132# gnd 0
C577 vdd a_1019_320# 0
C578 a_499_n10# gnd 0
C579 a_1024_294# gnd 0.37742f
C580 gnd a_159_276# 0
C581 vdd a_1019_32# 0
C582 a_231_134# a_20_150# 0
C583 gnd a_1024_6# 0.37742f
C584 a_1031_n12# a_1024_6# 0.46934f
C585 a_27_276# gnd 0.19054f
C586 gnd b1_in 0.07047f
C587 vdd a_1019_176# 0
C588 vdd a_115_34# 0
C589 vdd a_621_464# 0
C590 a_427_276# a_288_294# 0
C591 gnd a_1024_150# 0.37742f
C592 a_621_276# a_659_276# 0.24962f
C593 a_621_276# a_593_276# 0.02634f
C594 a_771_272# a_659_276# 0.01365f
C595 a_288_6# a_355_n12# 0.01493f
C596 cin_q a_1324_6# 0.43313f
C597 b2_in a_288_294# 0.0108f
C598 gnd sum2 0.45738f
C599 vdd a_659_n12# 0.46682f
C600 a_383_134# a_288_150# 0
C601 vdd a_283_320# 0
C602 vdd a_781_464# 0.12282f
C603 gnd a_288_294# 0.37742f
C604 a_925_n12# s0_d 0.03243f
C605 a_593_132# a_733_416# 0
C606 vdd a_781_320# 0.12282f
C607 b3_in a_288_438# 0.0108f
C608 cin_q a_954_32# 0.00225f
C609 cin_q a_707_176# 0.00541f
C610 vdd a_288_6# 0.50822f
C611 vdd a_1235_322# 0
C612 gnd a_27_132# 0.19054f
C613 vdd s1_d 0.05239f
C614 a_20_438# a_87_420# 0.01493f
C615 gnd a_1287_276# 0.0573f
C616 gnd a_355_n12# 0.23555f
C617 a_659_n12# a_707_320# 0.02947f
C618 vdd b1_q 0.43221f
C619 a_15_132# a_20_150# 0
C620 a_283_132# gnd 0
C621 gnd a_499_278# 0
C622 a_925_464# a_925_420# 0
C623 a_1319_464# cout_d 0
C624 vdd a3_in 0.03461f
C625 vdd b2_in 0.03461f
C626 a_621_n12# a_593_n12# 0.02634f
C627 a_809_132# s2_d 0.00577f
C628 s3_d a_954_464# 0.05556f
C629 b0_q a_555_32# 0.04506f
C630 a_1091_132# a_1024_150# 0.01493f
C631 cin_q a_707_128# 0.00506f
C632 vdd a_659_132# 0.37854f
C633 vdd gnd 3.38116f
C634 vdd a_231_34# 0
C635 a_593_n12# a_659_276# 0.00672f
C636 a_593_n12# a_593_276# 0.00641f
C637 vdd a_1031_n12# 0.22652f
C638 vdd a0_in 0.03461f
C639 a_621_320# a_593_276# 0
C640 a_1019_132# a_1024_150# 0
C641 a_383_466# vdd 0
C642 a_115_n10# gnd 0
C643 a_1024_294# a_1235_278# 0
C644 gnd a_707_320# 0
C645 a_231_422# gnd 0
C646 b3_q vdd 0.43221f
C647 a_20_150# a_27_132# 0.46934f
C648 vdd s3_d 0.05239f
C649 a_771_272# a_809_272# 0.07945f
C650 a_20_438# a_27_420# 0.46934f
C651 vdd a_383_322# 0
C652 a_621_132# a_621_176# 0
C653 a_954_320# a_659_276# 0.00225f
C654 a_925_132# a_954_176# 0.00133f
C655 a_781_464# a_819_464# 0.08288f
C656 a_555_320# b2_q 0.04506f
C657 a_499_134# gnd 0
C658 a_925_n12# a_925_32# 0
C659 a_707_464# a_593_n12# 0.01224f
C660 vdd a_15_464# 0
C661 vdd a_1535_466# 0
C662 vdd a_20_150# 0.50822f
C663 s1_d a_963_128# 0
C664 a_621_n12# a_621_32# 0
C665 vdd a_1091_132# 0.21316f
C666 gnd a_1583_420# 0.0573f
C667 a_1024_294# a_1019_276# 0
C668 b0_q a_288_6# 0.43313f
C669 a_87_132# gnd 0.23555f
C670 a_659_n12# a_771_n12# 0.98314f
C671 sum1 gnd 0.45738f
C672 a2_in gnd 0.07047f
C673 vdd a0_q 2.56993f
C674 a_20_294# a_159_276# 0
C675 a_954_320# a_809_132# 0.00225f
C676 a_1324_438# a_1319_420# 0
C677 a_963_272# a_809_132# 0
C678 a_15_420# a_20_438# 0
C679 a_659_n12# a_593_132# 0.00641f
C680 a_593_420# a_621_464# 0
C681 gnd a_1119_134# 0
C682 a_27_276# a_20_294# 0.46934f
C683 a_781_464# a_593_132# 0.00323f
C684 a_771_n12# s1_d 0.00577f
C685 a_819_464# gnd 0
C686 vdd a_115_466# 0
C687 vdd a_1287_132# 0.07244f
C688 a_555_128# a_555_176# 0
C689 a_593_132# a_781_320# 0.00511f
C690 gnd a_963_128# 0
C691 vdd cin_q 0.74324f
C692 gnd a_1031_276# 0.19054f
C693 b0_q gnd 0.83825f
C694 a_1119_422# a_1024_438# 0
C695 a_593_132# b1_q 0.00714f
C696 a_555_464# a_555_416# 0
C697 a_1019_n12# gnd 0
C698 a_1331_420# a_1324_438# 0.46934f
C699 gnd a1_in 0.07047f
C700 vdd a_771_128# 0.05187f
C701 a_771_n12# a_659_132# 0.09889f
C702 a_771_n12# gnd 0.24644f
C703 a_288_150# a_355_132# 0.01493f
C704 cin_q a_707_320# 0.00541f
C705 gnd a_1463_n12# 0
C706 a_593_n12# a_733_416# 0.05211f
C707 sum0 a_1287_n12# 0.02707f
C708 vdd a_743_464# 0.12282f
C709 gnd a_593_132# 0.3595f
C710 a_659_132# a_593_132# 1.151f
C711 a_20_150# a_87_132# 0.01493f
C712 vdd a3_q 2.56993f
C713 b2_q a_288_294# 0.43313f
C714 vdd a_295_132# 0.22652f
C715 a_1235_n10# a_1024_6# 0
C716 a_925_n12# a_659_n12# 0.07462f
C717 gnd a_499_422# 0
C718 a_1287_420# vdd 0.07244f
C719 a_283_n12# a_288_6# 0
C720 a_593_420# gnd 0.19355f
C721 a_707_272# a_593_n12# 0
C722 gnd a_1119_278# 0
C723 a_1324_438# cout 0.43313f
C724 vdd a_283_464# 0
C725 a_288_438# a_355_420# 0.01493f
C726 vdd a_1119_322# 0
C727 sum1 a_1287_132# 0.02707f
C728 a_659_420# a_954_464# 0.00225f
C729 vdd a_20_294# 0.50822f
C730 gnd a_15_276# 0
C731 a_87_276# gnd 0.23555f
C732 a_555_32# a_555_n16# 0
C733 b1_q a_555_176# 0.04506f
C734 a_1391_n12# 0 1.01272f
C735 a_1324_6# 0 2.01404f
C736 a_1287_n12# 0 0.09892f
C737 a_1331_n12# 0 0.70062f
C738 cin_in 0 0.20233f
C739 a_707_n16# 0 0.07952f
C740 sum0 0 1.51782f
C741 a_1091_n12# 0 1.01272f
C742 a_1024_6# 0 2.01404f
C743 a_954_32# 0 0.27024f
C744 a_707_32# 0 0.07855f
C745 a_1031_n12# 0 0.70062f
C746 s0_d 0 0.68276f
C747 a_925_n12# 0 0.60494f
C748 a_733_n16# 0 0.30596f
C749 a_621_n12# 0 0.69259f
C750 a_555_32# 0 0.34378f
C751 b0_q 0 3.09531f
C752 a_355_n12# 0 1.01272f
C753 a_288_6# 0 2.01404f
C754 a_295_n12# 0 0.70062f
C755 b0_in 0 0.20233f
C756 a0_q 0 4.30141f
C757 a_87_n12# 0 1.01272f
C758 a_20_6# 0 2.01404f
C759 a_27_n12# 0 0.70062f
C760 a0_in 0 0.20233f
C761 a_1287_132# 0 0.09892f
C762 a_733_128# 0 0.07273f
C763 a_707_128# 0 0.07952f
C764 sum1 0 1.51782f
C765 a_1091_132# 0 1.01272f
C766 a_1024_150# 0 2.01404f
C767 a_954_176# 0 0.27024f
C768 a_743_176# 0 0.07467f
C769 a_707_176# 0 0.07855f
C770 a_1031_132# 0 0.70062f
C771 s1_d 0 0.68276f
C772 a_925_132# 0 0.60494f
C773 a_771_n12# 0 2.63754f
C774 a_771_128# 0 0.30596f
C775 a_621_132# 0 0.69259f
C776 a_555_176# 0 0.34378f
C777 b1_q 0 3.09531f
C778 a_355_132# 0 1.01272f
C779 a_288_150# 0 2.01404f
C780 a_295_132# 0 0.70062f
C781 b1_in 0 0.20233f
C782 a1_q 0 4.30141f
C783 a_87_132# 0 1.01272f
C784 a_20_150# 0 2.01404f
C785 a_27_132# 0 0.70062f
C786 a1_in 0 0.20233f
C787 a_1287_276# 0 0.09892f
C788 a_771_272# 0 0.07273f
C789 a_733_272# 0 0.07273f
C790 a_707_272# 0 0.07952f
C791 sum2 0 1.51782f
C792 a_1091_276# 0 1.01272f
C793 a_1024_294# 0 2.01404f
C794 a_954_320# 0 0.27024f
C795 a_781_320# 0 0.07467f
C796 a_743_320# 0 0.07467f
C797 a_707_320# 0 0.07855f
C798 a_1031_276# 0 0.70062f
C799 s2_d 0 0.68276f
C800 a_925_276# 0 0.60494f
C801 a_809_132# 0 2.55259f
C802 a_809_272# 0 0.30596f
C803 a_621_276# 0 0.69259f
C804 a_555_320# 0 0.34378f
C805 b2_q 0 3.09531f
C806 a_355_276# 0 1.01272f
C807 a_288_294# 0 2.01404f
C808 a_295_276# 0 0.70062f
C809 b2_in 0 0.20233f
C810 a2_q 0 4.30141f
C811 a_87_276# 0 1.01272f
C812 a_20_294# 0 2.01404f
C813 a_27_276# 0 0.70062f
C814 a2_in 0 0.20233f
C815 a_1583_420# 0 0.09892f
C816 cout 0 1.51006f
C817 a_1391_420# 0 1.01272f
C818 a_1324_438# 0 2.01404f
C819 a_1287_420# 0 0.09892f
C820 a_1331_420# 0 0.70062f
C821 a_809_416# 0 0.07273f
C822 a_771_416# 0 0.07273f
C823 a_733_416# 0 0.07273f
C824 a_707_416# 0 0.07952f
C825 sum3 0 1.51782f
C826 a_1091_420# 0 1.01272f
C827 a_1024_438# 0 2.01404f
C828 a_954_464# 0 0.27024f
C829 cout_d 0 3.24886f
C830 a_819_464# 0 0.07467f
C831 a_781_464# 0 0.07467f
C832 a_743_464# 0 0.07467f
C833 a_707_464# 0 0.07855f
C834 a_1031_420# 0 0.70062f
C835 s3_d 0 0.68276f
C836 a_925_420# 0 0.60494f
C837 a_847_276# 0 2.46559f
C838 a_847_416# 0 0.30596f
C839 a_659_420# 0 2.97017f
C840 a_593_276# 0 2.67028f
C841 a_659_276# 0 3.53451f
C842 a_593_132# 0 3.49537f
C843 a_659_132# 0 4.42724f
C844 a_593_n12# 0 4.32949f
C845 a_659_n12# 0 5.31144f
C846 cin_q 0 11.9166f
C847 a_621_420# 0 0.69259f
C848 a_593_420# 0 2.11357f
C849 a_555_464# 0 0.34378f
C850 b3_q 0 3.09531f
C851 a_355_420# 0 1.01272f
C852 a_288_438# 0 2.01404f
C853 a_295_420# 0 0.70062f
C854 b3_in 0 0.20233f
C855 a3_q 0 4.30141f
C856 a_87_420# 0 1.01272f
C857 a_20_438# 0 2.01404f
C858 a_27_420# 0 0.70062f
C859 a3_in 0 0.20233f
C860 gnd 0 19.0092f
C861 vdd 0 0.38705p

.ends CLA4_REG_POST
