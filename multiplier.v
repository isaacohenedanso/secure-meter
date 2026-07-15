module multiplier(A, B, outp);
parameter N = 16;
input [N-1: 0] A;
input [(2*N)-1: 0] B;
output [(2*N)-1: 0] outp;

assign outp = A * B;

endmodule
