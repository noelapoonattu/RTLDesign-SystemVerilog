
module tb_Traffic_LightCounter; 

  logic clk =0 , rst = 0;
  logic [1:0] Light;


Traffic_LightCounter L1 ( clk, rst, Light);

always #5 clk = ~ clk;

initial begin

#10 rst = 1;

#20 rst = 0;

end

initial begin
$monitor("clk %b, rst %b, Light %b", clk, rst, Light);
//$monitor("OpCode %s, a %b, B %b, Out %b", op.name, A, B, out);
#400 $stop;
end


endmodule
