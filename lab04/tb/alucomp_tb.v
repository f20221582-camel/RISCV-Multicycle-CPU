`timescale 1ns/1ps

module alucomp_tb;
    reg  [31:0] a, b;
    wire [31:0] out;

    dut_comp uut (.a(a), .b(b), .out(out));

    initial begin
        $dumpfile("alucomp_tb.vcd");
        $dumpvars(0, alucomp_tb);


        a = 32'd10; b = 32'd20; #10;


        a = -32'd50; b = 32'd10; #10;


        a = 32'h7FFFFFFF; b = 32'h80000000; #10;

        $finish;
    end
endmodule