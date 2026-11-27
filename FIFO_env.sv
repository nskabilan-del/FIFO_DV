class fifo_env;
fifo_wr_agent wr_agent;
fifo_rd_agent rd_agent;
fifo_sbd sbd;

task run_env();
	wr_agent=new();
	rd_agent=new();
	sbd=new();

fork
	wr_agent.wr_run_agent();
	rd_agent.rd_run_agent();
	sbd.run_sbd();
join_none
endtask

endclass

