module tb_imem;
    reg [31:0] address;
    wire [31:0] instruction;

    // Plug in the Instruction Memory
    instruction_memory uut (
        .address(address),
        .instruction(instruction)
    );

    initial begin
        $dumpfile("imem_wave.vcd");
        $dumpvars(0, tb_imem);

        // Feed it address 0
        address = 32'h00000000;
        #10;
        
        // Feed it address 4
        address = 32'h00000004;
        #10;
        
        // Feed it address 8
        address = 32'h00000008;
        #10;

        $finish;
    end
endmodule