module refile(
    input clk,
    input [2:0] readreg1,
    input [2:0] readreg2,
    input [2:0] writereg,
    input [7:0] writedata,
    input writeenable,
    output reg [7:0] regout1,
    output reg [7:0] regout2
);

    // Constants
    localparam [2:0] R6_ADDR = 3'd6;
    localparam [2:0] R7_ADDR = 3'd7;
    localparam [7:0] R6_VALUE = 8'd1;
    localparam [7:0] R7_VALUE = 8'd0;

    reg [7:0] regfile [0:7];
    integer i;

    initial begin
        for (i = 0; i < 8; i = i + 1)
            regfile[i] = 8'b0;
    end

    always @(posedge clk) begin
        if (writeenable) begin
            // Hard-wired constants cannot be overwritten
            if (writereg == R6_ADDR) begin
                regfile[R6_ADDR] <= R6_VALUE;
            end else if (writereg == R7_ADDR) begin
                regfile[R7_ADDR] <= R7_VALUE;
            end else begin
                regfile[writereg] <= writedata;
            end
        end
    end

    always @(*) begin
        // Read port 1 with hard-wired constants
        if (readreg1 == R6_ADDR)
            regout1 = R6_VALUE;
        else if (readreg1 == R7_ADDR)
            regout1 = R7_VALUE;
        else
            regout1 = regfile[readreg1];

        // Read port 2 with hard-wired constants
        if (readreg2 == R6_ADDR)
            regout2 = R6_VALUE;
        else if (readreg2 == R7_ADDR)
            regout2 = R7_VALUE;
        else
            regout2 = regfile[readreg2];
    end

endmodule