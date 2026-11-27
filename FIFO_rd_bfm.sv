class fifo_rd_bfm;
	fifo_tx tx;
	virtual fifo_rd_if vif;

	task run_rd_bfm();
	vif=fifo_comm::rd_vif;
		forever begin
			if(fifo_comm::rd_gen2rd_bfm.try_get(tx)) begin
			fifo_rd_driver_tx(tx);
			tx.print("rd_gen2rd_bfm_FIFO_bfm");
			end
			else begin
				@(vif.rd_bfm_cb);
				vif.rd_bfm_cb.rd_en<=0;

			end
		end
	endtask

	task fifo_rd_driver_tx(fifo_tx tx);
		@(vif.rd_bfm_cb);
		vif.rd_bfm_cb.rd_en<=tx.rd_en;
	endtask
endclass

