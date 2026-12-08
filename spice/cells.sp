* standard cells of the 5-bit CLA adder, 180nm (TSMC_180nm.txt: CMOSN / CMOSP)
* all widths in lambda, lambda = 0.09 um, L = 2 lambda  -> use with  .option scale=0.09u

* inverter
.subckt inv a y vdd gnd
MP y a vdd vdd CMOSP w=12 l=2
MN y a gnd gnd CMOSN w=6 l=2
.ends inv

* inverter used as the load on every output: Wp/Wn = 20/10 lambda, as asked in the project text
.subckt invload a y vdd gnd
MP y a vdd vdd CMOSP w=20 l=2
MN y a gnd gnd CMOSN w=10 l=2
.ends invload

* nand gates, series nmos stack.  i0 is the transistor next to the output.
.subckt nand2 i0 i1 y vdd gnd
MPa y i0 vdd vdd CMOSP w=10 l=2
MPb y i1 vdd vdd CMOSP w=10 l=2
MNa y  i0 n1  gnd CMOSN w=6 l=2
MNb n1 i1 gnd gnd CMOSN w=6 l=2
.ends nand2

.subckt nand3 i0 i1 i2 y vdd gnd
MPa y i0 vdd vdd CMOSP w=10 l=2
MPb y i1 vdd vdd CMOSP w=10 l=2
MPc y i2 vdd vdd CMOSP w=10 l=2
MNa y  i0 n1  gnd CMOSN w=8 l=2
MNb n1 i1 n2  gnd CMOSN w=8 l=2
MNc n2 i2 gnd gnd CMOSN w=8 l=2
.ends nand3

.subckt nand4 i0 i1 i2 i3 y vdd gnd
MPa y i0 vdd vdd CMOSP w=10 l=2
MPb y i1 vdd vdd CMOSP w=10 l=2
MPc y i2 vdd vdd CMOSP w=10 l=2
MPd y i3 vdd vdd CMOSP w=10 l=2
MNa y  i0 n1  gnd CMOSN w=10 l=2
MNb n1 i1 n2  gnd CMOSN w=10 l=2
MNc n2 i2 n3  gnd CMOSN w=10 l=2
MNd n3 i3 gnd gnd CMOSN w=10 l=2
.ends nand4

.subckt nand5 i0 i1 i2 i3 i4 y vdd gnd
MPa y i0 vdd vdd CMOSP w=10 l=2
MPb y i1 vdd vdd CMOSP w=10 l=2
MPc y i2 vdd vdd CMOSP w=10 l=2
MPd y i3 vdd vdd CMOSP w=10 l=2
MPe y i4 vdd vdd CMOSP w=10 l=2
MNa y  i0 n1  gnd CMOSN w=12 l=2
MNb n1 i1 n2  gnd CMOSN w=12 l=2
MNc n2 i2 n3  gnd CMOSN w=12 l=2
MNd n3 i3 n4  gnd CMOSN w=12 l=2
MNe n4 i4 gnd gnd CMOSN w=12 l=2
.ends nand5

* xor from four nand2:  m = nand(a,b)   p = a xor b
* m is also the ~g (generate) signal of the carry logic, so it is brought out
.subckt xorg a b p m vdd gnd
X1 b a m vdd gnd nand2
X2 m a o2 vdd gnd nand2
X3 m b o3 vdd gnd nand2
X4 o2 o3 p vdd gnd nand2
.ends xorg

* positive edge D flip-flop, TSPC (true single phase clock), 9 transistors + output inverter
.subckt dff d clk q vdd gnd
* stage 1, transparent while clk = 0
MP1 n1 clk vdd vdd CMOSP w=12 l=2
MP2 x  d   n1  vdd CMOSP w=12 l=2
MN1 x  d   gnd gnd CMOSN w=6 l=2
* stage 2, precharged while clk = 0, evaluates while clk = 1
MP3 y  clk vdd vdd CMOSP w=12 l=2
MN2 y  x   n2  gnd CMOSN w=6 l=2
MN3 n2 clk gnd gnd CMOSN w=6 l=2
* stage 3, holds while clk = 0
MP4 qb y   vdd vdd CMOSP w=12 l=2
MN4 qb y   n3  gnd CMOSN w=6 l=2
MN5 n3 clk gnd gnd CMOSN w=6 l=2
* output inverter makes q non inverting
MP5 q qb vdd vdd CMOSP w=12 l=2
MN6 q qb gnd gnd CMOSN w=6 l=2
.ends dff
