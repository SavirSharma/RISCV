`timescale 1 ns / 1 ps

// Module declaration

module Mux (
    input S,
    input [31:0] D1,
    input [31:0] D2,
    output [31:0] Y);
    
    //output D2 if S is 1 and output D1 if S is 0
    assign Y=S? D2 : D1;

endmodule // Mux
