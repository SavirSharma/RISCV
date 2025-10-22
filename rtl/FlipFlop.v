`timescale 1ns / 1ps

//D-flip flop with synchronous reset (reset can only happen on positive clock edge)
//module declaration
module FlipFlop(clk, reset, d, q);
    //declare inputs and outputs
    input clk, reset;
    input [7:0] d;
    output reg [7:0] q=8'h00;
    
    //only update q at the positive edge of the clock
    always @(posedge clk) begin
    //if the reset signal is high at the posedge of the clock, reset q to 0
    if(reset) q<=8'h00;
    //otherwise feed the value of d to q
    else q<=d;
    end
endmodule //D Flip-Flop