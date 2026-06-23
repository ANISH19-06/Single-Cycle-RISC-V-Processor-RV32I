module ALUControl(
    input [1:0] ALUOp,
    input [6:0] funct7,
    input [2:0] funct3,
    output reg [3:0] ALU_Sel
);

always @(*) begin
    case(ALUOp)

        2'b10: begin   // R-type
            case({funct7, funct3})

                {7'b0000000, 3'b000}: ALU_Sel = 4'b0000; // ADD
                {7'b0100000, 3'b000}: ALU_Sel = 4'b0001; // SUB
                {7'b0000001, 3'b000}: ALU_Sel = 4'b0010; // MUL
                {7'b0000000, 3'b110}: ALU_Sel = 4'b0011; // OR
                {7'b0000000, 3'b111}: ALU_Sel = 4'b0100; // AND
                {7'b0000000, 3'b100}: ALU_Sel = 4'b0101; // XOR
                {7'b0000001, 3'b111}: ALU_Sel = 4'b0110; // NOR (custom)
                {7'b1111111, 3'b000}: ALU_Sel = 4'b0111; // NOT (custom)
                {7'b0000000, 3'b001}: ALU_Sel = 4'b1000; // SLL
                {7'b0000000, 3'b101}: ALU_Sel = 4'b1001; // SRL

                default: ALU_Sel = 4'b0000;
            endcase
        end

        default: ALU_Sel = 4'b0000;
    endcase
end

endmodule