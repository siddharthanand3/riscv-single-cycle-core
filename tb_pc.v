module tb_pc;
    // 1. Declare the signals we will use to stimulate the PC
    reg clk;
    reg reset;
    reg [31:0] pc_in;
    wire [31:0] pc_out;

    // 2. Instantiate (plug in) the PC module we wrote earlier
    pc uut (
        .clk(clk),
        .reset(reset),
        .pc_in(pc_in),
        .pc_out(pc_out)
    );

    // 3. Generate a continuous clock signal (flips every 5 time units)
    always #5 clk = ~clk;

    // 4. Apply the test sequence
    initial begin
        // Tell the simulator to record the electrical signals to a file
        $dumpfile("pc_wave.vcd");
        $dumpvars(0, tb_pc);

        // Start conditions
        clk = 0;
        reset = 1;          // Hold down the reset button
        pc_in = 32'h00000000;

        #10 reset = 0;      // Release reset after 10 time units
        
        // Simulate the processor feeding new addresses (jumping by 4 bytes)
        pc_in = 32'h00000004; #10;
        pc_in = 32'h00000008; #10;
        pc_in = 32'h0000000C; #10;

        $finish; // End the simulation
    end
endmodule