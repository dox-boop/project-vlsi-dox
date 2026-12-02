# VLSI Design Course Project

EC2.201 VLSI Design (Monsoon 2026), IIIT Hyderabad  
Daksh Bhardwaj (2025102066)

Report: [Daksh_Bhardwaj_2025102066.pdf](Report/Daksh_Bhardwaj_2025102066.pdf)

## Contents

- `Part-I_4bit_CLA/`: TSMC 180nm Magic layouts (2 metal layers: Metal-1, Metal-2), extracted SPICE netlists, and NGSPICE testbenches for the 4-bit registered CLA (470 transistors, 0 DRC errors).
- `Part-II_8bit_SIMD/`: Magic layouts (2 metal layers: Metal-1, Metal-2), extracted SPICE netlists, and NGSPICE simulations for the 8-bit SIMD-reconfigurable CLA (328 transistors, 0 DRC errors) and 5T transmission-gate carry switch check.
- `Part-III_Verilog_FPGA/`: Verilog RTL, testbenches, Boolean Board (`xc7s50csga324-1`) constraints, Vivado Tcl scripts, Vivado reports/bitstream, and Keysight EDUX1052A DSO captures + 8-ch Saleae Logic 2 PMOD A/B mapping.
- `Report/`: Final compiled PDF report.

## Summary of results

- Part I (4-bit registered CLA, TSMC 180nm, 1.8V, 0 DRC, 2 metal layers): post-layout DFF clk-to-Q = 107.33 ps (LH) / 212.08 ps (HL), setup = 80.0 ps. Custom primary-input critical path (A=1010<->1011, B=0100, C0=1, toggling A0) gives 1104.55 ps (A0->C4 HL) and 1010.37 ps (A0->S3 LH) post-layout, fmax = 716.0 MHz, 2.196 mW at 714 MHz (2.867 mW at 1 GHz). Undervolting to Vmin = 0.7 V cuts 50 MHz power by -83.7% (98.60 uW -> 16.08 uW).
- Part II (8-bit SIMD CLA, 0 DRC, 2 metal layers): 8-bit Mode 0 adds +8.00% area (9191.5 vs 8510.7 um^2), +233.60 ps (+29.79%) delay, and +2.85% power (+73.25% EDP); dual 4-bit Mode 1 runs in 323.17 ps (S3) with -1.25% power and -83.2% EDP. Standalone 5T TG carry switch cuts gate delay from 85.64 ps to 11.28 ps.
- Part III (Boolean Board xc7s50csga324-1, Vivado 2026.2): standalone 4-bit CLA uses 4 LUTs and 14 FFs (426.8 MHz); full test wrapper uses 68 LUTs and 85 FFs (224.9 MHz), verified on PMOD A (B13, A13, B14, A14) and PMOD B (B15, A15, B17, A17) for both DSO and 8-channel Saleae Logic 2.

## Running simulations

```bash
# Part I post-layout 4-bit CLA, custom Q9 critical path, and undervolting sweep
cd Part-I_4bit_CLA/ngspice_simulations && ngspice -b sim_q1_part8_to_11_postlayout.cir
cd Part-I_4bit_CLA/ngspice_simulations && ngspice -b sim_q1_part9_custom_critpath.cir
cd Part-I_4bit_CLA/ngspice_simulations && ngspice -b sim_q1_undervolt_sweep.cir

# Part II post-layout 8-bit SIMD + TG gate check
cd Part-II_8bit_SIMD/ngspice_simulations && ngspice -b sim_q2_part3_4_simd_postlayout.cir
cd Part-II_8bit_SIMD/ngspice_simulations && ngspice -b tb_simd_gate.sp

# Part III Verilog testbenches
iverilog -o sim_cla4 Part-III_Verilog_FPGA/rtl/cla_4bit_registered.v Part-III_Verilog_FPGA/testbench/tb_cla_4bit.v && vvp sim_cla4
iverilog -o sim_simd8 Part-III_Verilog_FPGA/rtl/cla_4bit_registered.v Part-III_Verilog_FPGA/rtl/simd_cla_8bit.v Part-III_Verilog_FPGA/testbench/tb_simd_cla_8bit.v && vvp sim_simd8
```
