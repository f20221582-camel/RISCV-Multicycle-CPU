module reg32 (
    input clk,
    input reset,
    input we,
    input [31:0] d,
    output reg [31:0] q
);

    always @(posedge clk) begin
        if (reset)
            #1 q <= 32'b0;
        else if (we)
            #1 q <= d;
        else
            #1 q <= q;
    end

endmodule