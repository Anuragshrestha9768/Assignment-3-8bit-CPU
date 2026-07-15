module Decoder(

    input [7:0] instruction,

    output [2:0] opcode,
    output [2:0] regAddr

);

assign opcode  = instruction[7:5];
assign regAddr = instruction[4:2];

endmodule