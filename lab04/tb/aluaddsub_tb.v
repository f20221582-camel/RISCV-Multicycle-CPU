`timescale 1ns/1ps

module aluaddsub_tb;
    reg  [31:0] a, b;
    reg         sub;
    wire [31:0] sum;
    wire        pos_ovf, neg_ovf;


    dut uut (
        .a(a),
        .b(b),
        .sub(sub),
        .sum(sum),
        .pos_ovf(pos_ovf),
        .neg_ovf(neg_ovf)
    );

    initial begin
        $dumpfile("aluaddsub_tb.vcd");
        $dumpvars(0, aluaddsub_tb);


        a = 32'd100; b = 32'd200; sub = 0;
        #10;
        

        a = 32'd500; b = -32'd200; sub = 0;
        #10;


        a = 32'd100; b = 32'd500; sub = 1; // 100 - 500 = -400
        #10;

        a = 32'h7FFFFFFF; b = 32'd1; sub = 0;
        #10;

        a = 32'h80000000; b = 32'd1; sub = 1;
        #10;

        $finish;
    end
endmodule