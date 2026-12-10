module FIFO_Sync #( parameter AddrSize = 6, RamDepth = 2**AddrSize -1)
(	input clk, rst, wr, rd,
	input [AddrSize - 1 : 0] buf_in = 0, 
	output logic [AddrSize - 1 : 0] buf_out,
	output logic [$clog2(RamDepth+1) - 1 : 0] fifo_counter = 0,
	output wire buf_full, buf_empty
);

logic [AddrSize - 1 : 0] buf_mem [2**AddrSize - 1 : 0];
logic [$clog2(RamDepth+1) - 1 : 0] wr_ptr, rd_ptr;


assign	buf_empty = (fifo_counter == 0);
assign	buf_full = (fifo_counter == RamDepth);


always_ff @(posedge clk or posedge rst) begin
	if (rst) 
	begin
		buf_out <= 0;
		wr_ptr <= 0; rd_ptr <= 0;
	end 
	else 
	begin
	    if (!buf_full && wr) 
	    begin
		if (!wr_ptr)
			wr_ptr <= fifo_counter + 1; 
		else 
		begin
			wr_ptr <= wr_ptr + 1;
			buf_mem[wr_ptr] <= buf_in;
		   	if (RamDepth == fifo_counter + 1)
				fifo_counter <= 0;
		   	else
				fifo_counter <= fifo_counter + 1; 
		end
	    end 
	       if (!buf_empty && rd) 
	       begin
			rd_ptr <= rd_ptr +1;
			buf_out <= buf_mem[rd_ptr];
		   	if (0 == fifo_counter - 1)
				fifo_counter <= RamDepth;
		   	else
				fifo_counter <= fifo_counter - 1; 
	       end
	end
end

endmodule
