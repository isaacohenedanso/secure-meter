module product_register(clk, rst, load, D, Q);
parameter N= 32;
input [N-1: 0] D;
input clk, rst, load;
output reg [N-1: 0] Q;

always @(posedge clk or negedge rst) begin
   if(!rst)
        Q <= 1;
    else if(load)
        Q <= D;

end
endmodule
