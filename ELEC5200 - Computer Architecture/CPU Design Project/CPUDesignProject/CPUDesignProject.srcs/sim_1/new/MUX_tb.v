`timescale 1ns / 1ps

module MUX_tb();
    reg sel;
    reg [15:0] a, b;
    wire [15:0] x;
    
    MUX UUT(.a(a), .b(b), .sel(sel), .x(x));
    
    initial begin
        a = 16'h0001;
        b = 16'hfffe;
        sel = 1'b0;
        #5;
        
        a = 16'h0001;
        b = 16'hfffe;
        sel = 1'b1;
        #5;
        
        a = 16'h0001;
        b = 16'hfffe;
        sel = 1'b0;
        #5;
        
        a = 16'h0dd1;
        b = 16'haade;
        sel = 1'b1;
        #5;
        
        a = 16'h0aaa;
        b = 16'haaae;
        sel = 1'b1;
        #5;
        
        a = 16'h0001;
        b = 16'hfffe;
        sel = 1'b0;
        #5;
    end
endmodule
