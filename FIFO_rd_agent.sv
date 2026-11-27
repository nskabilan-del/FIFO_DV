class fifo_rd_agent;
fifo_rd_gen rd_gen;
fifo_rd_bfm rd_bfm;
fifo_rd_mon rd_mon;
fifo_rd_cov rd_cov;

task rd_run_agent();
	rd_gen=new();
	rd_bfm=new();
	rd_mon=new();
	rd_cov=new();

fork
	rd_gen.run_rd_gen();
	rd_bfm.run_rd_bfm();
	rd_mon.run_rd_mon();
	rd_cov.run_rd_cov();
join_none
endtask

endclass


