`timescale 1ns/1ns
module tb_DualPortRamSynchr;

parameter AddrWidth = 8, AddrSize = 6;
 
    logic clk = 0, rst = 0, en = 0, wrA = 0, wrB = 0;
    logic [AddrSize-1:0] AddrA, AddrB;
    logic [AddrWidth - 1 : 0] dinA = 0, dinB = 0;
    wire  [AddrWidth-1:0] dataA, dataB;

    // DUT instantiation
    DualPortRamSynchr #(
        .AddrWidth(AddrWidth),
        .AddrSize(AddrSize)
    ) dut (
        .clk(clk),
        .rst(rst),
        .en(en),
        .wrA(wrA),
        .wrB(wrB),
        .AddrA(AddrA),
        .AddrB(AddrB),
        .dataA(dataA),
        .dataB(dataB),
        .dinA(dinA),
        .dinB(dinB)
    );

    // Clock generation
    always #2.5 clk = ~clk;

    initial begin
        $display("Starting simulation...");
        $monitor("Time=%0t | clk=%b rst=%b en=%b || wrA=%b wrB=%b || dinA=%d dinB=%d  || AddrA=%d dataA=%d AddrB=%d dataB=%d", $time, clk, rst, en, wrA, wrB, dinA, dinB, AddrA, dataA, AddrB, dataB);

        // Reset
        #10 rst = 1; AddrA = 12; 
	#5 rst = 0; en = 1; wrA = 0; AddrA = 12; //ReadA
	#5 en = 1; wrB = 0; AddrB = 12; //ReadB

	//Checking
	#7.5 rst = 1; AddrB = 17; 
	#5 rst = 0; en = 1; wrB = 0; AddrB = 17; //ReadB
	#5 en = 1; wrA = 0; AddrA = 17; //ReadA


        // Write to addressA 9
        #10 en = 1; wrA = 1; AddrA = 9; dinA = 100;

	// Write to addressB 9
        #10 en = 1; wrB = 1; AddrB = 9; dinB = 99;
	
	#5 rst = 0; en = 1; wrB = 0; AddrB = 9; //ReadB
	#5 rst = 0; en = 1; wrA = 0; AddrA = 9; //ReadA


        #20 $stop;
    end

endmodule
