`timescale 1ns / 1ps

module Adder_tb();
    reg clk,rst;
    reg [15:0] a, b;
    wire [15:0] x;
    
    Adder UUT(.clk(clk), .rst(rst), .a(a), .b(b), .x(x));
    
    initial begin 
        clk = 0;
        rst = 0;
        forever #5 clk = ~clk;
    end
    
    initial begin
        a = 16'h1;
        b = 16'h000f;
        #10;
        
        a = 16'h2;
        b = 16'h000a;
        #10;
        
        a = 16'hab00;
        b = 16'h00b0;
        #10;
        
        a = 16'habcd;
        b = 16'h1234;
        rst = 1;
        #10;
        
        a = 16'h1234;
        b = 16'habcd;
        rst = 0;
        #10;
    end
endmodule
