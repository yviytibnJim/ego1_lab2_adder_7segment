# ==============================================================================
# Lab 2 - Part c: 4-bit Adder + 5-bit Binary to Decimal (00~31 on HEX1, HEX0)
# Uses Part b 4-bit Ripple-Carry Adder + Double Dabble (5-bit to BCD) + 7-Seg
# Run in Vivado Tcl Console: source D:/vivado_program/lab2/create_part_c.tcl
# ==============================================================================

set bd_name "part_c"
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
}
create_bd_port -dir I cin

for {set i 0} {$i < 7} {incr i} {
    create_bd_port -dir O "d1_${i}"
    create_bd_port -dir O "d0_${i}"
}
create_bd_port -dir O seg_d1
create_bd_port -dir O seg_d0

# 2. Constant 1 (sw0 + ~sw0)
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0  inv_sw0
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0  or2_const1

connect_bd_net [get_bd_ports sw0]      [get_bd_pins inv_sw0/a]
connect_bd_net [get_bd_ports sw0]      [get_bd_pins or2_const1/a]
connect_bd_net [get_bd_pins inv_sw0/y] [get_bd_pins or2_const1/b]

# 3. Part b 4-bit Ripple-Carry Adder (5-bit result: c4, s3, s2, s1, s0; range 0..31)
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

# 4. 5-bit Binary to BCD Converter (Double Dabble Stage 1 + Stage 2)
#    Inputs : c4 = fa3_or/y, s3 = fa3_xor2/y, s2 = fa2_xor2/y, s1 = fa1_xor2/y, s0 = fa0_xor2/y
#    Outputs: Tens (t1, t0) in 0..3; Ones (m3, m2, m1, m0) in 0..9

# 4a. Double Dabble Stage 1: Add-3 if >= 5 on (0, c4, s3, s2) -> (t1, p2, p1, p0)
#     t1 = c4 * (s3 + s2)
#     p2 = c4 * ~s3 * ~s2
#     p1 = s3 * (~c4 + s2)
#     p0 = (~c4 * s2) + (c4 * s3 * ~s2)
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0  inv_c4
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0  inv_s3
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0  inv_s2
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0  dd1_or_s3s2
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dd1_and_t1
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and3:1.0 dd1_and3_p2
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0  dd1_or_p1
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dd1_and_p1
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dd1_and2_p0a
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and3:1.0 dd1_and3_p0b
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0  dd1_or_p0

connect_bd_net [get_bd_pins fa3_or/y]   [get_bd_pins inv_c4/a]
connect_bd_net [get_bd_pins fa3_xor2/y] [get_bd_pins inv_s3/a]
connect_bd_net [get_bd_pins fa2_xor2/y] [get_bd_pins inv_s2/a]

connect_bd_net [get_bd_pins fa3_xor2/y]    [get_bd_pins dd1_or_s3s2/a]
connect_bd_net [get_bd_pins fa2_xor2/y]    [get_bd_pins dd1_or_s3s2/b]
connect_bd_net [get_bd_pins fa3_or/y]      [get_bd_pins dd1_and_t1/a]
connect_bd_net [get_bd_pins dd1_or_s3s2/y] [get_bd_pins dd1_and_t1/b]

connect_bd_net [get_bd_pins fa3_or/y]   [get_bd_pins dd1_and3_p2/a]
connect_bd_net [get_bd_pins inv_s3/y]   [get_bd_pins dd1_and3_p2/b]
connect_bd_net [get_bd_pins inv_s2/y]   [get_bd_pins dd1_and3_p2/c]

connect_bd_net [get_bd_pins inv_c4/y]     [get_bd_pins dd1_or_p1/a]
connect_bd_net [get_bd_pins fa2_xor2/y]   [get_bd_pins dd1_or_p1/b]
connect_bd_net [get_bd_pins fa3_xor2/y]   [get_bd_pins dd1_and_p1/a]
connect_bd_net [get_bd_pins dd1_or_p1/y]  [get_bd_pins dd1_and_p1/b]

connect_bd_net [get_bd_pins inv_c4/y]       [get_bd_pins dd1_and2_p0a/a]
connect_bd_net [get_bd_pins fa2_xor2/y]     [get_bd_pins dd1_and2_p0a/b]
connect_bd_net [get_bd_pins fa3_or/y]       [get_bd_pins dd1_and3_p0b/a]
connect_bd_net [get_bd_pins fa3_xor2/y]     [get_bd_pins dd1_and3_p0b/b]
connect_bd_net [get_bd_pins inv_s2/y]       [get_bd_pins dd1_and3_p0b/c]
connect_bd_net [get_bd_pins dd1_and2_p0a/y] [get_bd_pins dd1_or_p0/a]
connect_bd_net [get_bd_pins dd1_and3_p0b/y] [get_bd_pins dd1_or_p0/b]

# 4b. Double Dabble Stage 2: Add-3 if >= 5 on (p2, p1, p0, s1) -> (t0, m3, m2, m1)
#     t0 = p2 + p1 * (p0 + s1)
#     m3 = (p2 * s1) + (p1 * ~p0 * ~s1)
#     m2 = (p2 * ~s1) + (~p1 * p0) + (p0 * s1)
#     m1 = (~p2 * ~p1 * s1) + (p2 * ~s1) + (p1 * p0 * ~s1)
#     m0 = s0
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0  inv_p2
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0  inv_p1
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0  inv_p0
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0  inv_s1

create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0  dd2_or_p0s1
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dd2_and_t0
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0  dd2_or_t0

create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dd2_and2_m3a
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and3:1.0 dd2_and3_m3b
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0  dd2_or_m3

create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dd2_and2_m2a
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dd2_and2_m2b
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dd2_and2_m2c
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or3:1.0  dd2_or3_m2

create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and3:1.0 dd2_and3_m1a
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and3:1.0 dd2_and3_m1c
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or3:1.0  dd2_or3_m1

connect_bd_net [get_bd_pins dd1_and3_p2/y] [get_bd_pins inv_p2/a]
connect_bd_net [get_bd_pins dd1_and_p1/y]  [get_bd_pins inv_p1/a]
connect_bd_net [get_bd_pins dd1_or_p0/y]   [get_bd_pins inv_p0/a]
connect_bd_net [get_bd_pins fa1_xor2/y]    [get_bd_pins inv_s1/a]

# t0
connect_bd_net [get_bd_pins dd1_or_p0/y]   [get_bd_pins dd2_or_p0s1/a]
connect_bd_net [get_bd_pins fa1_xor2/y]    [get_bd_pins dd2_or_p0s1/b]
connect_bd_net [get_bd_pins dd1_and_p1/y]  [get_bd_pins dd2_and_t0/a]
connect_bd_net [get_bd_pins dd2_or_p0s1/y] [get_bd_pins dd2_and_t0/b]
connect_bd_net [get_bd_pins dd1_and3_p2/y] [get_bd_pins dd2_or_t0/a]
connect_bd_net [get_bd_pins dd2_and_t0/y]  [get_bd_pins dd2_or_t0/b]

# m3
connect_bd_net [get_bd_pins dd1_and3_p2/y]  [get_bd_pins dd2_and2_m3a/a]
connect_bd_net [get_bd_pins fa1_xor2/y]     [get_bd_pins dd2_and2_m3a/b]
connect_bd_net [get_bd_pins dd1_and_p1/y]   [get_bd_pins dd2_and3_m3b/a]
connect_bd_net [get_bd_pins inv_p0/y]       [get_bd_pins dd2_and3_m3b/b]
connect_bd_net [get_bd_pins inv_s1/y]       [get_bd_pins dd2_and3_m3b/c]
connect_bd_net [get_bd_pins dd2_and2_m3a/y] [get_bd_pins dd2_or_m3/a]
connect_bd_net [get_bd_pins dd2_and3_m3b/y] [get_bd_pins dd2_or_m3/b]

# m2
connect_bd_net [get_bd_pins dd1_and3_p2/y]  [get_bd_pins dd2_and2_m2a/a]
connect_bd_net [get_bd_pins inv_s1/y]       [get_bd_pins dd2_and2_m2a/b]
connect_bd_net [get_bd_pins inv_p1/y]       [get_bd_pins dd2_and2_m2b/a]
connect_bd_net [get_bd_pins dd1_or_p0/y]    [get_bd_pins dd2_and2_m2b/b]
connect_bd_net [get_bd_pins dd1_or_p0/y]    [get_bd_pins dd2_and2_m2c/a]
connect_bd_net [get_bd_pins fa1_xor2/y]     [get_bd_pins dd2_and2_m2c/b]
connect_bd_net [get_bd_pins dd2_and2_m2a/y] [get_bd_pins dd2_or3_m2/a]
connect_bd_net [get_bd_pins dd2_and2_m2b/y] [get_bd_pins dd2_or3_m2/b]
connect_bd_net [get_bd_pins dd2_and2_m2c/y] [get_bd_pins dd2_or3_m2/c]

# m1 (reuses dd2_and2_m2a = p2 * ~s1)
connect_bd_net [get_bd_pins inv_p2/y]       [get_bd_pins dd2_and3_m1a/a]
connect_bd_net [get_bd_pins inv_p1/y]       [get_bd_pins dd2_and3_m1a/b]
connect_bd_net [get_bd_pins fa1_xor2/y]     [get_bd_pins dd2_and3_m1a/c]
connect_bd_net [get_bd_pins dd1_and_p1/y]   [get_bd_pins dd2_and3_m1c/a]
connect_bd_net [get_bd_pins dd1_or_p0/y]    [get_bd_pins dd2_and3_m1c/b]
connect_bd_net [get_bd_pins inv_s1/y]       [get_bd_pins dd2_and3_m1c/c]
connect_bd_net [get_bd_pins dd2_and3_m1a/y] [get_bd_pins dd2_or3_m1/a]
connect_bd_net [get_bd_pins dd2_and2_m2a/y] [get_bd_pins dd2_or3_m1/b]
connect_bd_net [get_bd_pins dd2_and3_m1c/y] [get_bd_pins dd2_or3_m1/c]

# 5. Circuit B (Tens digit HEX1: displays 0, 1, 2, 3 from t1, t0)
#    d1_0 (a) = t1 + ~t0
#    d1_1 (b) = 1
#    d1_2 (c) = ~t1 + t0
#    d1_3 (d) = t1 + ~t0
#    d1_4 (e) = ~t0
#    d1_5 (f) = ~t1 * ~t0
#    d1_6 (g) = t1
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0  inv_t1
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0  inv_t0
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0  hex1_or_ad
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0  hex1_or_c
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 hex1_and_f

connect_bd_net [get_bd_pins dd1_and_t1/y] [get_bd_pins inv_t1/a]
connect_bd_net [get_bd_pins dd2_or_t0/y]  [get_bd_pins inv_t0/a]

connect_bd_net [get_bd_pins dd1_and_t1/y] [get_bd_pins hex1_or_ad/a]
connect_bd_net [get_bd_pins inv_t0/y]     [get_bd_pins hex1_or_ad/b]

connect_bd_net [get_bd_pins inv_t1/y]     [get_bd_pins hex1_or_c/a]
connect_bd_net [get_bd_pins dd2_or_t0/y]  [get_bd_pins hex1_or_c/b]

connect_bd_net [get_bd_pins inv_t1/y]     [get_bd_pins hex1_and_f/a]
connect_bd_net [get_bd_pins inv_t0/y]     [get_bd_pins hex1_and_f/b]

connect_bd_net [get_bd_pins hex1_or_ad/y] [get_bd_ports d1_0]
connect_bd_net [get_bd_pins or2_const1/y] [get_bd_ports d1_1]
connect_bd_net [get_bd_pins hex1_or_c/y]  [get_bd_ports d1_2]
connect_bd_net [get_bd_pins hex1_or_ad/y] [get_bd_ports d1_3]
connect_bd_net [get_bd_pins inv_t0/y]     [get_bd_ports d1_4]
connect_bd_net [get_bd_pins hex1_and_f/y] [get_bd_ports d1_5]
connect_bd_net [get_bd_pins dd1_and_t1/y] [get_bd_ports d1_6]

connect_bd_net [get_bd_pins or2_const1/y] [get_bd_ports seg_d1]
connect_bd_net [get_bd_pins or2_const1/y] [get_bd_ports seg_d0]

# 6. 7-segment decoder from Part a (Ones digit HEX0: d0_0 ~ d0_6 from m3..m0)
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 inv_m2
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 inv_m1
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 inv_m0

connect_bd_net [get_bd_pins dd2_or3_m2/y] [get_bd_pins inv_m2/a]
connect_bd_net [get_bd_pins dd2_or3_m1/y] [get_bd_pins inv_m1/a]
connect_bd_net [get_bd_pins fa0_xor2/y]   [get_bd_pins inv_m0/a]

# Segment 0 (a)
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_0
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_1
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or4:1.0  dec_or4_0

connect_bd_net [get_bd_pins dd2_or3_m2/y] [get_bd_pins dec_and2_0/a]
connect_bd_net [get_bd_pins fa0_xor2/y]   [get_bd_pins dec_and2_0/b]
connect_bd_net [get_bd_pins inv_m2/y]     [get_bd_pins dec_and2_1/a]
connect_bd_net [get_bd_pins inv_m0/y]     [get_bd_pins dec_and2_1/b]
connect_bd_net [get_bd_pins dd2_or_m3/y]  [get_bd_pins dec_or4_0/a]
connect_bd_net [get_bd_pins dd2_or3_m1/y] [get_bd_pins dec_or4_0/b]
connect_bd_net [get_bd_pins dec_and2_0/y] [get_bd_pins dec_or4_0/c]
connect_bd_net [get_bd_pins dec_and2_1/y] [get_bd_pins dec_or4_0/d]
connect_bd_net [get_bd_pins dec_or4_0/y]  [get_bd_ports d0_0]

# Segment 1 (b)
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_2
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_3
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or3:1.0  dec_or3_0

connect_bd_net [get_bd_pins inv_m1/y]     [get_bd_pins dec_and2_2/a]
connect_bd_net [get_bd_pins inv_m0/y]     [get_bd_pins dec_and2_2/b]
connect_bd_net [get_bd_pins dd2_or3_m1/y] [get_bd_pins dec_and2_3/a]
connect_bd_net [get_bd_pins fa0_xor2/y]   [get_bd_pins dec_and2_3/b]
connect_bd_net [get_bd_pins inv_m2/y]     [get_bd_pins dec_or3_0/a]
connect_bd_net [get_bd_pins dec_and2_2/y] [get_bd_pins dec_or3_0/b]
connect_bd_net [get_bd_pins dec_and2_3/y] [get_bd_pins dec_or3_0/c]
connect_bd_net [get_bd_pins dec_or3_0/y]  [get_bd_ports d0_1]

# Segment 2 (c)
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or3:1.0 dec_or3_1

connect_bd_net [get_bd_pins dd2_or3_m2/y] [get_bd_pins dec_or3_1/a]
connect_bd_net [get_bd_pins inv_m1/y]     [get_bd_pins dec_or3_1/b]
connect_bd_net [get_bd_pins fa0_xor2/y]   [get_bd_pins dec_or3_1/c]
connect_bd_net [get_bd_pins dec_or3_1/y]  [get_bd_ports d0_2]

# Segment 3 (d)
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_4
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_5
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_6
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and3:1.0 dec_and3_0
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or5:1.0  dec_or5_0

connect_bd_net [get_bd_pins inv_m2/y]     [get_bd_pins dec_and2_4/a]
connect_bd_net [get_bd_pins inv_m0/y]     [get_bd_pins dec_and2_4/b]
connect_bd_net [get_bd_pins inv_m2/y]     [get_bd_pins dec_and2_5/a]
connect_bd_net [get_bd_pins dd2_or3_m1/y] [get_bd_pins dec_and2_5/b]
connect_bd_net [get_bd_pins dd2_or3_m1/y] [get_bd_pins dec_and2_6/a]
connect_bd_net [get_bd_pins inv_m0/y]     [get_bd_pins dec_and2_6/b]
connect_bd_net [get_bd_pins dd2_or3_m2/y] [get_bd_pins dec_and3_0/a]
connect_bd_net [get_bd_pins inv_m1/y]     [get_bd_pins dec_and3_0/b]
connect_bd_net [get_bd_pins fa0_xor2/y]   [get_bd_pins dec_and3_0/c]
connect_bd_net [get_bd_pins dd2_or_m3/y]  [get_bd_pins dec_or5_0/a]
connect_bd_net [get_bd_pins dec_and2_4/y] [get_bd_pins dec_or5_0/b]
connect_bd_net [get_bd_pins dec_and2_5/y] [get_bd_pins dec_or5_0/c]
connect_bd_net [get_bd_pins dec_and2_6/y] [get_bd_pins dec_or5_0/d]
connect_bd_net [get_bd_pins dec_and3_0/y] [get_bd_pins dec_or5_0/e]
connect_bd_net [get_bd_pins dec_or5_0/y]  [get_bd_ports d0_3]

# Segment 4 (e)
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_7
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_8
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0  dec_or2_0

connect_bd_net [get_bd_pins inv_m2/y]     [get_bd_pins dec_and2_7/a]
connect_bd_net [get_bd_pins inv_m0/y]     [get_bd_pins dec_and2_7/b]
connect_bd_net [get_bd_pins dd2_or3_m1/y] [get_bd_pins dec_and2_8/a]
connect_bd_net [get_bd_pins inv_m0/y]     [get_bd_pins dec_and2_8/b]
connect_bd_net [get_bd_pins dec_and2_7/y] [get_bd_pins dec_or2_0/a]
connect_bd_net [get_bd_pins dec_and2_8/y] [get_bd_pins dec_or2_0/b]
connect_bd_net [get_bd_pins dec_or2_0/y]  [get_bd_ports d0_4]

# Segment 5 (f)
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_9
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_10
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_11
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or4:1.0  dec_or4_1

connect_bd_net [get_bd_pins inv_m1/y]      [get_bd_pins dec_and2_9/a]
connect_bd_net [get_bd_pins inv_m0/y]      [get_bd_pins dec_and2_9/b]
connect_bd_net [get_bd_pins dd2_or3_m2/y]  [get_bd_pins dec_and2_10/a]
connect_bd_net [get_bd_pins inv_m1/y]      [get_bd_pins dec_and2_10/b]
connect_bd_net [get_bd_pins dd2_or3_m2/y]  [get_bd_pins dec_and2_11/a]
connect_bd_net [get_bd_pins inv_m0/y]      [get_bd_pins dec_and2_11/b]
connect_bd_net [get_bd_pins dd2_or_m3/y]   [get_bd_pins dec_or4_1/a]
connect_bd_net [get_bd_pins dec_and2_9/y]  [get_bd_pins dec_or4_1/b]
connect_bd_net [get_bd_pins dec_and2_10/y] [get_bd_pins dec_or4_1/c]
connect_bd_net [get_bd_pins dec_and2_11/y] [get_bd_pins dec_or4_1/d]
connect_bd_net [get_bd_pins dec_or4_1/y]   [get_bd_ports d0_5]

# Segment 6 (g)
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_12
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_13
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_14
create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or4:1.0  dec_or4_2

connect_bd_net [get_bd_pins inv_m2/y]      [get_bd_pins dec_and2_12/a]
connect_bd_net [get_bd_pins dd2_or3_m1/y]  [get_bd_pins dec_and2_12/b]
connect_bd_net [get_bd_pins dd2_or3_m2/y]  [get_bd_pins dec_and2_13/a]
connect_bd_net [get_bd_pins inv_m1/y]      [get_bd_pins dec_and2_13/b]
connect_bd_net [get_bd_pins dd2_or3_m1/y]  [get_bd_pins dec_and2_14/a]
connect_bd_net [get_bd_pins inv_m0/y]      [get_bd_pins dec_and2_14/b]
connect_bd_net [get_bd_pins dd2_or_m3/y]   [get_bd_pins dec_or4_2/a]
connect_bd_net [get_bd_pins dec_and2_12/y] [get_bd_pins dec_or4_2/b]
connect_bd_net [get_bd_pins dec_and2_13/y] [get_bd_pins dec_or4_2/c]
connect_bd_net [get_bd_pins dec_and2_14/y] [get_bd_pins dec_or4_2/d]
connect_bd_net [get_bd_pins dec_or4_2/y]   [get_bd_ports d0_6]

# 7. Layout, Validate, Wrapper, and XDC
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
file copy -force "D:/vivado_program/lab2/part_c.xdc" "${xdc_dir}/part_c.xdc"
if {[llength [get_files -quiet -of_objects [get_filesets constrs_1] "*part_c.xdc"]] == 0} {
    add_files -fileset constrs_1 -norecurse "${xdc_dir}/part_c.xdc"
}
foreach xdc_f [get_files -of_objects [get_filesets constrs_1] *.xdc] {
    if {[string match "*part_c.xdc" $xdc_f]} {
        set_property USED_IN_SYNTHESIS true $xdc_f
        set_property USED_IN_IMPLEMENTATION true $xdc_f
    } else {
        set_property USED_IN_SYNTHESIS false $xdc_f
        set_property USED_IN_IMPLEMENTATION false $xdc_f
    }
}
puts "=== Lab 2 Part c (00~31) DONE! Ready for Generate Bitstream ==="
