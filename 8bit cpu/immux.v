module immux(
    input [7:0] imm,
    input [7:0] regout1,
    input immux,
    output reg [7:0] alu_a
);

    always @(*) begin
        alu_a = (immux) ? imm : regout1;
    end

endmodule