// COMP12111 Exercise 3 - MU0_Mux16 
// Version 2024. P W Nutter
// 
// 2-to-1 16-bit MUX implementation
//
// Implement using behavioural Verilog
//
// Comments:
//
// Functionality: Below code is the implementation of the 2-to-1 16-bit MUX implementation via using behavioural -> always_comb. Implementing the logic of Q with A, B and S. 
// Modifications: Added combinatorial logic for 2to1 multiplexor by using the inputs A, B. 
// Version Nov 2025 / Last updated November 2025 by Ecem Guvener.

// Do not touch the following line it is required for simulation 
`timescale 1ns/100ps
 

// module definition

module MU0_Mux16 (
input  logic  [15:0] A, 
input  logic  [15:0] B, 
input  logic         S, 
output logic  [15:0]  Q
);


// Combinatorial logic for 2to1 multiplexor

always_comb
begin
case(S)
1'b0: Q = A; // If S is logic 0 (false), Q = A
1'b1: Q = B; // If S is logic 1 (true), Q = B.
default: Q = 16'hxxxx; //Default set to unknown 

endcase
end
endmodule 

 
