module ControlUnit(
    input [6:0] opcode,
    output reg RegWrite,
    output reg ALUSrc,
    output reg [1:0] ALUOp
);
always @(*) begin
    case(opcode)
        7'b0110011: begin // R-type
            RegWrite = 1;
            ALUSrc   = 0;
            ALUOp    = 2'b10;
        end
        default: begin
            RegWrite = 0;
            ALUSrc   = 0;
            ALUOp    = 2'b00;
        end
    endcase
end
endmodule


