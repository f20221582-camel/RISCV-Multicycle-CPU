`timescale 1ns/1ps
module dut (
    input  [31:0] a,
    input  [31:0] b,
    input         op,
    output [31:0] out
);

    alushift task3_inst (
        .a(a),
        .b(b),
        .op(op),
        .out(out)
    );

endmodule