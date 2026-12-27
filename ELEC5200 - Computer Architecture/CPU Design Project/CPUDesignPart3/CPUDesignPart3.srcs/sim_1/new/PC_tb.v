`timescale 1ns / 1ps

module PC_tb();
    reg rst, clk;
    reg [15:0] in;
    wire [15:0] out;
    
    PC UUT (.rst(rst), .in(in), .out(out));
    
    initial begin
        clk = 0; rst = 0;
        forever #5 clk = ~clk;
    end
    
    initial begin
        in = 16'h0000;
        #10;
        in = 16'habcd;
        #10;
        in = 16'hfedc;
        #10;
        in = 16'habcd;
        rst = 1;
        #10;
        in = 16'hffff;
        rst = 0;
    end
endmodule
