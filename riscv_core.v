module riscv_core (
    input wire clk,
    input wire reset
);

    // --- The Internal Wires (Buses) ---
    wire [31:0] pc_current, pc_next, pc_plus_4, pc_target;
    wire [31:0] instruction;
    wire [31:0] rd1, rd2, wd, imm, alu_result, mem_read_data;
    wire zero;
    wire branch, mem_to_reg, mem_write, alu_src, reg_write;
    wire [3:0] alu_control;

    // --- 1. Program Counter & Next Address Logic ---
    assign pc_plus_4 = pc_current + 32'd4;
    assign pc_target = pc_current + imm; 
    // MUX: If Branch is true AND ALU says numbers are equal (zero=1), jump! Otherwise, just add 4.
    assign pc_next = (branch & zero) ? pc_target : pc_plus_4;

    pc u_pc (
        .clk(clk), .reset(reset), .pc_in(pc_next), .pc_out(pc_current)
    );

    // --- 2. Instruction Memory ---
    instruction_memory u_imem (
        .address(pc_current), .instruction(instruction)
    );

    // --- 3. Control Unit ---
    control_unit u_control (
        .opcode(instruction[6:0]), .funct3(instruction[14:12]), .funct7_5(instruction[30]),
        .branch(branch), .mem_to_reg(mem_to_reg), .mem_write(mem_write),
        .alu_src(alu_src), .reg_write(reg_write), .alu_control(alu_control)
    );

    // --- 4. Register File ---
    // MUX: If mem_to_reg is 1, save Memory data. If 0, save ALU answer.
    assign wd = mem_to_reg ? mem_read_data : alu_result;

    register_file u_regfile (
        .clk(clk), .we(reg_write),
        .rs1(instruction[19:15]), .rs2(instruction[24:20]), .rd(instruction[11:7]),
        .wd(wd), .rd1(rd1), .rd2(rd2)
    );

    // --- 5. Immediate Generator ---
    imm_gen u_immgen (
        .instruction(instruction), .imm(imm)
    );

    // --- 6. ALU ---
    // MUX: If alu_src is 1, do math with the Immediate. If 0, do math with Register 2.
    wire [31:0] alu_b = alu_src ? imm : rd2;

    alu u_alu (
        .a(rd1), .b(alu_b), .alu_control(alu_control),
        .result(alu_result), .zero(zero)
    );

    // --- 7. Data Memory ---
    data_memory u_dmem (
        .clk(clk), .we(mem_write),
        .address(alu_result), .wd(rd2), .rd(mem_read_data)
    );

endmodule