# ####################################################################

#  Created by Genus(TM) Synthesis Solution 21.14-s082_1 on Mon Aug 03 15:57:12 IST 2026

# ####################################################################

set sdc_version 2.0

set_units -capacitance 1000fF
set_units -time 1000ps

# Set the current design
current_design crt_solver

create_clock -name "clk" -period 2.0 -waveform {0.0 1.0} [get_ports clk]
set_clock_transition 0.1 [get_clocks clk]
set_load -pin_load 0.15 [get_ports {x[7]}]
set_load -pin_load 0.15 [get_ports {x[6]}]
set_load -pin_load 0.15 [get_ports {x[5]}]
set_load -pin_load 0.15 [get_ports {x[4]}]
set_load -pin_load 0.15 [get_ports {x[3]}]
set_load -pin_load 0.15 [get_ports {x[2]}]
set_load -pin_load 0.15 [get_ports {x[1]}]
set_load -pin_load 0.15 [get_ports {x[0]}]
set_load -pin_load 0.15 [get_ports valid]
set_clock_gating_check -setup 0.0 
set_input_delay -clock [get_clocks clk] -add_delay -max 0.8 [get_ports rst_n]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.8 [get_ports start]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.8 [get_ports {a1[3]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.8 [get_ports {a1[2]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.8 [get_ports {a1[1]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.8 [get_ports {a1[0]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.8 [get_ports {a2[3]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.8 [get_ports {a2[2]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.8 [get_ports {a2[1]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.8 [get_ports {a2[0]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.8 [get_ports {a3[3]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.8 [get_ports {a3[2]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.8 [get_ports {a3[1]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.8 [get_ports {a3[0]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.8 [get_ports {x[7]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.8 [get_ports {x[6]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.8 [get_ports {x[5]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.8 [get_ports {x[4]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.8 [get_ports {x[3]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.8 [get_ports {x[2]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.8 [get_ports {x[1]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.8 [get_ports {x[0]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.8 [get_ports valid]
set_max_fanout 20.000 [current_design]
set_input_transition 0.12 [get_ports clk]
set_input_transition 0.12 [get_ports rst_n]
set_input_transition 0.12 [get_ports start]
set_input_transition 0.12 [get_ports {a1[3]}]
set_input_transition 0.12 [get_ports {a1[2]}]
set_input_transition 0.12 [get_ports {a1[1]}]
set_input_transition 0.12 [get_ports {a1[0]}]
set_input_transition 0.12 [get_ports {a2[3]}]
set_input_transition 0.12 [get_ports {a2[2]}]
set_input_transition 0.12 [get_ports {a2[1]}]
set_input_transition 0.12 [get_ports {a2[0]}]
set_input_transition 0.12 [get_ports {a3[3]}]
set_input_transition 0.12 [get_ports {a3[2]}]
set_input_transition 0.12 [get_ports {a3[1]}]
set_input_transition 0.12 [get_ports {a3[0]}]
set_wire_load_mode "enclosed"
set_clock_uncertainty -setup 0.01 [get_ports clk]
set_clock_uncertainty -hold 0.01 [get_ports clk]
