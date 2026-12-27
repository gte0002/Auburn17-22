`timescale 1ns / 1ps

module comparator_tb();
    reg [15:0] a,b;
    wire LT, GT, EQ;
    
    comparator UUT (.a(a), .b(b), .LT(LT), .GT(GT), .EQ(EQ));
    
    initial
        begin
            //Give a and b values to test whether they come out <,>, or =
            //Equal to 
            a = 16'b0000000000000000;
            b = 16'b0000000000000000;
            #10;
            
            //Greater than
            a = 16'b0000000000000001;
            b = 16'b0000000000000000;
            #10;
            
            //Less than
            a = 16'b0000000000000000;
            b = 16'b0000000000000001;
            #10;
            
            //Equal to 
            a = 16'b0000001101101101;
            b = 16'b0000001101101101;
            #10;
            
            //Greater than
            a = 16'b0000111011101001;
            b = 16'b0000001101001011;
            #10;
            
            //Less than
            a = 16'b0001011001101001;
            b = 16'b0111100101101010;
            #10;
            
            //2's compliment? Greater
            a = 16'b0000000000000000;
            b = 16'b1111111111111111;
            #10;
        end
endmodule
