// =====================================================================
//  alu8.v -- 8-bit registered ALU (EE552 worked example)
//
//  Two pipeline stages:
//    stage 1 : input registers  (a_r, b_r, op_r, v_r)
//    stage 2 : output registers (y, carry, zero, out_valid)
//  Latency = 2 clock cycles. One new operation can enter every cycle.
//
//  op   operation      y              carry
//  000  ADD            a + b          carry out
//  001  SUB            a - b          borrow (1 when a < b)
//  010  AND            a & b          0
//  011  OR             a | b          0
//  100  XOR            a ^ b          0
//  101  SHL            a << 1         bit shifted out (a[7])
//  110  SHR            a >> 1         bit shifted out (a[0])
//  111  PASS           b              0
//  zero = 1 when y == 0
// =====================================================================
`timescale 1ns/1ps

module alu8 (
    input  wire       clk,
    input  wire       rst_n,      // active-low asynchronous reset
    input  wire       in_valid,   // a, b, op are valid in this cycle
    input  wire [2:0] op,
    input  wire [7:0] a,
    input  wire [7:0] b,
    output reg        out_valid,  // y, carry, zero are valid
    output reg  [7:0] y,
    output reg        carry,
    output reg        zero
);

    localparam OP_ADD  = 3'd0,
               OP_SUB  = 3'd1,
               OP_AND  = 3'd2,
               OP_OR   = 3'd3,
               OP_XOR  = 3'd4,
               OP_SHL  = 3'd5,
               OP_SHR  = 3'd6,
               OP_PASS = 3'd7;

    // ---------------- Stage 1: input registers ----------------------
    reg       v_r;
    reg [2:0] op_r;
    reg [7:0] a_r, b_r;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            v_r  <= 1'b0;
            op_r <= 3'd0;
            a_r  <= 8'd0;
            b_r  <= 8'd0;
        end else begin
            v_r <= in_valid;
            if (in_valid) begin
                op_r <= op;
                a_r  <= a;
                b_r  <= b;
            end
        end
    end

    // ---------------- Combinational ALU ------------------------------
    reg [8:0] res;   // res[8] = carry / borrow, res[7:0] = result

    always @(*) begin
        case (op_r)
            OP_ADD : res = {1'b0, a_r} + {1'b0, b_r};
            OP_SUB : res = {1'b0, a_r} - {1'b0, b_r};
            OP_AND : res = {1'b0, a_r & b_r};
            OP_OR  : res = {1'b0, a_r | b_r};
            OP_XOR : res = {1'b0, a_r ^ b_r};
            OP_SHL : res = {a_r, 1'b0};
            OP_SHR : res = {a_r[0], 1'b0, a_r[7:1]};
            default: res = {1'b0, b_r};             // OP_PASS
        endcase
    end

    // ---------------- Stage 2: output registers ---------------------
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            out_valid <= 1'b0;
            y         <= 8'd0;
            carry     <= 1'b0;
            zero      <= 1'b0;
        end else begin
            out_valid <= v_r;
            if (v_r) begin
                y     <= res[7:0];
                carry <= res[8];
                zero  <= (res[7:0] == 8'd0);
            end
        end
    end

endmodule
