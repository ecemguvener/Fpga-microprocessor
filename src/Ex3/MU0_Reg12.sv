// COMP12111 Exercise 3 - MU0_Reg12 
// Version 2024. P W Nutter
// 
// 12-bit Register implementation
//
// Implement using behavioural Verilog
//
// Comments:
// Functionality: 12-bit Register implementation using behavioural code - clock driven - Asyncronous reset which uses Reset ,Clk, En, D and Q. 
// Modifications: Behavioural code for clock and reset 
// Version Nov 2025 - Last update November 2025 

// Do not touch the following line it is required for simulation 
`timescale 1ns/100ps
 

// module definition

module MU0_Reg12 (
input  logic          Clk, 
input  logic          Reset,     
input  logic          En, 
input  logic   [11:0] D, 
output logic   [11:0] Q
);

// behavioural code - clock driven
// behavioural code - clock driven
//If Reset == 1, Q = 0
//If Reset == 0 and En == 1, Q = D 
//If Reset == 0 and En == 0 , Q = Q 

always_ff @(posedge Clk or posedge Reset)
//Asyncronous reset applied only to reset, all other operations still clocked. Meaning if reset goes from 0 to 1 anytime betwen clock edges, reset is performed(Not dependant to clock.)
begin
if (Reset)
Q <= 12'h000; //When reset is high, Q reseted to 0(cleared).  
//Non blocking assignment used as register to update at the same time on the clock edge, using the old values before the edge. 
//Looks at D, then updates Q from D's value. 
else if (En)//else not used as cannot assign the specific value of the clk which means the condition will happen every clock edge when reset = 0. 
//When En == 0 (low), it keeps its previous value 0(no assignment)
Q <= D;
else 
	Q<= Q; //When En == 0 (low), it keeps its previous value, Q= Q. 
end
endmodule 


 
