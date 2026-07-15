module text_register(clk, rst, load, shift, D, Q);
input clk, rst, load, shift;
input [15: 0] D;
output reg [159: 0] Q;

reg [159: 0] DD;
always @(posedge clk or negedge rst)
	if(!rst)
		begin
			Q <= 160'b0;
			DD <= 160'b0;
		end		
	else if(shift)
		DD <= {DD[143:0],D};
	else if(load)
		Q <= DD;
	
endmodule
