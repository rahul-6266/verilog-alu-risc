// Self-checking testbench for alu32
`timescale 1ns/1ps

module tb_alu32;
    reg  [31:0] a = 32'd0;
    reg  [31:0] b = 32'd0;
    reg  [3:0]  alu_op = 4'd0;
    wire [31:0] result;
    wire        zero, carry;

    alu32 #(.WIDTH(32)) dut (
        .a(a), .b(b), .alu_op(alu_op),
        .result(result), .zero(zero), .carry(carry)
    );

    task check_op(input [3:0] op, input [31:0] in_a, input [31:0] in_b, input [31:0] exp_res, input exp_zero);
        begin
            alu_op = op;
            a      = in_a;
            b      = in_b;
            #5;
            if (result !== exp_res || zero !== exp_zero) begin
                $display("FAIL op=%0d: got res=0x%08h zero=%b, expected res=0x%08h zero=%b", op, result, zero, exp_res, exp_zero);
                $fatal(1);
            end
        end
    endtask

    initial begin
        $dumpfile("tb_alu32.vcd");
        $dumpvars(0, tb_alu32);

        check_op(4'd0, 32'd15, 32'd27, 32'd42, 1'b0);
        check_op(4'd1, 32'd50, 32'd50, 32'd0, 1'b1);
        check_op(4'd2, 32'hF0F0_00FF, 32'h0FF0_0F0F, 32'h00F0_000F, 1'b0);
        check_op(4'd3, 32'hF000_0000, 32'h0000_000F, 32'hF000_000F, 1'b0);
        check_op(4'd4, 32'hAAAA_5555, 32'hFFFF_FFFF, 32'h5555_AAAA, 1'b0);
        check_op(4'd5, 32'h0000_0001, 32'd4, 32'h0000_0010, 1'b0);
        check_op(4'd6, 32'h0000_0080, 32'd3, 32'h0000_0010, 1'b0);
        check_op(4'd7, -32'sd5, 32'sd3, 32'd1, 1'b0);

        $display("ALL ALU32 TESTS PASSED");
        $finish;
    end
endmodule
