* Testbench: SIMD-8 Carry Gating Comparison
* Baseline NOR2+INV Carry Gate vs Low-Impedance Transmission Gate (TG_SIMD_GATE)
.include "TSMC_180nm.txt"
.include "fast_cla_blocks.sp"

.global gnd
VDD vdd gnd 1.8

* Carry out from nibble 0 (C4) transitioning 0 -> 1 at 1.0ns
Vc4_in c4_in gnd PULSE(0 1.8 1.0n 50p 50p 2.0n 4.0n)

* Mode 0: SIMD_MODE = 0 (8-bit unified mode)
Vmode_0 mode_0 gnd 0

* ----------------------------------------------------------------------------
* Baseline Gate: INV + NOR2 (as extracted in carry_gate_cell_ng.spice)
* ----------------------------------------------------------------------------
.subckt CARRY_GATE_BASE cout_0 simd_mode cin_1 vdd gnd
* Inverter on cout_0 -> cout_bar
M_inv_n cout_bar cout_0 gnd gnd CMOSN w=0.9u l=0.18u
M_inv_p cout_bar cout_0 vdd vdd CMOSP w=1.8u l=0.18u
* NOR2 on cout_bar, simd_mode -> cin_1
M_nor_p1 p_mid cout_bar vdd vdd CMOSP w=1.8u l=0.18u
M_nor_p2 cin_1 simd_mode p_mid vdd CMOSP w=1.8u l=0.18u
M_nor_n1 cin_1 cout_bar gnd gnd CMOSN w=0.9u l=0.18u
M_nor_n2 cin_1 simd_mode gnd gnd CMOSN w=0.9u l=0.18u
.ends CARRY_GATE_BASE

X_base_gate c4_in mode_0 cin1_base vdd gnd CARRY_GATE_BASE

* ----------------------------------------------------------------------------
* Fast TG Gate: Low-Impedance TG + Pulldown Clamp
* ----------------------------------------------------------------------------
X_fast_gate c4_in mode_0 cin1_fast vdd gnd TG_SIMD_GATE

* Standard loads
X_ld_b cin1_base ld_b vdd gnd INV
X_ld_f cin1_fast ld_f vdd gnd INV

.tran 2p 3n

.control
run
meas tran tpd_base_gate TRIG v(c4_in) val=0.9 rise=1 TARG v(cin1_base) val=0.9 rise=1
meas tran tpd_fast_gate TRIG v(c4_in) val=0.9 rise=1 TARG v(cin1_fast) val=0.9 rise=1

print tpd_base_gate tpd_fast_gate
quit
.endc
.end
