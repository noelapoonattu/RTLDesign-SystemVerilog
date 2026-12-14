module UpDownCounterN #( parameter Width , MaxValue = 2**Width -1) ( 
	input wire clk, rst, UpDown,
	output logic [Width -1: 0] count);

	always_ff @(posedge clk, posedge rst)
		if (rst || (UpDown && count == MaxValue))
			count <= 0;
		else if (UpDown && count < MaxValue) 
			count <= count +1;
		else if (!UpDown && count > 0) 
			count <= count - 1;
		else if (!UpDown && count == 0) 
			count <= MaxValue;
endmodule
