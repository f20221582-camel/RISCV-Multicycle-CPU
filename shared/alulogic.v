`timescale 1ns/1ps
module alulogic (
    input  [31:0] a,
    input  [31:0] b,
    input         op,
    output [31:0] out
);

    assign #1 out = (op == 1'b0) ? (a & b) : (a | b);

endmodule