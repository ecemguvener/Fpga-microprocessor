// COMP12111 Exercise 3 - MU0_Mux12 Testbench
// Version 2024. P W Nutter
//
// Testbench for the 2-to-1 12-bit MUX
// DUT is instantiated for you.
// Need to complete the test stimulus.
//
// Comments:
// Functionality: This is for testing ~ Testbench for the 2-to-1 12-bit MUX. This is where the testing for 2-to-1 12-bit MUX implementation getting tested to see if the output Q changes with various different S, A and B values. 
// Modifications: Added various different testing for different combinations of A, B and the control signal S. 
// Version Nov 2025 / Last updated November 2025 by Ecem Guvener.

// Do not touch the following lines as they required for simulation 
`timescale  1ns / 100ps 

module MU0_Mux12_Testbench();

//  Internal signals have been defined for you and must be used for this excercise 
//  DO NOT alter the names of these signals 

logic   [11:0] A, B;
logic          S; 
logic   [11:0] Q; 


// The design has been instantiated for you below:

MU0_Mux12 top(.A(A), .B(B), .S(S), .Q(Q) );


/* Comment block

#VALUE      creates a delay of VALUE ps
a=VALUE;    sets the value of input 'a' to VALUE
$stop;      tells the simulator to stop

*/

initial
begin
// Enter you stimulus below this line
// ------------------------------------------------------
// Testing all combinations for the inputs A, B and the control signal S. 

// 3 values for control signal, 2 for each signal. 
    A = 12'hxxx; // Unknown mode
    B = 12'hxxx; 
    S = 1'bx;
//Q is expected to X 

#100 //100 ns
 	A = 12'haaa;  
    B = 12'hbbb; 
    S = 1'b0;
    // Expect Q = A

#100 //100 ns
 	A = 12'haaa;  
    B = 12'hbbb; 
    S = 1'b1;
    // Expect Q = B

#100 //100 ns
 	A = 12'hxxx; 
    B = 12'hbbb; 
    S = 1'b1;
    // Expect Q = B

#100 //100 ns
 	A = 12'hxxx;  
    B = 12'hbbb; 
    S = 1'b0;
    // Expect Q = A
// -------------------------------------------------------
// Please make sure your stimulus is above this line

#100 $stop;
end


endmodule
 
