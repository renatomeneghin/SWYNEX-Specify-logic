module SpecificLogic (
   	//input wire clk,
    	input wire reset,
	input wire enable,

    	input wire input_a,
    	input wire input_b,

    	output reg output_y
);
    // Logic
    assign output_y = ~reset & (enable & input_a & input_b);
endmodule
