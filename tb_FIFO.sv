`timescale 1ns/1ns
module tb_FIFO_Sync;

parameter AddrSize = 4, RamDepth = 2**AddrSize -1;
 
    logic clk = 0, rst = 0, wr = 0, rd = 0;
    logic [AddrSize - 1 : 0] buf_in;
    wire [AddrSize - 1 : 0] buf_out;
    wire [$clog2(RamDepth+1) - 1 : 0] fifo_counter;
    wire buf_full, buf_empty;

    // DUT instantiation
    FIFO_Sync #(AddrSize, RamDepth) dut ( clk, rst, wr, rd, buf_in, buf_out, fifo_counter, buf_full, buf_empty);

    // Clock generation
    always #2.5 clk = ~clk;

    initial begin
        $display("Starting simulation...");
        $monitor("Time=%0t | clk=%b rst=%b || wr=%b rd=%b || buf_in=%d buf_out=%d  || fifo_counter=%d buf_full=%d buf_empty=%d", $time, clk, rst, wr, rd, buf_in, buf_out, fifo_counter, buf_full, buf_empty);

        
        #10 rst = 1;  // Reset
	#5 rst = 0; wr = 1; 
	#5 buf_in = 12; //Write
	#5 buf_in = 18; //Write
	#5;
	#5 buf_in = 20; //Write
	#5 buf_in = 22; //Write
	#5 buf_in = 24; //Write
	#5 buf_in = 25; //Write
	#5 buf_in = 28; //Write
	#5 buf_in = 30; //Write
	#5 buf_in = 9; //Write
	#5 buf_in = 19; //Write
	#5 wr = 0;
	#5 rd = 1; //Read
	#5 rd = 1; //Read
	#5 rd = 1; //Read
	#5 rd = 1; //Read

        #10 rst = 1;  // Reset
	
	#15 rst = 0; rd = 1; //Read
	#5 wr = 1; 
	#5 rd = 0; 
	for (integer i =0; i<80; i=i+1) begin
		#5 buf_in = 20+i; //Write
	end
	#5 wr = 0;
	#5 rd = 1;
	for (integer i =0; i<80; i=i+1) begin
		#5 rd = 1; //Read
	end 


        #20 $stop;
    end

endmodule
