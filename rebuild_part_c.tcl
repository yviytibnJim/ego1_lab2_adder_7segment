# Rebuild Part c (00~31), run full 512-case xsim verification, and generate part_c.bit
open_project "D:/vivado_program/lab2/lab2.xpr"
source "D:/vivado_program/lab2/create_part_c.tcl"

# 1. Behavioral simulation check with Vivado xsim
add_files -fileset sim_1 -norecurse "D:/vivado_program/lab2/part_c_tb.v"
update_compile_order -fileset sim_1
set_property top part_c_tb [get_filesets sim_1]
set_property top_lib xil_defaultlib [get_filesets sim_1]
update_compile_order -fileset sim_1

launch_simulation -simset sim_1 -mode behavioral
run -all
close_sim -force

set sim_log "D:/vivado_program/lab2/lab2.sim/sim_1/behav/xsim/simulate.log"
if {[file exists $sim_log]} {
    set fp [open $sim_log r]
    set sim_txt [read $fp]
    close $fp
    puts "=== XSIM OUTPUT ==="
    puts $sim_txt
    puts "==================="
    if {[string first "PASS: All 512 combinations" $sim_txt] < 0} {
        error "Simulation failed or did not complete all 512 cases!"
    }
} else {
    error "simulate.log not found at $sim_log"
}

remove_files -fileset sim_1 [get_files -of_objects [get_filesets sim_1] "*part_c_tb.v"]
update_compile_order -fileset sim_1

# 2. Synthesize, Implement, and Generate Bitstream
catch {reset_run synth_1}
launch_runs impl_1 -to_step write_bitstream -jobs 4
wait_on_run impl_1

set impl_stat [get_property STATUS [get_runs impl_1]]
set impl_prog [get_property PROGRESS [get_runs impl_1]]
puts "impl_1 STATUS=${impl_stat}, PROGRESS=${impl_prog}"

set bit_src "D:/vivado_program/lab2/lab2.runs/impl_1/part_c_wrapper.bit"
set bit_dst "D:/vivado_program/lab2/part_c.bit"
if {[file exists $bit_src] && $impl_prog eq "100%"} {
    file copy -force $bit_src $bit_dst
    puts "SUCCESS: Updated $bit_dst for 00~31!"
} else {
    error "Bitstream generation failed: $impl_stat"
}

catch {save_bd_design}
close_project
exit
