`timescale 1ns / 1ps

//Gabriel Emerson
//CPUDesignProject 
//Last Updated: 03/10/22

module PC(rst,clk,in,out);
    input rst,clk;
    input [15:0] in;
    output reg [15:0] out;
    
    initial begin
        out <= 0;
    end
    
    always @ (posedge clk or in)
        begin
            if (rst == 1) out <= 0;
            else out = in;
        end
endmodule
