module RISC_V_Top(
    input clk,
    input rst
);
wire [31:0] PC_out, PC_next;
wire [31:0] instruction;
wire RegWrite, ALUSrc;
wire [1:0] ALUOp;
wire [3:0] ALU_Sel;
wire [31:0] ReadData1, ReadData2;
wire [31:0] ALU_result;
assign PC_next = PC_out + 4;
PC pc(clk, rst, PC_next, PC_out);
InstrMem im(PC_out, instruction);
ControlUnit cu(instruction[6:0], RegWrite, ALUSrc, ALUOp);
RegFile rf(clk, RegWrite,
           instruction[19:15],
           instruction[24:20],
           instruction[11:7],
           ALU_result,
           ReadData1,
           ReadData2);
ALUControl aluctrl(ALUOp,
                   instruction[31:25],
                   instruction[14:12],
                   ALU_Sel);
wire Zero;
wire Overflow;
alu ALU1(
    ReadData1,
    ReadData2,
    ALU_Sel,
    ALU_result,
    Zero,
    Overflow
);
endmodule