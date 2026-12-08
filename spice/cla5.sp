* 5-bit registered carry look ahead adder, schematic (c0 = 0, no carry-in)
* needs cells.sp.  net and instance names are the same ones used in the Magic layout.
*
*   p_i  = a_i xor b_i        gb_i = ~g_i = nand(a_i, b_i)       g_i = inv(gb_i)
*   c1   = g0
*   c_k+1 = nand( gb_k, nand(p_k, g_k-1), nand(p_k, p_k-1, g_k-2), ... , nand(p_k ... p_1, c1) )
*   s0 = p0,  s_i = p_i xor c_i,  cout = c5
*   inputs and outputs are registered: 5 + 5 flip-flops in, 5 + 1 flip-flops out
.subckt cla5 a0 a1 a2 a3 a4 b0 b1 b2 b3 b4 clk s0 s1 s2 s3 s4 cout vdd gnd

* input registers
XFA0 a0 clk ar0 vdd gnd dff
XFA1 a1 clk ar1 vdd gnd dff
XFA2 a2 clk ar2 vdd gnd dff
XFA3 a3 clk ar3 vdd gnd dff
XFA4 a4 clk ar4 vdd gnd dff
XFB0 b0 clk br0 vdd gnd dff
XFB1 b1 clk br1 vdd gnd dff
XFB2 b2 clk br2 vdd gnd dff
XFB3 b3 clk br3 vdd gnd dff
XFB4 b4 clk br4 vdd gnd dff

* propagate / generate: p = xor, gb = nand
XPG0 ar0 br0 p0 gb0 vdd gnd xorg
XPG1 ar1 br1 p1 gb1 vdd gnd xorg
XPG2 ar2 br2 p2 gb2 vdd gnd xorg
XPG3 ar3 br3 p3 gb3 vdd gnd xorg
XPG4 ar4 br4 p4 gb4 vdd gnd xorg

* true generate (g0 is c1)
XINV0 gb0 c1 vdd gnd inv
XINV1 gb1 g1 vdd gnd inv
XINV2 gb2 g2 vdd gnd inv
XINV3 gb3 g3 vdd gnd inv

* carry c2
XT21 p1 c1 t2_0 vdd gnd nand2
XC2  gb1 t2_0 c2 vdd gnd nand2
* carry c3
XT31 p2 g1 t3_1 vdd gnd nand2
XT30 p2 p1 c1 t3_0 vdd gnd nand3
XC3  gb2 t3_1 t3_0 c3 vdd gnd nand3
* carry c4
XT42 p3 g2 t4_2 vdd gnd nand2
XT41 p3 p2 g1 t4_1 vdd gnd nand3
XT40 p3 p2 p1 c1 t4_0 vdd gnd nand4
XC4  gb3 t4_2 t4_1 t4_0 c4 vdd gnd nand4
* carry c5 (= carry out)
XT53 p4 g3 t5_3 vdd gnd nand2
XT52 p4 p3 g2 t5_2 vdd gnd nand3
XT51 p4 p3 p2 g1 t5_1 vdd gnd nand4
XT50 p4 p3 p2 p1 c1 t5_0 vdd gnd nand5
XC5  gb4 t5_3 t5_2 t5_1 t5_0 c5 vdd gnd nand5

* sum xors, s_i = p_i xor c_i
XXS1 p1 c1 sd1 xm1 vdd gnd xorg
XXS2 p2 c2 sd2 xm2 vdd gnd xorg
XXS3 p3 c3 sd3 xm3 vdd gnd xorg
XXS4 p4 c4 sd4 xm4 vdd gnd xorg

* output registers (s0 = p0 directly)
XFS0 p0  clk s0 vdd gnd dff
XFS1 sd1 clk s1 vdd gnd dff
XFS2 sd2 clk s2 vdd gnd dff
XFS3 sd3 clk s3 vdd gnd dff
XFS4 sd4 clk s4 vdd gnd dff
XFC  c5  clk cout vdd gnd dff
.ends cla5
