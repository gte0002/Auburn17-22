`timescale 1ns / 1ps

//Gabriel Emerson
//CPUDesignProject 
//Last Updated: 03/10/22

module Adder(clk,a,b,x);
    input clk;
    input [15:0] a, b;
    output reg [15:0] x;
    
//    always @ (*) begin
//        if (clk) begin
//            x <= a + b;
//        end
//    end
    
    always @ (posedge clk) begin
        x = a + b;
    end

//    assign x = a + b;
    
//    always @ (a or b) begin
//        x = a + b;
//    end
endmodule
