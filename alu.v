module alu (
    input wire [31:0] a,          // First operand (from Register File rd1)
    input wire [31:0] b,          // Second operand (from Register File rd2)
    input wire [3:0] alu_control, // 4-bit signal telling it what math to do
    output reg [31:0] result,     // The 32-bit answer
    output wire zero              // High (1) if the result is exactly 0
);

    // The Zero flag is true only when the result is 32'b0
    assign zero = (result == 32'b0);

    // Combinational logic for the math operations
    always @(*) begin
        case (alu_control)
            4'b0000: result = a & b;       // Bitwise AND
            4'b0001: result = a | b;       // Bitwise OR
            4'b0010: result = a + b;       // Addition
            4'b0110: result = a - b;       // Subtraction
            default: result = 32'b0;       // Default to 0 if unknown command
        endcase
    end

endmodule