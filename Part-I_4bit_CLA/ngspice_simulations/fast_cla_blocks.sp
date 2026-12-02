* ============================================================================
* Fast High-Speed Subcircuit Library: Manchester Carry Chain & Domino Lookahead
* Technology: TSMC 180nm CMOS (lambda = 0.09um, L = 2*lambda = 0.18um, VDD = 1.8V)
* ============================================================================

.param LAMBDA = 0.09u
.param L_MIN  = {2*LAMBDA}
.param WN_STD = {10*LAMBDA}
.param WP_STD = {20*LAMBDA}

* ----------------------------------------------------------------------------
* 1. Standard CMOS Inverter (Wp = 20*lambda = 1.8u, Wn = 10*lambda = 0.9u)
* ----------------------------------------------------------------------------
.subckt INV in out vdd gnd WP={20*LAMBDA} WN={10*LAMBDA}
MP out in vdd vdd CMOSP W={WP} L={L_MIN}
+ AS={5*WP*LAMBDA} PS={10*LAMBDA+2*WP} AD={5*WP*LAMBDA} PD={10*LAMBDA+2*WP}
MN out in gnd gnd CMOSN W={WN} L={L_MIN}
+ AS={5*WN*LAMBDA} PS={10*LAMBDA+2*WN} AD={5*WN*LAMBDA} PD={10*LAMBDA+2*WN}
.ends INV

* ----------------------------------------------------------------------------
* 2. High-Speed Buffer / Carry Driver Inverter (Wp = 40*lambda, Wn = 20*lambda)
* ----------------------------------------------------------------------------
.subckt BUF_INV in out vdd gnd WP={40*LAMBDA} WN={20*LAMBDA}
MP out in vdd vdd CMOSP W={WP} L={L_MIN}
+ AS={5*WP*LAMBDA} PS={10*LAMBDA+2*WP} AD={5*WP*LAMBDA} PD={10*LAMBDA+2*WP}
MN out in gnd gnd CMOSN W={WN} L={L_MIN}
+ AS={5*WN*LAMBDA} PS={10*LAMBDA+2*WN} AD={5*WN*LAMBDA} PD={10*LAMBDA+2*WN}
.ends BUF_INV

* ----------------------------------------------------------------------------
* 3. 2-Input Static CMOS NAND Gate (NAND2)
* ----------------------------------------------------------------------------
.subckt NAND2 a b y vdd gnd WP={20*LAMBDA} WN={20*LAMBDA}
MP1 y   a vdd vdd CMOSP W={WP} L={L_MIN}
+ AS={5*WP*LAMBDA} PS={10*LAMBDA+2*WP} AD={5*WP*LAMBDA} PD={10*LAMBDA+2*WP}
MP2 y   b vdd vdd CMOSP W={WP} L={L_MIN}
+ AS={5*WP*LAMBDA} PS={10*LAMBDA+2*WP} AD={5*WP*LAMBDA} PD={10*LAMBDA+2*WP}
MN1 y   a n1  gnd CMOSN W={WN} L={L_MIN}
+ AS={5*WN*LAMBDA} PS={10*LAMBDA+2*WN} AD={3*WN*LAMBDA} PD={6*LAMBDA+2*WN}
MN2 n1  b gnd gnd CMOSN W={WN} L={L_MIN}
+ AS={5*WN*LAMBDA} PS={10*LAMBDA+2*WN} AD={3*WN*LAMBDA} PD={6*LAMBDA+2*WN}
.ends NAND2

* ----------------------------------------------------------------------------
* 4. 2-Input Static CMOS NOR Gate (NOR2)
* ----------------------------------------------------------------------------
.subckt NOR2 a b y vdd gnd WP={30*LAMBDA} WN={10*LAMBDA}
MP1 p1  a vdd vdd CMOSP W={WP} L={L_MIN}
+ AS={5*WP*LAMBDA} PS={10*LAMBDA+2*WP} AD={3*WP*LAMBDA} PD={6*LAMBDA+2*WP}
MP2 y   b p1  vdd CMOSP W={WP} L={L_MIN}
+ AS={3*WP*LAMBDA} PS={6*LAMBDA+2*WP}  AD={5*WP*LAMBDA} PD={10*LAMBDA+2*WP}
MN1 y   a gnd gnd CMOSN W={WN} L={L_MIN}
+ AS={5*WN*LAMBDA} PS={10*LAMBDA+2*WN} AD={5*WN*LAMBDA} PD={10*LAMBDA+2*WN}
MN2 y   b gnd gnd CMOSN W={WN} L={L_MIN}
+ AS={5*WN*LAMBDA} PS={10*LAMBDA+2*WN} AD={5*WN*LAMBDA} PD={10*LAMBDA+2*WN}
.ends NOR2

* ----------------------------------------------------------------------------
* 5. Dual-Path PG Unit (`FAST_PG_CELL`)
*    Computes:
*      G_i = A_i . B_i (NAND2 + INV)
*      P_i_carry = A_i + B_i (NOR2 + INV) -> FAST for Carry lookahead!
*      P_i_sum = A_i XOR B_i (10T TG XOR) -> for Sum computation!
* ----------------------------------------------------------------------------
.subckt FAST_PG_CELL a b g_out p_carry p_sum vdd gnd
* Generate G = A . B
X_nand a b g_bar vdd gnd NAND2
X_inv_g g_bar g_out vdd gnd INV

* Fast Carry Propagate P_carry = A + B
X_nor a b p_nor vdd gnd NOR2
X_inv_p p_nor p_carry vdd gnd INV

* Sum Propagate P_sum = A XOR B (Transmission Gate XOR)
X_inv_b b b_bar vdd gnd INV
* TG 1: when B=0 (B_bar=1), pass A
MN_tg1 a b_bar p_sum gnd CMOSN W={10*LAMBDA} L={L_MIN}
MP_tg1 a b     p_sum vdd CMOSP W={20*LAMBDA} L={L_MIN}
* TG 2: when B=1 (B_bar=0), pass A_bar
X_inv_a a a_bar vdd gnd INV
MN_tg2 a_bar b     p_sum gnd CMOSN W={10*LAMBDA} L={L_MIN}
MP_tg2 a_bar b_bar p_sum vdd CMOSP W={20*LAMBDA} L={L_MIN}
.ends FAST_PG_CELL

* ----------------------------------------------------------------------------
* 6. Fast Sum Evaluation Unit (`SUM_CELL`: S_i = P_sum XOR C_in)
* ----------------------------------------------------------------------------
.subckt FAST_SUM_CELL p_sum c_in s_out vdd gnd
X_inv_c c_in c_bar vdd gnd INV
MN_s1 p_sum c_bar s_out gnd CMOSN W={10*LAMBDA} L={L_MIN}
MP_s1 p_sum c_in  s_out vdd CMOSP W={20*LAMBDA} L={L_MIN}
X_inv_p p_sum p_bar vdd gnd INV
MN_s2 p_bar c_in  s_out gnd CMOSN W={10*LAMBDA} L={L_MIN}
MP_s2 p_bar c_bar s_out vdd CMOSP W={20*LAMBDA} L={L_MIN}
.ends FAST_SUM_CELL

* ----------------------------------------------------------------------------
* 7. 4-Bit Dynamic Manchester Carry Chain (`MCC_CLA4`)
*    Inputs: P0..P3 (P_carry = A+B), G0..G3 (G = A.B), C0, CLK
*    Outputs: C1..C4
*    Precharge: When CLK = 0, dynamic nodes C1_bar..C4_bar precharge to VDD via PMOS.
*    Evaluate:  When CLK = 1, footer NMOS enables discharge paths.
*               Carry ripples via pass-NMOS (P_i) or discharges via generate (G_i).
*               Fast inverting buffers produce true active-high C1..C4!
* ----------------------------------------------------------------------------
.subckt MCC_CLA4 p0 p1 p2 p3 g0 g1 g2 g3 c0 c1 c2 c3 c4 clk vdd gnd
* Shared clocked footer NMOS
MN_foot eval_node clk gnd gnd CMOSN W={30*LAMBDA} L={L_MIN}

* Stage 0: C1 generation
* Precharge PMOS
MP_pre0 c1_bar clk vdd vdd CMOSP W={15*LAMBDA} L={L_MIN}
* Generate discharge: if G0=1 -> discharge c1_bar
MN_g0 c1_bar g0 eval_node gnd CMOSN W={20*LAMBDA} L={L_MIN}
* Propagate pass transistor: if P0=1 -> connect c1_bar to C0_discharge
MN_c0 c0_node c0 eval_node gnd CMOSN W={25*LAMBDA} L={L_MIN}
MN_p0 c1_bar p0 c0_node gnd CMOSN W={25*LAMBDA} L={L_MIN}
* Output Buffer for C1
X_buf_c1 c1_bar c1 vdd gnd BUF_INV

* Stage 1: C2 generation
MP_pre1 c2_bar clk vdd vdd CMOSP W={15*LAMBDA} L={L_MIN}
MN_g1 c2_bar g1 eval_node gnd CMOSN W={20*LAMBDA} L={L_MIN}
MN_p1 c2_bar p1 c1_bar gnd CMOSN W={25*LAMBDA} L={L_MIN}
X_buf_c2 c2_bar c2 vdd gnd BUF_INV

* Stage 2: C3 generation
MP_pre2 c3_bar clk vdd vdd CMOSP W={15*LAMBDA} L={L_MIN}
MN_g2 c3_bar g2 eval_node gnd CMOSN W={20*LAMBDA} L={L_MIN}
MN_p2 c3_bar p2 c2_bar gnd CMOSN W={25*LAMBDA} L={L_MIN}
X_buf_c3 c3_bar c3 vdd gnd BUF_INV

* Stage 3: C4 generation
MP_pre3 c4_bar clk vdd vdd CMOSP W={15*LAMBDA} L={L_MIN}
MN_g3 c4_bar g3 eval_node gnd CMOSN W={20*LAMBDA} L={L_MIN}
MN_p3 c4_bar p3 c3_bar gnd CMOSN W={25*LAMBDA} L={L_MIN}
X_buf_c4 c4_bar c4 vdd gnd BUF_INV
.ends MCC_CLA4

* ----------------------------------------------------------------------------
* 8. Low-Impedance Transmission-Gate SIMD Carry Switch (`TG_SIMD_GATE`)
*    When SIMD_MODE = 0: TG is ON, connects C4 directly to C_in1 with low Ron.
*    When SIMD_MODE = 1: TG is OFF, pulldown NMOS clamps C_in1 to GND (0V).
* ----------------------------------------------------------------------------
.subckt TG_SIMD_GATE c4_in simd_mode c_in1 vdd gnd
X_inv_mode simd_mode simd_bar vdd gnd INV
* Low-resistance Transmission Gate
MN_tg c4_in simd_bar c_in1 gnd CMOSN W={20*LAMBDA} L={L_MIN}
MP_tg c4_in simd_mode c_in1 vdd CMOSP W={40*LAMBDA} L={L_MIN}
* Mode 1 Pulldown clamp
MN_clamp c_in1 simd_mode gnd gnd CMOSN W={15*LAMBDA} L={L_MIN}
.ends TG_SIMD_GATE

