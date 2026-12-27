`timescale 1ns / 1ps

//Gabriel Emerson
//CPUDesignProject 
//Last Updated: 03/10/22

module reg_file(clk,en,rst,read_reg1,read_reg2,write_reg,write_data,read_data1,read_data2);

	input [3:0] read_reg1,read_reg2,write_reg;
	input [15:0] write_data;
	input en,clk,rst;
	
	output reg [15:0] read_data1,read_data2;
	
	//reg [15:0] Registers = new reg[16];
	reg [15:0] Registers [0:15];
	
	always @ (rst or clk) begin
	    if (rst == 1) begin
            Registers[0] <= 0;
            Registers[1] <= 1;
            Registers[2] <= 2;
            Registers[3] <= 3;
            Registers[4] <= 4;
            Registers[5] <= 5;
            Registers[6] <= 6;
            Registers[7] <= 7;
            Registers[8] <= 8;
            Registers[9] <= 10;
            Registers[10] <= 10;
            Registers[11] <= 11;
            Registers[12] <= 12;
            Registers[13] <= 13;
            Registers[14] <= 14;
            Registers[15] <= 15;
        end
	end
	
	always @(*)
	begin
        read_data1 <= Registers[read_reg1];
        read_data2 <= Registers[read_reg2];
	end
	
	always @(negedge clk) begin
		if (en == 1) begin
			Registers[write_reg] <= write_data;
		end
	end
	
endmodule
