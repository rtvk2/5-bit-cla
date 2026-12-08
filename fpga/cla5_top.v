// FPGA top for the 5-bit adder: a and b come from switches, s and c_out go to output pins
// the adder itself is the structural cla5 (cla5_struct.v), clocked by the 100 MHz board clock
`timescale 1ns / 1ps

module cla5_top (
    input        clk,
    input  [4:0] a,
    input  [4:0] b,
    output [4:0] s,
    output       c_out
);
    cla5 adder (.clk(clk), .a(a), .b(b), .s(s), .cout(c_out));
endmodule
