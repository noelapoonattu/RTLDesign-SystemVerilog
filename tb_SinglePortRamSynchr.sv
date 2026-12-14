module tb_SinglePortRamSynchr;

parameter AddrWidth = 8, AddrSize = 6;
 
    logic clk = 0, rst = 0, en = 0, wr = 0;
    logic [AddrSize-1:0] Addr;
    wire  [AddrWidth-1:0] data;

    logic [AddrWidth-1:0] data_driver;
    logic                 data_drive_en;

    // Tri-state control
    assign data = (data_drive_en) ? data_driver : 'bz;

    // DUT instantiation
    SinglePortRamSynchr #(
        .AddrWidth(AddrWidth),
        .AddrSize(AddrSize)
    ) dut (
        .clk(clk),
        .rst(rst),
        .en(en),
        .wr(wr),
        .Addr(Addr),
        .data(data)
    );

    // Clock generation
    always #2.5 clk = ~clk;

    initial begin
        $display("Starting simulation...");
        $monitor("Time=%0t | clk=%b rst=%b en=%b wr=%b Addr=%d data=%d", $time, clk, rst, en, wr, Addr, data);

        // Reset
        #10 rst = 1; Addr = 12; 
	#5 rst = 0; en = 1; wr = 0; Addr = 12; //Read

	//Checking
	#7.5 rst = 1; Addr = 17; 
	#5 rst = 0; en = 1; wr = 0; Addr = 12; //Read

        #10 rst = 0;

        // Write to address 12
        #10 en = 1; wr = 1; Addr = 12; data_driver = 14; data_drive_en = 1;
	
	//
        #10 en = 0; wr = 1; Addr = 12; 
	#5 en = 1;

        // Stop driving data
        #10 wr = 0; data_drive_en = 0;

        // Read from address 12
        #10 Addr = 12;

        // Write to address 18
        #10 wr = 1; Addr = 18; data_driver = 17; data_drive_en = 1;

        // Stop driving data
        #10 wr = 0; data_drive_en = 0;

        // Read from address 18
        #10 Addr = 18;

	#10 en = 0; wr = 1; Addr = 12; 

        // Stop driving data
        #10 wr = 0; data_drive_en = 0;

        // Read from address 12
        #10 Addr = 12;

        // Write to address 18
        #10 wr = 1; Addr = 23; data_driver = 17; data_drive_en = 1;

        // Stop driving data
        #10 wr = 0; data_drive_en = 0;

        // Read from address 18
        #10 Addr = 23;

        #20 $stop;
    end

endmodule
