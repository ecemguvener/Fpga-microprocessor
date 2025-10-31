// COMP12111 Exercise 1 - Combinatorial Design Testbench
//
// Version 2024. P W Nutter
//
// To do:
// - Declare internal buses and wires
// - Add display decoder instance
// - Produce test stimulus
//
// Make sure you document your code and marks may be awarded/lost for the 
// quality of the comments given. Please document in the header the changes 
// made, when and by whom.
//
// Comments:
//


`timescale  1ns / 100ps 

module Display_Decoder_Testbench;

// declare any internal signals

logic [14:0] output_value;
logic [3:0] input_value;
logic[3:0] input_code;

// create instance of Display_Decoder
 
Display_Decoder top(
	.input_code(input_value), 
	.segment_pattern(output_value)
);


/* Comment block

#VALUE      creates a delay of VALUE ps
a=VALUE;    sets the value of input 'a' to VALUE
$stop;      tells the simulator to stop

*/

// test stimulus

initial
begin
#100 input_value = 4'h0;  //I MADE A MISTAKE HERE BY NAMING. IT SHOULD HAVE BEEN input_value and not input_code


// Enter you stimulus below this line
// Make sure you test all input combinations with a delay
// -------------------------------------------------------
#100 input_value=4'h1;
#100 input_value=4'h2;
#100 input_value=4'h3;
#100 input_value=4'h4;
#100 input_value=4'h5;
#100 input_value=4'h6;
#100 input_value=4'h7;
#100 input_value=4'h8;
#100 input_value=4'h9;
#100 input_value=4'hA;
#100 input_value=4'hB;
#100 input_value=4'hC;
#100 input_value=4'hD;
#100 input_value=4'hE;
#100 input_value=4'hF;

//Above tests link to these number which got declared in display decoder. However the below code only covers until 0-9 to the 9-15 above code will be set as default. 
//case(input_code)
			//4'b0000: segment_pattern = 15'b000_1100_0011_1111;
			//4'b0001: segment_pattern = 15'b000_0100_0000_0110;
			//4'b0010: segment_pattern = 15'b000_0000_1101_1011;
			//4'b0011: segment_pattern = 15'b000_0000_1100_1111;
			//4'b0100: segment_pattern = 15'b000_0000_1110_0110;
			//4'b0101: segment_pattern = 15'b000_0000_1110_1101;
			//4'b0110: segment_pattern = 15'b000_0000_1111_1101;
			//4'b0111: segment_pattern = 15'b001_0100_0000_0001;
			//4'b1000: segment_pattern = 15'b000_0000_1111_1111;
			//4'b1001: segment_pattern = 15'b000_0000_1110_1111;
			//default: segment_pattern = 15'b000_0000_0000_0000;
		//endcase
// -------------------------------------------------------
// Please make sure your stimulus is above this line

#100 $stop;
end


endmodule
 
