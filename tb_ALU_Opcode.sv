
import Opcode_pkg::*;

module tb_ALU_Opcode; 

  logic [7:0] A, B;
  logic [8:0] out;

 OpCode op;

ALU_Opcode opcode ( A, B, op, out);

initial begin
A = 10;
B = 3;
	forever begin
		$display(" %s = %d", op.name, op.num());
		#2;
		if( op == op.last())
			break;
		op = op.next();

	end
end

initial begin
$monitor("OpCode %s, a %d, B %d, Out %d", op.name, A, B, out);
//$monitor("OpCode %s, a %b, B %b, Out %b", op.name, A, B, out);
//#200 $stop;
end

endmodule
