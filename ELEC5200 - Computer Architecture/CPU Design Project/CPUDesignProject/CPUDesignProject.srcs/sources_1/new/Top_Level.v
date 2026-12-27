`timescale 1ns / 1ps

module Top_Level(rst,clk,outvalue);
    input rst,clk;
    output reg [15:0] outvalue;
    
    wire [15:0] instruction;
    
    //Control signals 
    wire STOP, MemtoReg, MemWrite, MemRead, regWrite, stEN, ALUSrc,
            immSel, set_rs1_0, brnch, jmp, Beq, Bne, Bge, Blt;
    wire [2:0] ALUctrl;
    
    //PC in and out 
    wire [15:0] MUXtoPC, PC_addr;
    
    //PC control 
    wire [15:0] PC_1, PC_Branch, PC_Jump;
    wire JUMP_AND_BRANCH, NOT_BRANCH, BRANCH, JUMP;
    
    //Sign Extension outputs 
    wire [15:0] Sign_ext_8to16, Sign_ext_4to16;
    
    //Padding output 
    wire [15:0] Upper_imm_pad;
    
    //MUX outputs 
    wire [15:0] MUXtoWD, MUXimmSEL,
    MUXtoALU1, MUXtoALU2,
    MUXtoPC_MUX,
    MUXtoMUX_data;
    
    wire [3:0] MUXtoREGFILE;
    
    //Register file outputs 
    wire [15:0] READ_REG1, READ_REG2;
    
    //ALU outputs 
    wire [15:0] ALU_output;
    
    //Comparator and branch control 
    wire LT, GT, EQ;
    wire BRANCH_ctrl;
    
    //Memory 
    wire [15:0] DATA_MEM;
    
    
    //###########################FUNCTION CALLS################################
    PC PC(.rst(rst), .clk(clk), .in(MUXtoPC), .out(PC_addr));
    
    instr_ctrl instr_ctrl(.clk(clk), .pc(PC_addr), .instruction(instruction));
    
    parameter one = 1;
    Adder Adder1(.clk(clk), .a(PC_addr), .b(one), .x(PC_1));
    
    Sign_Ext Sign_Ext(.clk(clk), .a(instruction[15:12]), .x(Sign_ext_4to16));
    
    Sign_Ext2 Sign_Ext2(.clk(clk), .a(instruction[15:8]), .x(Sign_ext_8to16));
    
    Padding Padding(.clk(clk), .a(instruction[15:8]), .x(Upper_imm_pad));
    
    Opcode_control Opcode_control(.opcode(instruction[3:0]),
    .STOP(STOP), .MemtoReg(MemtoReg), .MemWrite(MemWrite), 
    .MemRead(MemRead), .regWrite(regWrite), .stEN(stEN), .ALUSrc(ALUSrc), 
    .ALU(ALUctrl), .immSel(immSel), .set_rs1_0(set_rs1_0), .brnch(brnch), 
    .jmp(jmp), .Beq(Beq), .Bne(Bne), .Bge(Bge), .Blt(Blt));
    
    MUX2 MUX1(.a(instruction[15:12]), .b(instruction[7:4]), .sel(stEN), .x(MUXtoREGFILE));
    
    reg_file reg_file(.en(regWrite), .clk(clk), .read_reg1(instruction[11:8]), .read_reg2(MUXtoREGFILE),
    .write_reg(instruction[7:4]), .write_data(MUXtoWD), .read_data1(READ_REG1), .read_data2(READ_REG2),
    .rst(rst));
    
    MUX MUX2(.a(Sign_ext_4to16), .b(Upper_imm_pad), .sel(immSel), .x(MUXimmSEL));
    
    MUX MUX3(.a(READ_REG2), .b(MUXimmSEL), .sel(ALUSrc), .x(MUXtoALU2));
    
    parameter zero = 0;
    MUX MUX4(.a(READ_REG1), .b(zero), .sel(set_rs1_0), .x(MUXtoALU1));
    
    ALU ALU(.a(MUXtoALU1), .b(MUXtoALU2), .op(ALUctrl), .x(ALU_output));
    
    comparator comparator(.a(MUXtoALU1), .b(MUXtoALU2), .LT(LT), .GT(GT), .EQ(EQ));
    
    branch_control branch_control(.eq(EQ), .gt(GT), .lt(LT), .blt(Blt),
    .beq(Beq), .bne(Bne), .bge(Bge), .z(BRANCH_ctrl));
    
    Adder Adder2(.clk(clk), .a(PC_addr), .b(Sign_ext_4to16), .x(PC_Branch));
    
    Adder Adder3(.clk(clk), .a(PC_addr), .b(Sign_ext_8to16), .x(PC_Jump));
    
    MUX MUX5(.a(PC_Jump), .b(PC_Branch), .sel(BRANCH_ctrl), .x(MUXtoPC_MUX));
    
    MUX MUX6(.a(ALU_output), .b(PC_1), .sel(jmp), .x(MUXtoMUX_data));
    
    //parameter DATA_MEM = 16'b1111111011011100; //Remove When Memory is attached
    data_ctrl data_ctrl(.clk(clk), .mem_addr(ALU_output), .WriteData(READ_REG2), 
    .MemWrite(MemWrite), .MemRead(MemRead), .Mem_out(DATA_MEM));
    
    MUX MUX7(.a(MUXtoMUX_data), .b(DATA_MEM), .sel(MemtoReg), .x(MUXtoWD));
    
    and(BRANCH, brnch, BRANCH_ctrl);
    or(JUMP_AND_BRANCH, BRANCH, jmp);
    MUX MUX8(.a(PC_1), .b(MUXtoPC_MUX), .sel(JUMP_AND_BRANCH), .x(MUXtoPC)); 
    
    always @ (*) begin
        if (instruction[3:0] == 4'b1111) begin
            outvalue = 0;
        end
        else begin
            outvalue = MUXtoWD;
        end
    end            

endmodule
