`timescale 1ns/1ps

module dut (
    input wire clk,
    input wire reset,
    input wire [1:0] op,
    input wire dest,
    output wire [7:0] R0,
    output wire [7:0] R1
);

    localparam RUN_WAIT         = 2'b00;
    localparam RUN_RESULT_READY = 2'b01;
    localparam HALTED           = 2'b10;

    reg [1:0] current_state, next_state;
    
    wire [7:0] alu_out;
    reg [7:0] alu_reg;
    reg en0, en1;


    reg_8bit register0 (.clk(clk), .reset(reset), .en(en0), .d(alu_reg), .q(R0));
    reg_8bit register1 (.clk(clk), .reset(reset), .en(en1), .d(alu_reg), .q(R1));


    assign alu_out = (op == 2'b01) ? (R0 + R1) : 
                     (op == 2'b10) ? (R0 - R1) : 8'h00;


    always @(posedge clk or posedge reset) begin
        if (reset)
            current_state <= RUN_WAIT;
        else
            current_state <= next_state;
    end


    always @(*) begin
        next_state = current_state;
        case (current_state)
            RUN_WAIT: begin
                if (op == 2'b01 || op == 2'b10) 
                    next_state = RUN_RESULT_READY;
                else if (op == 2'b11) 
                    next_state = HALTED;
            end
            
            RUN_RESULT_READY: begin
                next_state = RUN_WAIT;
            end
            
            HALTED: begin
                if (op == 2'b11) 
                    next_state = RUN_WAIT;
                else 
                    next_state = HALTED;
            end
            
            default: next_state = RUN_WAIT;
        endcase
    end

    always @(posedge clk) begin
        en0 <= 1'b0;
        en1 <= 1'b0;
        
        case (current_state)
            RUN_RESULT_READY: begin
                alu_reg <= alu_out;
                if (dest == 1'b0) en0 <= 1'b1;
                else             en1 <= 1'b1;
            end
        endcase
    end

endmodule


module reg_8bit (
    input clk, reset, en,
    input [7:0] d,
    output reg [7:0] q
);
    always @(posedge clk or posedge reset) begin
        if (reset) q <= 8'h00;
        else if (en) q <= d;
    end
endmodule