module mod(A, B, outp);
parameter N = 16;
input [(2*N)-1: 0] A;
input [N-1: 0] B;
output [N-1: 0] outp;

assign outp = A % B;

endmodule
