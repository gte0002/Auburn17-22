`timescale 1ns / 1ps

//Gabriel Emerson
//CPUDesignProject 
//Last Updated: 03/10/22

module Opcode_control(
opcode, STOP, MemtoReg, MemWrite, MemRead, regWrite, stEN, ALUSrc, ALU,
immSel, set_rs1_0, brnch, jmp, Beq, Bne, Bge, Blt);

    //instantiate
    input [3:0] opcode;
    output reg [2:0] ALU;
    output reg STOP, MemtoReg, MemWrite, MemRead, regWrite, stEN, ALUSrc; 
    output reg immSel, set_rs1_0, brnch, jmp, Beq, Bne, Bge, Blt;
    
    //Be sure to turn off STOP unless absolutely necessary
    initial STOP = 1'b0;
    
    //Always loop controls which signals are turned on and off
    //***IF SIGNAL IS 'DONT CARE' THEN IT IS COMMENTED OUT
    always @ (*) begin
        case (opcode)
            //Load
            4'b0000: begin
                MemtoReg = 1'b1;
                MemWrite = 1'b0;
                MemRead = 1'b1;
                regWrite = 1'b1;
                stEN = 1'b0;
                ALUSrc = 1'b1;
                ALU = 3'b001;
                immSel = 1'b0;
                set_rs1_0 = 1'b0;
                brnch = 1'b0;
                jmp = 1'b0;
                //Beq = 1'b0;
                //Bne = 1'b0;
                //Bge = 1'b0;
                //Blt = 1'b0;
                STOP = 1'b0;
            end 
            
            //Store
            4'b0001: begin
                MemtoReg = 1'b0;
                MemWrite = 1'b1;
                MemRead = 1'b0;
                regWrite = 1'b0;
                stEN = 1'b1;
                ALUSrc = 1'b1;
                ALU = 3'b001;
                immSel = 1'b0;
                set_rs1_0 = 1'b0;
                brnch = 1'b0;
                jmp = 1'b0;
                //Beq = 1'b0;
                //Bne = 1'b0;
                //Bge = 1'b0;
                //Blt = 1'b0;
                STOP = 1'b0;
            end
            
            //Load Upper Immediate
            4'b0010: begin
                MemtoReg = 1'b0;
                MemWrite = 1'b0;
                MemRead = 1'b0;
                regWrite = 1'b1;
                stEN = 1'b0;
                ALUSrc = 1'b1;
                ALU = 3'b001;
                immSel = 1'b1;
                set_rs1_0 = 1'b1;
                brnch = 1'b0;
                jmp = 1'b0;
                //Beq = 1'b0;
                //Bne = 1'b0;
                //Bge = 1'b0;
                //Blt = 1'b0;
                STOP = 1'b0;
            end
            
            //Add
            4'b0011: begin
                MemtoReg = 1'b0;
                MemWrite = 1'b0;
                MemRead = 1'b0;
                regWrite = 1'b1;
                stEN = 1'b0;
                ALUSrc = 1'b0;
                ALU = 3'b001;
                //immSel = 1'b0;
                set_rs1_0 = 1'b0;
                brnch = 1'b0;
                jmp = 1'b0;
                //Beq = 1'b0;
                //Bne = 1'b0;
                //Bge = 1'b0;
                //Blt = 1'b0;
                STOP = 1'b0;
            end
            
            //Subtract
            4'b0100: begin
                MemtoReg = 1'b0;
                MemWrite = 1'b0;
                MemRead = 1'b0;
                regWrite = 1'b1;
                stEN = 1'b0;
                ALUSrc = 1'b0;
                ALU = 3'b010;
                //immSel = 1'b0;
                set_rs1_0 = 1'b0;
                brnch = 1'b0;
                jmp = 1'b0;
                //Beq = 1'b0;
                //Bne = 1'b0;
                //Bge = 1'b0;
                //Blt = 1'b0;
                STOP = 1'b0;
            end
            
            //Add Immediate
            4'b0101: begin
                MemtoReg = 1'b0;
                MemWrite = 1'b0;
                MemRead = 1'b0;
                regWrite = 1'b1;
                stEN = 1'b0;
                ALUSrc = 1'b1;
                ALU = 3'b001;
                immSel = 1'b0;
                set_rs1_0 = 1'b0;
                brnch = 1'b0;
                jmp = 1'b0;
                //Beq = 1'b0;
                //Bne = 1'b0;
                //Bge = 1'b0;
                //Blt = 1'b0;
                STOP = 1'b0;
            end
            
            //AND
            4'b0110: begin
                MemtoReg = 1'b0;
                MemWrite = 1'b0;
                MemRead = 1'b0;
                regWrite = 1'b1;
                stEN = 1'b0;
                ALUSrc = 1'b0;
                ALU = 3'b101;
                //immSel = 1'b0;
                set_rs1_0 = 1'b0;
                brnch = 1'b0;
                jmp = 1'b0;
                //Beq = 1'b0;
                //Bne = 1'b0;
                //Bge = 1'b0;
                //Blt = 1'b0;
                STOP = 1'b0;
            end
            
            //OR
            4'b0111: begin
                MemtoReg = 1'b0;
                MemWrite = 1'b0;
                MemRead = 1'b0;
                regWrite = 1'b1;
                stEN = 1'b0;
                ALUSrc = 1'b0;
                ALU = 3'b110;
                //immSel = 1'b0;
                set_rs1_0 = 1'b0;
                brnch = 1'b0;
                jmp = 1'b0;
                //Beq = 1'b0;
                //Bne = 1'b0;
                //Bge = 1'b0;
                //Blt = 1'b0;
                STOP = 1'b0;
            end
            
            //XOR
            4'b1000: begin
                MemtoReg = 1'b0;
                MemWrite = 1'b0;
                MemRead = 1'b0;
                regWrite = 1'b1;
                stEN = 1'b0;
                ALUSrc = 1'b0;
                ALU = 3'b111;
                //immSel = 1'b0;
                set_rs1_0 = 1'b0;
                brnch = 1'b0;
                jmp = 1'b0;
                //Beq = 1'b0;
                //Bne = 1'b0;
                //Bge = 1'b0;
                //Blt = 1'b0;
                STOP = 1'b0;
            end
            
            //Shift Left
            4'b1001: begin
                MemtoReg = 1'b0;
                MemWrite = 1'b0;
                MemRead = 1'b0;
                regWrite = 1'b1;
                stEN = 1'b0;
                ALUSrc = 1'b1;
                ALU = 3'b011;
                immSel = 1'b0;
                set_rs1_0 = 1'b0;
                brnch = 1'b0;
                jmp = 1'b0;
                //Beq = 1'b0;
                //Bne = 1'b0;
                //Bge = 1'b0;
                //Blt = 1'b0;
                STOP = 1'b0;
            end
            
            //Branch if equal
            4'b1010: begin
                MemtoReg = 1'b0;
                MemWrite = 1'b0;
                MemRead = 1'b0;
                regWrite = 1'b0;
                stEN = 1'b1;
                ALUSrc = 1'b0;
                //ALU = 3'b000;
                //immSel = 1'b0;
                set_rs1_0 = 1'b0;
                brnch = 1'b1;
                jmp = 1'b0;
                Beq = 1'b1;
                Bne = 1'b0;
                Bge = 1'b0;
                Blt = 1'b0;
                STOP = 1'b0;
            end
            
            //brnch if NOT equal
            4'b1011: begin
                MemtoReg = 1'b0;
                MemWrite = 1'b0;
                MemRead = 1'b0;
                regWrite = 1'b0;
                stEN = 1'b1;
                ALUSrc = 1'b0;
                //ALU = 3'b000;
                //immSel = 1'b0;
                set_rs1_0 = 1'b0;
                brnch = 1'b1;
                jmp = 1'b0;
                Beq = 1'b0;
                Bne = 1'b1;
                Bge = 1'b0;
                Blt = 1'b0;
                STOP = 1'b0;
            end
            
            //Branch if Greater than or equal
            4'b1100: begin
                MemtoReg = 1'b0;
                MemWrite = 1'b0;
                MemRead = 1'b0;
                regWrite = 1'b0;
                stEN = 1'b1;
                ALUSrc = 1'b0;
                //ALU = 3'b000;
                //immSel = 1'b0;
                set_rs1_0 = 1'b0;
                brnch = 1'b1;
                jmp = 1'b0;
                Beq = 1'b0;
                Bne = 1'b0;
                Bge = 1'b1;
                Blt = 1'b0;
                STOP = 1'b0;
            end
            
            //Branch if Less than
            4'b1101: begin
                MemtoReg = 1'b0;
                MemWrite = 1'b0;
                MemRead = 1'b0;
                regWrite = 1'b0;
                stEN = 1'b1;
                ALUSrc = 1'b0;
                //ALU = 3'b000;
                //immSel = 1'b0;
                set_rs1_0 = 1'b0;
                brnch = 1'b1;
                jmp = 1'b0;
                Beq = 1'b0;
                Bne = 1'b0;
                Bge = 1'b0;
                Blt = 1'b1;
                STOP = 1'b0;
            end
            
            //Jump *********JUMP IS NOT CORRECT *******
            4'b1110: begin
                MemtoReg = 1'b0;
                MemWrite = 1'b0;
                MemRead = 1'b0;
                regWrite = 1'b1;
                stEN = 1'b0;
                ALUSrc = 1'b0;
                //ALU = 3'b000;
                //immSel = 1'b0;
                set_rs1_0 = 1'b0;
                brnch = 1'b0;
                jmp = 1'b1;
                Beq = 1'b0;
                Bne = 1'b0;
                Bge = 1'b0;
                Blt = 1'b0;
                STOP = 1'b0;
            end
            
            //HALT
            4'b1111: begin
                MemtoReg = 1'b0;
                MemWrite = 1'b0;
                MemRead = 1'b0;
                regWrite = 1'b0;
                stEN = 1'b0;
                ALUSrc = 1'b0;
                ALU = 3'b000;
                immSel = 1'b0;
                set_rs1_0 = 1'b0;
                brnch = 1'b0;
                jmp = 1'b0;
                Beq = 1'b0;
                Bne = 1'b0;
                Bge = 1'b0;
                Blt = 1'b0;
                STOP = 1'b1;
            end
            
            //Deafult case is same as halt
            default: begin
                MemtoReg = 1'b0;
                MemWrite = 1'b0;
                MemRead = 1'b0;
                regWrite = 1'b0;
                stEN = 1'b0;
                ALUSrc = 1'b0;
                ALU = 3'b000;
                immSel = 1'b0;
                set_rs1_0 = 1'b0;
                brnch = 1'b0;
                Beq = 1'b0;
                Bne = 1'b0;
                Bge = 1'b0;
                Blt = 1'b0;
                STOP = 1'b1;
            end
        endcase
    end
endmodule
