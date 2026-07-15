module CU(clk, rst, loadM,loadN, loadC, shiftC, loadE, loadP, shiftM, muxsel0, muxsel1, outen, egt0);
input clk, rst, egt0;
output reg loadM, loadN, loadE, loadC, loadP, shiftM, shiftC, muxsel0, muxsel1, outen; 

reg [2: 0] PS, NS;
parameter S0 = 3'b000, S1 = 3'b001, S2 = 3'b010, S3 = 3'b011, S4 = 3'b100;

always @(posedge clk or negedge rst) begin
    if(!rst)
        PS <= S0;
    else
        PS <= NS;
end

always @(PS or egt0) begin
    case (PS)
        S0: begin
            loadC <= 1'b0;
				loadE <= 1'b1;
				loadM <= 1'b1;
				loadN <= 1'b1;
				loadP <= 1'b1;
				shiftC <= 1'b0;
				shiftM <= 1'b0;
				muxsel0 <= 1'b0;
				muxsel1 <= 1'b0;
				outen <= 1'b0;
				NS <= S1;
        end
        S1: begin
            loadC <= 1'b0;
				loadE <= 1'b0;
				loadM <= 1'b0;
				loadN <= 1'b0;
				loadP <= 1'b0;
				shiftC <= 1'b0;
				shiftM <= 1'b1;
				muxsel0 <= 1'b0;
				muxsel1 <= 1'b0;
				outen <= 1'b0;
				if(egt0 == 0)
					NS <= S4;
				else 
					NS <= S2;
        end
        S2: begin
            loadC <= 1'b0;
				loadE <= 1'b0;
				loadM <= 1'b1;
				loadN <= 1'b0;
				loadP <= 1'b1;
				shiftC <= 1'b0;
				shiftM <= 1'b0;
				muxsel0 <= 1'b1;
				muxsel1 <= 1'b1;
				outen <= 1'b0;
				NS <= S3;
        end
		  S3: begin
				loadC <= 1'b0;
				loadE <= 1'b0;
				loadM <= 1'b0;
				loadN <= 1'b0;
				loadP <= 1'b0;
				shiftC <= 1'b1;
				shiftM <= 1'b0;
				muxsel0 <= 1'b0;
				muxsel1 <= 1'b0;
				outen <= 1'b0;
				NS <= S1;
			end
			S4: begin
				loadC <= 1'b1;
				loadE <= 1'b0;
				loadM <= 1'b0;
				loadN <= 1'b0;
				loadP <= 1'b0;
				shiftC <= 1'b0;
				shiftM <= 1'b0;
				muxsel0 <= 1'b0;
				muxsel1 <= 1'b0;
				outen <= 1'b1;
				NS <= S4;
			end
			default: begin
				loadC <= 1'b0;
				loadE <= 1'b1;
				loadM <= 1'b1;
				loadN <= 1'b1;
				loadP <= 1'b1;
				shiftC <= 1'b0;
				shiftM <= 1'b0;
				muxsel0 <= 1'b0;
				muxsel1 <= 1'b0;
				outen <= 1'b0;
				NS <= S0;
			end
    endcase
end
endmodule

