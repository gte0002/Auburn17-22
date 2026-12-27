`timescale 1ns / 1ps

module branch_control_tb();
    reg blt, beq, bne, bge, gt, lt, eq;
    wire z;
    
    branch_control UUT(.blt(blt), .beq(beq), .bne(bne), .bge(bge), 
                       .gt(gt), .lt(lt), .eq(eq), .z(z));
                       
    initial begin
        gt = 0; lt = 0; eq = 0; //z = 0
        blt = 0; beq = 0; bne = 0; bge = 0;
        #10;
        
        gt = 1; lt = 0; eq = 0; //z = 0
        blt = 0; beq = 0; bne = 0; bge = 0;
        #10;
        
        gt = 0; lt = 1; eq = 0; //z = 0
        blt = 0; beq = 0; bne = 0; bge = 0;
        #10;
        
        gt = 0; lt = 0; eq = 1; //z = 0
        blt = 0; beq = 0; bne = 0; bge = 0;
        #10;
        
        gt = 0; lt = 0; eq = 0; //z = 0
        blt = 1; beq = 0; bne = 0; bge = 0;
        #10;
        
        gt = 1; lt = 0; eq = 0; //z = 0
        blt = 1; beq = 0; bne = 0; bge = 0;
        #10;
        
        gt = 0; lt = 1; eq = 0; //z = 1 @60
        blt = 1; beq = 0; bne = 0; bge = 0;
        #10;
        
        gt = 0; lt = 0; eq = 1; //z = 0
        blt = 1; beq = 0; bne = 0; bge = 0;
        #10;
        
        gt = 0; lt = 0; eq = 0; //z = 0
        blt = 0; beq = 1; bne = 0; bge = 0;
        #10;
        
        gt = 1; lt = 0; eq = 0; //z = 0
        blt = 0; beq = 1; bne = 0; bge = 0;
        #10;
        
        gt = 0; lt = 1; eq = 0; //z = 0
        blt = 0; beq = 1; bne = 0; bge = 0;
        #10;
        
        gt = 0; lt = 0; eq = 1; //z = 1 @110
        blt = 0; beq = 1; bne = 0; bge = 0;
        #10;
        
        gt = 0; lt = 0; eq = 0; //z = 1 @120 
        blt = 0; beq = 0; bne = 1; bge = 0;
        #10;
        
        gt = 1; lt = 0; eq = 0; //z = 1 @130 
        blt = 0; beq = 0; bne = 1; bge = 0;
        #10;
        
        gt = 0; lt = 1; eq = 0; //z = 1 @140 
        blt = 0; beq = 0; bne = 1; bge = 0;
        #10;
        
        gt = 0; lt = 0; eq = 1; //z = 0
        blt = 0; beq = 0; bne = 1; bge = 0;
        #10;
        
        gt = 0; lt = 0; eq = 0; //z = 0
        blt = 0; beq = 0; bne = 0; bge = 1;
        #10;
        
        gt = 1; lt = 0; eq = 0; //z = 1 @170 
        blt = 0; beq = 0; bne = 0; bge = 1;
        #10;
        
        gt = 0; lt = 1; eq = 0; //z = 0
        blt = 0; beq = 0; bne = 0; bge = 1;
        #10;
        
        gt = 0; lt = 0; eq = 1; //z = 1 @190 
        blt = 0; beq = 0; bne = 0; bge = 1;
        #10;
        
        //Random Cases 
        gt = 1; lt = 1; eq = 1; //z = 1 @200 
        blt = 1; beq = 1; bne = 1; bge = 1;
        #10;
        
        gt = 1; lt = 1; eq = 1; //z = 0
        blt = 0; beq = 0; bne = 0; bge = 0;
        #10;
        
        gt = 1; lt = 0; eq = 0; //z = 1 @220 
        blt = 1; beq = 1; bne = 1; bge = 0;
        #10;
        
        gt = 1; lt = 0; eq = 1; //z = 1 @230
        blt = 0; beq = 0; bne = 0; bge = 1;
        #10;
    end
endmodule
