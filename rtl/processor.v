`timescale 1ns / 1ps

//module declaration
module processor
(
    input clk, reset,
    output [31:0] Result
);

    //internal wires
    wire [6:0] Opcode;
    wire [6:0] Funct7;
    wire [2:0] Funct3;
    wire ALUSrc;
    wire MemtoReg;
    wire RegWrite;
    wire MemRead;
    wire MemWrite;
    wire [1:0] ALUOp;
    wire [3:0] Operation;
    
    //datapath instance
    Datapath datapath (
        .clk(clk),
        .reset(reset),
        .reg_write(RegWrite),
        .mem2reg(MemtoReg),
        .alu_src(ALUSrc),
        .mem_write(MemWrite),
        .mem_read(MemRead),
        .alu_cc(Operation),
        .opcode(Opcode),
        .funct7(Funct7),
        .funct3(Funct3),
        .alu_result(Result)
    );
    
    //controller instance
    Controller controller (
        .Opcode(Opcode),
        .ALUSrc(ALUSrc),
        .MemtoReg(MemtoReg),
        .RegWrite(RegWrite),
        .MemRead(MemRead),
        .MemWrite(MemWrite),
        .ALUOp(ALUOp)
    );
    
    //alucontroller instance
    ALUController alu_controller (
        .ALUOp(ALUOp),
        .Funct7(Funct7),
        .Funct3(Funct3),
        .Operation(Operation)
    );

endmodule //processor