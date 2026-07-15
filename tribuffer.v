module tribuffer(X, en, Y);
parameter N= 16;
input [N-1: 0] X;
input en;
output [N-1: 0] Y;

assign Y = (en == 1) ? X: {N{1'bZ}};

endmodule
