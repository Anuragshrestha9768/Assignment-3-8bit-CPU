module eight_bit_alu(
    input [7:0] a,
    input [7:0] b,
    input [2:0] sel,
    output reg [7:0] o,
    output reg c
);

    // ALU Operation codes
    // 001: ADD  (a + b)
    // 010: AND  (a & b)
    // 011: OR   (a | b)
    // 100: XOR  (a ^ b)
    // 101: NOT  (~a)
    // Others: 0

    always @(*) begin
        c = 1'b0;
        
        case (sel)
            3'b001 : {c, o} = a + b;
            3'b010 : o = a & b;
            3'b011 : o = a | b;
            3'b100 : o = a ^ b;
            3'b101 : o = ~a;
            default : {c, o} = 9'b0;
        endcase
    end

endmodule