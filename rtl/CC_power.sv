module CC_power (
	input bit			csi_clk,
	input bit			rsi_reset,
	input bit 			avs_s0_read,
	input bit 			avs_s0_write,
	input bit  [1:0]	avs_s0_address, // 0=dataa,1=datab,2=result
	input bit  [31:0]	avs_s0_writedata,
	output bit 			avs_s0_waitrequest,
	output bit [31:0] avs_s0_readdata
);
	
	bit [31:0] dataa, datab, result;
	assign avs_s0_waitrequest = 1'b0;

	always_ff @(posedge csi_clk) begin
		if (rsi_reset) begin				
			dataa <= 32'b0;
			datab <= 32'b0;
			result <= 32'b0;
		end else if (avs_s0_write) begin
			case (avs_s0_address)
					 2'b00: dataa <= avs_s0_writedata;
					 2'b01: datab <= avs_s0_writedata;
			endcase
			result <= dataa * (datab + datab);
		end
	end
		
	always_comb begin
		if (avs_s0_read)
		  case (avs_s0_address)
				2'b00: avs_s0_readdata = dataa;
				2'b01: avs_s0_readdata = datab;
				2'b10: avs_s0_readdata = result;
				default: avs_s0_readdata = 32'b0;
		  endcase
		else 
			avs_s0_readdata = '0;
	end

	endmodule

