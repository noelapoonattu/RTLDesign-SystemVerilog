module SinglePortRamSynchr #( parameter AddrWidth = 8, AddrSize = 6)
(	input clk, rst, en, wr,
	input [AddrSize - 1 : 0] Addr,
	inout logic [AddrWidth - 1 : 0] data
);

logic [AddrWidth - 1 : 0] mem [2**AddrSize - 1 : 0];

logic [AddrWidth-1:0] data_out;
logic                 data_oe;

    // Tri-state buffer for inout data port
assign data = (data_oe) ? data_out : 'bz;

    // Output enable control
always_comb begin
        data_oe = (en && !wr);
end

    // Read logic
always_comb begin
    if (en && !wr)
            data_out = mem[Addr];
    else
            data_out = '0;
end

    // Synchronous write logic with reset
always_ff @(posedge clk or posedge rst) begin
    if (rst)
            mem[Addr] <= '0; // Optional: clear current address
    else if (en && wr)
            mem[Addr] <= data;
end

endmodule
