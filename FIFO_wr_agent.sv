class fifo_wr_agent;
fifo_wr_gen wr_gen;
fifo_wr_bfm wr_bfm;
fifo_wr_mon wr_mon;
fifo_wr_cov wr_cov;

task wr_run_agent();
	wr_gen=new();
	wr_bfm=new();
	wr_mon=new();
	wr_cov=new();

fork
	wr_gen.run_wr_gen();
	wr_bfm.run_wr_bfm();
	wr_mon.run_wr_mon();
	wr_cov.run_wr_cov();
join_none
endtask

endclass

