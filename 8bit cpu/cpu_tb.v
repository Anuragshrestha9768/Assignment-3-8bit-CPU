`timescale 1ns/1ps

module tb_cpu;

    reg clk = 0;
    always #5 clk = ~clk;

    // Instantiate CPU
    cpu dut (
        .clk(clk)
    );

    integer i;

    initial begin
        $dumpfile("cpu.vcd");
        $dumpvars(0, tb_cpu);

        $display("Time    PC   Inst   ACC    R1    R2    R3    R4    R5");

        // Run for enough cycles to complete the program
        for (i = 0; i < 40; i = i + 1) begin
            @(posedge clk);
            #1;
            $display("%5t  %3d   %2h    %3d   %3d   %3d   %3d   %3d   %3d",
                $time, dut.pc, dut.inst,
                dut.u_refile.regfile[0],
                dut.u_refile.regfile[1],
                dut.u_refile.regfile[2],
                dut.u_refile.regfile[3],
                dut.u_refile.regfile[4],
                dut.u_refile.regfile[5]);
        end

        $display("Simulation completed at time %t", $time);
        $finish;
    end

endmodule