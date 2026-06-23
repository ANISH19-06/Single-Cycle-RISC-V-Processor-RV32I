module alu(
    input  [31:0] A,
    input  [31:0] B,
    input  [3:0]  ALU_Sel,
    output reg [31:0] ALU_result,
    output reg Zero,
    output reg Overflow
);
reg signed [31:0] signed_A;
reg signed [31:0] signed_B;
reg signed [31:0] signed_result;
always @(*) begin
    signed_A = A;
    signed_B = B;
    Overflow = 0;
    case(ALU_Sel)
        4'b0000: begin // ADD
            ALU_result = A + B;
            signed_result = signed_A + signed_B;
            if ((signed_A[31] == signed_B[31]) &&
                (signed_result[31] != signed_A[31]))
                Overflow = 1;
        end
        4'b0001: begin // SUB
            ALU_result = A - B;
            signed_result = signed_A - signed_B;

            if ((signed_A[31] != signed_B[31]) &&
                (signed_result[31] != signed_A[31]))
                Overflow = 1;
        end
        4'b0010: ALU_result = A * B;          // MUL
        4'b0011: ALU_result = A | B;          // OR
        4'b0100: ALU_result = A & B;          // AND
        4'b0101: ALU_result = A ^ B;          // XOR
        4'b0110: ALU_result = ~(A | B);       // NOR
        4'b0111: ALU_result = ~A;             // NOT
        4'b1000: ALU_result = A << B[4:0];    // SLL
        4'b1001: ALU_result = A >> B[4:0];    // SRL
        default: ALU_result = 32'b0;
    endcase
    // ZERO FLAG
    if (ALU_result == 32'b0)
        Zero = 1;
    else
        Zero = 0;
end
endmodule


