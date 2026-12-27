`timescale 1ns / 1ps

module instr_ctrl(clk,pc,instruction);
    input clk;
    input [15:0] pc;
    output reg [15:0] instruction;
    
    reg [15:0] rom [255:0];
    
    initial $readmemb ("instr.mem", rom, 0, 255);
    
    always @ (*) begin
        instruction = rom[pc];
    end
endmodule
