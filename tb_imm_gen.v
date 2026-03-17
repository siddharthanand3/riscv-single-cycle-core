module tb_imm_gen;
    reg [31:0] instruction;
    wire [31:0] imm;

    // Plug in the Immediate Generator
    imm_gen uut (
        .instruction(instruction),
        .imm(imm)
    );

    initial begin
        $dumpfile("imm_wave.vcd");
        $dumpvars(0, tb_imm_gen);

        // Test 1: An I-Type instruction (addi x1, x0, -5)
        // The machine code for this is FFB00093
        instruction = 32'hFFB00093;
        #10;

        // Test 2: An S-Type instruction (sw x2, 16(x1))
        // The immediate is 16 (Hex 00000010). Machine code is 0100A023
        instruction = 32'h0100A023;
        #10;

        $finish;
    end
endmodule