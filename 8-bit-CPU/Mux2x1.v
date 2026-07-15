module Mux2x1(
    input [7:0] A,
    input [7:0] B,
    input Sel,
    output [7:0] Y
);

assign Y = (Sel) ? B : A;

endmodule