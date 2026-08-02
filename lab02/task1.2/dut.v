`timescale 1ns/1ps
module dut (
  input wire clk,
  input wire d,
  input wire reset, // Active Low Reset
  output reg q
);
  // Asynchronous: Looks at clk rising OR reset falling
  always @(posedge clk or negedge reset) begin
    if (!reset) begin
      q <= 1'b0;
    end else begin
      q <= d;
    end
  end
endmodule