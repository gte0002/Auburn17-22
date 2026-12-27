`timescale 1ns / 1ps

//Gabriel Emerson
//CPUDesignProject 
//Last Updated: 03/10/22

module ALU(a,b,op,x);
    input [15:0] a, b;
    input [2:0] op;
    output reg [15:0] x;
    
    wire [16:0] temp;
    
    //Opcodes used 
    localparam ADD = 3'b001;
    localparam SUB = 3'b010;
    localparam LSH = 3'b011;
    localparam AND = 3'b101;
    localparam OR = 3'b110;
    localparam XOR = 3'b111;
    
    always @ (*) begin
        case (op)
            ADD: x = a + b;
            SUB: x = a - b;
            LSH: x = a << b; //IF NEED TO SIGN EXTEND, USE <<<
            AND: x = a & b;
            OR: x = a | b;
            XOR: x = a ^ b;
            default: x = 0;
        endcase
    end
endmodule
