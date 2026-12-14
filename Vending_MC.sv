

import Choice_VendingMc_pkg::*;

module Vending_MC (
  input  wire clk, rst,
  input  int Paid_Money,
  input  Choice Option,
  output int Refund_Money
);

  State CS, NS;

  // FSM state transition
  always_ff @(posedge clk or posedge rst) begin
    if (rst)
      CS <= IdleState;
    else
      CS <= NS;
  end

  
  function automatic int getCost(Choice option);
  	foreach (VMC[i]) begin
          if (VMC[i].ch == option)
            	return VMC[i].Coins;
        end
  	return -1; // Invalid option
  endfunction


  // FSM logic
  
  always_comb begin
  	automatic int cost = getCost(Option);
  	Refund_Money = 0;
  	NS = IdleState;

  	if (cost >= 0) begin
    	   if (Paid_Money >= cost) begin
      		Refund_Money = Paid_Money - cost;
      		NS = Dispense;
           end else begin
      		Refund_Money = Paid_Money;
      		NS = Reject;
    	   end
  	end else begin
    	    Refund_Money = Paid_Money;
    	    NS = Reject;
  	end
  end


endmodule


