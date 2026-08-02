`timescale 1ns/1ps

module rv32ialu (
    input  [31:0] a,
    input  [31:0] b,
    input  [3:0]  alu_ctrl,
    output [31:0] alu_out,
    output        zero,
    output        pos_ovf,
    output        neg_ovf
);

    wire [31:0] sum_res, logic_res, shift_res, comp_res;
    wire add_pos, add_neg;


    aluaddsub unit_add (
        .a(a), .b(b), .sub(alu_ctrl[0]), 
        .sum(sum_res), .pos_ovf(add_pos), .neg_ovf(add_neg)
    );


    alulogic unit_logic (
        .a(a), .b(b), .op(alu_ctrl[0]), .out(logic_res)
    );

    alushift unit_shift (
        .a(a), .b(b), .op(alu_ctrl[0]), .out(shift_res)
    );

    alucomp unit_comp (
        .a(a), .b(b), .out(comp_res)
    );

    assign #1 alu_out = (alu_ctrl[3:1] == 3'b000) ? sum_res   :
                        (alu_ctrl[3:1] == 3'b001) ? logic_res :
                        (alu_ctrl[3:1] == 3'b010) ? shift_res :
                        (alu_ctrl[3:1] == 3'b011) ? comp_res  : 32'b0;


    assign zero = (alu_out == 32'b0);

    assign pos_ovf = (alu_ctrl[3:1] == 3'b000) ? add_pos : 1'b0;
    assign neg_ovf = (alu_ctrl[3:1] == 3'b000) ? add_neg : 1'b0;

endmodule