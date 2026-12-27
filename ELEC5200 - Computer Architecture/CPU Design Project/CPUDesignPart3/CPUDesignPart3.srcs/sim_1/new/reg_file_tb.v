`timescale 1ns / 1ps

module reg_file_tb();
    reg clk,en;//rst;
    reg [3:0] read_reg1,read_reg2,write_reg;
    reg [15:0] write_data; 
    
    //outputs
    wire [15:0] read_data1,read_data2;
    
    reg_file UUT(.clk(clk), .en(en), .read_reg1(read_reg1), .read_reg2(read_reg2),
                .write_reg(write_reg), .write_data(write_data), .read_data1(read_data1),
                .read_data2(read_data2));
    initial begin
        clk = 0;
        en = 0;
        //rst = 0;
        forever
        #5 clk = ~clk;
    end
    
    initial begin
        write_reg = 1;
        en = 1;
        write_data = 10;
        #20;
        write_reg = 2;
        en = 1;
        write_data = 15;
        #20;
        write_reg = 3;
        en = 1;
        write_data = 20;
        #20;
        read_reg1 = 1;
        en = 0;
        #20;
        read_reg1 = 2;
        read_reg2 = 3;
        #20;
        read_reg1 = 1;
        write_reg = 1;
        en = 1;
        write_data = 30;
        #20;
    end
endmodule
