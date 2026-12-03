module fifo_assert (clk,rst,wr_en,rd_en,wdata,rdata,full,empty,wr_error,rd_error);

input clk,rst;
input [`width-1:0] wdata,rdata;
input wr_en,full,wr_error,rd_en,empty,rd_error;

// after reset: empty, not full, no errors
property reset;
	@(posedge clk) (rst==1) |=> (full==0 && empty==1 && wr_error==0 && rd_error==0);
endproperty
RESET: assert property(reset);

// write when full must flag an error
property no_wr_full;
	@(posedge clk) disable iff(rst) (wr_en && full) |-> wr_error;
endproperty
NO_WR_FULL: assert property(no_wr_full);

// read when empty must flag an error
property no_rd_empty;
	@(posedge clk) disable iff(rst) (rd_en && empty) |-> rd_error;
endproperty
NO_RD_EMPTY: assert property(no_rd_empty);

// full and empty never high together
property hfull_no_hempty;
	@(posedge clk) disable iff(rst) !(full && empty);
endproperty
HFULL_NO_HEMPTY: assert property(hfull_no_hempty);

// first cycle after reset release: empty and not full
property empty_nfull;
	@(posedge clk) $fell(rst) |-> (empty && !full);
endproperty
EMPTY_NFULL: assert property(empty_nfull);

endmodule
