`timescale 1ns/1ps

module alu_4bit_tb;

reg  [3:0] A;
reg  [3:0] B;
reg  [2:0] sel;
wire [3:0] result;
wire carry;
wire zero;
wire negative;
wire overflow;

alu_4bit uut (
    .A(A),
    .B(B),
    .sel(sel),
    .result(result),
    .carry(carry),
    .zero(zero),
    .negative(negative),
    .overflow(overflow)
);

initial begin

    // Test Addition
    A = 4'b0101; B = 4'b0011; sel = 3'b000;
    #10;

    // Test Subtraction
    A = 4'b0101; B = 4'b0010; sel = 3'b001;
    #10;

    // Test AND
    A = 4'b1100; B = 4'b1010; sel = 3'b010;
    #10;

    // Test OR
    A = 4'b1100; B = 4'b1010; sel = 3'b011;
    #10;

    // Test XOR
    A = 4'b1100; B = 4'b1010; sel = 3'b100;
    #10;

    $stop;
end

endmodule
