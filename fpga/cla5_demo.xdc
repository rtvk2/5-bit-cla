# pin constraints for cla5_demo (clock and outputs only)

set_property PACKAGE_PIN F14 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]
create_clock -period 10.000 -name clk_100MHz [get_ports clk]

set_property PACKAGE_PIN G1 [get_ports {s[0]}]
set_property PACKAGE_PIN G2 [get_ports {s[1]}]
set_property PACKAGE_PIN F1 [get_ports {s[2]}]
set_property PACKAGE_PIN F2 [get_ports {s[3]}]
set_property PACKAGE_PIN E1 [get_ports {s[4]}]
set_property PACKAGE_PIN E2 [get_ports c_out]

set_property IOSTANDARD LVCMOS33 [get_ports {s[*]}]
set_property IOSTANDARD LVCMOS33 [get_ports c_out]
