module InstructionMemory(

    input  [7:0] address,
    output [7:0] instruction

);

    // 256 x 8-bit Instruction Memory
    reg [7:0] memory [0:255];
    integer i;

    initial begin

        // -------------------------------
        // Program Instructions
        // Format:
        // [7:5] = Opcode
        // [4:2] = Register
        // [1:0] = Unused
        // -------------------------------

        memory[0] = 8'b00000100; // ADD R1
        memory[1] = 8'b00101000; // SUB R2
        memory[2] = 8'b01001100; // AND R3
        memory[3] = 8'b01110000; // OR  R4
        memory[4] = 8'b10010100; // XOR R5
        memory[5] = 8'b10100000; // SHL ACC
        memory[6] = 8'b11000000; // SHR ACC
        memory[7] = 8'b11100000; // NOT ACC

        // Initialize remaining memory to NOP (or NOT if 111 is used)
        for(i = 8; i < 256; i = i + 1)
            memory[i] = 8'b11100000;

    end

    assign instruction = memory[address];

endmodule