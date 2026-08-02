module reg_file (
    input clk, reset,
    input [4:0] rs1, rs2, rd,
    input [31:0] wdata,
    input we,
    output [31:0] rdata1, rdata2
);
    wire [31:0] dec_out;
    wire [31:0] regs_out [31:0];


    decoder5to32 write_decoder (
        .rd(rd),
        .reg_write_en(we),
        .dec_out(dec_out)
    );

    genvar i;
    generate
        for (i = 0; i < 32; i = i + 1) begin : reg_array
            if (i == 0) begin
                assign regs_out[0] = 32'b0;
            end else begin
                reg32 r (
                    .clk(clk),
                    .reset(reset),
                    .we(dec_out[i]),
                    .d(wdata),
                    .q(regs_out[i])
                );
            end
        end
    endgenerate


    assign #1 rdata1 = regs_out[rs1];
    assign #1 rdata2 = regs_out[rs2];

endmodule