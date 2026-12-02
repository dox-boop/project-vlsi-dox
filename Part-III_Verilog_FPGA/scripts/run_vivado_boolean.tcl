# Vivado synthesis, implementation and bitstream script for Boolean Board (xc7s50csga324-1)
# Run in Vivado Tcl console: source run_vivado_boolean.tcl

set script_dir [file dirname [file normalize [info script]]]
set root_dir   [file dirname $script_dir]
set proj_name  "vlsi_cla_simd_boolean"
set proj_dir   "$script_dir/vivado_proj_boolean"
set rpt_dir    "$root_dir/vivado_reports"
set part_name  "xc7s50csga324-1"

file mkdir $proj_dir
file mkdir $rpt_dir
create_project -force $proj_name $proj_dir -part $part_name

add_files -norecurse [list \
    "$root_dir/rtl/cla_4bit_registered.v" \
    "$root_dir/rtl/simd_cla_8bit.v" \
    "$root_dir/rtl/fpga_top_cla_simd.v" \
]
add_files -fileset constrs_1 -norecurse "$root_dir/fpga_constraints/fpga_constraints_boolean.xdc"

add_files -fileset sim_1 -norecurse [list \
    "$root_dir/testbench/tb_cla_4bit.v" \
    "$root_dir/testbench/tb_simd_cla_8bit.v" \
]

set_property top fpga_top_cla_simd [current_fileset]
update_compile_order -fileset sources_1

launch_runs synth_1 -jobs 4
wait_on_run synth_1
open_run synth_1
report_utilization -file "$proj_dir/utilization_synth.rpt"
report_timing_summary -file "$proj_dir/timing_synth.rpt"

launch_runs impl_1 -to_step write_bitstream -jobs 4
wait_on_run impl_1
open_run impl_1
report_utilization -file "$proj_dir/utilization_impl.rpt"
report_timing_summary -file "$proj_dir/timing_impl.rpt"
report_power -file "$proj_dir/power_impl.rpt"

file copy -force "$proj_dir/utilization_impl.rpt" "$rpt_dir/utilization_impl.rpt"
file copy -force "$proj_dir/timing_impl.rpt"      "$rpt_dir/timing_impl.rpt"
file copy -force "$proj_dir/power_impl.rpt"       "$rpt_dir/power_impl.rpt"
file copy -force "$proj_dir/${proj_name}.runs/impl_1/fpga_top_cla_simd.bit" "$rpt_dir/fpga_top_cla_simd.bit"

puts "Done. Bitstream and reports copied to $rpt_dir/"
