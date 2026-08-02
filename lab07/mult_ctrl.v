module mult_ctrl (
    input  wire [7:0] uPC,
    
    // Datapath Control Signals
    output reg        IRLd,
    output reg [2:0]  RegSel,
    output reg        RegWr,
    output reg        RegEn,
    output reg        ALd,
    output reg        BLd,
    output reg [2:0]  ALUOp,
    output reg        ALUEn,
    output reg        MALd,
    output reg        MemWr,
    output reg        MemEn,
    output reg [2:0]  ImmSel,
    output reg        ImmEn,
    
    // Sequencer Control Signals
    output reg [2:0]  uBr,
    output reg [7:0]  NextState
);

    always @(*) begin
        // Default all signals to 0 to prevent unintended bus driving or latching
        IRLd = 0; RegSel = 3'b000; RegWr = 0; RegEn = 0; 
        ALd = 0; BLd = 0; ALUOp = 3'b000; ALUEn = 0; 
        MALd = 0; MemWr = 0; MemEn = 0; 
        ImmSel = 3'b000; ImmEn = 0; 
        uBr = 3'b000; NextState = 8'd0;

        // ROM Implementation (Task 3 Microcode mapped here)
        case (uPC)
            // --- INSTRUCTION FETCH ---
            // 0: FETCH0: MA <- PC, A <- PC
            8'd0: begin
                RegSel = 3'b000; RegEn = 1; MALd = 1; ALd = 1; 
                uBr = 3'b000; // Next (N)
            end
            // 1: FETCH1: IR <- Mem
            8'd1: begin
                MemEn = 1; IRLd = 1; 
                uBr = 3'b101; // Spin if busy (S)
            end
            // 2: FETCH2: PC <- A + 4
            8'd2: begin
                ALUOp = 3'b101; ALUEn = 1; RegSel = 3'b000; RegWr = 1; 
                uBr = 3'b100; // Dispatch (D)
            end

            // --- EXECUTION: ADD ---
            8'd10: begin RegSel = 3'b011; RegEn = 1; ALd = 1; uBr = 3'b000; end // A <- rs1
            8'd11: begin RegSel = 3'b100; RegEn = 1; BLd = 1; uBr = 3'b000; end // B <- rs2
            8'd12: begin 
                ALUOp = 3'b000; ALUEn = 1; RegSel = 3'b010; RegWr = 1; 
                uBr = 3'b001; NextState = 8'd0; // rd <- A+B, Jump FETCH0
            end

            // --- EXECUTION: SUB ---
            8'd13: begin RegSel = 3'b011; RegEn = 1; ALd = 1; uBr = 3'b000; end // A <- rs1
            8'd14: begin RegSel = 3'b100; RegEn = 1; BLd = 1; uBr = 3'b000; end // B <- rs2
            8'd15: begin 
                ALUOp = 3'b001; ALUEn = 1; RegSel = 3'b010; RegWr = 1; 
                uBr = 3'b001; NextState = 8'd0; // rd <- A-B, Jump FETCH0
            end

            // --- EXECUTION: ADDI ---
            8'd20: begin RegSel = 3'b011; RegEn = 1; ALd = 1; uBr = 3'b000; end // A <- rs1
            8'd21: begin ImmSel = 3'b000; ImmEn = 1; BLd = 1; uBr = 3'b000; end // B <- Imm(I)
            8'd22: begin 
                ALUOp = 3'b000; ALUEn = 1; RegSel = 3'b010; RegWr = 1; 
                uBr = 3'b001; NextState = 8'd0; // rd <- A+B, Jump FETCH0
            end

            // --- EXECUTION: XORI ---
            8'd23: begin RegSel = 3'b011; RegEn = 1; ALd = 1; uBr = 3'b000; end // A <- rs1
            8'd24: begin ImmSel = 3'b000; ImmEn = 1; BLd = 1; uBr = 3'b000; end // B <- Imm(I)
            8'd25: begin 
                ALUOp = 3'b100; ALUEn = 1; RegSel = 3'b010; RegWr = 1; 
                uBr = 3'b001; NextState = 8'd0; // rd <- A^B, Jump FETCH0
            end

            // --- EXECUTION: LW ---
            8'd30: begin RegSel = 3'b011; RegEn = 1; ALd = 1; uBr = 3'b000; end // A <- rs1
            8'd31: begin ImmSel = 3'b000; ImmEn = 1; BLd = 1; uBr = 3'b000; end // B <- Imm(I)
            8'd32: begin ALUOp = 3'b000; ALUEn = 1; MALd = 1; uBr = 3'b000; end // MA <- A+B
            8'd33: begin 
                MemEn = 1; RegSel = 3'b010; RegWr = 1; uBr = 3'b101; // rd <- Mem, Spin S
            end
            8'd34: begin uBr = 3'b001; NextState = 8'd0; end // Jump FETCH0

            // --- EXECUTION: SW ---
            8'd40: begin RegSel = 3'b011; RegEn = 1; ALd = 1; uBr = 3'b000; end // A <- rs1
            8'd41: begin ImmSel = 3'b001; ImmEn = 1; BLd = 1; uBr = 3'b000; end // B <- Imm(S)
            8'd42: begin ALUOp = 3'b000; ALUEn = 1; MALd = 1; uBr = 3'b000; end // MA <- A+B
            8'd43: begin 
                RegSel = 3'b100; RegEn = 1; MemWr = 1; uBr = 3'b101; // Mem <- rs2, Spin S
            end
            8'd44: begin uBr = 3'b001; NextState = 8'd0; end // Jump FETCH0

            // --- EXECUTION: BNE ---
            // *Note*: In mult_datapath.v, zero flag is directly assigned as `(b_out == 32'b0)`. 
            // We must place the result of the subtraction into B so the zero flag evaluates it.
            8'd50: begin RegSel = 3'b011; RegEn = 1; ALd = 1; uBr = 3'b000; end // A <- rs1
            8'd51: begin RegSel = 3'b100; RegEn = 1; BLd = 1; uBr = 3'b000; end // B <- rs2
            8'd52: begin ALUOp = 3'b001; ALUEn = 1; BLd = 1; uBr = 3'b000; end // B <- A - B
            8'd53: begin 
                uBr = 3'b011; NextState = 8'd55; // NZ (Branch to 55 if B != 0)
            end
            8'd54: begin uBr = 3'b001; NextState = 8'd0; end // Not Taken -> Jump FETCH0
            8'd55: begin RegSel = 3'b000; RegEn = 1; ALd = 1; uBr = 3'b000; end // Taken: A <- PC
            8'd56: begin ImmSel = 3'b010; ImmEn = 1; BLd = 1; uBr = 3'b000; end // B <- Imm(B)
            8'd57: begin 
                ALUOp = 3'b000; ALUEn = 1; RegSel = 3'b000; RegWr = 1; 
                uBr = 3'b001; NextState = 8'd0; // PC <- A+B, Jump FETCH0
            end

            default: uBr = 3'b000; 
        endcase
    end
endmodule
