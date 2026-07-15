module subtractor(inpt, outp);
    parameter N = 16;
    input [N-1: 0] inpt;
    output [N-1: 0] outp;

    assign outp = inpt + 1'b1;

endmodule
