module tb;

reg clk;
reg rst;

RISC_V_Top dut(clk, rst);

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin
    rst = 1;
    #10;
    rst = 0;

    #100;
    $finish;
end

endmodule