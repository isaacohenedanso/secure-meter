module cryptographic_unit(clk, rst, message, n, exponent, outputtext);
input clk, rst;
input [159: 0] message; 
input [15: 0] n;
input [7: 0] exponent;
output [159: 0] outputtext; 

//DP(clk, rst, loadM,loadN, loadC, shiftC, loadE, loadP, shiftM, muxsel0, muxsel1, outen, message, n, exponent, outputtext, egt0);
DP DP0(clk, rst, ldM, ldN, ldC, shC, ldE, ldP, shM, sel0, sel1, en, message, n, exponent, outputtext, egt0_sig);

//CU(clk, rst, loadM,loadN, loadC, shiftC, loadE, loadP, shiftM, muxsel0, muxsel1, outen, egt0);
CU CU0(clk, rst, ldM, ldN, ldC, shC, ldE, ldP, shM, sel0, sel1, en, egt0_sig);


endmodule
