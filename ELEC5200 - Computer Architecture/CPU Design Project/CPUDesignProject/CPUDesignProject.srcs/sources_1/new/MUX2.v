`timescale 1ns / 1ps

//Gabriel Emerson
//CPUDesignProject 
//Last Updated: 03/10/22

module MUX2(a,b,sel,x);
    input [3:0] a, b;
    input wire sel;
    output reg [3:0] x;
    
    always @ (*) begin
        case (sel)
            1'b0: x <= a;
            1'b1: x <= b;
        endcase
    end
endmodule
