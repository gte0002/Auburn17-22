`timescale 1ns / 1ps

module Top_Level_tb();
    reg rst, clk;
    //reg [15:0] instruction;
    wire [15:0] outvalue;
    
    Top_Level UUT(.rst(rst), .clk(clk), .outvalue(outvalue));

    initial begin
        clk = 0;
        forever #1 clk = ~clk;
    end
    
    initial begin
        rst = 1;
        #2;
        rst = 0;
    end
    
    initial begin
        //Load x5 with (x14)
        //instruction = 16'b0000111001010000;
        
        //Store x4 into (x14)
        //instruction = 16'b0000111001000001;
        
        //Load Upper immediate loads 20 into upper half of x5
        //instruction = 16'b0001010001010010;
        
        //Add x5 and x6 and put them into x4
        //instruction = 16'b0110010101000011;
        
        //Sub x6 - x5 and put them into x4
        //instruction = 16'b0110010101000100;
        
        //Add immediate x5 + 7 and put into x4 
        //instruction = 16'b0111010101000101;
        
        //AND x4 and x5 and put them into x6 
        //instruction = 16'b0101010001100110;
        
        //OR x4 and x5 and put them into x6
        //instruction = 16'b0101010001100111;
        
        //XOR x4 and x5 and put them into x6 
        //instruction = 16'b0101010001101000;
        
        //Shift Left, shift x5 by immediate value 1 (mult by 2) and put into x4 
        //instruction = 16'b0001010101001001;
        
        //Branch PC+6 if x4 and x5 are equal
        //instruction = 16'b0110010001011010;
        
        //Branch PC+6 if x4 and x5 are NOT equal
        //instruction = 16'b0110010001011011;
        
        //Branch PC+6 if x4 is greater than or equal to x5
        //instruction = 16'b0110010001011100;
        
        //Branch PC+6 if x4 is less than x5
        //instruction = 16'b0110010001011101;
        
        //Jump to PC+30, and save next address is x1 
        //instruction = 16'b0001111000011110;
        
        //HALT instruction
        //#10 instruction = 16'b1111111111111111;
        
        
//Testing multiple instructions 
//Program to load 2 and 4 into registers, then shift 2 by 1,
//and compare the two numbers for a branch.
        
        //Load value 2 into register 14
        //instruction = 16'b0010000011100101;
        
        //Load value 4 into register 13 
        //#4 instruction = 16'b0100000011010101;
        
        //Shift x14 left once
        //#3 instruction = 16'b0001111011101001;
        
        //Load value 4 into register 13 
        //#2 instruction = 16'b0010111011011010;
    end
endmodule
