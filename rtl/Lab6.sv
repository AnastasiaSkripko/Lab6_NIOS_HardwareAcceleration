module Lab6 (
	input  bit		  clk,
	input  bit 		  pbb,
	input  bit [4:0] dataa,
	input  bit [4:0] datab,
	output bit [9:0] led
);

	Lab6_nios u0 (
		.clk_clk       (clk),      // clk.clk
		.dataa_export  (dataa),  	// dataa.export
		.datab_export  (datab),  	// datab.export
		.led_export    (led),    	// led.export
		.reset_reset_n (pbb)  		// reset.reset_n
	);

endmodule 

