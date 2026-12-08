// version for the oscilloscope: no switches needed.
// a free running counter steps through a and b, so the outputs show a repeating pattern.
// a changes about every 2^14 clocks (6.1 kHz at 100 MHz), b changes 32 times slower.
`timescale 1ns / 1ps

module cla5_demo (
    input        clk,
    output [4:0] s,
    output       c_out
);
    reg [23:0] cnt;
    always @(posedge clk) cnt <= cnt + 1'b1;

    wire [4:0] a = cnt[18:14];
    wire [4:0] b = cnt[23:19];

    cla5 adder (.clk(clk), .a(a), .b(b), .s(s), .cout(c_out));
endmodule
