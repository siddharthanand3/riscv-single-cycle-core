module imm_gen (
    input wire [31:0] instruction,
    output reg [31:0] imm
);

    // The last 7 bits of the instruction tell us what type of operation it is
    wire [6:0] opcode = instruction[6:0];

    always @(*) begin
        case (opcode)
            // I-Type Instructions (like ADDI, LW)
            // Extract the top 12 bits [31:20] and sign-extend to 32 bits
            7'b0010011, 7'b0000011: 
                imm = {{20{instruction[31]}}, instruction[31:20]};

            // S-Type Instructions (like SW)
            // The 12-bit number is split into two pieces: [31:25] and [11:7]
            7'b0100011: 
                imm = {{20{instruction[31]}}, instruction[31:25], instruction[11:7]};

            // Default to 0 if it's an instruction that doesn't use an immediate
            default: 
                imm = 32'b0;
        endcase
    end

endmodule