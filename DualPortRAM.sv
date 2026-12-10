module DualPortRamSynchr #( parameter AddrWidth = 8, AddrSize = 6)
(	input clk, rst, en, wrA, wrB,
	input [AddrSize - 1 : 0] AddrA, AddrB,
	input logic [AddrWidth - 1 : 0] dinA, dinB,
	output logic [AddrWidth - 1 : 0] dataA, dataB
);

logic [AddrWidth - 1 : 0] mem [2**AddrSize - 1 : 0];


    // Read logic
always_ff @(posedge clk) begin
    if (en && !wrA)
            dataA <= mem[AddrA];
    if (en && !wrB)
            dataB <= mem[AddrB];
end

    // Synchronous write logic with reset
always_ff @(posedge clk or posedge rst) begin
    if (rst) begin
            mem[AddrA] <= '0; // Optional: clear current address
	    mem[AddrB] <= '0; // Optional: clear current address
	end
    else begin
	if (en && wrA)
            mem[AddrA] <= dinA;
	if (en && wrB)
            mem[AddrB] <= dinB;
    end
end

endmodule
