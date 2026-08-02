`timescale 1ns/1ps
module dut (
  input wire clk,
  input wire reset,
  output wire [3:0] count
);
  wire [3:0] next_count;
  assign next_count = count + 1'b1;
  genvar i;
  generate
    for (i = 0; i < 4; i = i + 1) begin : counter_bits
      dff bit_inst (
        .clk(clk),
        .reset(reset),
        .d(next_count[i]),
        .q(count[i])
      );
    end
  endgenerate

endmodule