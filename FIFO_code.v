`define width 8
`define depth 32
`define ptr_w 5
module fifo_code(clk,rst,
				wdata,wr_en,full,wr_error,
				rdata,rd_en,empty,rd_error);
input clk,rst;
input [`width-1:0]wdata;
output reg [`width-1:0]rdata;
input wr_en;
output reg full; 
output reg wr_error;
input rd_en;
output reg empty;
output reg rd_error;

//internal signal
reg [`ptr_w-1:0]wr_ptr;
reg [`ptr_w-1:0]rd_ptr;

reg wr_toggle_f; 
reg rd_toggle_f;

reg [`width-1:0]mem[`depth-1:0];
integer i;

assign wr_error=wr_en && full;
assign rd_error=rd_en && empty;

assign full=(wr_ptr==rd_ptr) && (wr_toggle_f !=rd_toggle_f);

assign empty=(wr_ptr==rd_ptr) && (wr_toggle_f ==rd_toggle_f);
always @(posedge clk)begin
	if(rst==1)begin
		wr_ptr<=0;
		rd_ptr<=0;
		wr_toggle_f<=0;
		rd_toggle_f<=0;
		rdata<=0;
		for(i=0;i<`depth;i=i+1)begin
			mem[i]<=0;
		end
	end
	else begin
	//writing to the FIFO
		if(wr_en==1 && full==0)begin
				mem[wr_ptr]<=wdata;
		if(wr_ptr==`depth-1)begin
		 	wr_ptr      <= 0;
			wr_toggle_f<=~wr_toggle_f;
		end
		else wr_ptr<=wr_ptr+1;
		end
		
	//reading to the FIFO
		if(rd_en==1 && empty==0)begin
			rdata<=mem[rd_ptr];
		if(rd_ptr==`depth-1)begin
			rd_ptr      <= 0;
			rd_toggle_f<=~rd_toggle_f;
		end
		else rd_ptr<=rd_ptr+1;
	end

end
end
endmodule

