import Choice_VendingMc_pkg::*;

module tb_Vending_MC ();
  logic clk = 0, rst = 0;
  int Paid_Money = 0;
  Choice Option;
  int Refund_Money;


Vending_MC   dut(clk, rst, Paid_Money, Option, Refund_Money);

always #5 clk = ~ clk;

initial begin
$monitor("clk %b, rst %b, Option %s CS %s Paid_Money %d Refund_Money %d", clk, rst, Option.name, dut.CS.name, Paid_Money, Refund_Money);

#10 rst = 1;

#10 rst = 0;

#20 Option = Juice; Paid_Money = 10;

#20 Option = Icecream; Paid_Money = 20;

#20 Option = Tea; Paid_Money = 5;

#20 Option = Juice; Paid_Money = 5;

#20 Option = Idle; Paid_Money = 10;



//$monitor("OpCode %s, a %b, B %b, Out %b", op.name, A, B, out);
#100 $stop;
end


endmodule
