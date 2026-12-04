
`timescale 1ns / 1ps

module alu_tb;

    // Inputs to the ALU
    reg [3:0] A;
    reg [3:0] B;
    reg [2:0] opcode;

    // Outputs from the ALU
    wire [3:0] result;
    wire carry_out;

    // Instantiate the ALU
    alu uut (
        .A(A),
        .B(B),
        .opcode(opcode),
        .result(result),
        .carry_out(carry_out)
    );

    initial begin

        // Initial inputs
        A = 4'd5;
        B = 4'd3;

        // Addition
        opcode = 3'b000;
        #10;
        $display("ADD: A=%d B=%d Result=%d Carry=%b", A, B, result, carry_out);

        // Subtraction
        opcode = 3'b001;
        #10;
        $display("SUB: A=%d B=%d Result=%d", A, B, result);

        // AND
        opcode = 3'b010;
        #10;
        $display("AND: Result=%b", result);

        // OR
        opcode = 3'b011;
        #10;
        $display("OR: Result=%b", result);

        // XOR
        opcode = 3'b100;
        #10;
        $display("XOR: Result=%b", result);

        // NOT
        opcode = 3'b101;
        #10;
        $display("NOT: Result=%b", result);

        // Left shift
        opcode = 3'b110;
        #10;
        $display("LEFT SHIFT: Result=%b", result);

        // Right shift
        opcode = 3'b111;
        #10;
        $display("RIGHT SHIFT: Result=%b", result);

        // Test addition with carry
        A = 4'd15;
        B = 4'd1;
        opcode = 3'b000;
        #10;
        $display("CARRY TEST: Result=%d Carry=%b", result, carry_out);

        $finish;

    end

endmodule
