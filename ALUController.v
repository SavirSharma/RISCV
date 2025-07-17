`timescale 1ns / 1ps

//module definition
module ALUController (
    ALUOp, Funct7, Funct3, Operation
);

    //inputs and outputs
    input [1:0] ALUOp;
    input [6:0] Funct7;
    input [2:0] Funct3;
    output [3:0] Operation;
    
    //behavioral description of ALU controller
    
    //1st bit
    assign Operation[0]=((Funct7==7'b0000000)&&(Funct3==3'b110)&&(ALUOp==2'b10)) || //OR
                        ((Funct7==7'b0000000)&&(Funct3==3'b010)&&(ALUOp==2'b10)) || //SLT
                        ((Funct3==3'b110)&&(ALUOp==2'b00)) || //ORI
                        ((Funct3==3'b010)&&(ALUOp==2'b00)); //SLTI
    
    //2nd bit
    assign Operation[1]=((Funct7==7'b0000000)&&(Funct3==3'b010)&&(ALUOp==2'b10))|| //SLT
                        ((Funct7==7'b0000000)&&(Funct3==3'b000)&&(ALUOp==2'b10))|| //ADD
                        ((Funct7==7'b0100000)&&(Funct3==3'b000)&&(ALUOp==2'b10))|| //SUB
                        ((ALUOp==2'b00)&&(Funct3==3'b010))|| //SLTI
                        ((ALUOp==2'b00)&&(Funct3==3'b000))|| //ADDI
                        ((ALUOp==2'b01)&&(Funct3==3'b010))|| //LW
                        ((ALUOp==2'b01)&&(Funct3==3'b010)); //SW
    
    //3rd bit
    assign Operation[2]=((Funct7==7'b0000000)&&(Funct3==3'b100)&&(ALUOp==2'b10))|| //NOR
                        ((Funct7==7'b0000000)&&(Funct3==3'b010)&&(ALUOp==2'b10))|| //SLT
                        ((Funct7==7'b0100000)&&(Funct3==3'b000)&&(ALUOp==2'b10))|| //SUB
                        ((Funct3==3'b100)&&(ALUOp==2'b00))|| //NORI
                        ((Funct3==3'b010)&&(ALUOp==2'b00)); //SLTI
                     
    //4th bit
    assign Operation[3]=((Funct7==7'b0000000)&&(Funct3==3'b100)&&(ALUOp==2'b10))|| //NOR
                        ((Funct3==3'b100)&&(ALUOp==2'b00)); //NORI
    
endmodule //ALUController