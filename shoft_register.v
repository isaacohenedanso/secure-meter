module shift_register(clk, rst, load, shift, D, Q);
parameter N= 160;
input [N-1: 0] D;
input clk, rst, load;
output reg [15: 0] Q;

always @(posedge clk or negedge rst) begin
   if(!rst)
        Q <= {N{1'b0}};
    else if(load)
        begin
            Q <= D[15: 0];
            D <= {16'b0, DD[N-1: 16]};
        end
end
endmodule
