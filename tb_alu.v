module tb_alu;
    reg [31:0] a;
    reg [31:0] b;
    reg [3:0] alu_control;
    wire [31:0] result;
    wire zero;

    // Plug in the ALU
    alu uut (
        .a(a), .b(b), .alu_control(alu_control), .result(result), .zero(zero)
    );

    initial begin
        $dumpfile("alu_wave.vcd");
        $dumpvars(0, tb_alu);

        // Test 1: Addition (10 + 5 = 15)
        // 15 in hex is 0000000F
        a = 32'd10; b = 32'd5; alu_control = 4'b0010; #10;

        // Test 2: Subtraction (10 - 5 = 5)
        // 5 in hex is 00000005
        alu_control = 4'b0110; #10;

        // Test 3: Bitwise AND (10 AND 5)
        // 10 is 1010 in binary, 5 is 0101. ANDing them gives 0000.
        alu_control = 4'b0000; #10;

        // Test 4: Bitwise OR (10 OR 5)
        // 1010 OR 0101 gives 1111, which is 15 (0F in hex).
        alu_control = 4'b0001; #10;

        // Test 5: Subtraction causing the Zero flag to trigger (10 - 10 = 0)
        b = 32'd10; alu_control = 4'b0110; #10;

        $finish;
    end
endmodule