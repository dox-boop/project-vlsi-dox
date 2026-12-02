// 8-bit SIMD-Reconfigurable Carry Look Ahead Adder
// Daksh Bhardwaj (2025102066)
`timescale 1ns / 1ps

// ----------------------------------------------------------------------------
// 1. Carry-Gating Cell for SIMD Mode Control
//    - SIMD_MODE = 0 (8-bit Mode):      cin_1 = cout_0
//    - SIMD_MODE = 1 (Dual 4-bit Mode): cin_1 = 1'b0 (inter-block carry forced to 0)
// ----------------------------------------------------------------------------
module carry_gating_cell (
    input  wire cout_0,
    input  wire simd_mode,
    output wire cin_1
);
    assign cin_1 = cout_0 & (~simd_mode);
endmodule

// ----------------------------------------------------------------------------
// 2. Combinational 8-bit SIMD-Reconfigurable CLA Adder
//    Uses two instances of 4-bit CLA module (CLA_0 and CLA_1)
// ----------------------------------------------------------------------------
module simd_cla_8bit (
    input  wire [7:0] a,
    input  wire [7:0] b,
    input  wire       cin,
    input  wire       simd_mode,
    output wire [7:0] sum,
    output wire       cout_low,   // Lower 4-bit carry-out (valid in Dual 4-bit mode)
    output wire       cout        // Upper 4-bit / 8-bit carry-out
);

    wire c_inter_raw;
    wire c_inter_gated;

    // Lower 4-bit CLA Instance (CLA_0: Bits [3:0])
    cla_4bit_core CLA_0 (
        .a    (a[3:0]),
        .b    (b[3:0]),
        .cin  (cin),
        .sum  (sum[3:0]),
        .cout (c_inter_raw)
    );

    // Carry-Gating Multiplexer / Logic Cell
    carry_gating_cell u_carry_gate (
        .cout_0    (c_inter_raw),
        .simd_mode (simd_mode),
        .cin_1     (c_inter_gated)
    );

    // Upper 4-bit CLA Instance (CLA_1: Bits [7:4])
    cla_4bit_core CLA_1 (
        .a    (a[7:4]),
        .b    (b[7:4]),
        .cin  (c_inter_gated),
        .sum  (sum[7:4]),
        .cout (cout)
    );

    assign cout_low = c_inter_raw;

endmodule

// ----------------------------------------------------------------------------
// 3. Registered 8-bit SIMD-Reconfigurable CLA Adder (for FPGA & Sync Testing)
// ----------------------------------------------------------------------------
module simd_cla_8bit_registered (
    input  wire       clk,
    input  wire       rst,
    input  wire [7:0] a,
    input  wire [7:0] b,
    input  wire       cin,
    input  wire       simd_mode,
    output reg  [7:0] sum,
    output reg        cout_low,
    output reg        cout
);

    reg  [7:0] a_reg;
    reg  [7:0] b_reg;
    reg        cin_reg;
    reg        mode_reg;

    wire [7:0] sum_comb;
    wire       cout_low_comb;
    wire       cout_comb;

    simd_cla_8bit u_simd_cla8 (
        .a         (a_reg),
        .b         (b_reg),
        .cin       (cin_reg),
        .simd_mode (mode_reg),
        .sum       (sum_comb),
        .cout_low  (cout_low_comb),
        .cout      (cout_comb)
    );

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            a_reg    <= 8'h00;
            b_reg    <= 8'h00;
            cin_reg  <= 1'b0;
            mode_reg <= 1'b0;
            sum      <= 8'h00;
            cout_low <= 1'b0;
            cout     <= 1'b0;
        end else begin
            a_reg    <= a;
            b_reg    <= b;
            cin_reg  <= cin;
            mode_reg <= simd_mode;
            sum      <= sum_comb;
            cout_low <= cout_low_comb;
            cout     <= cout_comb;
        end
    end

endmodule

