set_property PACKAGE_PIN N11 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]

create_clock -period 10.000 [get_ports clk]

set_property PACKAGE_PIN L5 [get_ports {a1[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {a1[0]}]

set_property PACKAGE_PIN L4 [get_ports {a1[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {a1[1]}]

set_property PACKAGE_PIN M4 [get_ports {a1[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {a1[2]}]

set_property PACKAGE_PIN M2 [get_ports {a1[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {a1[3]}]

set_property PACKAGE_PIN M1 [get_ports {a2[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {a2[0]}]

set_property PACKAGE_PIN N3 [get_ports {a2[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {a2[1]}]

set_property PACKAGE_PIN N2 [get_ports {a2[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {a2[2]}]

set_property PACKAGE_PIN N1 [get_ports {a2[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {a2[3]}]

set_property PACKAGE_PIN P1 [get_ports {a3[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {a3[0]}]

set_property PACKAGE_PIN P4 [get_ports {a3[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {a3[1]}]

set_property PACKAGE_PIN T8 [get_ports {a3[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {a3[2]}]

set_property PACKAGE_PIN R8 [get_ports {a3[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {a3[3]}]

set_property PACKAGE_PIN M6 [get_ports rst_n]
set_property IOSTANDARD LVCMOS33 [get_ports rst_n]

set_property PACKAGE_PIN P8 [get_ports start]
set_property IOSTANDARD LVCMOS33 [get_ports start]

set_property PACKAGE_PIN J3 [get_ports {x[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {x[0]}]

set_property PACKAGE_PIN H3 [get_ports {x[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {x[1]}]

set_property PACKAGE_PIN J1 [get_ports {x[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {x[2]}]

set_property PACKAGE_PIN K1 [get_ports {x[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {x[3]}]

set_property PACKAGE_PIN L3 [get_ports {x[4]}]
set_property IOSTANDARD LVCMOS33 [get_ports {x[4]}]

set_property PACKAGE_PIN L2 [get_ports {x[5]}]
set_property IOSTANDARD LVCMOS33 [get_ports {x[5]}]

set_property PACKAGE_PIN K3 [get_ports {x[6]}]
set_property IOSTANDARD LVCMOS33 [get_ports {x[6]}]

set_property PACKAGE_PIN K2 [get_ports {x[7]}]
set_property IOSTANDARD LVCMOS33 [get_ports {x[7]}]

set_property PACKAGE_PIN K5 [get_ports valid]
set_property IOSTANDARD LVCMOS33 [get_ports valid]