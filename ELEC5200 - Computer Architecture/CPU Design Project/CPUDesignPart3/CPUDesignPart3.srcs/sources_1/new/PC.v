`timescale 1ns / 1ps

//Gabriel Emerson
//CPUDesignProject 
//Last Updated: 03/10/22

module PC(rst,clk,in,out); //ASYNCHRONOUS
    input rst,clk;
    input [15:0] in;
    output reg [15:0] out;
    
    initial begin
        out <= 16'h0000;
    end
    
    always @ (*)
        begin
            if (rst) out <= 16'h0000;
            else out = in;
        end
endmodule
