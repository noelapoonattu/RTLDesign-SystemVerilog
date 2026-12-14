`timescale 1ns/1ns
module tb_GrayCounterNBit;

parameter Width = 7;

logic clk, rst;
wire [Width -1: 0] gray_count;

GrayCounterNBit #(Width) fa( clk, rst, gray_count);

always #5 clk = ~clk;

initial
begin

clk = 1'b0;
rst = 1'b0;

#40;
rst = 1'b1;

#7;
rst = 1'b0;

#40;
rst = 1'b1;

#60;
rst = 1'b0;

#350 $stop;
end

initial
$monitor("clk %d, rst %d, Count %b", clk, rst, gray_count);
endmodule
