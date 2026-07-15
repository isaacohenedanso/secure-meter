module mux(A, B, sel, outp);
parameter N = 16;
input [N-1: 0] A, B;
input sel;
output [N-1: 0] outp;

assign outp  = (sel == 0) ? A : B;
endmodule
