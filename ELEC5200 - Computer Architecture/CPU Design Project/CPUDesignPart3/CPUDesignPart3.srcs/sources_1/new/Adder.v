`timescale 1ns / 1ps

//Gabriel Emerson
//CPUDesignProject 
//Last Updated: 03/10/22

module Adder(rst,clk,a,b,x); //SYNCHRONOUS
    input rst, clk;
    input [15:0] a, b;
    output reg [15:0] x;
    
    always @ (clk or rst) begin
        if (rst) begin
            x <= 16'h0000;
        end
        else if (clk) begin
            x <= a + b;
        end
    end
endmodule
