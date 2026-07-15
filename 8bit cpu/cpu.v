`timescale 1ns/1ps

module cpu(
    input clk
);

    // Program Counter
    reg  [7:0] pc;
    wire [7:0] pc_next;
    wire       pcen_w;

    initial pc = 8'd0;

    pc_adder u_pc_adder (
        .pc_in  (pc),
        .pc_out (pc_next)
    );

    always @(posedge clk) begin
        if (pcen_w) 
            pc <= pc_next;
    end

    // Instruction Memory
    wire [7:0] inst;

    imem u_imem (
        .addr (pc),
        .data (inst)
    );

    // Control Unit signals
    wire [7:0] imm_val;
    wire [2:0] readreg1;
    wire [2:0] readreg2;
    wire [2:0] writereg_w;
    wire       writeenable_w;
    wire [2:0] aluop_w;
    wire       compmux_sel;
    wire       immux_sel;

    control u_control (
        .clk         (clk),
        .code        (inst),
        .imm         (imm_val),
        .regsel1     (readreg1),
        .regsel2     (readreg2),
        .writereg    (writereg_w),
        .writeenable (writeenable_w),
        .aluop       (aluop_w),
        .compmux     (compmux_sel),
        .immux       (immux_sel),
        .pcen        (pcen_w)
    );

    // Register File
    wire [7:0] regout1;
    wire [7:0] regout2;
    wire [7:0] aluresult;

    refile u_refile (
        .clk         (clk),
        .readreg1    (readreg1),
        .readreg2    (readreg2),
        .writereg    (writereg_w),
        .writedata   (aluresult),
        .writeenable (writeenable_w),
        .regout1     (regout1),
        .regout2     (regout2)
    );

    // 2's Complement
    wire [7:0] comp_out;
    wire [7:0] opA_pre;

    compi u_compi (
        .a (regout2),
        .b (comp_out)
    );

    compmux u_compmux (
        .a        (comp_out),
        .b        (regout2),
        .compmux  (compmux_sel),
        .result   (opA_pre)
    );

    // Immediate MUX
    wire [7:0] operand1;

    immux u_immux (
        .imm      (imm_val),
        .regout1  (opA_pre),
        .immux    (immux_sel),
        .alu_a    (operand1)
    );

    // ALU
    wire alu_carry;

    eight_bit_alu u_alu (
        .a   (operand1),
        .b   (regout1),
        .sel (aluop_w),
        .o   (aluresult),
        .c   (alu_carry)
    );

    // Debug outputs (can be uncommented)
    // assign acc_out = u_refile.regfile[0];
    // assign pc_out  = pc;

endmodule