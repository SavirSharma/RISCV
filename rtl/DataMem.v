`timescale 1ns / 1ps

//module definition
module DataMem(MemRead, MemWrite, addr, write_data, read_data);
    
    //declare inputs and outputs
    input MemRead;
    input MemWrite;
    input [8:0] addr; 
    input [31:0] write_data;
    output reg [31:0] read_data;
    
    //128x32 memory 
    reg [31:0] memory [0:127];

    //reading
    always @(*) begin
        if(MemRead) begin
            read_data = memory[addr[8:2]]; //the upper 7 bits of the address is the index for the memory (byte-accessible)
        end 
        else begin
            read_data = 32'b0; //set output to zero otherwise
        end
    end

    //writing
    always @(MemWrite) begin
        memory[addr[8:2]]<=write_data; //write data to memory
    end

endmodule //datamem