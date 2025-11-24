// COMP12111 Exercise 3 - MU0_Reg16 
// Version 2024. P W Nutter
// 
// 16-bit Register implementation
//
// Implement using behavioural Verilog
//
// Comments:
//
// Functionaity: 16-bit Register implementation using behavioural code - clock driven - Asyncronous reset which uses Reset ,Clk, En, D and Q. 
// Modifications: Behavioural code for clock and reset 
// Version Nov 2025 - Last update November 2025 by ECEM GUVENER

// Do not touch the following line it is required for simulation 
`timescale 1ns/100ps
 

// module definition

module MU0_Reg16 (
input  logic         Clk, 
input  logic         Reset,     
input  logic         En, 
input  logic  [15:0] D, 
output logic  [15:0] Q
 );

// behavioural code - clock driven
//If Reset == 1, Q = 0
//If Reset == 0 and En == 1, Q = D 
//If Reset == 0 and En == 0 , Q = Q 


always_ff @(posedge Clk or posedge Reset) //Asyncronous reset applied only to reset, all other operations still clocked. Meaning if reset goes from 0 to 1 anytime betwen clock edges, reset is performed(Not dependant to clock.)
			
begin
if (Reset)
Q <= 16'h0000;//Non blocking assignment used as register to update at the same time on the clock edge, using the old values before the edge.  
			//When reset is high, Q reseted to 0(cleared).  
else if (En)//else not used as cannot assign the specific value of the clc which means the condition will happen every clock edge when reset = 0. 
			//On rising edge of Clk, if enabled load D into Q. 
Q <= D;

else 

Q<= Q; //When En == 0 (low), it keeps its previous value, Q= Q. 

end

endmodule  
