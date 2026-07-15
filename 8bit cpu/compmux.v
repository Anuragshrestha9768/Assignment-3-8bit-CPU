module compmux(
    input [7:0] a,
    input [7:0] b,
    input compmux,
    output reg [7:0] result
);

    always @(*) begin
        result = (compmux) ? a : b;
    end

endmodule