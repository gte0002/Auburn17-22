`timescale 1ns / 1ps

module Padding_tb();
    reg clk;
    reg [7:0] a;
    wire [15:0] x;
    
    Padding UUT(.clk(clk), .a(a), .x(x));
    
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end
    
    initial begin
        a = 8'b00000000;
        #10 a = 8'b00111010;
        #10 a = 8'b11110010;
        #10 a = 8'b11001101;
        #10 a = 8'b10100001;
        #10 a = 8'b11010110;
        #10 a = 8'b01000001;
    end
endmodule
