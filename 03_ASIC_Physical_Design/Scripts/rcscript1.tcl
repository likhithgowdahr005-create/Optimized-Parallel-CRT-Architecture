# RTL Script to run Basic Synthesis Flow
set_db init_lib_search_path /home/install/FOUNDRY/digital/90nm/dig/lib   
set_db hdl_search_path /home/vlsi/Desktop/major
set_db library slow.lib
read_hdl crt1.v
elaborate 
read_sdc /home/vlsi/Desktop/major/constraints_sdc.sdc
set_db syn_generic_effort medium
syn_generic
set_db syn_map_effort medium
syn_map
set_db syn_opt_effort medium
syn_opt


write_hdl > crt_netlist.v
write_sdc > crt_block.sdc
report_area > crt_area.rep
report_gates > crt_gate.rep
report_power > crt_power.rep
report_timing > crt_timing.rep
gui_show


