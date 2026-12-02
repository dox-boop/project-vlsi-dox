// Testbench for 8-bit SIMD CLA
// Daksh Bhardwaj (2025102066)
`timescale 1ns / 1ps

module tb_simd_cla_8bit;

    reg        clk;
    reg        rst;
    reg  [7:0] a;
    reg  [7:0] b;
    reg        cin;
    reg        simd_mode;

    wire [7:0] sum_comb;
    wire       cout_low_comb;
    wire       cout_comb;

    wire [7:0] sum_reg;
    wire       cout_low_reg;
    wire       cout_reg;

    simd_cla_8bit u_comb (
        .a         (a),
        .b         (b),
        .cin       (cin),
        .simd_mode (simd_mode),
        .sum       (sum_comb),
        .cout_low  (cout_low_comb),
        .cout      (cout_comb)
    );

    simd_cla_8bit_registered u_reg (
        .clk       (clk),
        .rst       (rst),
        .a         (a),
        .b         (b),
        .cin       (cin),
        .simd_mode (simd_mode),
        .sum       (sum_reg),
        .cout_low  (cout_low_reg),
        .cout      (cout_reg)
    );

    initial clk = 1'b0;
    always #5 clk = ~clk;

    integer errors = 0;

    task check_vector(
        input [7:0] tv_a,
        input [7:0] tv_b,
        input       tv_cin,
        input       tv_mode
    );
        reg [8:0] exp_8bit;
        reg [4:0] exp_low4;
        reg [4:0] exp_high4;
        reg [7:0] exp_sum;
        reg       exp_cout;
        reg       exp_cout_low;
        begin
            exp_8bit  = tv_a + tv_b + tv_cin;
            exp_low4  = tv_a[3:0] + tv_b[3:0] + tv_cin;
            exp_high4 = tv_a[7:4] + tv_b[7:4]; // Cin1 forced to 0 in Dual 4-bit Mode

            if (tv_mode == 1'b0) begin
                exp_sum      = exp_8bit[7:0];
                exp_cout     = exp_8bit[8];
                exp_cout_low = exp_low4[4];
            end else begin
                exp_sum      = {exp_high4[3:0], exp_low4[3:0]};
                exp_cout     = exp_high4[4];
                exp_cout_low = exp_low4[4];
            end

            @(negedge clk);
            a         = tv_a;
            b         = tv_b;
            cin       = tv_cin;
            simd_mode = tv_mode;
            #1;
            if ({cout_comb, sum_comb} !== {exp_cout, exp_sum}) begin
                $display("[ERROR-COMB] MODE=%b A=%h B=%h Cin=%b | Got=%b_%h Exp=%b_%h",
                         tv_mode, tv_a, tv_b, tv_cin, cout_comb, sum_comb, exp_cout, exp_sum);
                errors = errors + 1;
            end

            @(posedge clk);
            @(posedge clk);
            #1;
            if ({cout_reg, sum_reg} !== {exp_cout, exp_sum}) begin
                $display("[ERROR-REG]  MODE=%b A=%h B=%h Cin=%b | Got=%b_%h Exp=%b_%h",
                         tv_mode, tv_a, tv_b, tv_cin, cout_reg, sum_reg, exp_cout, exp_sum);
                errors = errors + 1;
            end else begin
                if (tv_mode == 1'b0)
                    $display("[PASS 8-BIT MODE=0] t=%3t ns | A=0x%02h (%3d) + B=0x%02h (%3d) + Cin=%b => Cout=%b, Sum=0x%02h (%3d)",
                             $time, tv_a, tv_a, tv_b, tv_b, tv_cin, cout_reg, sum_reg, {cout_reg, sum_reg});
                else
                    $display("[PASS SIMD  MODE=1] t=%3t ns | Upper: %2d+%2d=%2d (C=%b,S=%h) | Lower: %2d+%2d+%b=%2d (C_low=%b,S=%h) => Sum=0x%02h",
                             $time, tv_a[7:4], tv_b[7:4], {cout_reg, sum_reg[7:4]}, cout_reg, sum_reg[7:4],
                             tv_a[3:0], tv_b[3:0], tv_cin, {cout_low_reg, sum_reg[3:0]}, cout_low_reg, sum_reg[3:0], sum_reg);
            end
        end
    endtask

    initial begin
        $dumpfile("simd_cla_8bit_tb.vcd");
        $dumpvars(0, tb_simd_cla_8bit);

        $display("======================================================================");
        $display(" Part-III.1 Verification: 8-bit SIMD-Reconfigurable CLA Adder (Part-II)");
        $display(" Student: Daksh Bhardwaj (2025102066)");
        $display("======================================================================");

        rst = 1'b1; a = 8'h00; b = 8'h00; cin = 1'b0; simd_mode = 1'b0;
        #12 rst = 1'b0;

        // --- MODE 0: Standard 8-bit Addition (Inter-block carry propagates) ---
        // Test 1: Normal 8-bit addition without inter-block carry (0x12 + 0x34 = 0x46)
        check_vector(8'h12, 8'h34, 1'b0, 1'b0);
        // Test 2: Inter-block carry from CLA0 to CLA1 (0x0F + 0x01 = 0x10)
        check_vector(8'h0F, 8'h01, 1'b0, 1'b0);
        // Test 3: Worst-case full 8-bit carry propagation (A=0xFF, B=0x00, Cin=1 => Sum=0x00, Cout=1)
        check_vector(8'hFF, 8'h00, 1'b1, 1'b0);
        // Test 4: Full 8-bit addition with MSB & LSB carry (0x7F + 0x81 + 0 = 0x100)
        check_vector(8'h7F, 8'h81, 1'b0, 1'b0);
        // Test 5: Maximum 8-bit overflow (0xFF + 0xFF + 1 = 0x1FF)
        check_vector(8'hFF, 8'hFF, 1'b1, 1'b0);

        // --- MODE 1: Dual 4-bit SIMD Mode (Inter-block carry blocked: Cin1 = 0) ---
        // Test 6: Same inputs as Test 2 (0x0F + 0x01), but in SIMD_MODE=1!
        //         Lower nibble: 15 + 1 = 16 (Sum[3:0]=0x0, Cout_low=1 blocked!)
        //         Upper nibble: 0 + 0 = 0   (Sum[7:4]=0x0 instead of 0x1!)
        check_vector(8'h0F, 8'h01, 1'b0, 1'b1);
        // Test 7: Same inputs as Test 3 (0xFF + 0x00 + Cin=1), in SIMD_MODE=1!
        //         Lower nibble: 15 + 0 + 1 = 16 (Sum[3:0]=0x0, Cout_low=1 blocked!)
        //         Upper nibble: 15 + 0 + 0 = 15 (Sum[7:4]=0xF, Cout=0!)
        check_vector(8'hFF, 8'h00, 1'b1, 1'b1);
        // Test 8: Dual INT4 parallel addition: Upper (5 + 6 = 11 = 0xB), Lower (9 + 8 = 17 = 0x1 with C_low=1)
        check_vector(8'h59, 8'h68, 1'b0, 1'b1);
        // Test 9: Dual INT4 both overflowing: Upper (15 + 15 = 30 = 0xE, C=1), Lower (15 + 15 + 1 = 31 = 0xF, C_low=1)
        check_vector(8'hFF, 8'hFF, 1'b1, 1'b1);
        // Test 10: Dynamic switch back to 8-bit Mode=0 on (0x59 + 0x68 = 0xC1)
        check_vector(8'h59, 8'h68, 1'b0, 1'b0);

        #20;
        $display("======================================================================");
        if (errors == 0)
            $display(" ALL 8-BIT SIMD CLA TESTS PASSED SUCCESSFULLY! (0 errors)");
        else
            $display(" FAILED with %0d errors.", errors);
        $display("======================================================================");
        $finish;
    end

endmodule

