module data_memory (
    input wire clk,
    input wire we,              // Write Enable: 1 means write, 0 means read
    input wire [31:0] address,  // Where in memory to look (usually calculated by the ALU)
    input wire [31:0] wd,       // Write Data: the number to save
    output wire [31:0] rd       // Read Data: the number coming out
);

    // Create an array of 64 words (each 32 bits wide) for our RAM
    reg [31:0] ram [0:63];

    // Read Logic (Combinational)
    // Just like the Instruction Memory, we shift the address right by 2 (divide by 4)
    // to align our byte address to our 32-bit word array indices.
    assign rd = ram[address >> 2];

    // Write Logic (Synchronous)
    // Only save data when the clock ticks UP and Write Enable is ON
    always @(posedge clk) begin
        if (we) begin
            ram[address >> 2] <= wd;
        end
    end

endmodule