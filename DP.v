module DP(clk, rst, loadM,loadN, loadC, shiftC, loadE, loadP, shiftM, muxsel0, muxsel1, outen, message, n, exponent, outputtext, egt0);
input clk, rst, loadM, loadN, loadE, loadC, loadP, shiftM, shiftC, muxsel0, muxsel1, outen;
input [159: 0] message;
input [15: 0] n;
input [7: 0] exponent;
output [159: 0] outputtext;
output egt0;

wire [15: 0] fromregM, fromregN, frommod;
wire [31: 0] frommultiplier, fromregP, frommux1;
wire [159: 0] fromregC;

//down_counter(clk, rst, load, muxsel, exponent, egt0);
down_counter cnt0(clk, rst, loadE, muxsel0, exponent, egt0);

//shift_register(clk, rst, load, shift, D, Q);
shift_register regM(clk, rst, loadM, shiftM, message, fromregM);

//multiplier(A, B, outp);
multiplier mul0(fromregM, fromregP, frommultiplier);

//mux(A, B, sel, outp);
mux #(32) mux1(1, frommultiplier, muxsel1, frommux1);

//register(clk, rst, load, D, Q);
register #(32) regP(clk, rst, loadP, frommux1,fromregP);

//register(clk, rst, load, D, Q);
register regN(clk, rst, loadN, n, fromregN);

//mod(A, B, outp);
mod mod0(fromregP, fromregN, frommod);

//text_register(clk, rst, load, shift, D, Q);
text_register regC(clk, rst, loadC, shiftC, frommod, fromregC);


//tribuffer(X, en, Y);
tribuffer #(160) buffer(fromregC, outen, outputtext);


endmodule
