// COMP12111 Exercise 3 - MU0_Datapath 
// Version 2024. P W Nutter
//
// MU0 datapath design - structural Verilog
// Design is incomplet - functional components of the
// MU0 datapath need instantiation.
// Use the names used in the lab instructions.
//
// Comments:
// This code implements connecting the MU0 components together by instantiating. 
// Last updated November 2025 by ECEM GUVENER. 
//



// Do not touch the following line it is required for simulation 
`timescale 1ns/100ps
 

module MU0_Datapath(
input  logic        Clk,
input  logic        Reset,
input  logic [15:0] Din,
input  logic        X_sel,
input  logic        Y_sel,
input  logic        Addr_sel,
input  logic        PC_En,
input  logic        IR_En,
input  logic        Acc_En,
input  logic [1:0]  M,
output logic [3:0]  F,			// top 4 bits of the instruction
output logic [11:0] Address,
output logic [15:0] Dout,
output logic        N,
output logic        Z,
output logic [11:0] PC,
output logic [15:0] Acc);


// Define internal signals using names from the datapath schematic
logic [15:0] X;
logic [15:0] IR;
logic [15:0] Y;
logic [15:0] ALU;

// Instantiate Datapath components

//MU0 registers
//Connecting the inputs from ALU, clock reset, pc_en signal. The conetnt inside PC is updated depending on the signals mentioned:
MU0_Reg12 PCReg (.D(ALU[11:0]), .Clk(Clk), .Reset(Reset), .En(En), .Q(Q) );

//Connecting the inputs from ALU, clock reset, pc_en signal. The content inside Acc is updated depending on signals mentioned. 
MU0_Reg16 AccReg (.D(ALU[15:0]), .Clk(Clk), .Reset(Reset), .En(Acc_En), .Q(Acc[15:0])); // Getting from Top instiatintion from the 16 bit register file. 

//D input
//Q output

//clock reset, pc_en signal. The conetnt inside PC is updated depending on the signals mentioned: Output is the Q. 
MU0_Reg16 IRReg (.D(D), .Clk(Clk), .Reset(Reset), .En(En), .Q(Q) );


// MU0 multiplexors

MU0_Mux16 XMux (.A(Acc[15:0]), .B(B), .S(X_sel), .Q(X) );

// 0 -> A acc 

MU0_Mux12 AddrMux ();

MU0_Mux12 YMux ();


// MU0 ALU
MU0_Alu MU0_ALU (.X(X), .Y(Y), .M(M), .Q(Q));



// MU0 Flag generation
MU0_Flags FLAGS ();


// The following connects X and Dout together, there's no need for you to do so
// use X when defining your datapath structure
assign Dout = X;
// Buffer added F is op 4 bits of the instruction
assign F = IR[15:12];

endmodule 
 
