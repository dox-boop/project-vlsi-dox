* ============================================================================
* VLSI Design (M26) Course Project - Modular Subcircuit Library (Pre-Layout)
* Student: Daksh Bhardwaj (2025102066)
* Technology: TSMC 180nm CMOS (lambda = 0.09um, L = 2*lambda = 0.18um, VDD = 1.8V)
* ============================================================================

.param LAMBDA = 0.09u
.param L_MIN  = {2*LAMBDA}
.param WN_STD = {10*LAMBDA}
.param WP_STD = {20*LAMBDA}

* ----------------------------------------------------------------------------
* 1. Standard CMOS Inverter (Wp = 20*lambda = 1.8u, Wn = 10*lambda = 0.9u)
*    Also serves as the required Output Load Inverter (Wp/Wn = 20L/10L)
* ----------------------------------------------------------------------------
.subckt INV in out vdd gnd WP={20*LAMBDA} WN={10*LAMBDA}
MP out in vdd vdd CMOSP W={WP} L={L_MIN}
+ AS={5*WP*LAMBDA} PS={10*LAMBDA+2*WP} AD={5*WP*LAMBDA} PD={10*LAMBDA+2*WP}
MN out in gnd gnd CMOSN W={WN} L={L_MIN}
+ AS={5*WN*LAMBDA} PS={10*LAMBDA+2*WN} AD={5*WN*LAMBDA} PD={10*LAMBDA+2*WN}
.ends INV

* ----------------------------------------------------------------------------
* 2. 2-Input Static CMOS NAND Gate (NAND2)
*    Series NMOS (20*lambda each for unit resistance), Parallel PMOS (20*lambda)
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
* 3. 2-Input Static CMOS NOR Gate (NOR2)
*    Series PMOS (40*lambda or 20*lambda), Parallel NMOS (10*lambda)
* ----------------------------------------------------------------------------
.subckt NOR2 a b y vdd gnd WP={20*LAMBDA} WN={10*LAMBDA}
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
* 4. Static CMOS Propagate & Generate (PG_CELL)
*    Inputs:  a, b
*    Outputs: p = a ^ b, g = a & b
*    Topology:
*      g_bar  = NAND2(a, b)          [4T]
*      g      = INV(g_bar)           [2T]
*      nor_ab = NOR2(a, b)           [4T]
*      p      = NOR2(g, nor_ab)      [4T] -> p = ~(a*b + ~(a+b)) = a ^ b
*    Total: 14 Transistors, pure static CMOS gate-driven!
* ----------------------------------------------------------------------------
.subckt PG_CELL a b p g vdd gnd
X_nand a b g_bar  vdd gnd NAND2 WP={20*LAMBDA} WN={20*LAMBDA}
X_invg g_bar g    vdd gnd INV   WP={20*LAMBDA} WN={10*LAMBDA}
X_nor1 a b nor_ab vdd gnd NOR2  WP={20*LAMBDA} WN={10*LAMBDA}
X_nor2 g nor_ab p vdd gnd NOR2  WP={20*LAMBDA} WN={10*LAMBDA}
.ends PG_CELL

* ----------------------------------------------------------------------------
* 5. Static CMOS Sum Cell (SUM_CELL: 10-Transistor Static AOI21 XOR2)
*    Inputs:  p, c
*    Output:  s = p ^ c
*    Topology:
*      nor_pc = NOR2(p, c)                  [4T]
*      s      = AOI21(p, c, nor_pc)         [6T] -> s = ~(p*c + ~(p+c)) = p ^ c
*    Total: 10 Transistors, pure rail-to-rail static CMOS!
* ----------------------------------------------------------------------------
.subckt SUM_CELL p c s vdd gnd
* Stage 1: nor_pc = ~(p + c)
X_nor p c nor_pc vdd gnd NOR2 WP={20*LAMBDA} WN={10*LAMBDA}
* Stage 2: AOI21 computing s = ~((p & c) | nor_pc)
* PMOS: parallel (p, c) in series with nor_pc
MP1 p_mid p      vdd   vdd CMOSP W={20*LAMBDA} L={L_MIN}
+ AS={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+40*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PD={10*LAMBDA+40*LAMBDA}
MP2 p_mid c      vdd   vdd CMOSP W={20*LAMBDA} L={L_MIN}
+ AS={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+40*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PD={10*LAMBDA+40*LAMBDA}
MP3 s     nor_pc p_mid vdd CMOSP W={20*LAMBDA} L={L_MIN}
+ AS={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+40*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PD={10*LAMBDA+40*LAMBDA}
* NMOS: series (p, c) in parallel with nor_pc
MN1 s     p      n_mid gnd CMOSN W={20*LAMBDA} L={L_MIN}
+ AS={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+40*LAMBDA} AD={3*20*LAMBDA*LAMBDA} PD={6*LAMBDA+40*LAMBDA}
MN2 n_mid c      gnd   gnd CMOSN W={20*LAMBDA} L={L_MIN}
+ AS={3*20*LAMBDA*LAMBDA} PS={6*LAMBDA+40*LAMBDA}  AD={5*20*LAMBDA*LAMBDA} PD={10*LAMBDA+40*LAMBDA}
MN3 s     nor_pc gnd   gnd CMOSN W={10*LAMBDA} L={L_MIN}
+ AS={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+20*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PD={10*LAMBDA+20*LAMBDA}
.ends SUM_CELL

* ----------------------------------------------------------------------------
* 6. 4-bit Carry Lookahead Generator (CLA_GEN)
*    Compound Factored Static CMOS Mirror/AOI Gates + Output Inverters:
*      c1 = ~(~(g0 + p0*c0))
*      c2 = ~(~(g1 + p1*(g0 + p0*c0)))
*      c3 = ~(~(g2 + p2*(g1 + p1*(g0 + p0*c0))))
*      c4 = ~(~(g3 + p3*(g2 + p2*(g1 + p1*(g0 + p0*c0)))))
* ----------------------------------------------------------------------------
.subckt CLA_GEN p0 p1 p2 p3 g0 g1 g2 g3 c0 c1 c2 c3 c4 vdd gnd

* --- Carry 1: c1_bar = ~(g0 + p0*c0) [6T] + INV [2T] ---
MP_c1_1 c1_p1 p0 vdd   vdd CMOSP W={20*LAMBDA} L={L_MIN}
+ AS={100*LAMBDA*LAMBDA} PS={50*LAMBDA} AD={100*LAMBDA*LAMBDA} PD={50*LAMBDA}
MP_c1_2 c1_p1 c0 vdd   vdd CMOSP W={20*LAMBDA} L={L_MIN}
+ AS={100*LAMBDA*LAMBDA} PS={50*LAMBDA} AD={100*LAMBDA*LAMBDA} PD={50*LAMBDA}
MP_c1_3 c1_b  g0 c1_p1 vdd CMOSP W={20*LAMBDA} L={L_MIN}
+ AS={100*LAMBDA*LAMBDA} PS={50*LAMBDA} AD={100*LAMBDA*LAMBDA} PD={50*LAMBDA}

MN_c1_1 c1_b  g0 gnd   gnd CMOSN W={10*LAMBDA} L={L_MIN}
+ AS={50*LAMBDA*LAMBDA}  PS={30*LAMBDA} AD={50*LAMBDA*LAMBDA}  PD={30*LAMBDA}
MN_c1_2 c1_b  p0 c1_n1 gnd CMOSN W={20*LAMBDA} L={L_MIN}
+ AS={100*LAMBDA*LAMBDA} PS={50*LAMBDA} AD={60*LAMBDA*LAMBDA}  PD={46*LAMBDA}
MN_c1_3 c1_n1 c0 gnd   gnd CMOSN W={20*LAMBDA} L={L_MIN}
+ AS={60*LAMBDA*LAMBDA}  PS={46*LAMBDA} AD={100*LAMBDA*LAMBDA} PD={50*LAMBDA}

X_inv_c1 c1_b c1 vdd gnd INV WP={20*LAMBDA} WN={10*LAMBDA}

* --- Carry 2: c2_bar = ~(g1 + p1*(g0 + p0*c0)) [10T] + INV [2T] ---
MP_c2_1 c2_p0 p0 vdd   vdd CMOSP W={20*LAMBDA} L={L_MIN}
+ AS={100*LAMBDA*LAMBDA} PS={50*LAMBDA} AD={100*LAMBDA*LAMBDA} PD={50*LAMBDA}
MP_c2_2 c2_p0 c0 vdd   vdd CMOSP W={20*LAMBDA} L={L_MIN}
+ AS={100*LAMBDA*LAMBDA} PS={50*LAMBDA} AD={100*LAMBDA*LAMBDA} PD={50*LAMBDA}
MP_c2_3 c2_p1 g0 c2_p0 vdd CMOSP W={20*LAMBDA} L={L_MIN}
+ AS={100*LAMBDA*LAMBDA} PS={50*LAMBDA} AD={100*LAMBDA*LAMBDA} PD={50*LAMBDA}
MP_c2_4 c2_p1 p1 vdd   vdd CMOSP W={20*LAMBDA} L={L_MIN}
+ AS={100*LAMBDA*LAMBDA} PS={50*LAMBDA} AD={100*LAMBDA*LAMBDA} PD={50*LAMBDA}
MP_c2_5 c2_b  g1 c2_p1 vdd CMOSP W={20*LAMBDA} L={L_MIN}
+ AS={100*LAMBDA*LAMBDA} PS={50*LAMBDA} AD={100*LAMBDA*LAMBDA} PD={50*LAMBDA}

MN_c2_1 c2_b  g1 gnd   gnd CMOSN W={10*LAMBDA} L={L_MIN}
+ AS={50*LAMBDA*LAMBDA}  PS={30*LAMBDA} AD={50*LAMBDA*LAMBDA}  PD={30*LAMBDA}
MN_c2_2 c2_b  p1 c2_n1 gnd CMOSN W={20*LAMBDA} L={L_MIN}
+ AS={100*LAMBDA*LAMBDA} PS={50*LAMBDA} AD={60*LAMBDA*LAMBDA}  PD={46*LAMBDA}
MN_c2_3 c2_n1 g0 gnd   gnd CMOSN W={10*LAMBDA} L={L_MIN}
+ AS={50*LAMBDA*LAMBDA}  PS={30*LAMBDA} AD={50*LAMBDA*LAMBDA}  PD={30*LAMBDA}
MN_c2_4 c2_n1 p0 c2_n0 gnd CMOSN W={20*LAMBDA} L={L_MIN}
+ AS={100*LAMBDA*LAMBDA} PS={50*LAMBDA} AD={60*LAMBDA*LAMBDA}  PD={46*LAMBDA}
MN_c2_5 c2_n0 c0 gnd   gnd CMOSN W={20*LAMBDA} L={L_MIN}
+ AS={60*LAMBDA*LAMBDA}  PS={46*LAMBDA} AD={100*LAMBDA*LAMBDA} PD={50*LAMBDA}

X_inv_c2 c2_b c2 vdd gnd INV WP={20*LAMBDA} WN={10*LAMBDA}

* --- Carry 3: c3_bar = ~(g2 + p2*(g1 + p1*(g0 + p0*c0))) [14T] + INV [2T] ---
MP_c3_1 c3_p0 p0 vdd   vdd CMOSP W={20*LAMBDA} L={L_MIN}
+ AS={100*LAMBDA*LAMBDA} PS={50*LAMBDA} AD={100*LAMBDA*LAMBDA} PD={50*LAMBDA}
MP_c3_2 c3_p0 c0 vdd   vdd CMOSP W={20*LAMBDA} L={L_MIN}
+ AS={100*LAMBDA*LAMBDA} PS={50*LAMBDA} AD={100*LAMBDA*LAMBDA} PD={50*LAMBDA}
MP_c3_3 c3_p1 g0 c3_p0 vdd CMOSP W={20*LAMBDA} L={L_MIN}
+ AS={100*LAMBDA*LAMBDA} PS={50*LAMBDA} AD={100*LAMBDA*LAMBDA} PD={50*LAMBDA}
MP_c3_4 c3_p1 p1 vdd   vdd CMOSP W={20*LAMBDA} L={L_MIN}
+ AS={100*LAMBDA*LAMBDA} PS={50*LAMBDA} AD={100*LAMBDA*LAMBDA} PD={50*LAMBDA}
MP_c3_5 c3_p2 g1 c3_p1 vdd CMOSP W={20*LAMBDA} L={L_MIN}
+ AS={100*LAMBDA*LAMBDA} PS={50*LAMBDA} AD={100*LAMBDA*LAMBDA} PD={50*LAMBDA}
MP_c3_6 c3_p2 p2 vdd   vdd CMOSP W={20*LAMBDA} L={L_MIN}
+ AS={100*LAMBDA*LAMBDA} PS={50*LAMBDA} AD={100*LAMBDA*LAMBDA} PD={50*LAMBDA}
MP_c3_7 c3_b  g2 c3_p2 vdd CMOSP W={20*LAMBDA} L={L_MIN}
+ AS={100*LAMBDA*LAMBDA} PS={50*LAMBDA} AD={100*LAMBDA*LAMBDA} PD={50*LAMBDA}

MN_c3_1 c3_b  g2 gnd   gnd CMOSN W={10*LAMBDA} L={L_MIN}
+ AS={50*LAMBDA*LAMBDA}  PS={30*LAMBDA} AD={50*LAMBDA*LAMBDA}  PD={30*LAMBDA}
MN_c3_2 c3_b  p2 c3_n2 gnd CMOSN W={20*LAMBDA} L={L_MIN}
+ AS={100*LAMBDA*LAMBDA} PS={50*LAMBDA} AD={60*LAMBDA*LAMBDA}  PD={46*LAMBDA}
MN_c3_3 c3_n2 g1 gnd   gnd CMOSN W={10*LAMBDA} L={L_MIN}
+ AS={50*LAMBDA*LAMBDA}  PS={30*LAMBDA} AD={50*LAMBDA*LAMBDA}  PD={30*LAMBDA}
MN_c3_4 c3_n2 p1 c3_n1 gnd CMOSN W={20*LAMBDA} L={L_MIN}
+ AS={100*LAMBDA*LAMBDA} PS={50*LAMBDA} AD={60*LAMBDA*LAMBDA}  PD={46*LAMBDA}
MN_c3_5 c3_n1 g0 gnd   gnd CMOSN W={10*LAMBDA} L={L_MIN}
+ AS={50*LAMBDA*LAMBDA}  PS={30*LAMBDA} AD={50*LAMBDA*LAMBDA}  PD={30*LAMBDA}
MN_c3_6 c3_n1 p0 c3_n0 gnd CMOSN W={20*LAMBDA} L={L_MIN}
+ AS={100*LAMBDA*LAMBDA} PS={50*LAMBDA} AD={60*LAMBDA*LAMBDA}  PD={46*LAMBDA}
MN_c3_7 c3_n0 c0 gnd   gnd CMOSN W={20*LAMBDA} L={L_MIN}
+ AS={60*LAMBDA*LAMBDA}  PS={46*LAMBDA} AD={100*LAMBDA*LAMBDA} PD={50*LAMBDA}

X_inv_c3 c3_b c3 vdd gnd INV WP={20*LAMBDA} WN={10*LAMBDA}

* --- Carry 4: c4_bar = ~(g3 + p3*(g2 + p2*(g1 + p1*(g0 + p0*c0)))) [18T] + INV [2T] ---
MP_c4_1 c4_p0 p0 vdd   vdd CMOSP W={20*LAMBDA} L={L_MIN}
+ AS={100*LAMBDA*LAMBDA} PS={50*LAMBDA} AD={100*LAMBDA*LAMBDA} PD={50*LAMBDA}
MP_c4_2 c4_p0 c0 vdd   vdd CMOSP W={20*LAMBDA} L={L_MIN}
+ AS={100*LAMBDA*LAMBDA} PS={50*LAMBDA} AD={100*LAMBDA*LAMBDA} PD={50*LAMBDA}
MP_c4_3 c4_p1 g0 c4_p0 vdd CMOSP W={20*LAMBDA} L={L_MIN}
+ AS={100*LAMBDA*LAMBDA} PS={50*LAMBDA} AD={100*LAMBDA*LAMBDA} PD={50*LAMBDA}
MP_c4_4 c4_p1 p1 vdd   vdd CMOSP W={20*LAMBDA} L={L_MIN}
+ AS={100*LAMBDA*LAMBDA} PS={50*LAMBDA} AD={100*LAMBDA*LAMBDA} PD={50*LAMBDA}
MP_c4_5 c4_p2 g1 c4_p1 vdd CMOSP W={20*LAMBDA} L={L_MIN}
+ AS={100*LAMBDA*LAMBDA} PS={50*LAMBDA} AD={100*LAMBDA*LAMBDA} PD={50*LAMBDA}
MP_c4_6 c4_p2 p2 vdd   vdd CMOSP W={20*LAMBDA} L={L_MIN}
+ AS={100*LAMBDA*LAMBDA} PS={50*LAMBDA} AD={100*LAMBDA*LAMBDA} PD={50*LAMBDA}
MP_c4_7 c4_p3 g2 c4_p2 vdd CMOSP W={20*LAMBDA} L={L_MIN}
+ AS={100*LAMBDA*LAMBDA} PS={50*LAMBDA} AD={100*LAMBDA*LAMBDA} PD={50*LAMBDA}
MP_c4_8 c4_p3 p3 vdd   vdd CMOSP W={20*LAMBDA} L={L_MIN}
+ AS={100*LAMBDA*LAMBDA} PS={50*LAMBDA} AD={100*LAMBDA*LAMBDA} PD={50*LAMBDA}
MP_c4_9 c4_b  g3 c4_p3 vdd CMOSP W={20*LAMBDA} L={L_MIN}
+ AS={100*LAMBDA*LAMBDA} PS={50*LAMBDA} AD={100*LAMBDA*LAMBDA} PD={50*LAMBDA}

MN_c4_1 c4_b  g3 gnd   gnd CMOSN W={10*LAMBDA} L={L_MIN}
+ AS={50*LAMBDA*LAMBDA}  PS={30*LAMBDA} AD={50*LAMBDA*LAMBDA}  PD={30*LAMBDA}
MN_c4_2 c4_b  p3 c4_n3 gnd CMOSN W={20*LAMBDA} L={L_MIN}
+ AS={100*LAMBDA*LAMBDA} PS={50*LAMBDA} AD={60*LAMBDA*LAMBDA}  PD={46*LAMBDA}
MN_c4_3 c4_n3 g2 gnd   gnd CMOSN W={10*LAMBDA} L={L_MIN}
+ AS={50*LAMBDA*LAMBDA}  PS={30*LAMBDA} AD={50*LAMBDA*LAMBDA}  PD={30*LAMBDA}
MN_c4_4 c4_n3 p2 c4_n2 gnd CMOSN W={20*LAMBDA} L={L_MIN}
+ AS={100*LAMBDA*LAMBDA} PS={50*LAMBDA} AD={60*LAMBDA*LAMBDA}  PD={46*LAMBDA}
MN_c4_5 c4_n2 g1 gnd   gnd CMOSN W={10*LAMBDA} L={L_MIN}
+ AS={50*LAMBDA*LAMBDA}  PS={30*LAMBDA} AD={50*LAMBDA*LAMBDA}  PD={30*LAMBDA}
MN_c4_6 c4_n2 p1 c4_n1 gnd CMOSN W={20*LAMBDA} L={L_MIN}
+ AS={100*LAMBDA*LAMBDA} PS={50*LAMBDA} AD={60*LAMBDA*LAMBDA}  PD={46*LAMBDA}
MN_c4_7 c4_n1 g0 gnd   gnd CMOSN W={10*LAMBDA} L={L_MIN}
+ AS={50*LAMBDA*LAMBDA}  PS={30*LAMBDA} AD={50*LAMBDA*LAMBDA}  PD={30*LAMBDA}
MN_c4_8 c4_n1 p0 c4_n0 gnd CMOSN W={20*LAMBDA} L={L_MIN}
+ AS={100*LAMBDA*LAMBDA} PS={50*LAMBDA} AD={60*LAMBDA*LAMBDA}  PD={46*LAMBDA}
MN_c4_9 c4_n0 c0 gnd   gnd CMOSN W={20*LAMBDA} L={L_MIN}
+ AS={60*LAMBDA*LAMBDA}  PS={46*LAMBDA} AD={100*LAMBDA*LAMBDA} PD={50*LAMBDA}

X_inv_c4 c4_b c4 vdd gnd INV WP={20*LAMBDA} WN={10*LAMBDA}

.ends CLA_GEN

* ----------------------------------------------------------------------------
* 7. Clocked CMOS Tristate Inverter (C2MOS_INV)
*    Active (inverts 'in' to 'out') when en_n = 1 and en_p = 0
*    High-Z when en_n = 0 and en_p = 1
* ----------------------------------------------------------------------------
.subckt C2MOS_INV in en_n en_p out vdd gnd WP={20*LAMBDA} WN={10*LAMBDA}
MP1 p_int in   vdd   vdd CMOSP W={WP} L={L_MIN}
+ AS={5*WP*LAMBDA} PS={10*LAMBDA+2*WP} AD={3*WP*LAMBDA} PD={6*LAMBDA+2*WP}
MP2 out   en_p p_int vdd CMOSP W={WP} L={L_MIN}
+ AS={3*WP*LAMBDA} PS={6*LAMBDA+2*WP}  AD={5*WP*LAMBDA} PD={10*LAMBDA+2*WP}
MN1 out   en_n n_int gnd CMOSN W={WN} L={L_MIN}
+ AS={5*WN*LAMBDA} PS={10*LAMBDA+2*WN} AD={3*WN*LAMBDA} PD={6*LAMBDA+2*WN}
MN2 n_int in   gnd   gnd CMOSN W={WN} L={L_MIN}
+ AS={3*WN*LAMBDA} PS={6*LAMBDA+2*WN}  AD={5*WN*LAMBDA} PD={10*LAMBDA+2*WN}
.ends C2MOS_INV

* ----------------------------------------------------------------------------
* 8. Positive-Edge-Triggered Static Master-Slave C2MOS D-Flip-Flop (DFF)
*    Inputs:  d, clk
*    Output:  q
*    Structure (22 Transistors total):
*      - Local clock inverter: clkb = ~clk (2T) + buffered clk_b2 = ~clkb (2T)
*      - Master stage:
*          C2MOS_INV1 (transparent when clk=0: en_n=clkb, en_p=clk) [4T]
*          INV_M      (qm = ~m_int)                                  [2T]
*          C2MOS_FB1  (holds when clk=1: en_n=clk, en_p=clkb)        [4T, weak]
*      - Slave stage:
*          C2MOS_INV2 (transparent when clk=1: en_n=clk, en_p=clkb) [4T]
*          INV_S      (q = ~s_int)                                   [2T]
*          C2MOS_FB2  (holds when clk=0: en_n=clkb, en_p=clk)        [4T, weak]
* ----------------------------------------------------------------------------
.subckt DFF d clk q vdd gnd
X_clk_inv clk clkb vdd gnd INV WP={20*LAMBDA} WN={10*LAMBDA}

* Master Latch (samples D when CLK=0, holds when CLK=1)
X_m_in  d   clkb clk  m_int vdd gnd C2MOS_INV WP={20*LAMBDA} WN={10*LAMBDA}
X_m_inv m_int qm      vdd gnd INV       WP={20*LAMBDA} WN={10*LAMBDA}
X_m_fb  qm  clk  clkb m_int vdd gnd C2MOS_INV WP={8*LAMBDA}  WN={4*LAMBDA}

* Slave Latch (transparent when CLK=1, holds when CLK=0)
X_s_in  qm  clk  clkb s_int vdd gnd C2MOS_INV WP={20*LAMBDA} WN={10*LAMBDA}
X_s_inv s_int q       vdd gnd INV       WP={20*LAMBDA} WN={10*LAMBDA}
X_s_fb  q   clkb clk  s_int vdd gnd C2MOS_INV WP={8*LAMBDA}  WN={4*LAMBDA}
.ends DFF

* ----------------------------------------------------------------------------
* 9. Complete 4-bit Combinational CLA Adder Core (CLA4_CORE)
*    Inputs:  a0..a3, b0..b3, cin
*    Outputs: s0..s3, cout
* ----------------------------------------------------------------------------
.subckt CLA4_CORE a0 a1 a2 a3 b0 b1 b2 b3 cin s0 s1 s2 s3 cout vdd gnd
* P/G Generation Block
X_pg0 a0 b0 p0 g0 vdd gnd PG_CELL
X_pg1 a1 b1 p1 g1 vdd gnd PG_CELL
X_pg2 a2 b2 p2 g2 vdd gnd PG_CELL
X_pg3 a3 b3 p3 g3 vdd gnd PG_CELL

* Carry Lookahead Generator Block
X_cla p0 p1 p2 p3 g0 g1 g2 g3 cin c1 c2 c3 cout vdd gnd CLA_GEN

* Sum Generation Block
X_sum0 p0 cin s0 vdd gnd SUM_CELL
X_sum1 p1 c1  s1 vdd gnd SUM_CELL
X_sum2 p2 c2  s2 vdd gnd SUM_CELL
X_sum3 p3 c3  s3 vdd gnd SUM_CELL
.ends CLA4_CORE

