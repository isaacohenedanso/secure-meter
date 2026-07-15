module down_counter(clk, rst, load, muxsel, exponent, egt0);
parameter N = 8;
input clk, rst, load, muxsel;
input [N-1: 0] exponent;
output egt0;

wire [N-1: 0] frommux, fromsubtractor, fromregE;
//mux(A, B, sel, outp);
mux #(N) mux0(exponent, fromsubtractor, muxsel, frommux);

assign egt0 = (frommux > 0) ? 1'b1: 1'b0;

//register(clk, rst, load, D, Q);
register #(N) regE(clk, rst, load, frommux, fromregE);

//subtractor(inpt, outp);
subtractor #(N) sub0(fromregE, fromsubtractor);

endmodule
