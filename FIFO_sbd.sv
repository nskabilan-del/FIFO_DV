class fifo_sbd;
fifo_tx tx;
 bit [`width-1:0] q[$];
 int wr_ok, rd_ok, wr_err_ok, rd_err_ok, fail;

task run_sbd();
fork
	forever begin
	fifo_comm::wr_mon2wr_sbd.get(tx);
	check_wr(tx);
	end
	forever begin
	fifo_comm::rd_mon2rd_sbd.get(tx);
	check_rd(tx);
	end
join_none
endtask

 function void check_wr(fifo_tx t);
        if(t.full !== (q.size()==`depth)) begin
            fail++; $error("SBD WR: full flag=%0d but model has %0d entries", t.full, q.size());
        end
        if(q.size()==`depth) begin                 // model says FIFO full -> write must be rejected
            if(t.wr_error===1) wr_err_ok++;
            else begin fail++; $error("SBD WR: write to full FIFO but wr_error=0"); end
        end
        else begin
            if(t.wr_error===1) begin fail++; $error("SBD WR: unexpected wr_error"); end
            else begin q.push_back(t.wdata); wr_ok++; end
        end
    endfunction

    function void check_rd(fifo_tx t);
        bit [`width-1:0] exp;
        if(t.empty !== (q.size()==0)) begin
            fail++; $error("SBD RD: empty flag=%0d but model has %0d entries", t.empty, q.size());
        end
        if(q.size()==0) begin                      // model says empty -> read must flag error
            if(t.rd_error===1) rd_err_ok++;
            else begin fail++; $error("SBD RD: read from empty FIFO but rd_error=0"); end
        end
        else begin
            exp = q.pop_front();
            if(t.rd_error===1) begin fail++; $error("SBD RD: unexpected rd_error"); end
            else if(t.rdata !== exp) begin
                fail++; $error("SBD RD: DATA MISMATCH exp=%0h got=%0h", exp, t.rdata);
            end
            else rd_ok++;
        end
    endfunction

    function void report();
        $display("------------- SCOREBOARD -------------");
        $display("writes ok=%0d  write-on-full errors ok=%0d", wr_ok, wr_err_ok);
        $display("reads  ok=%0d  read-on-empty errors ok=%0d", rd_ok, rd_err_ok);
        $display("entries left in model=%0d  FAILS=%0d", q.size(), fail);
        if(fail==0) $display("*** TEST PASSED ***"); else $display("*** TEST FAILED ***");
    endfunction

endclass

