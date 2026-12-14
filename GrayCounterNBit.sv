module GrayCounterNBit #(
  parameter Width = 8
) (
  input  logic             clk, rst,
  output logic [Width-1:0] gray_count
);
  logic [Width-1:0] binary_count;

  	always_ff @(posedge clk, posedge rst) 
	if (rst) 
		binary_count <= 0;
	else 
		binary_count <= binary_count +1;
    
	always_comb begin
		gray_count[Width-1:0] = binary_count[Width-1:0];

		for (integer i = 0; i < Width-1; i=i+1) 
			gray_count[i] = binary_count[i+1] ^ binary_count[i];
	end
endmodule
