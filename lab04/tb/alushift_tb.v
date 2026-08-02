`timescale 1ns/1ps

module alushift_tb;
    reg  [31:0] a, b;
    reg         op;
    wire [31:0] out;

    dut uut (.a(a), .b(b), .op(op), .out(out));

    initial begin
        $dumpfile("alushift_tb.vcd");
        $dumpvars(0, alushift_tb);

        a = 32'hFFFF_FFFF; 

        b = 32'd0; op = 0; #10;

        b = 32'd1; op = 1; #10;

        b = -32'd1; op = 0; #10; // SLL by 31
        b = -32'd1; op = 1; #10; // SRL by 31

        $finish;
    end
endmodule