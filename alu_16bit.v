module alu_16bit (
    input [15:0] A,
    input [15:0] B,
    input [2:0] opcode,
    output reg [15:0] result,
    output reg carry
);

always @(*) begin
    case(opcode)
        3'b000: {carry, result} = A + B; // Addition
        3'b001: {carry, result} = A - B; // Subtraction
        3'b010: result = A & B;          // AND
        3'b011: result = A | B;          // OR
        3'b100: result = A ^ B;          // XOR
        default: result = 16'b0;
    endcase
end

endmodule
