`timescale 1ns/1ps

module ControlUnit_tb;

    // Inputs
    reg [2:0] opcode;
    reg [2:0] regAddr;

    // Outputs
    wire [2:0] readReg;
    wire [2:0] writeReg;
    wire writeEnable;
    wire [2:0] ALUOp;

    // Instantiate the Control Unit
    ControlUnit uut (
        .opcode(opcode),
        .regAddr(regAddr),
        .readReg(readReg),
        .writeReg(writeReg),
        .writeEnable(writeEnable),
        .ALUOp(ALUOp)
    );

    initial begin

        $dumpfile("Controlunit.vcd");
        $dumpvars(0, ControlUnit_tb);

        $display("Time\tOpcode\tReg\tRead\tWrite\tWE\tALUOp");

        $monitor("%0dns\t%b\t%b\t%b\t%b\t%b\t%b",
                 $time, opcode, regAddr, readReg, writeReg,
                 writeEnable, ALUOp);

        // Test ADD
        opcode = 3'b000; regAddr = 3'b001;
        #10;

        // Test SUB
        opcode = 3'b001; regAddr = 3'b010;
        #10;

        // Test AND
        opcode = 3'b010; regAddr = 3'b011;
        #10;

        // Test OR
        opcode = 3'b011; regAddr = 3'b100;
        #10;

        // Test XOR
        opcode = 3'b100; regAddr = 3'b101;
        #10;

        // Test SHL
        opcode = 3'b101; regAddr = 3'b110;
        #10;

        // Test SHR
        opcode = 3'b110; regAddr = 3'b111;
        #10;

        // Test NOT
        opcode = 3'b111; regAddr = 3'b000;
        #10;

        $display("Simulation Finished");
        $finish;

    end

endmodule