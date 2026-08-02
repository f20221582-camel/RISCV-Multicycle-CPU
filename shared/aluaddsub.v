module aluaddsub (
    input  [31:0] a,
    input  [32:0] b,
    input         sub,
    output [31:0] sum,
    output        pos_ovf,
    output        neg_ovf
);

    wire [31:0] b_mux;
    wire c_in;
    wire c_out_msb;
    wire c_in_msb;
   
    assign b_mux = b ^ {32{sub}}; 
    assign c_in  = sub;

    
    wire [30:0] low_sum;
    assign {c_in_msb, low_sum} = a[30:0] + b_mux[30:0] + c_in;
    assign {c_out_msb, sum[31]} = a[31] + b_mux[31] + c_in_msb;
    assign sum[30:0] = low_sum;

    assign pos_ovf = (c_in_msb == 1'b1 && c_out_msb == 1'b0);
    assign neg_ovf = (c_in_msb == 1'b0 && c_out_msb == 1'b1);

endmodule