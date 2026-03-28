`timescale 1ns/1ps

module alu_tb;

reg [15:0] A, B;
reg [2:0] opcode;
wire [15:0] result;
wire carry;

// Instantiate ALU
alu_16bit uut (
    .A(A),
    .B(B),
    .opcode(opcode),
    .result(result),
    .carry(carry)
);

initial begin
    // Test Addition
    A = 16'd10; B = 16'd5; opcode = 3'b000;
    #10;

    // Test Subtraction
    A = 16'd10; B = 16'd3; opcode = 3'b001;
    #10;

    // Test AND
    A = 16'd6; B = 16'd3; opcode = 3'b010;
    #10;

    // Test OR
    A = 16'd6; B = 16'd3; opcode = 3'b011;
    #10;

    // Test XOR
    A = 16'd6; B = 16'd3; opcode = 3'b100;
    #10;

    $stop;
end

endmodule
