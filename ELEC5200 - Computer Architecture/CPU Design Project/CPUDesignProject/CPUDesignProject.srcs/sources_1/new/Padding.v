`timescale 1ns / 1ps

//Gabriel Emerson
//CPUDesignProject 
//Last Updated: 03/13/22

//Padding is only used in the Load Upper Immediate call
module Padding(clk,a,x);
    input clk;
    input [7:0] a;
    output reg [15:0] x;
    
    wire [7:0] b;
    assign b = 8'b00000000;
    
    always @ (*) begin
        x <= {a[7:0], b[7:0]};
    end
endmodule
