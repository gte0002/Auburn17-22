`timescale 1ns / 1ps

module Opcode_control_tb();
    reg clk;
    reg [3:0] opcode;
    wire [2:0] ALU;
    wire STOP, MemtoReg, MemWrite, MemRead, regWrite, stEN, ALUSrc,
        immSel, set_rs1_0, jmp_br, Beq, Bne, Bge, Blt;
        
    Opcode_control UUT(.opcode(opcode), .STOP(STOP), .MemtoReg(MemtoReg), .MemWrite(MemWrite),
                        .MemRead(MemRead), .regWrite(regWrite), .stEN(stEN), .ALUSrc(ALUSrc),
                        .ALU(ALU), .immSel(immSel), .set_rs1_0(set_rs1_0), .jmp_br(jmp_br),
                        .Beq(Beq), .Bne(Bne), .Bge(Bge), .Blt(Blt));
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end
    
    initial begin
        opcode = 4'b0000;
        #10 opcode = 4'b0001;
        #10 opcode = 4'b0010;
        #10 opcode = 4'b0011;
        #10 opcode = 4'b0100;
        #10 opcode = 4'b0101;
        #10 opcode = 4'b0110;
        #10 opcode = 4'b0111;
        #10 opcode = 4'b1000;
        #10 opcode = 4'b1001;
        #10 opcode = 4'b1010;
        #10 opcode = 4'b1011;
        #10 opcode = 4'b1100;
        #10 opcode = 4'b1101;
        #10 opcode = 4'b1110;
        #10 opcode = 4'b1111;
    end
endmodule
