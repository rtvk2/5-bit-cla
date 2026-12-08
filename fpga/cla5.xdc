# pin constraints for cla5_top (Spartan-7, 100 MHz clock)

# clock, 100 MHz
set_property PACKAGE_PIN F14 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]
create_clock -period 10.000 -name clk_100MHz [get_ports clk]

# a[4:0]
set_property PACKAGE_PIN V2 [get_ports {a[0]}]
set_property PACKAGE_PIN U2 [get_ports {a[1]}]
set_property PACKAGE_PIN U1 [get_ports {a[2]}]
set_property PACKAGE_PIN T2 [get_ports {a[3]}]
set_property PACKAGE_PIN T1 [get_ports {a[4]}]
# b[4:0]
set_property PACKAGE_PIN R2 [get_ports {b[0]}]
set_property PACKAGE_PIN R1 [get_ports {b[1]}]
set_property PACKAGE_PIN P2 [get_ports {b[2]}]
set_property PACKAGE_PIN P1 [get_ports {b[3]}]
set_property PACKAGE_PIN N2 [get_ports {b[4]}]
# s[4:0]
set_property PACKAGE_PIN G1 [get_ports {s[0]}]
set_property PACKAGE_PIN G2 [get_ports {s[1]}]
set_property PACKAGE_PIN F1 [get_ports {s[2]}]
set_property PACKAGE_PIN F2 [get_ports {s[3]}]
set_property PACKAGE_PIN E1 [get_ports {s[4]}]
# carry out
set_property PACKAGE_PIN E2 [get_ports c_out]

set_property IOSTANDARD LVCMOS33 [get_ports {a[*]}]
set_property IOSTANDARD LVCMOS33 [get_ports {b[*]}]
set_property IOSTANDARD LVCMOS33 [get_ports {s[*]}]
set_property IOSTANDARD LVCMOS33 [get_ports c_out]
