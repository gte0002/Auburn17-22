`timescale 1ns / 1ps

//Gabriel Emerson
//CPUDesignProject 
//Last Updated: 03/13/22

module Sign_Ext2(clk,a,x);
    input clk;
    input [7:0] a;
    output reg [15:0] x;
    
    wire [7:0] b;
    assign b = a;
    
    always @ (*) begin
        x [15:0] <= {{8{b[7]}}, b[7:0]};
    end
endmodule