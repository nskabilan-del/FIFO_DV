class fifo_wr_gen;
fifo_tx tx,temp,txQ[$];

task run_wr_gen();
	case(fifo_comm::wr_testname)
		"1wr":begin
			tx=new();
			assert(tx.randomize() with{tx.wr_en==1;tx.rd_en==0;});
			tx.print("1WR");
			temp=new tx;
			fifo_comm::wr_gen2wr_bfm.put(temp);
		end
		"Nwr":begin
			tx=new();
			repeat(fifo_comm::N)begin
			assert(tx.randomize() with{tx.wr_en==1;tx.rd_en==0;});
			tx.print("NWR");
			temp=new tx;
			txQ.push_back(temp);
			fifo_comm::wr_gen2wr_bfm.put(temp);
			end
		end
		"FULL":begin
			tx=new();
			repeat(`depth+5)begin
			assert(tx.randomize() with{tx.wr_en==1;tx.rd_en==0;});
			tx.print("FULL");
			temp=new tx;
			txQ.push_back(temp);
			fifo_comm::wr_gen2wr_bfm.put(temp);
			end
		end
		"WR_DISABLE":begin
			tx=new();
			repeat(1)begin
			assert(tx.randomize() with{tx.wr_en==0;tx.rd_en==0;tx.wdata==0;});
			tx.print("WR_DISABLE");
			temp=new tx;
			txQ.push_back(temp);
			fifo_comm::wr_gen2wr_bfm.put(temp);
			end
		end
		"WR_EX_DEPTH":begin
			tx=new();
			repeat(`depth)begin
			assert(tx.randomize() with{tx.wr_en==1;tx.rd_en==0;});
			tx.print("WR_EX_DEPTH");
			temp=new tx;
			txQ.push_back(temp);
			fifo_comm::wr_gen2wr_bfm.put(temp);
			end
		end
		default: $error("fifo_wr_gen: unknown wr_testname %s", fifo_comm::wr_testname);
		endcase

endtask
endclass
