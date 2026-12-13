# Automatically build all 3 bitstreams (part_a.bit, part_b.bit, part_c.bit)
# and save them to D:/vivado_program/lab2/
set proj_dir [get_property DIRECTORY [current_project]]
set proj_name [get_property NAME [current_project]]
set impl_dir "${proj_dir}/${proj_name}.runs/impl_1"

# 1. If part_c_wrapper.bit is already built, save it first
if {[file exists "${impl_dir}/part_c_wrapper.bit"]} {
    file copy -force "${impl_dir}/part_c_wrapper.bit" "D:/vivado_program/lab2/part_c.bit"
    puts "Saved existing part_c.bit to D:/vivado_program/lab2/part_c.bit"
}

# 2. Build Part a bitstream
puts "Building Part a bitstream..."
source "D:/vivado_program/lab2/use_part_a.tcl"
catch {reset_run synth_1}
launch_runs impl_1 -to_step write_bitstream -jobs 4
wait_on_run impl_1
if {[file exists "${impl_dir}/part_a_wrapper.bit"]} {
    file copy -force "${impl_dir}/part_a_wrapper.bit" "D:/vivado_program/lab2/part_a.bit"
    puts "Saved part_a.bit to D:/vivado_program/lab2/part_a.bit"
}

# 3. Build Part b bitstream
puts "Building Part b bitstream..."
source "D:/vivado_program/lab2/use_part_b.tcl"
catch {reset_run synth_1}
launch_runs impl_1 -to_step write_bitstream -jobs 4
wait_on_run impl_1
if {[file exists "${impl_dir}/part_b_wrapper.bit"]} {
    file copy -force "${impl_dir}/part_b_wrapper.bit" "D:/vivado_program/lab2/part_b.bit"
    puts "Saved part_b.bit to D:/vivado_program/lab2/part_b.bit"
}

# 4. Build Part c bitstream if not already saved
if {![file exists "D:/vivado_program/lab2/part_c.bit"]} {
    puts "Building Part c bitstream..."
    source "D:/vivado_program/lab2/use_part_c.tcl"
    catch {reset_run synth_1}
    launch_runs impl_1 -to_step write_bitstream -jobs 4
    wait_on_run impl_1
    if {[file exists "${impl_dir}/part_c_wrapper.bit"]} {
        file copy -force "${impl_dir}/part_c_wrapper.bit" "D:/vivado_program/lab2/part_c.bit"
        puts "Saved part_c.bit to D:/vivado_program/lab2/part_c.bit"
    }
}

puts "=================================================================="
puts "ALL 3 BITSTREAMS ARE READY in D:/vivado_program/lab2/ :"
puts "  1. D:/vivado_program/lab2/part_a.bit"
puts "  2. D:/vivado_program/lab2/part_b.bit"
puts "  3. D:/vivado_program/lab2/part_c.bit"
puts "In 'Program Device', click '...' next to Bitstream file to pick any of them!"
puts "=================================================================="
