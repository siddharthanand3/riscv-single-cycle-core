module tb_core;
    reg clk;
    reg reset;

    riscv_core uut (.clk(clk), .reset(reset));

    always #5 clk = ~clk;

    initial begin
        $dumpfile("core_wave.vcd");
        $dumpvars(0, tb_core);

        clk = 0; reset = 1; // Hold reset to clear the PC
        #10 reset = 0;      // Let the processor run!

        #50 $finish;        // Give it enough time to run our 4 instructions
    end
endmodule