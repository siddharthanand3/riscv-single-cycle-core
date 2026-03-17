module tb_register_file;
    reg clk;
    reg we;
    reg [4:0] rs1, rs2, rd;
    reg [31:0] wd;
    wire [31:0] rd1, rd2;

    // Plug in the Register File
    register_file uut (
        .clk(clk), .we(we), .rs1(rs1), .rs2(rs2), .rd(rd), .wd(wd), .rd1(rd1), .rd2(rd2)
    );

    // Create the clock
    always #5 clk = ~clk;

    initial begin
        $dumpfile("rf_wave.vcd");
        $dumpvars(0, tb_register_file);

        // Start conditions
        clk = 0; we = 0; rs1 = 0; rs2 = 0; rd = 0; wd = 0;

        // Test 1: Write the hex value AABBCCDD into register x1
        #10 we = 1; rd = 5'd1; wd = 32'hAABBCCDD;
        
        // Test 2: Write the hex value 11223344 into register x2
        #10 we = 1; rd = 5'd2; wd = 32'h11223344;

        // Test 3: Try to write the value 99999999 into register x0 (Should fail!)
        #10 we = 1; rd = 5'd0; wd = 32'h99999999;

        // Test 4: Turn OFF writing, and read x1 and x2 at the same time
        #10 we = 0; rs1 = 5'd1; rs2 = 5'd2;

        // Test 5: Read x0 to prove it stayed 0
        #10 rs1 = 5'd0;

        #10 $finish;
    end
endmodule