`timescale 1ns/1ps

// 1-bit Full Adder
// Adds three 1-bit numbers: a, b, and cin (carry in)
// Outputs: sum and cout (carry out)

module full_adder (
    input  a,
    input  b,
    input  cin,
    output sum,
    output cout
);
    assign sum  = a ^ b ^ cin;
    assign cout = (a & b) | (b & cin) | (a & cin);
endmodule
