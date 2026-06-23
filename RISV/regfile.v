module RegFile(
    input clk,
    input RegWrite,
    input [4:0] rs1, rs2, rd,
    input [31:0] WriteData,
    output [31:0] ReadData1, ReadData2
);
reg [31:0] registers [0:31];
integer i;
initial begin
    for(i=0;i<32;i=i+1)
        registers[i] = 0;
    registers[1] = 10;   // x1
    registers[2] = 5;    // x2
end
assign ReadData1 = registers[rs1];
assign ReadData2 = registers[rs2];
always @(posedge clk) begin
    if(RegWrite && rd != 0)
        registers[rd] <= WriteData;
end
endmodule


