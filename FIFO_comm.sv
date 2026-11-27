class fifo_comm;
	static string wr_testname;
	static string rd_testname;
	static int N;
	static virtual fifo_wr_if wr_vif;
    static virtual fifo_rd_if rd_vif;

	//writes
	static mailbox #(fifo_tx)wr_gen2wr_bfm=new();
	static mailbox #(fifo_tx)wr_mon2wr_cov=new();
	static mailbox #(fifo_tx)wr_mon2wr_sbd=new();
	//reads
	static mailbox #(fifo_tx)rd_gen2rd_bfm=new();
	static mailbox #(fifo_tx)rd_mon2rd_cov=new();
	static mailbox #(fifo_tx)rd_mon2rd_sbd=new();
endclass
