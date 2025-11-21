// COMP12111 Exercise 3 - MU0_Alu 
// Version 2024. P W Nutter
//
// MU0 ALU design 
//
// Comments:
//Implementation of the ALU with all operations with 2 bits whoch corresponds to 4 different operations seen below. 
//Last updated November 2025 by ECEM GUVENER
//


// Do not touch the following line it is required for simulation 
`timescale 1ns/100ps 

// module header

module MU0_Alu (
               input  logic  [15:0]  X, //Input from XMux(ACCReg) which is 16 bits 
               input  logic  [15:0]  Y, // Input from YMux(PCReg)
               input  logic  [1:0]   M, //Control  bit signal that ALU depends on which is a 
//signal that identifies the operation required from ALU. 
               output logic  [15:0]  Q //Connected to Xmux and AddrMux. The result produced by the operation defined by M on the inputs X and Y
	       );
//PC ignores msb 4 bits as PC is 12 bits, so [11:0] stored in PC.  

// Behavioural description for the ALU

//Combinatorial logic which continuously generates an output depending on the inputs 
//and the state of M. 
//The output depends only on its current inputs and has no memory

always_comb //Using as good for IF M is 00, THEN do ADD, ELSE IF M is 01, THEN do SUB,
//Also, each operation is clearly associated with its 2-bit M code.
//This block executes whenever A, B, or M changes.
begin
//Table 2:
case(M) 
2'b00: Q = Y; 
2'b01: Q = X + Y;
2'b10: Q = X + 1'b1;
//2'b11: Q = X - Y instead using complement: Making the y negative and adding 2 numbers + 1. 
2'b11: Q = X + ~Y + 1'b1;
default: Q = 16'hxxxx;
endcase
end
endmodule 
 
