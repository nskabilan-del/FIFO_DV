class fifo_wr_bfm;
	fifo_tx tx;
	virtual fifo_wr_if vif;

	task run_wr_bfm();
	vif=fifo_comm::wr_vif;
		forever begin
			fifo_comm::wr_gen2wr_bfm.get(tx);
			// add the task
			fifo_wr_driver_tx(tx);
			tx.print("wr_gen2wr_bfm_FIFO_bfm");
		end
	endtask

	task fifo_wr_driver_tx(fifo_tx tx);
		@(vif.wr_bfm_cb);
		vif.wr_bfm_cb.wr_en<=tx.wr_en;
		if(tx.wr_en==1)begin
		vif.wr_bfm_cb.wdata<=tx.wdata;
		end
		else vif.wr_bfm_cb.wdata<=0;

		@(vif.wr_bfm_cb);
		vif.wr_bfm_cb.wr_en<=0;
		vif.wr_bfm_cb.wdata<=0;

	endtask
endclass
