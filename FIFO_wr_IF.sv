interface fifo_wr_if(input bit clk,rst);
	//write data
	 bit wr_en;
	 bit [`width-1:0]wdata;
	 bit full; 
	 bit wr_error;

	 clocking wr_bfm_cb@(posedge clk);
	 	default input #0 output #1;
		input full,wr_error;
		output wr_en,wdata;
	endclocking

	clocking wr_mon_cb@(posedge clk);
		default input #1;
		input full,wr_error,wr_en,wdata;
	endclocking

endinterface
