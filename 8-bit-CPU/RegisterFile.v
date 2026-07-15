module RegisterFile(

    input clk,
    input we,

    input [2:0] readReg,
    input [2:0] writeReg,

    input [7:0] writeData,

    output [7:0] readData,
    output [7:0] ACC

);

reg [7:0] regFile [0:7];

integer i;

initial begin
    for(i=0;i<8;i=i+1)
        regFile[i]=8'b0;
end

always @(posedge clk)
begin
    if(we)
        regFile[writeReg] <= writeData;
end

assign readData = regFile[readReg];

assign ACC = regFile[0];

endmodule