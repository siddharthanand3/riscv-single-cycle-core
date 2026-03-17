module register_file (
    input wire clk,
    input wire we,              // Write Enable: 1 means write, 0 means read-only
    input wire [4:0] rs1,       // Read Register 1 address (5 bits to select 0-31)
    input wire [4:0] rs2,       // Read Register 2 address
    input wire [4:0] rd,        // Destination Register address (where to write)
    input wire [31:0] wd,       // Write Data (the 32-bit number to save)
    output wire [31:0] rd1,     // Read Data 1 output
    output wire [31:0] rd2      // Read Data 2 output
);

    // Create 32 registers, each 32 bits wide
    reg [31:0] registers [31:0];

    // Read Logic (Combinational: answers immediately without waiting for clock)
    // If asking for x0, output 0. Otherwise, output the register's contents.
    assign rd1 = (rs1 == 5'b0) ? 32'b0 : registers[rs1];
    assign rd2 = (rs2 == 5'b0) ? 32'b0 : registers[rs2];

    // Write Logic (Synchronous: only updates on the rising edge of the clock)
    always @(posedge clk) begin
        // Only write if Write Enable is 1 AND we are NOT trying to write to x0
        if (we && rd != 5'b0) begin
            registers[rd] <= wd;
        end
    end

endmodule