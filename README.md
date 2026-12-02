# VLSI Design Course Project

EC2.201 VLSI Design (Monsoon 2026), IIIT Hyderabad  
Daksh Bhardwaj (2025102066)

Report: [Daksh_Bhardwaj_2025102066.pdf](Report/Daksh_Bhardwaj_2025102066.pdf)

## Contents

- `Part-I_4bit_CLA/`: TSMC 180nm Magic layouts, extracted SPICE netlists, and NGSPICE testbenches for the 4-bit registered CLA (470 transistors, 0 DRC errors).
- `Part-II_8bit_SIMD/`: Magic layouts, extracted SPICE netlists, and NGSPICE simulations for the 8-bit SIMD-reconfigurable CLA (328 transistors, 0 DRC errors) and 5T transmission-gate carry switch check.
- `Part-III_Verilog_FPGA/`: Verilog RTL, testbenches, Boolean Board (`xc7s50csga324-1`) constraints, Vivado Tcl scripts, Vivado reports/bitstream, and Keysight EDUX1052A DSO captures (50 MHz, 1 GSa/s).
- `Report/`: Final compiled PDF report.

## Summary of results

- Part I (4-bit registered CLA, TSMC 180nm, 1.8V): post-layout DFF clk-to-Q avg = 168.80 ps, setup = 75.0 ps, hold = 0.0 ps; post-layout critical path = 276.32 ps (S3, rising) and 789.62 ps (C4, falling), giving fmax = 1.157 GHz; 1 GHz registered power = 6.1626 mW.
- Part II (8-bit SIMD CLA): 8-bit Mode 0 adds +218.07 ps (+30.67%) delay and +2.96% power (+75.82% EDP); dual 4-bit Mode 1 runs in 292.01 ps (S3) with -1.33% power and -83.4% EDP. Standalone 5T TG carry switch cuts gate delay from 85.64 ps to 11.28 ps.
- Part III (Boolean Board xc7s50csga324-1, Vivado 2026.2): standalone 4-bit CLA uses 4 LUTs and 14 FFs (426.8 MHz); full DSO test wrapper uses 68 LUTs and 85 FFs (224.9 MHz), verified on PMOD A and B with 4 DSO captures.

## Running simulations

```bash
# Part I post-layout 4-bit CLA
cd Part-I_4bit_CLA/ngspice_simulations && ngspice -b sim_q1_part8_to_11_postlayout.cir

# Part II post-layout 8-bit SIMD + TG gate check
cd Part-II_8bit_SIMD/ngspice_simulations && ngspice -b sim_q2_part3_4_simd_postlayout.cir
cd Part-II_8bit_SIMD/ngspice_simulations && ngspice -b tb_simd_gate.sp

# Part III Verilog testbenches
iverilog -o sim_cla4 Part-III_Verilog_FPGA/rtl/cla_4bit_registered.v Part-III_Verilog_FPGA/testbench/tb_cla_4bit.v && vvp sim_cla4
iverilog -o sim_simd8 Part-III_Verilog_FPGA/rtl/cla_4bit_registered.v Part-III_Verilog_FPGA/rtl/simd_cla_8bit.v Part-III_Verilog_FPGA/testbench/tb_simd_cla_8bit.v && vvp sim_simd8
```
