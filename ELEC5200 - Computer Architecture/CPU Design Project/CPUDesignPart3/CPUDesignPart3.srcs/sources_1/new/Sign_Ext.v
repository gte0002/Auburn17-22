`timescale 1ns / 1ps

//Gabriel Emerson
//CPUDesignProject 
//Last Updated: 03/13/22

module Sign_Ext(clk,a,x);
    input clk;
    input [3:0] a;
    output reg [15:0] x;
    
    wire [3:0] b;
    assign b = a;
    
    always @ (*) begin
        x [15:0] <= {{12{b[3]}}, b[3:0]};
    end
endmodule
