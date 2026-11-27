class fifo_rd_cov;
fifo_tx tx;

covergroup rd_cg;
 RD_EN: coverpoint tx.rd_en{
		bins rd_enable={1'b1};
	 }

 EMPTY:coverpoint tx.empty{
		bins empty={1'b1};
		bins not_empty={1'b0};
 }

 RD_ERROR:coverpoint tx.rd_error{
			bins error={1'b1};
			bins no_error={1'b0};
 }
 EMPTY_X_ERROR: cross EMPTY, RD_ERROR {
  illegal_bins bug         = binsof(EMPTY.not_empty) && binsof(RD_ERROR.error);
  ignore_bins  full_no_err = binsof(EMPTY.empty)     && binsof(RD_ERROR.no_error);
}
endgroup

function new();
	rd_cg=new();
endfunction

task run_rd_cov();
	forever begin
		fifo_comm::rd_mon2rd_cov.get(tx);
		rd_cg.sample();
		tx.print("fifo_rd_cov");
	end
endtask
	
endclass
