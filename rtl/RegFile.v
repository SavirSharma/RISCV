`timescale 1ns / 1ps

//module regfile
module RegFile(clk,reset,rg_wrt_en,rg_wrt_addr,rg_rd_addr1,rg_rd_addr2,rg_wrt_data,rg_rd_data1,rg_rd_data2);
    input clk,reset,rg_wrt_en;
    input [4:0] rg_wrt_addr;
    input [4:0] rg_rd_addr1;
    input [4:0] rg_rd_addr2;
    input [31:0] rg_wrt_data;
    output reg [31:0] rg_rd_data1;
    output reg [31:0] rg_rd_data2;
    
    //32x32 bit register file
    reg [31:0] register_file [31:0];
    //async reset is whenever clock or reset occurs
    integer i;
    always @(posedge clk, posedge reset) begin
        if(reset) begin
            for(i=0;i<=31;i=i+1) begin
                register_file[i]<=32'h00000000;
            end
        end
        //modify register at positive clock edge
        else if(rg_wrt_en) register_file[rg_wrt_addr]<=rg_wrt_data;
    end

    //always update the data outputs
    always @(*) begin
        rg_rd_data1<=register_file[rg_rd_addr1];
        rg_rd_data2<=register_file[rg_rd_addr2];
    end
endmodule
