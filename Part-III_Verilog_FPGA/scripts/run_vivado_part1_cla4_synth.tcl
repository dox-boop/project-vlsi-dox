# Standalone Part-I (4-bit registered CLA) synthesis script for Boolean Board (xc7s50csga324-1)
# Run in Vivado Tcl console: source run_vivado_part1_cla4_synth.tcl

set script_dir [file dirname [file normalize [info script]]]
set root_dir   [file dirname $script_dir]
set proj_name  "vlsi_part1_cla4_synth"
set proj_dir   "$script_dir/vivado_proj_part1_cla4"
set rpt_dir    "$root_dir/vivado_reports"
set part_name  "xc7s50csga324-1"

file mkdir $proj_dir
file mkdir $rpt_dir
create_project -force $proj_name $proj_dir -part $part_name

add_files -norecurse "$root_dir/rtl/cla_4bit_registered.v"
add_files -fileset sim_1 -norecurse "$root_dir/testbench/tb_cla_4bit.v"

set_property top cla_4bit_registered [current_fileset]
update_compile_order -fileset sources_1

launch_runs synth_1 -jobs 4
wait_on_run synth_1
open_run synth_1
create_clock -name sys_clk -period 10.00 [get_ports clk]
report_utilization -file "$proj_dir/part1_cla4_utilization_synth.rpt"
report_timing_summary -file "$proj_dir/part1_cla4_timing_synth.rpt"
report_power -file "$proj_dir/part1_cla4_power_synth.rpt"

file copy -force "$proj_dir/part1_cla4_utilization_synth.rpt" "$rpt_dir/part1_cla4_utilization_synth.rpt"
file copy -force "$proj_dir/part1_cla4_timing_synth.rpt"      "$rpt_dir/part1_cla4_timing_synth.rpt"
file copy -force "$proj_dir/part1_cla4_power_synth.rpt"       "$rpt_dir/part1_cla4_power_synth.rpt"

puts "Done. Part-I reports copied to $rpt_dir/"
