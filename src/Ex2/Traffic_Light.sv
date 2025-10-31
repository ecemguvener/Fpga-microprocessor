// Verilog HDL for "COMP12111", "trafficlight" "functional"
//
// COMP12111 - Exercise 2 – Sequential Circuits
//
// Version 2024. P W Nutter
//
// This is the Verilog module for the traffic light junction
//
// The aim of this exercise is complete the finite state machine using the
// state transition diagram given in the laboratory notes. 
//
// DO NOT change the interface to this design or it may not be marked completely
// when submitted.
//
// Make sure you document your code and marks may be awarded/lost for the 
// quality of the comments given.
//
// Add your comments:
//
//
//

`timescale  1ns / 100ps 
 

module Traffic_Light ( 	output logic [4:0] lightseq,    // the 5-bit light sequence
                        input  logic       clock,       // clock that drives the fsm
                        input  logic       reset,       // reset signal 
                        input  logic       start);      // input from button
 
// declare internal variables here
// Uses 11 states so need 4 bits to represent this design. 
// Local params are constant values that do not change during the simulation thats why we use non blocking assignmnets.  
//conditions:
logic [3:0] current_state, next_state;

localparam G_R = 5'b01001 
localparam A_R = 5'b01010 
localparam R_G = 5'b10100
localparam RA_R = 5'b01110 

//States:
//Do i need to do this too logic [3:0] current_state, next_state;

localparam s0 = 4'd0 //State 0 
localparam s1 = 4'd1 //State 1 	
localparam s2 = 4'd2 //State 2 
localparam s0 = 4'd3 //State 3 
localparam s0 = 4'd4 //State 4 
localparam s0 = 4'd5 //State 5 
localparam s0 = 4'd6 //State 6 
localparam s0 = 4'd7 //State 7 
localparam s0 = 4'd8 //State 8 
localparam s0 = 4'd9 //State 9
localparam s0 = 4'd10 //State 10 



// implement your next state combinatorial logic block here
//This combinatorial caculates the next state by using the current state
always_comb 
	case(//I NEED TO LINK IT TO CURRENT STATE AFTER REGISTERS AS IT FEEDBACKS)
		if 

// implement your current state assignment, register, here
// This block updates the current state with next state
always_ff @ (posedge clock)

// Need to use asynchroise to have a reset 

//This is a draft:
always_ff @ (posedge clock, posedge control)
if(control == 1)
someoutput <= 1;
else
someoutput <= 0;
	


// implement your output logic here
always_comb
	case(current_state)
		0, 6, 7, 8, 9, 10:
		1:
		2, 3, 4:
		5:


endmodule
 
