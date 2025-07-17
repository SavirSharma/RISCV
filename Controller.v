`timescale 1 ns / 1 ps
//module definition
module Controller (Opcode, ALUSrc, MemtoReg, RegWrite, MemRead, MemWrite, ALUOp);

    //inputs and outputs
    input [6:0] Opcode;
    output ALUSrc, MemtoReg, RegWrite, MemRead, MemWrite;
    output [1:0] ALUOp;
    
    //behavioral description of controller based on opcode
    assign MemtoReg=(Opcode==7'b0000011)?1'b1:1'b0; //LW
    assign MemWrite=(Opcode==7'b0100011)?1'b1:1'b0; //SW
    assign MemRead=(Opcode==7'b0000011)?1'b1:1'b0; //LW
    assign ALUSrc=(Opcode!=7'b0110011)?1'b1:1'b0; //no AND, OR, ADD, SUB, SLT, NOR
    assign RegWrite=(Opcode!=7'b0100011)?1'b1:1'b0; //no SW
    assign ALUOp=(Opcode==7'b0110011)?2'b10 : //AND, OR, ADD, SUB, SLT, NOR
                 (Opcode==7'b0010011)?2'b00 : //ANDI, ORI, ADDI, SUBI, SLTI, NORI
                 (Opcode==7'b0000011||Opcode==7'b0100011)?2'b01 : //LW, SW
                 2'b00; //default

endmodule //Controller