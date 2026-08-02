`timescale 1ns/1ps

module alucomp (
    input  [31:0] a,
    input  [31:0] b,
    output [31:0] out
);

    wire [31:0] diff;
    wire pos_ovf, neg_ovf;
    wire overflow;


    aluaddsub internal_sub (
        .a(a),
        .b(b),
        .sub(1'b1),
        .sum(diff),
        .pos_ovf(pos_ovf),
        .neg_ovf(neg_ovf)
    );

    assign overflow = pos_ovf | neg_ovf;

    assign #1 out = {31'b0, diff[31] ^ overflow};

endmodule