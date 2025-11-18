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
// The implementation of the code below is used by the 3 box model which uses combinatorial logic(inputs), sequential logic(reset) and combinatorial logic(output) again. 
// Ecem Guvener 
// Last updated on November 

`timescale  1ns / 100ps 
 

module Traffic_Light ( 	output logic [4:0] lightseq,    // the 5-bit light sequence
                        input  logic       clock,       // clock that drives the fsm
                        input  logic       reset,       // reset signal 
                        input  logic       start);      // input from button
 
// declare internal variables here:
// Uses 11 states so need 4 bits to represent this design. 
// Local params are constant values that do not change during the simulation thats why we use non blocking assignmnets.  
logic [3:0] current_state, next_state; //Storing to see the current state of it. 

//Conditions:


localparam G_R = 5'b01001; 
localparam A_R = 5'b01010; 
localparam R_G = 5'b10100;
localparam RA_R = 5'b01110; 

//States:


localparam s0 = 4'd0; //State 0 
localparam s1 = 4'd1; //State 1 	
localparam s2 = 4'd2; //State 2 
localparam s3 = 4'd3; //State 3 
localparam s4 = 4'd4; //State 4 
localparam s5 = 4'd5; //State 5 
localparam s6 = 4'd6; //State 6 
localparam s7 = 4'd7; //State 7 
localparam s8 = 4'd8; //State 8 
localparam s9 = 4'd9; //State 9
localparam s10 = 4'd10; //State 10 



// implement your next state combinatorial logic block here
// This combinatorial caculates the next state by using the current state:
always_comb 
begin
case(current_state) //LINKING IT TO CURRENT STATE AFTER REGISTERS AS IT FEEDBACKS. This logic is the FSM design. 

s0: 
	if (start == 1)
		next_state = s1;
	else 
		next_state = s0;
s1:
		next_state = s2;
s2:
		next_state = s3;
s3:
		next_state = s4;
s4:
		next_state = s5;
s5:
	if (start == 1)
		next_state = s8;
	else 
		next_state = s6;
s6:
		next_state = s7;
s7:
	if (start == 1)
		next_state = s10;
	else 
		next_state = 0;
s8:
		next_state = s9;
s9:
		next_state = s10;
s10:
		next_state = s1;
endcase		
end
// implement your current state assignment, register, here
// This block updates the current state with next state. 
// Need to use asynchroise to have a reset which allows to change the next_state and current_state when we would like to reset the design. 


always_ff @ (posedge clock, posedge reset)
begin
if(reset == 1) //If reset is pressed, do following:
current_state <= s0; //Current
else
current_state <= next_state;
end	


// implement your output logic here
always_comb
begin
	case(current_state)
		0, 6, 7, 8, 9, 10: lightseq = G_R;
		1: lightseq = A_R;
		2, 3, 4: lightseq = R_G;
		5: lightseq = RA_R;
	endcase
end

endmodule
 
