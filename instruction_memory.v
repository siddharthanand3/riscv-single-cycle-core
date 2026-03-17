module instruction_memory (
    input wire [31:0] address,
    output wire [31:0] instruction
);

    // Create a memory array consisting of sixty-four 32-bit words
    reg [31:0] memory [0:63];

    // Initialize the memory by loading our hex file
    initial begin
        $readmemh("program.hex", memory);
    end

    // The PC counts by 4 bytes (0, 4, 8, 12)
    // But our array indices are 0, 1, 2, 3
    // So we divide the address by 4 (which is the same as shifting right by 2)
    assign instruction = memory[address >> 2];

endmodule