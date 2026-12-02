## ============================================================================
## Vivado XDC Constraints File — RealDigital Boolean Board (Spartan-7 xc7s50csga324-1)
## Course: VLSI Design (Monsoon 2026) — Part-III Q2
## Student: Daksh Bhardwaj (2025102066)
## Verified 1:1 against Official RealDigital Boolean.xdc & Schematic Rev V2I1
## ============================================================================

## 100 MHz On-Board System Clock
set_property -dict { PACKAGE_PIN F14  IOSTANDARD LVCMOS33 } [get_ports clk_100mhz]
create_clock -add -name sys_clk_pin -period 10.00 -waveform {0 5} [get_ports clk_100mhz]

## Slide Switches SW[0..7] -> Operand A (a_sw[0..7])
set_property -dict { PACKAGE_PIN V2   IOSTANDARD LVCMOS33 } [get_ports {a_sw[0]}]
set_property -dict { PACKAGE_PIN U2   IOSTANDARD LVCMOS33 } [get_ports {a_sw[1]}]
set_property -dict { PACKAGE_PIN U1   IOSTANDARD LVCMOS33 } [get_ports {a_sw[2]}]
set_property -dict { PACKAGE_PIN T2   IOSTANDARD LVCMOS33 } [get_ports {a_sw[3]}]
set_property -dict { PACKAGE_PIN T1   IOSTANDARD LVCMOS33 } [get_ports {a_sw[4]}]
set_property -dict { PACKAGE_PIN R2   IOSTANDARD LVCMOS33 } [get_ports {a_sw[5]}]
set_property -dict { PACKAGE_PIN R1   IOSTANDARD LVCMOS33 } [get_ports {a_sw[6]}]
set_property -dict { PACKAGE_PIN P2   IOSTANDARD LVCMOS33 } [get_ports {a_sw[7]}]

## Slide Switches SW[8..15] -> Operand B (b_sw[0..7])
set_property -dict { PACKAGE_PIN P1   IOSTANDARD LVCMOS33 } [get_ports {b_sw[0]}]
set_property -dict { PACKAGE_PIN N2   IOSTANDARD LVCMOS33 } [get_ports {b_sw[1]}]
set_property -dict { PACKAGE_PIN N1   IOSTANDARD LVCMOS33 } [get_ports {b_sw[2]}]
set_property -dict { PACKAGE_PIN M2   IOSTANDARD LVCMOS33 } [get_ports {b_sw[3]}]
set_property -dict { PACKAGE_PIN M1   IOSTANDARD LVCMOS33 } [get_ports {b_sw[4]}]
set_property -dict { PACKAGE_PIN L1   IOSTANDARD LVCMOS33 } [get_ports {b_sw[5]}]
set_property -dict { PACKAGE_PIN K2   IOSTANDARD LVCMOS33 } [get_ports {b_sw[6]}]
set_property -dict { PACKAGE_PIN K1   IOSTANDARD LVCMOS33 } [get_ports {b_sw[7]}]

## Push Buttons: BTN0 (Reset), BTN1 (Auto Toggle), BTN2 (SIMD Cycle), BTN3 (Cin Cycle)
set_property -dict { PACKAGE_PIN J2   IOSTANDARD LVCMOS33 } [get_ports rst_btn]
set_property -dict { PACKAGE_PIN J5   IOSTANDARD LVCMOS33 } [get_ports auto_mode]
set_property -dict { PACKAGE_PIN H2   IOSTANDARD LVCMOS33 } [get_ports simd_mode]
set_property -dict { PACKAGE_PIN J1   IOSTANDARD LVCMOS33 } [get_ports cin_sw]

## Output LEDs LD[0..7] -> sum_led[0..7]
set_property -dict { PACKAGE_PIN G1   IOSTANDARD LVCMOS33 } [get_ports {sum_led[0]}]
set_property -dict { PACKAGE_PIN G2   IOSTANDARD LVCMOS33 } [get_ports {sum_led[1]}]
set_property -dict { PACKAGE_PIN F1   IOSTANDARD LVCMOS33 } [get_ports {sum_led[2]}]
set_property -dict { PACKAGE_PIN F2   IOSTANDARD LVCMOS33 } [get_ports {sum_led[3]}]
set_property -dict { PACKAGE_PIN E1   IOSTANDARD LVCMOS33 } [get_ports {sum_led[4]}]
set_property -dict { PACKAGE_PIN E2   IOSTANDARD LVCMOS33 } [get_ports {sum_led[5]}]
set_property -dict { PACKAGE_PIN E3   IOSTANDARD LVCMOS33 } [get_ports {sum_led[6]}]
set_property -dict { PACKAGE_PIN E5   IOSTANDARD LVCMOS33 } [get_ports {sum_led[7]}]

## Output LEDs LD[8..9] -> Carry-out indicators
set_property -dict { PACKAGE_PIN E6   IOSTANDARD LVCMOS33 } [get_ports cout_low_led]
set_property -dict { PACKAGE_PIN C3   IOSTANDARD LVCMOS33 } [get_ports cout_led]

## Status LEDs LD[10..15] -> Mode & 1 Hz Heartbeat indicators
set_property -dict { PACKAGE_PIN B2   IOSTANDARD LVCMOS33 } [get_ports {status_led[0]}]
set_property -dict { PACKAGE_PIN A2   IOSTANDARD LVCMOS33 } [get_ports {status_led[1]}]
set_property -dict { PACKAGE_PIN B3   IOSTANDARD LVCMOS33 } [get_ports {status_led[2]}]
set_property -dict { PACKAGE_PIN A3   IOSTANDARD LVCMOS33 } [get_ports {status_led[3]}]
set_property -dict { PACKAGE_PIN B4   IOSTANDARD LVCMOS33 } [get_ports {status_led[4]}]
set_property -dict { PACKAGE_PIN A4   IOSTANDARD LVCMOS33 } [get_ports {status_led[5]}]

## PMOD A (J1 Top Row Pins 1..4 -> JA1_P, JA1_N, JA2_P, JA2_N)
set_property -dict { PACKAGE_PIN B13  IOSTANDARD LVCMOS33 } [get_ports dso_clk]
set_property -dict { PACKAGE_PIN A13  IOSTANDARD LVCMOS33 } [get_ports dso_mode]
set_property -dict { PACKAGE_PIN B14  IOSTANDARD LVCMOS33 } [get_ports dso_s7]
set_property -dict { PACKAGE_PIN A14  IOSTANDARD LVCMOS33 } [get_ports dso_cout]

## PMOD B (J1 Top Row Pins 1..4 -> JB1_P, JB1_N, JB2_P, JB2_N)
set_property -dict { PACKAGE_PIN B15  IOSTANDARD LVCMOS33 } [get_ports dso_cin]
set_property -dict { PACKAGE_PIN A15  IOSTANDARD LVCMOS33 } [get_ports dso_s0]
set_property -dict { PACKAGE_PIN B17  IOSTANDARD LVCMOS33 } [get_ports dso_s4]
set_property -dict { PACKAGE_PIN A17  IOSTANDARD LVCMOS33 } [get_ports dso_cout_low]

set_property CONFIG_VOLTAGE 3.3 [current_design]
set_property CFGBVS VCCO [current_design]
