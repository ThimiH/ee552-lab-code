// =====================================================================
//  alu8_tb.v -- self-checking testbench for alu8 (EE552 Lab 2)
//
//  * Directed tests: every op with corner values (00 01 7F 80 FE FF)
//  * Random tests  : +ntests=<n> random operations, +seed=<s>
//  * Idle gaps and a reset in the middle of the run
//  * Reference model + scoreboard: every output is checked
//  * Optional dumps: +define+FSDB (waveforms), +define+SAIF (activity)
// =====================================================================
`timescale 1ns/1ps

module alu8_tb;

    // ---------------- Clock, DUT signals ----------------------------
    localparam real CLK_PERIOD = 10.0;          // ns -> 100 MHz

    reg        clk      = 1'b0;
    reg        rst_n    = 1'b0;
    reg        in_valid = 1'b0;
    reg  [2:0] op       = 3'd0;
    reg  [7:0] a        = 8'd0;
    reg  [7:0] b        = 8'd0;
    wire       out_valid;
    wire [7:0] y;
    wire       carry;
    wire       zero;

    always #(CLK_PERIOD/2.0) clk = ~clk;

    // The DUT instance MUST be called "dut" (used by coverage scripts)
    alu8 dut (
        .clk       (clk),
        .rst_n     (rst_n),
        .in_valid  (in_valid),
        .op        (op),
        .a         (a),
        .b         (b),
        .out_valid (out_valid),
        .y         (y),
        .carry     (carry),
        .zero      (zero)
    );

    // ---------------- Test control -----------------------------------
    integer ntests, seed;
    integer errors = 0, checks = 0;
    integer wr_ptr = 0, rd_ptr = 0;
    integer i, j, k;
    reg [8:0] exp_q [0:15];     // expected {carry, y}, small FIFO
    reg [8:0] exp_val;
    reg [7:0] corner [0:5];

    // ---------------- Reference model --------------------------------
    // Written differently from the RTL on purpose (integer arithmetic)
    function [8:0] alu_ref;
        input [2:0] f_op;
        input [7:0] f_a, f_b;
        integer r;
        reg     c;
        begin
            c = 1'b0;
            case (f_op)
                3'd0: begin r = f_a + f_b; c = (r > 255);  end   // ADD
                3'd1: begin r = f_a - f_b; c = (f_a < f_b); end   // SUB
                3'd2: r = f_a & f_b;                              // AND
                3'd3: r = f_a | f_b;                              // OR
                3'd4: r = f_a ^ f_b;                              // XOR
                3'd5: begin r = f_a << 1;  c = f_a[7]; end        // SHL
                3'd6: begin r = f_a >> 1;  c = f_a[0]; end        // SHR
                default: r = f_b;                                 // PASS
            endcase
            alu_ref = {c, r[7:0]};
        end
    endfunction

    // ---------------- Stimulus tasks ---------------------------------
    task send_op;
        input [2:0] t_op;
        input [7:0] t_a, t_b;
        begin
            @(negedge clk);
            in_valid = 1'b1;
            op = t_op;
            a  = t_a;
            b  = t_b;
            exp_q[wr_ptr % 16] = alu_ref(t_op, t_a, t_b);
            wr_ptr = wr_ptr + 1;
        end
    endtask

    task idle;
        input integer n;
        begin
            repeat (n) begin
                @(negedge clk);
                in_valid = 1'b0;
            end
        end
    endtask

    task apply_reset;
        begin
            @(negedge clk);
            in_valid = 1'b0;
            rst_n    = 1'b0;
            repeat (2) @(negedge clk);
            if (out_valid !== 1'b0 || y !== 8'd0 || carry !== 1'b0) begin
                errors = errors + 1;
                $display("[%0t] ERROR: outputs not cleared by reset", $time);
            end
            rst_n = 1'b1;
        end
    endtask

    // ---------------- Checker (scoreboard) ---------------------------
    // Sample on the falling edge, half a cycle after the outputs change
    always @(negedge clk) begin
        if (rst_n && out_valid) begin
            exp_val = exp_q[rd_ptr % 16];
            rd_ptr  = rd_ptr + 1;
            checks  = checks + 1;
            if ({carry, y} !== exp_val || zero !== (exp_val[7:0] == 8'd0)) begin
                errors = errors + 1;
                if (errors <= 10)
                    $display("[%0t] ERROR: y=%h c=%b z=%b | expected y=%h c=%b",
                             $time, y, carry, zero, exp_val[7:0], exp_val[8]);
            end
        end
    end

    // ---------------- Main test sequence -----------------------------
    initial begin
        if (!$value$plusargs("ntests=%d", ntests)) ntests = 1000;
        if (!$value$plusargs("seed=%d",   seed))   seed   = 1;
        $display("alu8_tb: ntests=%0d seed=%0d", ntests, seed);

        corner[0] = 8'h00;  corner[1] = 8'h01;  corner[2] = 8'h7F;
        corner[3] = 8'h80;  corner[4] = 8'hFE;  corner[5] = 8'hFF;

        // Power-on reset
        rst_n = 1'b0;
        repeat (3) @(negedge clk);
        rst_n = 1'b1;
        idle(2);

        // 1. Directed corner cases: every op x every corner pair
        for (i = 0; i < 8; i = i + 1)
            for (j = 0; j < 6; j = j + 1)
                for (k = 0; k < 6; k = k + 1)
                    send_op(i, corner[j], corner[k]);
        idle(4);
        $display("alu8_tb: directed tests done (%0d ops)", wr_ptr);

        // 2. Reset in the middle of the run (pipeline is empty here)
        apply_reset;
        idle(2);

        // 3. Random tests with random idle gaps
        for (i = 0; i < ntests; i = i + 1) begin
            send_op($random(seed), $random(seed), $random(seed));
            if (($random(seed) & 7) == 0)
                idle(1 + ($random(seed) & 3));
        end
        idle(5);

        // ---------------- Summary ------------------------------------
        $display("==================================================");
        if (errors == 0 && checks == wr_ptr)
            $display(" TEST PASSED : %0d operations checked, 0 errors", checks);
        else
            $display(" TEST FAILED : %0d errors, %0d of %0d operations checked",
                     errors, checks, wr_ptr);
        $display("==================================================");

`ifdef SAIF
        $toggle_stop;
        $toggle_report("alu8_rtl.saif", 1.0e-9, "alu8_tb.dut");
`endif
        $finish;
    end

    // ---------------- Watchdog ---------------------------------------
    initial begin
        #1;
        #(CLK_PERIOD * (4 * ntests + 5000));
        $display(" TEST FAILED : timeout");
        $finish;
    end

    // ---------------- Waveform dump (Verdi) --------------------------
`ifdef FSDB
    initial begin
        $fsdbDumpfile("alu8.fsdb");
        $fsdbDumpvars(0, alu8_tb);
    end
`endif

    // ---------------- Switching activity for power (Lab 7) -----------
`ifdef SAIF
    initial begin
        $set_toggle_region(alu8_tb.dut);
        @(posedge rst_n);
        $toggle_start;
    end
`endif

endmodule
