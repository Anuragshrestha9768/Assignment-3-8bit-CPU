module ProgramCounter(

    input clk,
    input reset,

    output reg [7:0] PC

);

always @(posedge clk or posedge reset)
begin

    if(reset)
        PC <= 8'd0;

    else
        PC <= PC + 1;

end

endmodule