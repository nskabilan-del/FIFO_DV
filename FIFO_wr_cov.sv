class fifo_wr_cov;
fifo_tx tx;

covergroup wr_cg;
 WR_EN: coverpoint tx.wr_en{
		bins wr_enable={1'b1};
	 }

 FULL:coverpoint tx.full{
		bins full={1'b1};
		bins not_full={1'b0};
 }

 WR_ERROR:coverpoint tx.wr_error{
			bins error={1'b1};
			bins no_error={1'b0};
 }
FULL_X_ERROR: cross FULL, WR_ERROR {
  illegal_bins bug         = binsof(FULL.not_full) && binsof(WR_ERROR.error);
  ignore_bins  full_no_err = binsof(FULL.full)     && binsof(WR_ERROR.no_error);
}
endgroup

function new();
	wr_cg=new();
endfunction

task run_wr_cov();
	forever begin
		fifo_comm::wr_mon2wr_cov.get(tx);
		wr_cg.sample();
		tx.print("fifo_wr_cov");
	end
endtask
	
endclass
