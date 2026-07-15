module ControlUnit(

    input [2:0] opcode,
    input [2:0] regAddr,

    output reg [2:0] readReg,
    output reg [2:0] writeReg,

    output reg writeEnable,
    output reg [2:0] ALUOp

);

always @(*) begin

    // Default values
    readReg     = regAddr;   // Read selected register
    writeReg    = 3'b000;    // Always write result back to ACC (R0)
    writeEnable = 1'b1;      // Enable writing by default
    ALUOp       = opcode;    // ALU opcode matches instruction opcode

    case(opcode)

        // ADD
        3'b000: begin
            ALUOp = 3'b000;
        end

        // SUB
        3'b001: begin
            ALUOp = 3'b001;
        end

        // AND
        3'b010: begin
            ALUOp = 3'b010;
        end

        // OR
        3'b011: begin
            ALUOp = 3'b011;
        end

        // XOR
        3'b100: begin
            ALUOp = 3'b100;
        end

        // Shift Left ACC
        3'b101: begin
            ALUOp = 3'b101;
        end

        // Shift Right ACC
        3'b110: begin
            ALUOp = 3'b110;
        end

        // NOT ACC
        3'b111: begin
            ALUOp = 3'b111;
        end

        default: begin
            ALUOp = 3'b000;
            writeEnable = 1'b0;
        end

    endcase

end

endmodule