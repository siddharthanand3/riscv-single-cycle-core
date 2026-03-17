module tb_dmem;
    reg clk;
    reg we;
    reg [31:0] address;
    reg [31:0] wd;
    wire [31:0] rd;

    // Plug in the Data Memory
    data_memory uut (
        .clk(clk), .we(we), .address(address), .wd(wd), .rd(rd)
    );

    // Create the clock
    always #5 clk = ~clk;

    initial begin
        $dumpfile("dmem_wave.vcd");
        $dumpvars(0, tb_dmem);

        // Start conditions
        clk = 0; we = 0; address = 0; wd = 0;

        // Test 1: Write DEADBEEF into memory address 4
        #10 we = 1; address = 32'h00000004; wd = 32'hDEADBEEF;

        // Test 2: Write CAFEBABE into memory address 8
        #10 we = 1; address = 32'h00000008; wd = 32'hCAFEBABE;

        // Test 3: Turn OFF writing, and try to read from address 4
        #10 we = 0; address = 32'h00000004;

        // Test 4: Read from address 8
        #10 address = 32'h00000008;

        #10 $finish;
    end
endmodule