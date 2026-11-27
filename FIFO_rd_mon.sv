class fifo_rd_mon;
fifo_tx tx ,pend;
virtual fifo_rd_if vif;

task run_rd_mon();
vif=fifo_comm::rd_vif;
pend=null;
	forever begin
	@(vif.rd_mon_cb);

	if(pend!=null)begin
		pend.rdata=vif.rd_mon_cb.rdata;
		send(pend);
		pend=null;
		end

	if(vif.rd_mon_cb.rd_en==1)begin
	tx=new();
	tx.rd_en=vif.rd_mon_cb.rd_en;
	tx.empty=vif.rd_mon_cb.empty;
	tx.rd_error=vif.rd_mon_cb.rd_error;
	if(tx.empty) send(tx);
	else pend=tx; 
	end
	end
endtask
task send(fifo_tx tx);
	tx.print("FIFO_RD_MON");
	fifo_comm::rd_mon2rd_cov.put(tx);
	fifo_comm::rd_mon2rd_sbd.put(tx);
	endtask
endclass
