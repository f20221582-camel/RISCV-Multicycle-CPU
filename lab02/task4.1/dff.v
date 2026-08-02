`timescale 1ns/1ps
module dff (
  input wire clk,
  input wire d,
  input wire reset, // Active Low Reset
  output reg q
);
  // Synchronous: Only looks at reset when clk rises
  always @(posedge clk) begin
    if (!reset) begin
      q <= 1'b0;
    end else begin
      q <= d;
    end
  end
endmodule