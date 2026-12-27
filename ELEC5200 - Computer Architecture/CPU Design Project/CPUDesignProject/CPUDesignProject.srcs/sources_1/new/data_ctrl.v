`timescale 1ns / 1ps

module data_ctrl(clk,mem_addr,WriteData,MemWrite,MemRead,Mem_out);
    input clk;
    input MemWrite, MemRead;
    input [15:0] mem_addr, WriteData;
    output reg [15:0] Mem_out;
    
    reg [15:0] rom [255:0];
    
    initial $readmemb ("data.mem", rom, 0, 255);
    
    always @ (*) begin
        if (MemWrite == 1'b1) begin
            rom[mem_addr] = WriteData;
            Mem_out = 0;
        end
        else if (MemRead == 1'b1) begin
            Mem_out = rom[mem_addr];
        end
        else begin
            Mem_out = 0;
        end
    end
endmodule
