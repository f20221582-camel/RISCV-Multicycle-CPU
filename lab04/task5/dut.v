`timescale 1ns/1ps

module dut_final (
    input  [31:0] a,
    input  [31:0] b,
    input  [3:0]  alu_ctrl,
    output [31:0] alu_out,
    output        zero,
    output        pos_ovf,
    output        neg_ovf
);

    rv32ialu integration_unit (
        .a(a), .b(b), .alu_ctrl(alu_ctrl),
        .alu_out(alu_out), .zero(zero), 
        .pos_ovf(pos_ovf), .neg_ovf(neg_ovf)
    );

endmodule