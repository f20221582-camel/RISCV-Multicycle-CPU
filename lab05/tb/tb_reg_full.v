module tb_reg_full();
    reg clk, reset, we;
    reg [4:0] rs1, rs2, rd;
    reg [31:0] wdata;
    wire [31:0] rdata1, rdata2;

    reg_file dut (clk, reset, rs1, rs2, rd, wdata, we, rdata1, rdata2);

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        
        $dumpfile("waves2.vcd");
        $dumpvars(0, tb_reg_read);
        reset = 1; we = 0; rd = 0; wdata = 0; rs1 = 0; rs2 = 0;
        #10 reset = 0;
        
        @(posedge clk);
        we = 1; rd = 5; wdata = 32'hAAAA_BBBB;
        @(posedge clk);
        we = 0;

        rs1 = 5;
        #10;
        if (rdata1 === 32'hAAAA_BBBB) 
            $display("SUCCESS: Write to x5 confirmed.");
        else 
            $display("ERROR: x5 expected AAAABBBB, got %h", rdata1);

        @(posedge clk);
        we = 1; rd = 0; wdata = 32'hFFFF_FFFF;
        @(posedge clk);
        we = 0;
        rs2 = 0;
        #10;
        if (rdata2 === 32'b0)
            $display("SUCCESS: x0 remains hard-wired to zero.");
        else
            $display("ERROR: x0 was overwritten! Value: %h", rdata2);

        $finish;
    end
endmodule