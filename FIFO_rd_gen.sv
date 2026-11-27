class fifo_rd_gen;
fifo_tx tx,temp,txQ[$];


task run_rd_gen();
#(`depth * 20 + 100);
	case(fifo_comm::rd_testname)
		"1rd":begin
			tx=new();
			assert(tx.randomize() with{tx.wr_en==0;tx.rd_en==1;});
			tx.print("1RD");
			temp=new tx;
			fifo_comm::rd_gen2rd_bfm.put(temp);
		end
		"Nrd":begin
			tx=new();
			repeat(fifo_comm::N)begin
			assert(tx.randomize() with{tx.wr_en==0;tx.rd_en==1;});
			tx.print("NRD");
			temp=new tx;
			txQ.push_back(temp);
			fifo_comm::rd_gen2rd_bfm.put(temp);
			end
		end
		"EMPTY":begin
			tx=new();
			repeat(`depth+5)begin
			assert(tx.randomize() with{tx.wr_en==0;tx.rd_en==1;});
			tx.print("EMPTY");
			temp=new tx;
			txQ.push_back(temp);
			fifo_comm::rd_gen2rd_bfm.put(temp);
			end
		end
		"RD_DISABLE":begin
			tx=new();
			repeat(5)begin
			assert(tx.randomize() with{tx.wr_en==0;tx.rd_en==0;});
			tx.print("RD_DISABLE");
			temp=new tx;
			txQ.push_back(temp);
			fifo_comm::rd_gen2rd_bfm.put(temp);
			end
		end
		"RD_EX_DEPTH":begin
			tx=new();
			repeat(`depth)begin
			assert(tx.randomize() with{tx.wr_en==0;tx.rd_en==1;});
			tx.print("RD_EX_DEPTH");
			temp=new tx;
			txQ.push_back(temp);
			fifo_comm::rd_gen2rd_bfm.put(temp);
			end
		end
		"NONE": ;
		default: $error("fifo_rd_gen: unknown rd_testname %s", fifo_comm::rd_testname);
		endcase

endtask


/*task send(bit en);
tx=new();
	assert(tx.randomize()with {rd_en==local ::en;});
	temp=new(tx);
	txQ.push_back(temp);
	fifo_comm::rd_gen2rd_bfm.put(temp);
endtask

task run_rd_gen();
case(fifo_comm::rd_testname)
        "1rd": begin 
		send(1); 
		tx.print("1RD");
		end

        "Nrd":begin
		repeat(fifo_comm::N) begin
		send(1); 
		tx.print("NRD");
		end
		end

        "EMPTY":begin 
		repeat(`depth+1)begin
		send(1); 
		tx.print("EMPTY"); 
		end
		end

        "RD_DISABLE":begin
		repeat(5)begin 
		send(0); 
		tx.print("RD_DISABLE");
		end
		end

        "EX_DEPTH":begin
		repeat(`depth)begin 
		send(1); 
		tx.print("EX_DEPTH"); 
		end
		end

        default: $error("fifo_rd_gen: unknown rd_testname %s", fifo_comm::rd_testname);
    endcase



endtask*/
endclass
