`timescale 1ns / 1ps

module Sign_Ext_tb();
    reg clk;
    reg [3:0] a;
    wire [15:0] x;
    
    Sign_Ext UUT(.clk(clk), .a(a), .x(x));
    
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end
    
    initial begin
        a = 4'b0000;
        #10 a = 4'b0011;
        #10 a = 4'b1111;
        #10 a = 4'b1100;
        #10 a = 4'b1010;
        #10 a = 4'b1101;
        #10 a = 4'b0100;
    end
endmodule
