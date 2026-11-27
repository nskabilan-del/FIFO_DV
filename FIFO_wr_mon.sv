class fifo_wr_mon;
fifo_tx tx;
virtual fifo_wr_if vif;

task run_wr_mon();
vif=fifo_comm::wr_vif;

	forever begin
	@(vif.wr_mon_cb);
	if(vif.wr_mon_cb.wr_en==1)begin
	tx=new();
	tx.wr_en=vif.wr_mon_cb.wr_en;
	tx.wdata=vif.wr_mon_cb.wdata;
	tx.full=vif.wr_mon_cb.full;
	tx.wr_error=vif.wr_mon_cb.wr_error;
	
	tx.print("FIFO_WR_MON");
	fifo_comm::wr_mon2wr_cov.put(tx);
	fifo_comm::wr_mon2wr_sbd.put(tx);
	end

	end
endtask
endclass
