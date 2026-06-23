module InstrMem(
    input [31:0] addr,
    output [31:0] instruction
);
reg [31:0] memory [0:255];
initial begin
    memory[0] = 32'h002081B3; // ADD
    memory[1] = 32'h40208233; // SUB
    memory[2] = 32'h022082B3; // MUL
    memory[3] = 32'h0020C3B3; // XOR
    memory[4] = 32'h0020E3B3; // OR
    memory[5] = 32'h0020F3B3; // AND
    memory[6] = 32'h002093B3; // SLL
    memory[7] = 32'h0020D3B3; // SRL
end
assign instruction = memory[addr[9:2]];
endmodule

