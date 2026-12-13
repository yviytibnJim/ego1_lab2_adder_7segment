# ==============================================================================
# Lab 2 - Part b: 4-bit Ripple-Carry Adder (Sw(3..0) + Sw(7..4) + Cin -> LEDG, LEDR)
# Run in Vivado Tcl Console: source D:/vivado_program/lab2/create_part_b.tcl
# ==============================================================================

set bd_name "part_b"
set proj_dir [get_property DIRECTORY [current_project]]
set proj_name [current_project]

if {[get_files -quiet "lab2_design.bd"] ne ""} {
    set old_bd [get_bd_designs -quiet "lab2_design"]
    if {$old_bd ne ""} { catch {close_bd_design $old_bd} }
    catch {remove_files [get_files -quiet "lab2_design.bd"]}
    catch {file delete -force "${proj_dir}/${proj_name}.srcs/sources_1/bd/lab2_design"}
}

if {[get_files -quiet "${bd_name}.bd"] ne ""} {
    set old_bd [get_bd_designs -quiet $bd_name]
    if {$old_bd ne ""} { catch {close_bd_design $old_bd} }
    catch {remove_files [get_files -quiet "${bd_name}_wrapper.v"]}
    catch {remove_files [get_files -quiet "${bd_name}.bd"]}
    catch {file delete -force "${proj_dir}/${proj_name}.srcs/sources_1/bd/${bd_name}"}
}

create_bd_design $bd_name
current_bd_design $bd_name

# 1. Ports
for {set i 0} {$i < 8} {incr i} {
    create_bd_port -dir I "sw${i}"
    create_bd_port -dir O "led_sw${i}"
    connect_bd_net [get_bd_ports "sw${i}"] [get_bd_ports "led_sw${i}"]
}
create_bd_port -dir I cin

for {set i 0} {$i < 4} {incr i} {
    create_bd_port -dir O "s${i}"
}
create_bd_port -dir O cout

# 2. Four 1-bit Full Adders (FA0 ~ FA3)
for {set i 0} {$i < 4} {incr i} {
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 "fa${i}_xor1"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 "fa${i}_xor2"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 "fa${i}_and1"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 "fa${i}_and2"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0  "fa${i}_or"

    set b_idx [expr {$i + 4}]
    connect_bd_net [get_bd_ports "sw${i}"]       [get_bd_pins "fa${i}_xor1/a"]
    connect_bd_net [get_bd_ports "sw${i}"]       [get_bd_pins "fa${i}_and1/a"]
    connect_bd_net [get_bd_ports "sw${b_idx}"]   [get_bd_pins "fa${i}_xor1/b"]
    connect_bd_net [get_bd_ports "sw${b_idx}"]   [get_bd_pins "fa${i}_and1/b"]

    connect_bd_net [get_bd_pins "fa${i}_xor1/y"] [get_bd_pins "fa${i}_xor2/a"]
    connect_bd_net [get_bd_pins "fa${i}_xor1/y"] [get_bd_pins "fa${i}_and2/a"]
    connect_bd_net [get_bd_pins "fa${i}_xor2/y"] [get_bd_ports "s${i}"]

    connect_bd_net [get_bd_pins "fa${i}_and1/y"] [get_bd_pins "fa${i}_or/a"]
    connect_bd_net [get_bd_pins "fa${i}_and2/y"] [get_bd_pins "fa${i}_or/b"]
}

connect_bd_net [get_bd_ports cin]     [get_bd_pins fa0_xor2/b]
connect_bd_net [get_bd_ports cin]     [get_bd_pins fa0_and2/b]
connect_bd_net [get_bd_pins fa0_or/y] [get_bd_pins fa1_xor2/b]
connect_bd_net [get_bd_pins fa0_or/y] [get_bd_pins fa1_and2/b]
connect_bd_net [get_bd_pins fa1_or/y] [get_bd_pins fa2_xor2/b]
connect_bd_net [get_bd_pins fa1_or/y] [get_bd_pins fa2_and2/b]
connect_bd_net [get_bd_pins fa2_or/y] [get_bd_pins fa3_xor2/b]
connect_bd_net [get_bd_pins fa2_or/y] [get_bd_pins fa3_and2/b]
connect_bd_net [get_bd_pins fa3_or/y] [get_bd_ports cout]

# 3. Layout, Validate, Wrapper, and XDC
regenerate_bd_layout
validate_bd_design
save_bd_design

set bd_file [get_files "${bd_name}.bd"]
make_wrapper -files $bd_file -top
add_files -norecurse "${proj_dir}/${proj_name}.srcs/sources_1/bd/${bd_name}/hdl/${bd_name}_wrapper.v"
update_compile_order -fileset sources_1
set_property top "${bd_name}_wrapper" [current_fileset]
update_compile_order -fileset sources_1

set xdc_dir "${proj_dir}/${proj_name}.srcs/constrs_1/new"
file mkdir $xdc_dir
file copy -force "D:/vivado_program/lab2/part_b.xdc" "${xdc_dir}/part_b.xdc"
add_files -fileset constrs_1 -norecurse "${xdc_dir}/part_b.xdc"
foreach xdc_f [get_files -of_objects [get_filesets constrs_1] *.xdc] {
    if {[string match "*part_b.xdc" $xdc_f]} {
        set_property USED_IN_SYNTHESIS true $xdc_f
        set_property USED_IN_IMPLEMENTATION true $xdc_f
    } else {
        set_property USED_IN_SYNTHESIS false $xdc_f
        set_property USED_IN_IMPLEMENTATION false $xdc_f
    }
}
puts "=== Lab 2 Part b DONE! Ready for Generate Bitstream ==="
