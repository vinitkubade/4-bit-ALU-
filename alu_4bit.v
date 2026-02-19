module alu_4bit (
    input  [3:0] A,
    input  [3:0] B,
    input  [2:0] sel,
    output reg [3:0] result,
    output reg carry,
    output reg zero,
    output reg negative,
    output reg overflow
);

reg [4:0] temp;  // 5-bit for overflow detection

always @(*) begin

    carry     = 0;
    overflow  = 0;

    case (sel)

        3'b000: begin  // Addition
            temp = A + B;
            result = temp[3:0];
            carry  = temp[4];
            overflow = (A[3] == B[3]) && (result[3] != A[3]);
        end

        3'b001: begin  // Subtraction
            temp = A - B;
            result = temp[3:0];
            carry  = temp[4];
            overflow = (A[3] != B[3]) && (result[3] != A[3]);
        end

        3'b010: result = A & B;
        3'b011: result = A | B;
        3'b100: result = A ^ B;

        default: result = 4'b0000;

    endcase

    // Zero flag
    zero = (result == 4'b0000);

    // Negative flag (MSB of result)
    negative = result[3];

end

endmodule

