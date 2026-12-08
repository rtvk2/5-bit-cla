// 5-bit registered carry look ahead adder, structural description
// same blocks, instance names and net names as the schematic / layout
//
//   p_i  = a_i ^ b_i           gb_i = ~(a_i & b_i)           g_i = ~gb_i
//   c1   = g0
//   c_k+1 = nand( gb_k, nand(p_k, g_k-1), nand(p_k, p_k-1, g_k-2), ... , nand(p_k..p_1, c1) )
//   s0 = p0 ,  s_i = p_i ^ c_i ,  cout = c5       (c0 = 0, no carry in)
`timescale 1ns / 1ps

// ---------------------------------------------------------------- cells
module inv (input a, output y);
    not (y, a);
endmodule

module nand2 (input i0, input i1, output y);
    nand (y, i0, i1);
endmodule

module nand3 (input i0, input i1, input i2, output y);
    nand (y, i0, i1, i2);
endmodule

module nand4 (input i0, input i1, input i2, input i3, output y);
    nand (y, i0, i1, i2, i3);
endmodule

module nand5 (input i0, input i1, input i2, input i3, input i4, output y);
    nand (y, i0, i1, i2, i3, i4);
endmodule

// xor made of four nand2, m = nand(a,b) is also the ~generate signal
module xorg (input a, input b, output p, output m);
    wire o2, o3;
    nand2 X1 (.i0(b), .i1(a), .y(m));
    nand2 X2 (.i0(m), .i1(a), .y(o2));
    nand2 X3 (.i0(m), .i1(b), .y(o3));
    nand2 X4 (.i0(o2), .i1(o3), .y(p));
endmodule

// positive edge D flip-flop (the TSPC cell of the layout behaves like this)
module dff (input d, input clk, output reg q);
    initial q = 1'b0;
    always @(posedge clk) q <= d;
endmodule

// ---------------------------------------------------------------- adder
module cla5 (
    input        clk,
    input  [4:0] a,
    input  [4:0] b,
    output [4:0] s,
    output       cout
);
    wire [4:0] ar, br, p, gb;
    wire       c1, g1, g2, g3;
    wire       t2_0, c2;
    wire       t3_1, t3_0, c3;
    wire       t4_2, t4_1, t4_0, c4;
    wire       t5_3, t5_2, t5_1, t5_0, c5;
    wire [4:1] sd, xm;

    // input registers
    dff FA0 (.d(a[0]), .clk(clk), .q(ar[0]));
    dff FA1 (.d(a[1]), .clk(clk), .q(ar[1]));
    dff FA2 (.d(a[2]), .clk(clk), .q(ar[2]));
    dff FA3 (.d(a[3]), .clk(clk), .q(ar[3]));
    dff FA4 (.d(a[4]), .clk(clk), .q(ar[4]));
    dff FB0 (.d(b[0]), .clk(clk), .q(br[0]));
    dff FB1 (.d(b[1]), .clk(clk), .q(br[1]));
    dff FB2 (.d(b[2]), .clk(clk), .q(br[2]));
    dff FB3 (.d(b[3]), .clk(clk), .q(br[3]));
    dff FB4 (.d(b[4]), .clk(clk), .q(br[4]));

    // propagate and generate
    xorg PG0 (.a(ar[0]), .b(br[0]), .p(p[0]), .m(gb[0]));
    xorg PG1 (.a(ar[1]), .b(br[1]), .p(p[1]), .m(gb[1]));
    xorg PG2 (.a(ar[2]), .b(br[2]), .p(p[2]), .m(gb[2]));
    xorg PG3 (.a(ar[3]), .b(br[3]), .p(p[3]), .m(gb[3]));
    xorg PG4 (.a(ar[4]), .b(br[4]), .p(p[4]), .m(gb[4]));

    inv INV0 (.a(gb[0]), .y(c1));
    inv INV1 (.a(gb[1]), .y(g1));
    inv INV2 (.a(gb[2]), .y(g2));
    inv INV3 (.a(gb[3]), .y(g3));

    // carries
    nand2 T21 (.i0(p[1]), .i1(c1), .y(t2_0));
    nand2 C2  (.i0(gb[1]), .i1(t2_0), .y(c2));

    nand2 T31 (.i0(p[2]), .i1(g1), .y(t3_1));
    nand3 T30 (.i0(p[2]), .i1(p[1]), .i2(c1), .y(t3_0));
    nand3 C3  (.i0(gb[2]), .i1(t3_1), .i2(t3_0), .y(c3));

    nand2 T42 (.i0(p[3]), .i1(g2), .y(t4_2));
    nand3 T41 (.i0(p[3]), .i1(p[2]), .i2(g1), .y(t4_1));
    nand4 T40 (.i0(p[3]), .i1(p[2]), .i2(p[1]), .i3(c1), .y(t4_0));
    nand4 C4  (.i0(gb[3]), .i1(t4_2), .i2(t4_1), .i3(t4_0), .y(c4));

    nand2 T53 (.i0(p[4]), .i1(g3), .y(t5_3));
    nand3 T52 (.i0(p[4]), .i1(p[3]), .i2(g2), .y(t5_2));
    nand4 T51 (.i0(p[4]), .i1(p[3]), .i2(p[2]), .i3(g1), .y(t5_1));
    nand5 T50 (.i0(p[4]), .i1(p[3]), .i2(p[2]), .i3(p[1]), .i4(c1), .y(t5_0));
    nand5 C5  (.i0(gb[4]), .i1(t5_3), .i2(t5_2), .i3(t5_1), .i4(t5_0), .y(c5));

    // sums
    xorg XS1 (.a(p[1]), .b(c1), .p(sd[1]), .m(xm[1]));
    xorg XS2 (.a(p[2]), .b(c2), .p(sd[2]), .m(xm[2]));
    xorg XS3 (.a(p[3]), .b(c3), .p(sd[3]), .m(xm[3]));
    xorg XS4 (.a(p[4]), .b(c4), .p(sd[4]), .m(xm[4]));

    // output registers
    dff FS0 (.d(p[0]),  .clk(clk), .q(s[0]));
    dff FS1 (.d(sd[1]), .clk(clk), .q(s[1]));
    dff FS2 (.d(sd[2]), .clk(clk), .q(s[2]));
    dff FS3 (.d(sd[3]), .clk(clk), .q(s[3]));
    dff FS4 (.d(sd[4]), .clk(clk), .q(s[4]));
    dff FC  (.d(c5),    .clk(clk), .q(cout));
endmodule
