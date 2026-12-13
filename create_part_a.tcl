# ==============================================================================
# Lab 2 - Part a: 4-bit Binary (v3..v0) to 2-digit 7-Segment (HEX1 d1, HEX0 d0)
# Run in Vivado Tcl Console: source D:/vivado_program/lab2/create_part_a.tcl
# ==============================================================================

set bd_name "part_a"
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
create_bd_port -dir I v0
create_bd_port -dir I v1
create_bd_port -dir I v2
create_bd_port -dir I v3

for {set i 0} {$i < 7} {incr i} {
    create_bd_port -dir O "d1_${i}"
    create_bd_port -dir O "d0_${i}"
}
create_bd_port -dir O seg_d1
create_bd_port -dir O seg_d0

# 2. Constant 1 (v0 + ~v0) and Constant 0 (v0 * ~v0)
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0  inv_v0
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0  or2_const1
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 and2_const0

connect_bd_net [get_bd_ports v0]      [get_bd_pins inv_v0/a]
connect_bd_net [get_bd_ports v0]      [get_bd_pins or2_const1/a]
connect_bd_net [get_bd_ports v0]      [get_bd_pins and2_const0/a]
connect_bd_net [get_bd_pins inv_v0/y] [get_bd_pins or2_const1/b]
connect_bd_net [get_bd_pins inv_v0/y] [get_bd_pins and2_const0/b]

# 3. Comparator (z = v3 * (v2 + v1))
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0  comp_or2
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 comp_and2
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0  inv_z

connect_bd_net [get_bd_ports v2]         [get_bd_pins comp_or2/a]
connect_bd_net [get_bd_ports v1]         [get_bd_pins comp_or2/b]
connect_bd_net [get_bd_ports v3]         [get_bd_pins comp_and2/a]
connect_bd_net [get_bd_pins comp_or2/y]  [get_bd_pins comp_and2/b]
connect_bd_net [get_bd_pins comp_and2/y] [get_bd_pins inv_z/a]

# 4. Circuit A (A2 = v2*v1, A1 = v2*~v1, A0 = v0)
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0  inv_v1
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 ca_and2_a2
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 ca_and2_a1

connect_bd_net [get_bd_ports v1]      [get_bd_pins inv_v1/a]
connect_bd_net [get_bd_ports v2]      [get_bd_pins ca_and2_a2/a]
connect_bd_net [get_bd_ports v2]      [get_bd_pins ca_and2_a1/a]
connect_bd_net [get_bd_ports v1]      [get_bd_pins ca_and2_a2/b]
connect_bd_net [get_bd_pins inv_v1/y] [get_bd_pins ca_and2_a1/b]

# 5. Four 2-to-1 MUXes (m_i = (~z * in0) + (z * in1))
for {set i 0} {$i < 4} {incr i} {
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 "mux${i}_and0"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 "mux${i}_and1"
    create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0  "mux${i}_or"

    connect_bd_net [get_bd_pins inv_z/y]          [get_bd_pins "mux${i}_and0/a"]
    connect_bd_net [get_bd_pins comp_and2/y]      [get_bd_pins "mux${i}_and1/a"]
    connect_bd_net [get_bd_pins "mux${i}_and0/y"] [get_bd_pins "mux${i}_or/a"]
    connect_bd_net [get_bd_pins "mux${i}_and1/y"] [get_bd_pins "mux${i}_or/b"]
}

connect_bd_net [get_bd_ports v3] [get_bd_pins mux3_and0/b]
connect_bd_net [get_bd_ports v2] [get_bd_pins mux2_and0/b]
connect_bd_net [get_bd_ports v1] [get_bd_pins mux1_and0/b]
connect_bd_net [get_bd_ports v0] [get_bd_pins mux0_and0/b]

connect_bd_net [get_bd_pins and2_const0/y] [get_bd_pins mux3_and1/b]
connect_bd_net [get_bd_pins ca_and2_a2/y]  [get_bd_pins mux2_and1/b]
connect_bd_net [get_bd_pins ca_and2_a1/y]  [get_bd_pins mux1_and1/b]
connect_bd_net [get_bd_ports v0]           [get_bd_pins mux0_and1/b]

# 6. Circuit B (Tens digit HEX1: d1_0 ~ d1_6)
connect_bd_net [get_bd_pins inv_z/y]       [get_bd_ports d1_0]
connect_bd_net [get_bd_pins inv_z/y]       [get_bd_ports d1_3]
connect_bd_net [get_bd_pins inv_z/y]       [get_bd_ports d1_4]
connect_bd_net [get_bd_pins inv_z/y]       [get_bd_ports d1_5]
connect_bd_net [get_bd_pins or2_const1/y]  [get_bd_ports d1_1]
connect_bd_net [get_bd_pins or2_const1/y]  [get_bd_ports d1_2]
connect_bd_net [get_bd_pins or2_const1/y]  [get_bd_ports seg_d1]
connect_bd_net [get_bd_pins or2_const1/y]  [get_bd_ports seg_d0]
connect_bd_net [get_bd_pins and2_const0/y] [get_bd_ports d1_6]

# 7. 7-segment decoder (Ones digit HEX0: d0_0 ~ d0_6)
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 inv_m2
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 inv_m1
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 inv_m0

connect_bd_net [get_bd_pins mux2_or/y] [get_bd_pins inv_m2/a]
connect_bd_net [get_bd_pins mux1_or/y] [get_bd_pins inv_m1/a]
connect_bd_net [get_bd_pins mux0_or/y] [get_bd_pins inv_m0/a]

# Segment 0 (a): m3 + m1 + m2*m0 + ~m2*~m0
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_0
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_1
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or4:1.0  dec_or4_0

connect_bd_net [get_bd_pins mux2_or/y]    [get_bd_pins dec_and2_0/a]
connect_bd_net [get_bd_pins mux0_or/y]    [get_bd_pins dec_and2_0/b]
connect_bd_net [get_bd_pins inv_m2/y]     [get_bd_pins dec_and2_1/a]
connect_bd_net [get_bd_pins inv_m0/y]     [get_bd_pins dec_and2_1/b]
connect_bd_net [get_bd_pins mux3_or/y]    [get_bd_pins dec_or4_0/a]
connect_bd_net [get_bd_pins mux1_or/y]    [get_bd_pins dec_or4_0/b]
connect_bd_net [get_bd_pins dec_and2_0/y] [get_bd_pins dec_or4_0/c]
connect_bd_net [get_bd_pins dec_and2_1/y] [get_bd_pins dec_or4_0/d]
connect_bd_net [get_bd_pins dec_or4_0/y]  [get_bd_ports d0_0]

# Segment 1 (b): ~m2 + ~m1*~m0 + m1*m0
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_2
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_3
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or3:1.0  dec_or3_0

connect_bd_net [get_bd_pins inv_m1/y]     [get_bd_pins dec_and2_2/a]
connect_bd_net [get_bd_pins inv_m0/y]     [get_bd_pins dec_and2_2/b]
connect_bd_net [get_bd_pins mux1_or/y]    [get_bd_pins dec_and2_3/a]
connect_bd_net [get_bd_pins mux0_or/y]    [get_bd_pins dec_and2_3/b]
connect_bd_net [get_bd_pins inv_m2/y]     [get_bd_pins dec_or3_0/a]
connect_bd_net [get_bd_pins dec_and2_2/y] [get_bd_pins dec_or3_0/b]
connect_bd_net [get_bd_pins dec_and2_3/y] [get_bd_pins dec_or3_0/c]
connect_bd_net [get_bd_pins dec_or3_0/y]  [get_bd_ports d0_1]

# Segment 2 (c): m2 + ~m1 + m0
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or3:1.0 dec_or3_1

connect_bd_net [get_bd_pins mux2_or/y]   [get_bd_pins dec_or3_1/a]
connect_bd_net [get_bd_pins inv_m1/y]    [get_bd_pins dec_or3_1/b]
connect_bd_net [get_bd_pins mux0_or/y]   [get_bd_pins dec_or3_1/c]
connect_bd_net [get_bd_pins dec_or3_1/y] [get_bd_ports d0_2]

# Segment 3 (d): m3 + ~m2*~m0 + ~m2*m1 + m1*~m0 + m2*~m1*m0
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_4
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_5
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_6
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and3:1.0 dec_and3_0
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or5:1.0  dec_or5_0

connect_bd_net [get_bd_pins inv_m2/y]     [get_bd_pins dec_and2_4/a]
connect_bd_net [get_bd_pins inv_m0/y]     [get_bd_pins dec_and2_4/b]
connect_bd_net [get_bd_pins inv_m2/y]     [get_bd_pins dec_and2_5/a]
connect_bd_net [get_bd_pins mux1_or/y]    [get_bd_pins dec_and2_5/b]
connect_bd_net [get_bd_pins mux1_or/y]    [get_bd_pins dec_and2_6/a]
connect_bd_net [get_bd_pins inv_m0/y]     [get_bd_pins dec_and2_6/b]
connect_bd_net [get_bd_pins mux2_or/y]    [get_bd_pins dec_and3_0/a]
connect_bd_net [get_bd_pins inv_m1/y]     [get_bd_pins dec_and3_0/b]
connect_bd_net [get_bd_pins mux0_or/y]    [get_bd_pins dec_and3_0/c]
connect_bd_net [get_bd_pins mux3_or/y]    [get_bd_pins dec_or5_0/a]
connect_bd_net [get_bd_pins dec_and2_4/y] [get_bd_pins dec_or5_0/b]
connect_bd_net [get_bd_pins dec_and2_5/y] [get_bd_pins dec_or5_0/c]
connect_bd_net [get_bd_pins dec_and2_6/y] [get_bd_pins dec_or5_0/d]
connect_bd_net [get_bd_pins dec_and3_0/y] [get_bd_pins dec_or5_0/e]
connect_bd_net [get_bd_pins dec_or5_0/y]  [get_bd_ports d0_3]

# Segment 4 (e): ~m2*~m0 + m1*~m0
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_7
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_8
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0  dec_or2_0

connect_bd_net [get_bd_pins inv_m2/y]     [get_bd_pins dec_and2_7/a]
connect_bd_net [get_bd_pins inv_m0/y]     [get_bd_pins dec_and2_7/b]
connect_bd_net [get_bd_pins mux1_or/y]    [get_bd_pins dec_and2_8/a]
connect_bd_net [get_bd_pins inv_m0/y]     [get_bd_pins dec_and2_8/b]
connect_bd_net [get_bd_pins dec_and2_7/y] [get_bd_pins dec_or2_0/a]
connect_bd_net [get_bd_pins dec_and2_8/y] [get_bd_pins dec_or2_0/b]
connect_bd_net [get_bd_pins dec_or2_0/y]  [get_bd_ports d0_4]

# Segment 5 (f): m3 + ~m1*~m0 + m2*~m1 + m2*~m0
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_9
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_10
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_11
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or4:1.0  dec_or4_1

connect_bd_net [get_bd_pins inv_m1/y]      [get_bd_pins dec_and2_9/a]
connect_bd_net [get_bd_pins inv_m0/y]      [get_bd_pins dec_and2_9/b]
connect_bd_net [get_bd_pins mux2_or/y]     [get_bd_pins dec_and2_10/a]
connect_bd_net [get_bd_pins inv_m1/y]      [get_bd_pins dec_and2_10/b]
connect_bd_net [get_bd_pins mux2_or/y]     [get_bd_pins dec_and2_11/a]
connect_bd_net [get_bd_pins inv_m0/y]      [get_bd_pins dec_and2_11/b]
connect_bd_net [get_bd_pins mux3_or/y]     [get_bd_pins dec_or4_1/a]
connect_bd_net [get_bd_pins dec_and2_9/y]  [get_bd_pins dec_or4_1/b]
connect_bd_net [get_bd_pins dec_and2_10/y] [get_bd_pins dec_or4_1/c]
connect_bd_net [get_bd_pins dec_and2_11/y] [get_bd_pins dec_or4_1/d]
connect_bd_net [get_bd_pins dec_or4_1/y]   [get_bd_ports d0_5]

# Segment 6 (g): m3 + ~m2*m1 + m2*~m1 + m1*~m0
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_12
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_13
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_14
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or4:1.0  dec_or4_2

connect_bd_net [get_bd_pins inv_m2/y]      [get_bd_pins dec_and2_12/a]
connect_bd_net [get_bd_pins mux1_or/y]     [get_bd_pins dec_and2_12/b]
connect_bd_net [get_bd_pins mux2_or/y]     [get_bd_pins dec_and2_13/a]
connect_bd_net [get_bd_pins inv_m1/y]      [get_bd_pins dec_and2_13/b]
connect_bd_net [get_bd_pins mux1_or/y]     [get_bd_pins dec_and2_14/a]
connect_bd_net [get_bd_pins inv_m0/y]      [get_bd_pins dec_and2_14/b]
connect_bd_net [get_bd_pins mux3_or/y]     [get_bd_pins dec_or4_2/a]
connect_bd_net [get_bd_pins dec_and2_12/y] [get_bd_pins dec_or4_2/b]
connect_bd_net [get_bd_pins dec_and2_13/y] [get_bd_pins dec_or4_2/c]
connect_bd_net [get_bd_pins dec_and2_14/y] [get_bd_pins dec_or4_2/d]
connect_bd_net [get_bd_pins dec_or4_2/y]   [get_bd_ports d0_6]

# 8. Layout, Validate, Wrapper, and XDC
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
file copy -force "D:/vivado_program/lab2/part_a.xdc" "${xdc_dir}/part_a.xdc"
add_files -fileset constrs_1 -norecurse "${xdc_dir}/part_a.xdc"
foreach xdc_f [get_files -of_objects [get_filesets constrs_1] *.xdc] {
    if {[string match "*part_a.xdc" $xdc_f]} {
        set_property USED_IN_SYNTHESIS true $xdc_f
        set_property USED_IN_IMPLEMENTATION true $xdc_f
    } else {
        set_property USED_IN_SYNTHESIS false $xdc_f
        set_property USED_IN_IMPLEMENTATION false $xdc_f
    }
}
puts "=== Lab 2 Part a DONE! Ready for Generate Bitstream ==="
