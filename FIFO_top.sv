module fifo_top;
fifo_env env;
	reg clk, rst;

	fifo_wr_if wif(clk, rst);
	fifo_rd_if rif(clk, rst);

	fifo_code dut(.clk(clk),           .rst(rst),
	              .wdata(wif.wdata),   .wr_en(wif.wr_en),
	              .full(wif.full),     .wr_error(wif.wr_error),
	              .rdata(rif.rdata),   .rd_en(rif.rd_en),
	              .empty(rif.empty),   .rd_error(rif.rd_error));



	always #5 clk = ~clk;

	initial begin
		clk = 0;
		rst = 1;
		repeat(2) @(posedge clk);
		#1;
		rst = 0;
	//	if(!$value$plusargs("wr_testname=%s", fifo_comm::wr_testname)) fifo_comm::wr_testname = "";
	//	if(!$value$plusargs("rd_testname=%s", fifo_comm::rd_testname)) fifo_comm::rd_testname = "";
	//	if(!$value$plusargs("N=%d",           fifo_comm::N))           fifo_comm::N = 1;
		$value$plusargs("wr_testname=%s", fifo_comm::wr_testname);
		$value$plusargs("rd_testname=%s", fifo_comm::rd_testname);
		$value$plusargs("N=%d",           fifo_comm::N);

		fifo_comm::wr_vif = wif;
		fifo_comm::rd_vif = rif;
env=new();
env.run_env();
#25000;
env.sbd.report();
$finish;
end
//initial begin
//#25000;
//$finish;
//	end
endmodule

