// Testbench for 4-bit CLA
// Daksh Bhardwaj (2025102066)
`timescale 1ns / 1ps

module tb_cla_4bit;

    reg        clk;
    reg        rst;
    reg  [3:0] a;
    reg  [3:0] b;
    reg        cin;
    wire [3:0] sum_reg;
    wire       cout_reg;
    wire [3:0] sum_comb;
    wire       cout_comb;

    // Instantiate both Combinational Core and Registered 4-bit CLA
    cla_4bit_core u_comb (
        .a    (a),
        .b    (b),
        .cin  (cin),
        .sum  (sum_comb),
        .cout (cout_comb)
    );

    cla_4bit_registered u_reg (
        .clk  (clk),
        .rst  (rst),
        .a    (a),
        .b    (b),
        .cin  (cin),
        .sum  (sum_reg),
        .cout (cout_reg)
    );

    // 100 MHz Clock (T = 10 ns)
    initial clk = 1'b0;
    always #5 clk = ~clk;

    integer errors = 0;

    task apply_and_check(
        input [3:0] tv_a,
        input [3:0] tv_b,
        input       tv_cin,
        input [8*32:1] desc
    );
        reg [4:0] expected;
        begin
            expected = tv_a + tv_b + tv_cin;
            // Set inputs before rising clock edge
            @(negedge clk);
            a   = tv_a;
            b   = tv_b;
            cin = tv_cin;
            #1;
            // Check combinational output immediately
            if ({cout_comb, sum_comb} !== expected) begin
                $display("[ERROR-COMB] A=%b B=%b Cin=%b | Got=%b_%b Exp=%b_%b",
                         tv_a, tv_b, tv_cin, cout_comb, sum_comb, expected[4], expected[3:0]);
                errors = errors + 1;
            end
            // First posedge latches inputs into input D-FFs;
            // Second posedge latches CLA result into output D-FFs
            @(posedge clk);
            @(posedge clk);
            #1;
            if ({cout_reg, sum_reg} !== expected) begin
                $display("[ERROR-REG]  A=%b B=%b Cin=%b | Got=%b_%b Exp=%b_%b",
                         tv_a, tv_b, tv_cin, cout_reg, sum_reg, expected[4], expected[3:0]);
                errors = errors + 1;
            end else begin
                $display("[PASS] t=%0t ns | A=%b (%2d) + B=%b (%2d) + Cin=%b => Cout=%b, Sum=%b (%2d)",
                         $time, tv_a, tv_a, tv_b, tv_b, tv_cin, cout_reg, sum_reg, {cout_reg, sum_reg});
            end
        end
    endtask

    initial begin
        $dumpfile("cla_4bit_tb.vcd");
        $dumpvars(0, tb_cla_4bit);

        $display("======================================================================");
        $display(" Part-III.1 Verification: 4-bit Carry Look Ahead Adder (Part-I)");
        $display(" Student: Daksh Bhardwaj (2025102066)");
        $display("======================================================================");

        rst = 1'b1; a = 4'b0000; b = 4'b0000; cin = 1'b0;
        #12 rst = 1'b0;

        // Vector 1: Zero addition (0 + 0 + 0 = 0)
        apply_and_check(4'b0000, 4'b0000, 1'b0, "Zero addition");
        // Vector 2: Normal addition without carry (3 + 5 + 0 = 8)
        apply_and_check(4'b0011, 4'b0101, 1'b0, "Normal addition");
        // Vector 3: Complementary propagate all-1s (10 + 5 + 0 = 15, P=1111, G=0000, Cin=0)
        apply_and_check(4'b1010, 4'b0101, 1'b0, "All-propagate Cin=0");
        // Vector 4: Worst-case full carry propagation (15 + 0 + 1 = 16, P=1111, G=0000, Cin=1)
        apply_and_check(4'b1111, 4'b0000, 1'b1, "Worst-case C0->C4 ripple");
        // Vector 5: LSB Generate propagation (15 + 1 + 0 = 16, G0=1, P3..P1=111)
        apply_and_check(4'b1111, 4'b0001, 1'b0, "G0 carry lookahead");
        // Vector 6: Multi-bit generate & propagate (7 + 9 + 0 = 16)
        apply_and_check(4'b0111, 4'b1001, 1'b0, "Mixed P/G carry");
        // Vector 7: Maximum overflow addition (15 + 15 + 1 = 31)
        apply_and_check(4'b1111, 4'b1111, 1'b1, "Maximum value 15+15+1=31");
        // Vector 8: Alternating pattern (6 + 11 + 1 = 18)
        apply_and_check(4'b0110, 4'b1011, 1'b1, "Alternating bit addition");

        #20;
        $display("======================================================================");
        if (errors == 0)
            $display(" ALL 4-BIT CLA TESTS PASSED SUCCESSFULLY! (0 errors)");
        else
            $display(" FAILED with %0d errors.", errors);
        $display("======================================================================");
        $finish;
    end

endmodule

