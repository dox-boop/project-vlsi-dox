// FPGA top-level module for Boolean Board (xc7s50csga324-1)
// Includes 1 kHz clock divider, debounced buttons, auto-sweep, and PMOD DSO pins
// Daksh Bhardwaj (2025102066)
`timescale 1ns / 1ps

module fpga_top_cla_simd (
    input  wire       clk_100mhz,   // On-board 100 MHz oscillator (F14)
    input  wire       rst_btn,      // BTN0: Active-high reset
    input  wire       auto_mode,    // BTN1: Press to toggle Auto 8-scenario vs Manual
    input  wire       simd_mode,    // BTN2: Press to cycle SIMD_MODE (0 -> 1 -> 500 Hz)
    input  wire       cin_sw,       // BTN3: Press to cycle Cin (0 -> 1 -> 500 Hz)
    input  wire [7:0] a_sw,         // SW0..SW7: Manual 8-bit input A
    input  wire [7:0] b_sw,         // SW8..SW15: Manual 8-bit input B
    output wire [7:0] sum_led,      // LD0..LD7: 8-bit Sum output
    output wire       cout_low_led, // LD8: Lower 4-bit Cout (Part-I / SIMD lower)
    output wire       cout_led,     // LD9: 8-bit / Upper 4-bit Cout
    output wire [5:0] status_led,   // LD10..LD15: Mode & 1 Hz heartbeat indicators
    // PMOD A (Pins 1..4 on J1)
    output wire       dso_clk,      // PMOD A Pin 1 (B13): 1.000 kHz clock
    output wire       dso_mode,     // PMOD A Pin 2 (A13): Pipeline-aligned SIMD_MODE
    output wire       dso_s7,       // PMOD A Pin 3 (B14): Registered Sum[7]
    output wire       dso_cout,     // PMOD A Pin 4 (A14): Registered Cout
    // PMOD B (Pins 1..4 on J1)
    output wire       dso_cin,      // PMOD B Pin 1 (B15): Pipeline-aligned Cin
    output wire       dso_s0,       // PMOD B Pin 2 (A15): Registered Sum[0]
    output wire       dso_s4,       // PMOD B Pin 3 (B17): Registered Sum[4]
    output wire       dso_cout_low  // PMOD B Pin 4 (A17): Registered Cout_low
);

    // ------------------------------------------------------------------------
    // 1. Exact 1.000 kHz Clock Divider (100 MHz / 100,000, 50% duty cycle)
    // ------------------------------------------------------------------------
    reg [15:0] clk_cnt;
    reg        slow_clk;
    always @(posedge clk_100mhz or posedge rst_btn) begin
        if (rst_btn) begin
            clk_cnt  <= 16'd0;
            slow_clk <= 1'b0;
        end else if (clk_cnt == 16'd49_999) begin
            clk_cnt  <= 16'd0;
            slow_clk <= ~slow_clk;
        end else begin
            clk_cnt <= clk_cnt + 16'd1;
        end
    end

    // ------------------------------------------------------------------------
    // 2. Debounced Hands-Free Button Controls + 500 Hz Stimulus + 1 Hz Heartbeat
    // ------------------------------------------------------------------------
    reg       b1_s1, b1_s2, b1_prev;
    reg       b2_s1, b2_s2, b2_prev;
    reg       b3_s1, b3_s2, b3_prev;
    reg [4:0] db_cnt;

    reg       auto_latched;
    reg [1:0] simd_ctrl;   // 0: static 0, 1: static 1, 2: 500 Hz toggle
    reg [1:0] cin_ctrl;    // 0: static 0, 1: static 1, 2: 500 Hz toggle
    reg       osc_500hz;

    reg [8:0] hb_cnt;
    reg       hb_1hz;

    always @(posedge slow_clk or posedge rst_btn) begin
        if (rst_btn) begin
            b1_s1 <= 1'b0; b1_s2 <= 1'b0; b1_prev <= 1'b0;
            b2_s1 <= 1'b0; b2_s2 <= 1'b0; b2_prev <= 1'b0;
            b3_s1 <= 1'b0; b3_s2 <= 1'b0; b3_prev <= 1'b0;
            db_cnt       <= 5'd0;
            auto_latched <= 1'b0;
            simd_ctrl    <= 2'd0;
            cin_ctrl     <= 2'd0;
            osc_500hz    <= 1'b0;
            hb_cnt       <= 9'd0;
            hb_1hz       <= 1'b0;
        end else begin
            b1_s1 <= auto_mode; b1_s2 <= b1_s1;
            b2_s1 <= simd_mode; b2_s2 <= b2_s1;
            b3_s1 <= cin_sw;    b3_s2 <= b3_s1;

            osc_500hz <= ~osc_500hz;

            if (hb_cnt == 9'd499) begin
                hb_cnt <= 9'd0;
                hb_1hz <= ~hb_1hz;
            end else begin
                hb_cnt <= hb_cnt + 9'd1;
            end

            // Sample debounced button edges every 20 ms
            if (db_cnt == 5'd19) begin
                db_cnt  <= 5'd0;
                b1_prev <= b1_s2;
                b2_prev <= b2_s2;
                b3_prev <= b3_s2;

                if (b1_s2 && !b1_prev)
                    auto_latched <= ~auto_latched;
                if (b2_s2 && !b2_prev)
                    simd_ctrl <= (simd_ctrl == 2'd2) ? 2'd0 : (simd_ctrl + 2'd1);
                if (b3_s2 && !b3_prev)
                    cin_ctrl  <= (cin_ctrl  == 2'd2) ? 2'd0 : (cin_ctrl  + 2'd1);
            end else begin
                db_cnt <= db_cnt + 5'd1;
            end
        end
    end

    // ------------------------------------------------------------------------
    // 3. Built-In Hardware Test Scenario Generator (8 cyclic 1 kHz scenarios)
    // ------------------------------------------------------------------------
    reg [2:0] vec_idx;
    always @(posedge slow_clk or posedge rst_btn) begin
        if (rst_btn)
            vec_idx <= 3'd0;
        else
            vec_idx <= vec_idx + 3'd1;
    end

    reg [7:0] auto_a;
    reg [7:0] auto_b;
    reg       auto_cin;
    reg       auto_simd;

    always @(*) begin
        case (vec_idx)
            // Scenario 0 (Mode=0): 0x12 + 0x34 + 0 = 0x46, Cout=0
            3'd0: begin auto_a = 8'h12; auto_b = 8'h34; auto_cin = 1'b0; auto_simd = 1'b0; end
            // Scenario 1 (Mode=0): 0x0F + 0x01 + 0 = 0x10 (Inter-block carry propagates!)
            3'd1: begin auto_a = 8'h0F; auto_b = 8'h01; auto_cin = 1'b0; auto_simd = 1'b0; end
            // Scenario 2 (Mode=1): 0x0F + 0x01 + 0 = 0x00 (Inter-block carry GATED in SIMD!)
            3'd2: begin auto_a = 8'h0F; auto_b = 8'h01; auto_cin = 1'b0; auto_simd = 1'b1; end
            // Scenario 3 (Mode=0): 0xFF + 0x00 + 1 = 0x00, Cout=1 (Full 8-bit carry chain!)
            3'd3: begin auto_a = 8'hFF; auto_b = 8'h00; auto_cin = 1'b1; auto_simd = 1'b0; end
            // Scenario 4 (Mode=1): 0xFF + 0x00 + 1 = 0xF0, Cout=0 (SIMD blocks lower carry!)
            3'd4: begin auto_a = 8'hFF; auto_b = 8'h00; auto_cin = 1'b1; auto_simd = 1'b1; end
            // Scenario 5 (Mode=1): Dual INT4: Upper (5+6=0xB), Lower (9+8=0x1, C_low=1) => 0xB1
            3'd5: begin auto_a = 8'h59; auto_b = 8'h68; auto_cin = 1'b0; auto_simd = 1'b1; end
            // Scenario 6 (Mode=0): 8-bit on same inputs: 0x59 + 0x68 = 0xC1, Cout=0
            3'd6: begin auto_a = 8'h59; auto_b = 8'h68; auto_cin = 1'b0; auto_simd = 1'b0; end
            // Scenario 7 (Mode=0): Max overflow 0xFF + 0xFF + 1 = 0xFF, Cout=1
            3'd7: begin auto_a = 8'hFF; auto_b = 8'hFF; auto_cin = 1'b1; auto_simd = 1'b0; end
        endcase
    end

    wire       manual_mode = (simd_ctrl == 2'd2) ? osc_500hz : simd_ctrl[0];
    wire       manual_cin  = (cin_ctrl  == 2'd2) ? osc_500hz : cin_ctrl[0];

    wire [7:0] mux_a    = auto_latched ? auto_a    : a_sw;
    wire [7:0] mux_b    = auto_latched ? auto_b    : b_sw;
    wire       mux_cin  = auto_latched ? auto_cin  : manual_cin;
    wire       mux_mode = auto_latched ? auto_simd : manual_mode;

    // ------------------------------------------------------------------------
    // 4. Registered 8-bit SIMD-Reconfigurable CLA (2-cycle pipeline latency)
    // ------------------------------------------------------------------------
    simd_cla_8bit_registered u_dut (
        .clk       (slow_clk),
        .rst       (rst_btn),
        .a         (mux_a),
        .b         (mux_b),
        .cin       (mux_cin),
        .simd_mode (mux_mode),
        .sum       (sum_led),
        .cout_low  (cout_low_led),
        .cout      (cout_led)
    );

    // 2-cycle pipeline alignment for DSO input reference probes
    reg mode_d1, mode_d2;
    reg cin_d1,  cin_d2;
    always @(posedge slow_clk or posedge rst_btn) begin
        if (rst_btn) begin
            mode_d1 <= 1'b0; mode_d2 <= 1'b0;
            cin_d1  <= 1'b0; cin_d2  <= 1'b0;
        end else begin
            mode_d1 <= mux_mode; mode_d2 <= mode_d1;
            cin_d1  <= mux_cin;  cin_d2  <= cin_d1;
        end
    end

    // PMOD A (Pins 1..4)
    assign dso_clk      = slow_clk;
    assign dso_mode     = mode_d2;
    assign dso_s7       = sum_led[7];
    assign dso_cout     = cout_led;

    // PMOD B (Pins 1..4)
    assign dso_cin      = cin_d2;
    assign dso_s0       = sum_led[0];
    assign dso_s4       = sum_led[4];
    assign dso_cout_low = cout_low_led;

    // Status LEDs (LD10..LD15)
    assign status_led[0] = auto_latched;                         // LD10: Auto 8-scenario mode
    assign status_led[1] = (!auto_latched && simd_ctrl == 2'd1); // LD11: Static SIMD=1
    assign status_led[2] = (!auto_latched && simd_ctrl == 2'd2); // LD12: SIMD 500 Hz toggle
    assign status_led[3] = (!auto_latched && cin_ctrl  == 2'd1); // LD13: Static Cin=1
    assign status_led[4] = (!auto_latched && cin_ctrl  == 2'd2); // LD14: Cin 500 Hz toggle
    assign status_led[5] = hb_1hz;                               // LD15: 1 Hz heartbeat

endmodule
