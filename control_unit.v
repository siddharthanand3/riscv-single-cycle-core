module control_unit (
    input wire [6:0] opcode,      // From instruction[6:0]
    input wire [2:0] funct3,      // From instruction[14:12]
    input wire funct7_5,          // From instruction[30] (Used to tell ADD from SUB)
    
    // The traffic cop signals
    output reg branch,            // 1 if it's a Branch instruction
    output reg mem_to_reg,        // 1 if we are writing Memory data to a register (LW)
    output reg mem_write,         // 1 if we are saving to memory (SW)
    output reg alu_src,           // 1 if ALU should use the Immediate, 0 for Register
    output reg reg_write,         // 1 if we are saving a result to the Register File
    output reg [3:0] alu_control  // Tells the ALU what math to do
);

    always @(*) begin
        // Set all switches to 0 by default so we don't accidentally write garbage
        branch = 0; mem_to_reg = 0; mem_write = 0;
        alu_src = 0; reg_write = 0; alu_control = 4'b0000;

        // Look at the opcode to decide which switches to flip
        case (opcode)
            7'b0110011: begin // R-Type (ADD, SUB, AND, OR)
                reg_write = 1; 
                // Look at the funct3 and funct7 bits to figure out exactly WHICH math to do
                if (funct3 == 3'b000 && funct7_5 == 1'b1)
                    alu_control = 4'b0110; // SUB
                else if (funct3 == 3'b000)
                    alu_control = 4'b0010; // ADD
                else if (funct3 == 3'b111)
                    alu_control = 4'b0000; // AND
                else if (funct3 == 3'b110)
                    alu_control = 4'b0001; // OR
            end
            
            7'b0010011: begin // I-Type (ADDI)
                reg_write = 1; alu_src = 1; // Use the immediate value!
                alu_control = 4'b0010;      // ADD
            end
            
            7'b0000011: begin // Load Word (LW)
                reg_write = 1; alu_src = 1; mem_to_reg = 1; // Route memory to register
                alu_control = 4'b0010;                      // ADD (to calculate memory address)
            end
            
            7'b0100011: begin // Store Word (SW)
                alu_src = 1; mem_write = 1; // Turn on Data Memory writing
                alu_control = 4'b0010;      // ADD (to calculate memory address)
            end
            
            7'b1100011: begin // Branch Equal (BEQ)
                branch = 1;
                alu_control = 4'b0110;      // SUB (Subtract to see if a - b = 0)
            end
        endcase
    end

endmodule