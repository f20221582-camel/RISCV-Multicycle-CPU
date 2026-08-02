module dff (
  input wire clk,
  input wire d,
  input wire reset,
  output reg q
);
  always @(posedge clk or negedge reset) begin
    if (!reset) q <= 1'b0;
    else        q <= d;
  end
endmodule