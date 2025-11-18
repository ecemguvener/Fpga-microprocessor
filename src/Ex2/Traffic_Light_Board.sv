// COMP12111 Exercise 2 - Sequential Design
//
// Version 2024. P W Nutter
//
// This is the Verilog module used for connecting the traffic light to the Lab board
//
// TODO
// Delacre internal buses and logics
// Add traffic light instance
// Connect traffic light to BoardI1
//
// Make sure you document your code and marks may be awarded/lost for the 
// quality of the comments given.
//
// Add your comments:
// This code below implements the code to the physical board.
// ECEM GUVENER 
// LAst updated November 2025

`timescale  1ns / 100ps 

module Traffic_Light_Board (
// FPGA external connections - do not edit
output logic         Buzzer_pin,
output logic         dac_cs_pin,
output logic         dac_load_pin,
output logic         dac_pd_pin,
output logic         dac_we_pin,
output logic [10:0]  Traffic_lights_pin,
output logic [14:0]  Segments_pin,
output logic [5:0]   Columns_pin,
output logic [3:0]   keyrow_pin,
output logic [11:0]  dac_data_pin,
output logic [1:0]   S7_leds_pin,
inout logic  [3:0]   ftdi,
input logic          Clk,
input logic          Reset,
input logic  [3:0]   Simple_buttons_pin,
input logic  [5:0]   keycol_pin
 );


// Declare any internal buses and logics here (connections)
logic [4:0] lightseq;
logic clock; //No [] required as binary needs only 1 bit for 2 states. 
logic [3:0] Simple_buttons;


// Instantiatiate Trafic_Light here , copying a module inside another module and connecting 1 & 0 
Traffic_Light top(.lightseq(lightseq), .clock(clock), .reset(Simple_buttons[2] | Simple_buttons[3]), .start(Simple_buttons[0] | Simple_buttons[1]));


// Make connections to the components on BoardV3 in the instantiation below.

BoardV3 BoardI1 ( // Board user pins
             // outputs - can be left unconnected
             .Clk_100MHz(),
             .Clk_25MHz(), 
	         .Clk_1kHz(), 
	         .Clk_1Hz(clock), //replace with clock the clock. The clock are diplayed as different frequency to  
             .Simple_buttons(Simple_buttons),	// putting the buttons to connect to the board      
             .button(),
	     // inputs - must be connected	     	     
	         .Crossing_B(6'b00_0000),
             .Crossing_A(lightseq), //The argument is the lightseq as implementing it to the board. 
	         .Buzzer(1'b0),
	         .S7_leds(lightseq), // Linking the sequence to the LEDS
	         .Digit0(15'b000_0000_0000_0000), 
	         .Digit1(15'b000_0000_0000_0000),
	         .Digit2(15'b000_0000_0000_0000), 
	         .Digit3(15'b000_0000_0000_0000),
	         .Digit4(15'b000_0000_0000_0000),
	         .Digit5(15'b000_0000_0000_0000),	     
	         .dac_we(1'b1),
	         .dac_data(12'b0000_0000_0000),
	     
	     // DO NOT EDIT BELOW THIS LINE
             // Ackie - used for MU0
	     // Ackie outputs
             .bp_mem_write_en(),
	         .bp_mem_data_write(),
	         .breakpoint_adr(),
	         .mem_addr(),
	         .mem_dout(),
	         .mem_wen(),
             .proc_clk(),
	         .proc_reset(),
	        	      
	     // Ackie inputs
	         .bp_detected(1'b1),
             .bp_mem_data_read(1'b1),
	         .proc_cc(4'b0000),
	         .mem_din(16'b0000_0000_0000_0000),
	         .proc_din(16'b0000_0000_0000_0000),
             .proc_fetch(1'b0),
             .proc_halted(1'b0),
	     
	     // External FPGA connections(pins)
	         .Clk(Clk),
	         .Reset(Reset),
	         .keycol_pin(keycol_pin),
             .keyrow_pin(keyrow_pin),
             .Simple_buttons_pin(Simple_buttons_pin),
             .S7_leds_pin(S7_leds_pin),
             .Buzzer_pin(Buzzer_pin),
             .dac_data_pin(dac_data_pin),
             .dac_cs_pin(dac_cs_pin),
             .dac_load_pin(dac_load_pin),
             .dac_pd_pin(dac_pd_pin),
             .dac_we_pin(dac_we_pin),
	         .ftdi(ftdi),
	         .Traffic_lights_pin(Traffic_lights_pin), //Physically linking to the board 
	         .Segments_pin(Segments_pin),
             .Columns_pin(Columns_pin)
);
	     
	      

endmodule
 
