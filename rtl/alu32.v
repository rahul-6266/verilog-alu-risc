// Synthesizable Parameterized 32-bit RISC-style ALU
`timescale 1ns/1ps

module alu32 #(
    parameter integer WIDTH = 32
) (
    input  wire [WIDTH-1:0] a,
    input  wire [WIDTH-1:0] b,
    input  wire [3:0]       alu_op,
    output reg  [WIDTH-1:0] result,
    output wire             zero,
    output reg              carry
);
    localparam [3:0] OP_ADD  = 4'd0,
                     OP_SUB  = 4'd1,
                     OP_AND  = 4'd2,
                     OP_OR   = 4'd3,
                     OP_XOR  = 4'd4,
                     OP_SLL  = 4'd5,
                     OP_SRL  = 4'd6,
                     OP_SLT  = 4'd7;

    assign zero = (result == {WIDTH{1'b0}});

    always @(*) begin
        carry  = 1'b0;
        result = {WIDTH{1'b0}};
        case (alu_op)
            OP_ADD: {carry, result} = {1'b0, a} + {1'b0, b};
            OP_SUB: {carry, result} = {1'b0, a} - {1'b0, b};
            OP_AND: result = a & b;
            OP_OR:  result = a | b;
            OP_XOR: result = a ^ b;
            OP_SLL: result = a << b[4:0];
            OP_SRL: result = a >> b[4:0];
            OP_SLT: result = ($signed(a) < $signed(b)) ? {{(WIDTH-1){1'b0}}, 1'b1} : {WIDTH{1'b0}};
            default: result = {WIDTH{1'b0}};
        endcase
    end
endmodule
