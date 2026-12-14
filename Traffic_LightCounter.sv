
import Signal_pkg::*;

module Traffic_LightCounter (
  input  wire clk, rst,
  output logic [1:0] Light
);

  SignalLight PS, NS;
  logic [3:0] counter;

  always_ff @(posedge clk or posedge rst) begin
    if (rst) begin
      PS.Light <= "Red";
      counter <= 0;
    end else begin
      if ((PS.Light == "Red" && counter == 4) ||
          (PS.Light == "Green" && counter == 14) ||
          (PS.Light == "Yellow" && counter == 9)) begin
        PS.Light <= NS.Light;
        counter <= 0;
      end else begin
        counter <= counter + 1;
      end
    end
  end

  always_comb begin
    case (PS.Light)
      "Red":    NS.Light = "Yellow";
      "Yellow": NS.Light = "Green";
      "Green":  NS.Light = "Red";
      default:  NS.Light = "Red";
    endcase
  end


endmodule
