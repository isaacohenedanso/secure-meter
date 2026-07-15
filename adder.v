module adder(A, B, sum);
parameter N= 16;
input [N-1: 0] A, B;
output [N: 0]sum;

assign sum = A + B;

endmodule