module control(
    input clk,
    input [7:0] code,
    output reg [7:0] imm,
    output reg [2:0] regsel1,   
    output reg [2:0] regsel2,   
    output reg [2:0] writereg,
    output reg       writeenable,
    output reg [2:0] aluop,    
    output reg       compmux,   
    output reg       immux,
    output reg       pcen
);

    // Register addresses
    localparam [2:0] ACC_ADDR = 3'b000;
    localparam [2:0] G_ADDR   = 3'b110;   // constant 1
    localparam [2:0] H_ADDR   = 3'b111;   // constant 0

    // ALU operation codes
    localparam [2:0] ALU_ADD  = 3'b001;
    localparam [2:0] ALU_AND  = 3'b010;
    localparam [2:0] ALU_OR   = 3'b011;
    localparam [2:0] ALU_XOR  = 3'b100;
    localparam [2:0] ALU_NOT  = 3'b101;

    // States
    localparam [1:0] S_DECODE    = 2'b00;
    localparam [1:0] S_FETCH_IMM = 2'b01;
    localparam [1:0] S_EXECUTE   = 2'b10;

    reg [1:0] state;

    // Combinational outputs
    always @(*) begin
        writeenable = (state == S_EXECUTE);
        pcen        = (state != S_EXECUTE);   // Hold PC during writeback
    end

    initial begin
        state    = S_DECODE;
        imm      = 8'd0;
        regsel1  = 3'd0;
        regsel2  = 3'd0;
        writereg = 3'd0;
        aluop    = 3'd0;
        compmux  = 1'b0;
        immux    = 1'b0;
    end

    always @(posedge clk) begin
        case (state)
            S_DECODE: begin
                compmux <= 1'b0; 

                case (code[7:6])
                    // MOV reg <- reg
                    2'b00: begin
                        regsel2  <= code[2:0];   // Source register
                        regsel1  <= H_ADDR;      // Constant 0 for pass-through
                        writereg <= code[5:3];   // Destination register
                        aluop    <= ALU_ADD;     // a + 0 = pass-through
                        immux    <= 1'b0;
                        state    <= S_EXECUTE;
                    end

                    // MOV reg <- immediate
                    2'b01: begin
                        writereg <= code[5:3];
                        regsel1  <= H_ADDR;      // Constant 0
                        regsel2  <= H_ADDR;      // Don't-care, overridden by immux
                        aluop    <= ALU_ADD;     // imm + 0 = pass-through
                        immux    <= 1'b1;        // 'a' comes from imm
                        state    <= S_FETCH_IMM; // Next byte is immediate data
                    end

                    // ALU Operations
                    2'b10: begin
                        writereg <= ACC_ADDR;    // Result always goes to accumulator
                        immux    <= 1'b0;

                        case (code[2:0])
                            // ADD: ACC + R
                            3'b001: begin
                                regsel2 <= ACC_ADDR;
                                regsel1 <= code[5:3];
                                aluop   <= ALU_ADD;
                                compmux <= 1'b0;
                            end

                            // INC: ACC + 1
                            3'b010: begin
                                regsel2 <= ACC_ADDR;
                                regsel1 <= G_ADDR;      // Constant 1
                                aluop   <= ALU_ADD;
                                compmux <= 1'b0;
                            end

                            // DEC: ACC - 1 via 2's complement
                            3'b011: begin
                                regsel1 <= ACC_ADDR;
                                regsel2 <= G_ADDR;      // 1 negated by compmux -> -1
                                aluop   <= ALU_ADD;
                                compmux <= 1'b1;        // Enable 2's complement
                            end

                            // XOR: ACC ^ R
                            3'b100: begin
                                regsel2 <= ACC_ADDR;
                                regsel1 <= code[5:3];
                                aluop   <= ALU_XOR;
                                compmux <= 1'b0;
                            end

                            // AND: ACC & R
                            3'b101: begin
                                regsel2 <= ACC_ADDR;
                                regsel1 <= code[5:3];
                                aluop   <= ALU_AND;
                                compmux <= 1'b0;
                            end

                            // OR: ACC | R
                            3'b110: begin
                                regsel2 <= ACC_ADDR;
                                regsel1 <= code[5:3];
                                aluop   <= ALU_OR;
                                compmux <= 1'b0;
                            end

                            // NOT: ~ACC (unary)
                            3'b111: begin
                                regsel2 <= ACC_ADDR;
                                regsel1 <= H_ADDR;      // Constant 0 (unused)
                                aluop   <= ALU_NOT;
                                compmux <= 1'b0;
                            end

                            default: begin
                                // Default to ADD with no operation
                                regsel2 <= ACC_ADDR;
                                regsel1 <= code[5:3];
                                aluop   <= ALU_ADD;
                                compmux <= 1'b0;
                            end
                        endcase

                        state <= S_EXECUTE;
                    end

                    default: state <= S_DECODE;
                endcase
            end

            S_FETCH_IMM: begin
                imm   <= code;      // Store immediate value
                state <= S_EXECUTE;
            end

            S_EXECUTE: begin
                state <= S_DECODE;  // Return to decode
            end

            default: state <= S_DECODE;
        endcase
    end

endmodule