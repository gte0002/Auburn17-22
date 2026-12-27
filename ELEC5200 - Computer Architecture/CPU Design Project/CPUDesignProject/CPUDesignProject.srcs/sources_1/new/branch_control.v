`timescale 1ns / 1ps

//Gabriel Emerson
//CPUDesignProject 
//Last Updated: 03/13/22

module branch_control(eq,gt,lt,blt,beq,bne,bge,z);
    input eq,gt,lt,blt,beq,bne,bge;
    wire x1, x2, x3, x4;
    output z;
    
    wire ne, ge;
    not(ne, eq);
    or(ge, gt, eq);
    
    and(x1, blt, lt);
    and(x2, beq, eq);
    and(x3, bne, ne);
    and(x4, bge, ge);
    
    or(z, x1, x2, x3, x4);    
endmodule
