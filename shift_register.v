module shift_register(clk, rst, load, shift, D, Q);
input [159: 0] D;
input clk, rst, load, shift;
output reg [15:0] Q;

reg [159: 0] DD;
always @(posedge clk or negedge rst) begin
   if(!rst)
		begin
        Q <= 16'b0;
		  DD <= 159'b0;
		end
    else if(load)
		DD <= D;
	else if (shift)
		begin
			Q <= DD[15: 0];
         DD <= {16'b0, DD[159: 16]};
		end
end
endmodule
