module dut (
    input  [31:0] a,
    input  [31:0] b,
    input         sub,
    output [31:0] sum,
    output        pos_ovf,
    output        neg_ovf
);

    // Instantiate the shared module
    aluaddsub task1_inst (
        .a(a),
        .b(b),
        .sub(sub),
        .sum(sum),
        .pos_ovf(pos_ovf),
        .neg_ovf(neg_ovf)
    );

endmodule