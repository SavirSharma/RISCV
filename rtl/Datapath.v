`timescale 1ns / 1ps


//module declaration
module Datapath #(
    parameter PC_W = 8 , // Program Counter
    parameter INS_W = 32 , // Instruction Width
    parameter RF_ADDRESS = 5 , // Register File Address
    parameter DATA_W = 32 , // Data WriteData
    parameter DM_ADDRESS = 9 , // Data Memory Address
    parameter ALU_CC_W = 4 // ALU Control Code Width
)(
    input clk , // CLK in Datapath figure
    input reset , // Reset in Datapath figure
    input reg_write , // RegWrite in Datapath figure
    input mem2reg , // MemtoReg in Datapath figure
    input alu_src , // ALUSrc in Datapath figure
    input mem_write , // MemWrite in Datapath Figure
    input mem_read , // MemRead in Datapath Figure
    input [ALU_CC_W-1:0] alu_cc , // ALUCC in Datapath Figure
    output [6:0] opcode , // opcode in Datapath Figure
    output [6:0] funct7 , // Funct7 in Datapath Figure
    output [2:0] funct3 , // Funct3 in Datapath Figure
    output [DATA_W-1:0] alu_result // Datapath_Result in Datapath Figure
);

    //internal wires
    wire [PC_W-1:0] PC;
    wire [PC_W-1:0] PCPlus4;
    wire [INS_W-1:0] instruction;
    wire [DATA_W-1:0] Reg1;
    wire [DATA_W-1:0] Reg2;
    wire [DATA_W-1:0] ExtImm;
    wire [DATA_W-1:0] SrcB;
    wire [DATA_W-1:0] Data_Mem_read;
    wire [DATA_W-1:0] WriteBack_Data;
    wire alu_zero;
    wire alu_carry_out;
    wire alu_overflow;
    
    //splicing workaround
    wire [RF_ADDRESS-1:0] rd_rg_wrt_wire;
    wire [RF_ADDRESS-1:0] rd_rg_addr_wire1;
    wire [RF_ADDRESS-1:0] rd_rg_addr_wire2;
    wire [DM_ADDRESS-1:0] data_mem_address;
    
    assign rd_rg_wrt_wire = instruction[11:7];
    assign rd_rg_addr_wire1 = instruction[19:15];
    assign rd_rg_addr_wire2 = instruction[24:20];
    assign data_mem_address=alu_result[8:0];
    
    //assign the opcode, funct3 and funct7
    assign opcode = instruction[6:0];
    assign funct3 = instruction[14:12];
    assign funct7 = instruction[31:25];
    
    //add four to the program counter
    assign PCPlus4=PC+4;
    
    //program counter flip flop instance
    FlipFlop pc_ff(
        .clk(clk),
        .reset(reset),
        .d(PCPlus4),
        .q(PC)
    );
    
    //instruction memory instance
    InstMem instr_mem(
        .addr(PC),
        .instruction(instruction)
    );
    
    //register file instance
    RegFile reg_file(
        .clk(clk),
        .reset(reset),
        .rg_wrt_en(reg_write),
        .rg_wrt_addr(rd_rg_wrt_wire),
        .rg_wrt_data(WriteBack_Data),
        .rg_rd_addr1(rd_rg_addr_wire1),
        .rg_rd_addr2(rd_rg_addr_wire2),
        .rg_rd_data1(Reg1),
        .rg_rd_data2(Reg2)
    );
    
    //immgen instance
    ImmGen imm_gen(
        .InstCode(instruction),
        .ImmOut(ExtImm)
    );
    
    //first mux instance (regfile & immgen going into ALU input)
    Mux alu_src_mux(
        .S(alu_src),
        .D1(Reg2),
        .D2(ExtImm),
        .Y(SrcB)
    );
    
    //ALU instance
    ALU alu_unit(
        .A_in(Reg1),
        .B_in(SrcB),
        .ALU_Sel(alu_cc),
        .ALU_Out(alu_result),
        .Carry_Out(alu_carry_out),
        .Zero(alu_zero),
        .Overflow(alu_overflow)
    );
    
    //data memory instance
    DataMem data_mem(
        .MemRead(mem_read),
        .MemWrite(mem_write),
        .addr(data_mem_address),
        .write_data(Reg2),
        .read_data(Data_Mem_read)
    );
    
    //second mux instance (ALU result & datamem read going into write back data)
    Mux mem2reg_mux(
        .S(mem2reg),
        .D1(alu_result),
        .D2(Data_Mem_read),
        .Y(WriteBack_Data)
    );
endmodule //datapath