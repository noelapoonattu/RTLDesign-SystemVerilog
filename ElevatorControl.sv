import FloorNum_pkg::*;

module ElevatorControl (
	input Floor EnterFloor,
	input clk, rst,
	output logic Door
);

Floor CF, NF;

always_ff @(posedge clk or posedge rst) begin
    if(rst)
	CF <= GroundFloor;
    else 
	CF <= NF;
end

always_comb begin
   case (CF)
	GroundFloor:	begin 
			if(EnterFloor == FirstFloor) begin
			   NF = FirstFloor;
			   Door = 1;
			end else if (EnterFloor == SecondFloor) begin
			   NF = FirstFloor;
			   Door = 0;
			end else begin
			   NF = GroundFloor;
			   Door = 1;
			end
			end

	FirstFloor:	begin 
			if(EnterFloor == GroundFloor) begin
			   NF = GroundFloor;
			   Door = 1;
			end else if (EnterFloor == SecondFloor) begin
			   NF = SecondFloor;
			   Door = 1;
			end else begin
			   NF = FirstFloor;
			   Door = 1;
			end
			end

	SecondFloor:	begin 
			if(EnterFloor == FirstFloor) begin
			   NF = FirstFloor;
			   Door = 1;
			end else if (EnterFloor == GroundFloor) begin
			   NF = FirstFloor;
			   Door = 0;
			end else begin
			   NF = SecondFloor;
			   Door = 1;
			end
			end

	default:	begin 
			   NF = GroundFloor;
			   Door = 0;
			end
   endcase
end

endmodule



	

