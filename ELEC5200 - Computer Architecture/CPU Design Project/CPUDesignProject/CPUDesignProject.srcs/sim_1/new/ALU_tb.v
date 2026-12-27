`timescale 1ns / 1ps

module ALU_tb();
    reg clk;
    reg [2:0] op;
    reg [15:0] a, b;
    wire [15:0] x;
    
    ALU UUT(.a(a), .b(b), .op(op), .x(x));
    
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end
    
    initial begin
        // Testing the ADD Function 
        a = 10;
        b = 0;
        op = 3'b001;
        #10;
        
        a = 0;
        b = 10;
        op = 3'b001;
        #10;
        
        a = 1234;
        b = 432;
        op = 3'b001;
        #10;
        
        //Testing the SUB Function
        a = 1234;
        b = 432;
        op = 3'b010;
        #10;
        
        a = 0;
        b = 10;
        op = 3'b010;
        #10;
        
        a = 567;
        b = 567;
        op = 3'b010;
        #10;
        
        //Testing LSH Function
        a = 10;
        b = 0;
        op = 3'b011;
        #10;
        
        a = 10;
        b = 1;
        op = 3'b011;
        #10;
        
        a = 10;
        b = 2;
        op = 3'b011;
        #10;
        
        a = 0;
        b = 1;
        op = 3'b011;
        #10;
        
        //Testing the AND Function 
        a = 10;
        b = 0;
        op = 3'b101;
        #10;
        
        a = 10;
        b = 20;
        op = 3'b101;
        #10;
        
        a = 16;
        b = 6;
        op = 3'b101;
        #10;
        
        //Testing the OR Function 
        a = 10;
        b = 0;
        op = 3'b110;
        #10;
        
        a = 10;
        b = 20;
        op = 3'b110;
        #10;
        
        a = 16;
        b = 6;
        op = 3'b110;
        #10;
        
        //Testing the XOR Function 
        a = 10;
        b = 0;
        op = 3'b111;
        #10;
        
        a = 10;
        b = 20;
        op = 3'b111;
        #10;
        
        a = 16;
        b = 6;
        op = 3'b111;
        #10;
        
    end
endmodule
