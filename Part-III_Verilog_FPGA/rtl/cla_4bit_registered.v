// 4-bit Carry Look Ahead (CLA) Adder - Combinational Core + Registered Wrapper
// Daksh Bhardwaj (2025102066)
`timescale 1ns / 1ps

// ----------------------------------------------------------------------------
// 1. 4-bit Carry Lookahead Adder Combinational Core (Fig. 1(ii))
//    Implements:
//      Propagate: p[i] = a[i] ^ b[i]
//      Generate:  g[i] = a[i] & b[i]
//      Carry Lookahead:
//        c[1] = g[0] | (p[0] & cin)
//        c[2] = g[1] | (p[1] & g[0]) | (p[1] & p[0] & cin)
//        c[3] = g[2] | (p[2] & g[1]) | (p[2] & p[1] & g[0]) | (p[2] & p[1] & p[0] & cin)
//        cout = g[3] | (p[3] & g[2]) | (p[3] & p[2] & g[1]) | (p[3] & p[2] & p[1] & g[0])
//                    | (p[3] & p[2] & p[1] & p[0] & cin)
//      Sum:       sum[i] = p[i] ^ c[i]
// ----------------------------------------------------------------------------
module cla_4bit_core (
    input  wire [3:0] a,
    input  wire [3:0] b,
    input  wire       cin,
    output reg  [3:0] sum,
    output reg        cout
);

    reg [3:0] p;
    reg [3:0] g;
    reg [4:0] c;

    always @(*) begin
        // Block 1: Propagate & Generate (P/G)
        p = a ^ b;
        g = a & b;

        // Block 2: Carry Lookahead (CLA) Generator
        c[0] = cin;
        c[1] = g[0] | (p[0] & c[0]);
        c[2] = g[1] | (p[1] & g[0]) | (p[1] & p[0] & c[0]);
        c[3] = g[2] | (p[2] & g[1]) | (p[2] & p[1] & g[0]) | (p[2] & p[1] & p[0] & c[0]);
        c[4] = g[3] | (p[3] & g[2]) | (p[3] & p[2] & g[1]) | (p[3] & p[2] & p[1] & g[0])
                    | (p[3] & p[2] & p[1] & p[0] & c[0]);

        // Block 3: Sum Block
        sum  = p ^ c[3:0];
        cout = c[4];
    end

endmodule

// ----------------------------------------------------------------------------
// 2. Registered 4-bit Carry Lookahead Adder (Fig. 1(i))
//    Inputs a[3:0], b[3:0], cin are registered on rising clock edge,
//    and computed outputs sum[3:0], cout appear at the next rising clock edge.
// ----------------------------------------------------------------------------
module cla_4bit_registered (
    input  wire       clk,
    input  wire       rst,
    input  wire [3:0] a,
    input  wire [3:0] b,
    input  wire       cin,
    output reg  [3:0] sum,
    output reg        cout
);

    // Input D-Flip-Flop registers
    reg  [3:0] a_reg;
    reg  [3:0] b_reg;
    reg        cin_reg;

    // Combinational CLA outputs
    wire [3:0] sum_comb;
    wire       cout_comb;

    // Instantiate 4-bit CLA Combinational Core
    cla_4bit_core u_cla4 (
        .a    (a_reg),
        .b    (b_reg),
        .cin  (cin_reg),
        .sum  (sum_comb),
        .cout (cout_comb)
    );

    // Positive-edge-triggered Input and Output D-Flip-Flops
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            a_reg   <= 4'b0000;
            b_reg   <= 4'b0000;
            cin_reg <= 1'b0;
            sum     <= 4'b0000;
            cout    <= 1'b0;
        end else begin
            // Latch inputs on rising edge of clk
            a_reg   <= a;
            b_reg   <= b;
            cin_reg <= cin;
            // Latch computed CLA outputs on next rising edge of clk
            sum     <= sum_comb;
            cout    <= cout_comb;
        end
    end

endmodule

