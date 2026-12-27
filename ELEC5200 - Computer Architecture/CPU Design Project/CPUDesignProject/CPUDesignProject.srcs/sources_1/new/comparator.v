`timescale 1ns / 1ps

//Gabriel Emerson
//CPUDesignProject 
//Last Updated: 03/10/22 

//This comparator takes in 16 bits and outputs high on either GT, LT, or EQ.
module comparator(a,b,LT,GT,EQ);
    input[15:0] a, b;
    output LT, GT, EQ;
    
    parameter eq = 1'b1;
    parameter lt = 1'b0;
    parameter gt = 1'b0;
    
    wire w11, w12, w13, w21, w22, w23, w31, w32, w33;
    
    comp4 c1(a[3:0], b[3:0], lt, gt, eq, w11, w12, w13);
    comp4 c2(a[7:4], b[7:4], w11, w12, w13, w21, w22, w23);
    comp4 c3(a[11:8], b[11:8], w21, w22, w23, w31, w32, w33);
    comp4 c4(a[15:12], b[15:12], w31, w32, w33, LT, GT, EQ);
endmodule

//4-bit comparator used in 16-bit comparator module above 
module comp4(a,b,lt1,gt1,eq1,lt2,gt2,eq2);
    input [3:0] a,b;
    input lt1,gt1,eq1;
    output lt2,gt2,eq2;
    
    wire x00, x01, x02, x10, x11, x12, x20, x21, x22, x30, x31, x32;
    wire x40, x41, x42, x50, x51, x52, x61, x62;
    
    comp1 c3(a[3], b[3], x30, x31, x32);
    comp1 c2(a[2], b[2], x20, x21, x22);
    comp1 c1(a[1], b[1], x10, x11, x12);
    comp1 c0(a[0], b[0], x00, x01, x02);
    
    assign x40 = x31 & x20;
    assign x41 = x31 & x21 & x10;
    assign x42 = x31 & x21 & x11 & x00;
    
    assign x50 = x31 & x22;
    assign x51 = x31 & x21 & x12;
    assign x52 = x31 & x21 & x11 & x02;
    
    assign EQ = (x31 & x21 & x11 & x01);
    
    assign eq2 = EQ & eq1;
    assign x61 = EQ & lt1;
    assign x62 = EQ & gt1;
    
    assign lt2 = (x30 | x40 | x41 | x42) | x61;
    assign gt2 = (x32 | x50 | x51 | x52) | x62;
endmodule

//1-bit Comparator used in the 4-bit comparator above 
module comp1(a,b,lt,eq,gt);
    input a, b;
    output lt, eq, gt;
    
    wire abar, bbar;
    
    assign abar = ~a;
    assign bbar = ~b;
    assign lt = abar & b;
    assign gt = bbar & a;
    assign eq = ~(lt | gt);
endmodule