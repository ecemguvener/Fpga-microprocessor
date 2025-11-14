// COMP12111 Exercise 2 - Sequential Design Testbench
//
// Version 2024. P W Nutter
//
// This is the Verilog module for the traffic light testbench
// Tests for the traffic light should be added to this file
//
// Make sure you document your code and marks may be awarded/lost for the 
// quality of the comments given.
//
// Add your comments:

`timescale  1ns / 100ps //Clock frequency 1/100ns = 10 MHz 


module Traffic_Light_Testbench;
 
//  Internal signals have been defined for you
//  and must be used for this excercise 
//  DO NOT alter names, and ensure that your signals
//  are logicd up correctly to your design under test 

logic [4:0]  lightseq; 
logic        clock;
logic        reset;
logic        start;

// The design has been instantiated for you below:

Traffic_Light top(.clock(clock), .reset(reset), .start(start), .lightseq(lightseq));


//
// Testing of a sequential design requires you to implement
// a clock - see the advice in Blackboard on how to do this
//

// Implement your clock here
//two initial blocks and an always block that run at the same time starting at time zero!!!
// -----------------------------------------------------
initial clock = 1'b0; //Start clock at 0. Represented in binary because to represent the on and off state, 0 & 1. Initial clock runs once. 


// This block creates the clock signal. 
always //(Clock)Runs forever, waits 50ns then invert the clock 
begin
#50 //This value is for the delay in simulation, it waits 50ns before moving. Period is 50ns x 2 = 100 ns as includes high and low on edge. This how the 
clock = ~clock; // Inverting the clock for on and off states, 0 & 1 every 50ns. Such as 0ns clk =  0, 50ns clk = 1 which gives 100 full clock period. ~ is a binary not operator. 
end


// Stimulus is the set of input signals or conditions , simulating the design to see how it responses such as clock, reset, lightseq and start.   
// Set input signals here, using delays where appropriate
// #VALUE      creates a delay of VALUE ns
//a=VALUE;    sets the value of input 'a' to VALUE
//$stop;      tells the simulator to stopinitial

initial
begin
reset = 1'b1; //Rest set to 0 after 100ns to allow the design to start in a known state
start = 1'b0;
#100;
reset = 1'b0;

#100 //Delay of 100ns , its ns as initialsed above with timescale
start = 1'b0; //Start set to 0, represented in binary to highligt that it is off. 
#100 
start = 1'b1; //Start set to 1. 
#1000 //10 clock cycles, 10 states
start = 1'b0; 

#1000 //Running it for a whileto see how waves behave. 


#100 $stop; //Simulation stops to observe waves. 
end

endmodule
 
