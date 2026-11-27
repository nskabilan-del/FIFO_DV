class fifo_tx;
//write data
	rand bit wr_en;
	rand bit [`width-1:0]wdata;
	 bit full; 
	 bit wr_error;
//read data
	rand bit rd_en;
	bit [`width-1:0]rdata;
	bit empty;
	bit rd_error;

function void print (string str="fifo_tx");
	$display("%0t:------%0s------",$time,str);
	$display("wr_en=%0d",wr_en);
	$display("wdata=%0d",wdata);
	$display("full=%0d",full);
	$display("wr_error=%0d",wr_error);
	$display("rd_en=%0d",rd_en);
	$display("rdata=%0d",rdata);
	$display("empty=%0d",empty);
	$display("rd_error=%0d",rd_error);
endfunction

endclass
