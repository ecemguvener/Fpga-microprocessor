// COMP12111 Exercise 3 - MU0_Reg16 Testbench
// Version 2024. P W Nutter
//
// Testbench for the 16-bit Register
// DUT is instantiated for you.
// Need to complete the test stimulus.
//
// Comments:
// Functionality: This is for testing ~ Testbench for the 16 bit register. It is to see if how the output Q changes with various different inputs D, Reset, En. 
// Modifications: Added various different testing for different combinations of inputs D, Reset, En and ouput Q. 
// Version Nov 2025 / Last updated November 2025 by Ecem Guvener.

// Do not touch the following lines as they required for simulation 
`timescale  1ns / 100ps 

module MU0_Reg16_Testbench();

//  Internal signals have been defined for you
//  and must be used for this excercise 
//  DO NOT alter the names of these signals 

logic   [15:0] D;
logic          Clk;
logic          Reset;
logic          En; 
logic   [15:0] Q;


// The design has been instantiated for you below:

MU0_Reg16 top(.D(D), .Clk(Clk), .Reset(Reset), .En(En), .Q(Q) ); //Initialise the inputs in the test and Q automatically updates as the result.


/* Comment block

#VALUE      creates a delay of VALUE ps
a=VALUE;    sets the value of input 'a' to VALUE
$stop;      tells the simulator to stop

*/

// Clk setup
initial Clk = 1'b0; 
always //Always do below code forever:
begin
#50 // 50 ns 
Clk = ~ Clk; //Inverting the clock 
end
//Total period is 100 ns as 50 for -ve Clk and +ve Clk. 


initial
begin
// Enter you stimulus below this line
// -------------------------------------------------------
// Testing all combinations for the inputs D, Reset, En and ouput Q. 
//If Reset == 1, Q = 0
//If Reset == 0 and En == 1, Q = D 
//If Reset == 0 and En == 0 , Q = Q

#100
    D = 16'haaa;
	Reset = 1'b1;
  	En = 1'b1;
//Q is expected to be 0. 

#100
    D = 16'haaa;
	Reset = 1'b0;
  	En = 1'b1;
//Q expected to be D = 16'haaa

#100
    D = 16'haaa;
	Reset = 1'b1;
  	En = 1'b0;
//Q expected to be 0 

#100
    D = 16'haaa;
	Reset = 1'b0;
  	En = 1'b0;
//Expecting Q to be Q. So , Q = 0.     

#100
    D = 16'haaa;
	Reset = 1'b1;
  	En = 1'b1;
//Expecting Q to reset to 0. 


// -------------------------------------------------------
// Please make sure your stimulus is above this line

#100 $stop;
end


endmodule
 
