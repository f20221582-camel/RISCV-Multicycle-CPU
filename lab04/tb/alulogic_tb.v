`timescale 1ns/1ps

module alulogic_tb;
    reg  [31:0] a, b;
    reg         op;
    wire [31:0] out;

    dut uut (
        .a(a),
        .b(b),
        .op(op),
        .out(out)
    );

    initial begin
        $dumpfile("alulogic_tb.vcd");
        $dumpvars(0, alulogic_tb);

        a = 32'hA5A5A5A5; b = 32'h5A5A5A5A; op = 0; 
        #10;

        a = 32'h12345678; b = 32'h87654321; op = 1;
        #10;

        a = 32'h00000000; b = 32'h00000000; op = 1;
        #10;

        a = 32'hFFFFFFFF; b = 32'hFFFFFFFF; op = 0;
        #10;

        $finish;
    end
endmodule