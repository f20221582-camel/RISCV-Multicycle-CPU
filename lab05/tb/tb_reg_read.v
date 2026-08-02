module tb_reg_read();
    reg clk, reset, we;
    reg [4:0] rs1, rs2, rd;
    reg [31:0] wdata;
    wire [31:0] rdata1, rdata2;

    reg_file dut (clk, reset, rs1, rs2, rd, wdata, we, rdata1, rdata2);

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("waves.vcd");
        $dumpvars(0, tb_reg_read);

        reset = 1; we = 0; rd = 0; wdata = 0; rs1 = 0; rs2 = 0;
        #10 reset = 0;
        

        @(posedge clk);
        we = 1; rd = 5; wdata = 32'hDEADBEEF;
        @(posedge clk);
        we = 0;
        

        rs1 = 5;
        #10;
        $display("Data at rs1: %h (Expected DEADBEEF)", rdata1);
        $finish;
    end
endmodule