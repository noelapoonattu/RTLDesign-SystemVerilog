`timescale 1ns/1ns
module tb_UpDownCounterNBit;

parameter Width = 4;
parameter MaxValue = 2**Width -1;

logic clk, rst, UpDown;
wire [Width -1: 0] count;

UpDownCounterN #(Width, MaxValue) fa( clk, rst, UpDown, count);

always #5 clk = ~clk;

initial
begin

clk = 1'b0;
rst = 1'b0;

#40;
rst = 1'b1;
UpDown = 1'b1;

#7;
rst = 1'b0;

#16 UpDown = 1'b1;

#200 UpDown = 1'b0;

#200 UpDown = 1'b1;

#200 UpDown = 1'b0;

#200 $stop;
end

initial
$monitor("clk %d, rst %d, UpDown %d, Count %d", clk, rst, UpDown, count);
endmodule
