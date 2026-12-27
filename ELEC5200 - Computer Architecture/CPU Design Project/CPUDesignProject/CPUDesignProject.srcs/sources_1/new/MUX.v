`timescale 1ns / 1ps

//Gabriel Emerson
//CPUDesignProject 
//Last Updated: 03/10/22

module MUX(a,b,sel,x);
    input [15:0] a, b;
    input wire sel;
    output reg [15:0] x;
    
    always @ (*) begin
        case (sel)
            1'b0: x <= a;
            1'b1: x <= b;
        endcase
    end
endmodule
