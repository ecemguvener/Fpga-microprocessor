// COMP12111 Exercise 3 - MU0_Mux12 
// Version 2024. P W Nutter
// 
// 2-to-1 12-bit MUX implementation
//
// Implement using behavioural Verilog
//
// Comments:
// Using behavioural, always_comb, 2-to-1 12-bit MUX implementation below. 
// ECEM GUVENER
// Last updated November 2025

// Do not touch the following line it is required for simulation 
`timescale 1ns/100ps
 

// module definition

module MU0_Mux12 (
input  logic [11:0] A, 
input  logic [11:0] B, 
input  logic        S, // 1 bit as 2 states 0 and 1. 
output logic [11:0] Q);


// Combinatorial logic for 2to1 multiplexor
// S is select, A channel0, B channel1

always_comb
begin
case(S)
1'b0: Q = A; // If S is logic 0 (false), Q is connected to A
1'b1: Q = B; // If S is logic 1 (true), Q is connected to B.

endcase
end
endmodule 
 
