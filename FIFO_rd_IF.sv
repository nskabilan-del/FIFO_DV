interface fifo_rd_if(input bit clk,rst);
	//r data
	 bit rd_en;
	 bit [`width-1:0]rdata;
	 bit empty; 
	 bit rd_error;

	 clocking rd_bfm_cb@(posedge clk);
	 	default input #0 output #1;
		output rd_en;
		input rd_error,empty,rdata;
	endclocking

	clocking rd_mon_cb@(posedge clk);
		default input #1;
		input empty,rd_error,rd_en,rdata;
	endclocking

endinterface
