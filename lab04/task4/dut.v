`timescale 1ns/1ps

module dut_comp (
    input  [31:0] a,
    input  [31:0] b,
    output [31:0] out
);

    alucomp task4_inst (
        .a(a),
        .b(b),
        .out(out)
    );

endmodule