import FloorNum_pkg::*;

module tb_ElevatorControl;

  logic clk = 0, rst = 0;
  wire Door;
  Floor EnterFloor;

ElevatorControl EC( EnterFloor, clk, rst, Door);

always #5 clk = ~ clk;

initial begin
$monitor("clk %b, rst %b, EnterFloor %s Door %d", clk, rst, EnterFloor.name, Door);

#10 rst = 1;

#10 rst = 0;

#20 EnterFloor = FirstFloor;

#20 EnterFloor = SecondFloor;

#20 EnterFloor = GroundFloor;

#20 EnterFloor = SecondFloor;

#20 EnterFloor = GroundFloor;

#20 EnterFloor = SecondFloor;

#20 EnterFloor = FirstFloor;


//$monitor("OpCode %s, a %b, B %b, Out %b", op.name, A, B, out);
#100 $stop;
end


endmodule
