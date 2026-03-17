module tb_control;
    reg [6:0] opcode;
    reg [2:0] funct3;
    reg funct7_5;
    
    wire branch, mem_to_reg, mem_write, alu_src, reg_write;
    wire [3:0] alu_control;

    // Plug in the Control Unit
    control_unit uut (
        .opcode(opcode), .funct3(funct3), .funct7_5(funct7_5),
        .branch(branch), .mem_to_reg(mem_to_reg), .mem_write(mem_write),
        .alu_src(alu_src), .reg_write(reg_write), .alu_control(alu_control)
    );

    initial begin
        $dumpfile("control_wave.vcd");
        $dumpvars(0, tb_control);

        // Test 1: Load Word (lw)
        // Expected: reg_write=1, alu_src=1, mem_to_reg=1. Everything else 0.
        opcode = 7'b0000011; funct3 = 3'b010; funct7_5 = 1'b0; #10;

        // Test 2: R-Type SUB
        // Expected: reg_write=1, alu_control=0110. Everything else 0.
        opcode = 7'b0110011; funct3 = 3'b000; funct7_5 = 1'b1; #10;

        $finish;
    end
endmodule