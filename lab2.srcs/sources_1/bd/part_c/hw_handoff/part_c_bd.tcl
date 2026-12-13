
################################################################
# This is a generated script based on design: part_c
#
# Though there are limitations about the generated script,
# the main purpose of this utility is to make learning
# IP Integrator Tcl commands easier.
################################################################

namespace eval _tcl {
proc get_script_folder {} {
   set script_path [file normalize [info script]]
   set script_folder [file dirname $script_path]
   return $script_folder
}
}
variable script_folder
set script_folder [_tcl::get_script_folder]

################################################################
# Check if script is running in correct Vivado version.
################################################################
set scripts_vivado_version 2019.1
set current_vivado_version [version -short]

if { [string first $scripts_vivado_version $current_vivado_version] == -1 } {
   puts ""
   catch {common::send_msg_id "BD_TCL-109" "ERROR" "This script was generated using Vivado <$scripts_vivado_version> and is being run in <$current_vivado_version> of Vivado. Please run the script in Vivado <$scripts_vivado_version> then open the design in Vivado <$current_vivado_version>. Upgrade the design by running \"Tools => Report => Report IP Status...\", then run write_bd_tcl to create an updated script."}

   return 1
}

################################################################
# START
################################################################

# To test this script, run the following commands from Vivado Tcl console:
# source part_c_script.tcl

# If there is no project opened, this script will create a
# project, but make sure you do not have an existing project
# <./myproj/project_1.xpr> in the current working folder.

set list_projs [get_projects -quiet]
if { $list_projs eq "" } {
   create_project project_1 myproj -part xc7a35tcsg324-1
   set_property BOARD_PART e-elements.com:ego1:part0:1.0 [current_project]
}


# CHANGE DESIGN NAME HERE
variable design_name
set design_name part_c

# If you do not already have an existing IP Integrator design open,
# you can create a design using the following command:
#    create_bd_design $design_name

# Creating design if needed
set errMsg ""
set nRet 0

set cur_design [current_bd_design -quiet]
set list_cells [get_bd_cells -quiet]

if { ${design_name} eq "" } {
   # USE CASES:
   #    1) Design_name not set

   set errMsg "Please set the variable <design_name> to a non-empty value."
   set nRet 1

} elseif { ${cur_design} ne "" && ${list_cells} eq "" } {
   # USE CASES:
   #    2): Current design opened AND is empty AND names same.
   #    3): Current design opened AND is empty AND names diff; design_name NOT in project.
   #    4): Current design opened AND is empty AND names diff; design_name exists in project.

   if { $cur_design ne $design_name } {
      common::send_msg_id "BD_TCL-001" "INFO" "Changing value of <design_name> from <$design_name> to <$cur_design> since current design is empty."
      set design_name [get_property NAME $cur_design]
   }
   common::send_msg_id "BD_TCL-002" "INFO" "Constructing design in IPI design <$cur_design>..."

} elseif { ${cur_design} ne "" && $list_cells ne "" && $cur_design eq $design_name } {
   # USE CASES:
   #    5) Current design opened AND has components AND same names.

   set errMsg "Design <$design_name> already exists in your project, please set the variable <design_name> to another value."
   set nRet 1
} elseif { [get_files -quiet ${design_name}.bd] ne "" } {
   # USE CASES: 
   #    6) Current opened design, has components, but diff names, design_name exists in project.
   #    7) No opened design, design_name exists in project.

   set errMsg "Design <$design_name> already exists in your project, please set the variable <design_name> to another value."
   set nRet 2

} else {
   # USE CASES:
   #    8) No opened design, design_name not in project.
   #    9) Current opened design, has components, but diff names, design_name not in project.

   common::send_msg_id "BD_TCL-003" "INFO" "Currently there is no design <$design_name> in project, so creating one..."

   create_bd_design $design_name

   common::send_msg_id "BD_TCL-004" "INFO" "Making design <$design_name> as current_bd_design."
   current_bd_design $design_name

}

common::send_msg_id "BD_TCL-005" "INFO" "Currently the variable <design_name> is equal to \"$design_name\"."

if { $nRet != 0 } {
   catch {common::send_msg_id "BD_TCL-114" "ERROR" $errMsg}
   return $nRet
}

##################################################################
# DESIGN PROCs
##################################################################



# Procedure to create entire design; Provide argument to make
# procedure reusable. If parentCell is "", will use root.
proc create_root_design { parentCell } {

  variable script_folder
  variable design_name

  if { $parentCell eq "" } {
     set parentCell [get_bd_cells /]
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_msg_id "BD_TCL-100" "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_msg_id "BD_TCL-101" "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj


  # Create interface ports

  # Create ports
  set cin [ create_bd_port -dir I cin ]
  set d0_0 [ create_bd_port -dir O d0_0 ]
  set d0_1 [ create_bd_port -dir O d0_1 ]
  set d0_2 [ create_bd_port -dir O d0_2 ]
  set d0_3 [ create_bd_port -dir O d0_3 ]
  set d0_4 [ create_bd_port -dir O d0_4 ]
  set d0_5 [ create_bd_port -dir O d0_5 ]
  set d0_6 [ create_bd_port -dir O d0_6 ]
  set d1_0 [ create_bd_port -dir O d1_0 ]
  set d1_1 [ create_bd_port -dir O d1_1 ]
  set d1_2 [ create_bd_port -dir O d1_2 ]
  set d1_3 [ create_bd_port -dir O d1_3 ]
  set d1_4 [ create_bd_port -dir O d1_4 ]
  set d1_5 [ create_bd_port -dir O d1_5 ]
  set d1_6 [ create_bd_port -dir O d1_6 ]
  set seg_d0 [ create_bd_port -dir O seg_d0 ]
  set seg_d1 [ create_bd_port -dir O seg_d1 ]
  set sw0 [ create_bd_port -dir I sw0 ]
  set sw1 [ create_bd_port -dir I sw1 ]
  set sw2 [ create_bd_port -dir I sw2 ]
  set sw3 [ create_bd_port -dir I sw3 ]
  set sw4 [ create_bd_port -dir I sw4 ]
  set sw5 [ create_bd_port -dir I sw5 ]
  set sw6 [ create_bd_port -dir I sw6 ]
  set sw7 [ create_bd_port -dir I sw7 ]

  # Create instance: dd1_and2_p0a, and set properties
  set dd1_and2_p0a [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dd1_and2_p0a ]

  # Create instance: dd1_and3_p0b, and set properties
  set dd1_and3_p0b [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and3:1.0 dd1_and3_p0b ]

  # Create instance: dd1_and3_p2, and set properties
  set dd1_and3_p2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and3:1.0 dd1_and3_p2 ]

  # Create instance: dd1_and_p1, and set properties
  set dd1_and_p1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dd1_and_p1 ]

  # Create instance: dd1_and_t1, and set properties
  set dd1_and_t1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dd1_and_t1 ]

  # Create instance: dd1_or_p0, and set properties
  set dd1_or_p0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 dd1_or_p0 ]

  # Create instance: dd1_or_p1, and set properties
  set dd1_or_p1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 dd1_or_p1 ]

  # Create instance: dd1_or_s3s2, and set properties
  set dd1_or_s3s2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 dd1_or_s3s2 ]

  # Create instance: dd2_and2_m2a, and set properties
  set dd2_and2_m2a [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dd2_and2_m2a ]

  # Create instance: dd2_and2_m2b, and set properties
  set dd2_and2_m2b [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dd2_and2_m2b ]

  # Create instance: dd2_and2_m2c, and set properties
  set dd2_and2_m2c [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dd2_and2_m2c ]

  # Create instance: dd2_and2_m3a, and set properties
  set dd2_and2_m3a [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dd2_and2_m3a ]

  # Create instance: dd2_and3_m1a, and set properties
  set dd2_and3_m1a [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and3:1.0 dd2_and3_m1a ]

  # Create instance: dd2_and3_m1c, and set properties
  set dd2_and3_m1c [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and3:1.0 dd2_and3_m1c ]

  # Create instance: dd2_and3_m3b, and set properties
  set dd2_and3_m3b [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and3:1.0 dd2_and3_m3b ]

  # Create instance: dd2_and_t0, and set properties
  set dd2_and_t0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dd2_and_t0 ]

  # Create instance: dd2_or3_m1, and set properties
  set dd2_or3_m1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or3:1.0 dd2_or3_m1 ]

  # Create instance: dd2_or3_m2, and set properties
  set dd2_or3_m2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or3:1.0 dd2_or3_m2 ]

  # Create instance: dd2_or_m3, and set properties
  set dd2_or_m3 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 dd2_or_m3 ]

  # Create instance: dd2_or_p0s1, and set properties
  set dd2_or_p0s1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 dd2_or_p0s1 ]

  # Create instance: dd2_or_t0, and set properties
  set dd2_or_t0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 dd2_or_t0 ]

  # Create instance: dec_and2_0, and set properties
  set dec_and2_0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_0 ]

  # Create instance: dec_and2_1, and set properties
  set dec_and2_1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_1 ]

  # Create instance: dec_and2_2, and set properties
  set dec_and2_2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_2 ]

  # Create instance: dec_and2_3, and set properties
  set dec_and2_3 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_3 ]

  # Create instance: dec_and2_4, and set properties
  set dec_and2_4 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_4 ]

  # Create instance: dec_and2_5, and set properties
  set dec_and2_5 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_5 ]

  # Create instance: dec_and2_6, and set properties
  set dec_and2_6 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_6 ]

  # Create instance: dec_and2_7, and set properties
  set dec_and2_7 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_7 ]

  # Create instance: dec_and2_8, and set properties
  set dec_and2_8 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_8 ]

  # Create instance: dec_and2_9, and set properties
  set dec_and2_9 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_9 ]

  # Create instance: dec_and2_10, and set properties
  set dec_and2_10 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_10 ]

  # Create instance: dec_and2_11, and set properties
  set dec_and2_11 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_11 ]

  # Create instance: dec_and2_12, and set properties
  set dec_and2_12 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_12 ]

  # Create instance: dec_and2_13, and set properties
  set dec_and2_13 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_13 ]

  # Create instance: dec_and2_14, and set properties
  set dec_and2_14 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 dec_and2_14 ]

  # Create instance: dec_and3_0, and set properties
  set dec_and3_0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and3:1.0 dec_and3_0 ]

  # Create instance: dec_or2_0, and set properties
  set dec_or2_0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 dec_or2_0 ]

  # Create instance: dec_or3_0, and set properties
  set dec_or3_0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or3:1.0 dec_or3_0 ]

  # Create instance: dec_or3_1, and set properties
  set dec_or3_1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or3:1.0 dec_or3_1 ]

  # Create instance: dec_or4_0, and set properties
  set dec_or4_0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or4:1.0 dec_or4_0 ]

  # Create instance: dec_or4_1, and set properties
  set dec_or4_1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or4:1.0 dec_or4_1 ]

  # Create instance: dec_or4_2, and set properties
  set dec_or4_2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or4:1.0 dec_or4_2 ]

  # Create instance: dec_or5_0, and set properties
  set dec_or5_0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or5:1.0 dec_or5_0 ]

  # Create instance: fa0_and1, and set properties
  set fa0_and1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 fa0_and1 ]

  # Create instance: fa0_and2, and set properties
  set fa0_and2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 fa0_and2 ]

  # Create instance: fa0_or, and set properties
  set fa0_or [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 fa0_or ]

  # Create instance: fa0_xor1, and set properties
  set fa0_xor1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 fa0_xor1 ]

  # Create instance: fa0_xor2, and set properties
  set fa0_xor2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 fa0_xor2 ]

  # Create instance: fa1_and1, and set properties
  set fa1_and1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 fa1_and1 ]

  # Create instance: fa1_and2, and set properties
  set fa1_and2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 fa1_and2 ]

  # Create instance: fa1_or, and set properties
  set fa1_or [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 fa1_or ]

  # Create instance: fa1_xor1, and set properties
  set fa1_xor1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 fa1_xor1 ]

  # Create instance: fa1_xor2, and set properties
  set fa1_xor2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 fa1_xor2 ]

  # Create instance: fa2_and1, and set properties
  set fa2_and1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 fa2_and1 ]

  # Create instance: fa2_and2, and set properties
  set fa2_and2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 fa2_and2 ]

  # Create instance: fa2_or, and set properties
  set fa2_or [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 fa2_or ]

  # Create instance: fa2_xor1, and set properties
  set fa2_xor1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 fa2_xor1 ]

  # Create instance: fa2_xor2, and set properties
  set fa2_xor2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 fa2_xor2 ]

  # Create instance: fa3_and1, and set properties
  set fa3_and1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 fa3_and1 ]

  # Create instance: fa3_and2, and set properties
  set fa3_and2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 fa3_and2 ]

  # Create instance: fa3_or, and set properties
  set fa3_or [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 fa3_or ]

  # Create instance: fa3_xor1, and set properties
  set fa3_xor1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 fa3_xor1 ]

  # Create instance: fa3_xor2, and set properties
  set fa3_xor2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_xor2:1.0 fa3_xor2 ]

  # Create instance: hex1_and_f, and set properties
  set hex1_and_f [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 hex1_and_f ]

  # Create instance: hex1_or_ad, and set properties
  set hex1_or_ad [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 hex1_or_ad ]

  # Create instance: hex1_or_c, and set properties
  set hex1_or_c [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 hex1_or_c ]

  # Create instance: inv_c4, and set properties
  set inv_c4 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 inv_c4 ]

  # Create instance: inv_m0, and set properties
  set inv_m0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 inv_m0 ]

  # Create instance: inv_m1, and set properties
  set inv_m1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 inv_m1 ]

  # Create instance: inv_m2, and set properties
  set inv_m2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 inv_m2 ]

  # Create instance: inv_p0, and set properties
  set inv_p0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 inv_p0 ]

  # Create instance: inv_p1, and set properties
  set inv_p1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 inv_p1 ]

  # Create instance: inv_p2, and set properties
  set inv_p2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 inv_p2 ]

  # Create instance: inv_s1, and set properties
  set inv_s1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 inv_s1 ]

  # Create instance: inv_s2, and set properties
  set inv_s2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 inv_s2 ]

  # Create instance: inv_s3, and set properties
  set inv_s3 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 inv_s3 ]

  # Create instance: inv_sw0, and set properties
  set inv_sw0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 inv_sw0 ]

  # Create instance: inv_t0, and set properties
  set inv_t0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 inv_t0 ]

  # Create instance: inv_t1, and set properties
  set inv_t1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 inv_t1 ]

  # Create instance: or2_const1, and set properties
  set or2_const1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 or2_const1 ]

  # Create port connections
  connect_bd_net -net cin_1 [get_bd_ports cin] [get_bd_pins fa0_and2/b] [get_bd_pins fa0_xor2/b]
  connect_bd_net -net dd1_and2_p0a_y [get_bd_pins dd1_and2_p0a/y] [get_bd_pins dd1_or_p0/a]
  connect_bd_net -net dd1_and3_p0b_y [get_bd_pins dd1_and3_p0b/y] [get_bd_pins dd1_or_p0/b]
  connect_bd_net -net dd1_and3_p2_y [get_bd_pins dd1_and3_p2/y] [get_bd_pins dd2_and2_m2a/a] [get_bd_pins dd2_and2_m3a/a] [get_bd_pins dd2_or_t0/a] [get_bd_pins inv_p2/a]
  connect_bd_net -net dd1_and_p1_y [get_bd_pins dd1_and_p1/y] [get_bd_pins dd2_and3_m1c/a] [get_bd_pins dd2_and3_m3b/a] [get_bd_pins dd2_and_t0/a] [get_bd_pins inv_p1/a]
  connect_bd_net -net dd1_and_t1_y [get_bd_ports d1_6] [get_bd_pins dd1_and_t1/y] [get_bd_pins hex1_or_ad/a] [get_bd_pins inv_t1/a]
  connect_bd_net -net dd1_or_p0_y [get_bd_pins dd1_or_p0/y] [get_bd_pins dd2_and2_m2b/b] [get_bd_pins dd2_and2_m2c/a] [get_bd_pins dd2_and3_m1c/b] [get_bd_pins dd2_or_p0s1/a] [get_bd_pins inv_p0/a]
  connect_bd_net -net dd1_or_p1_y [get_bd_pins dd1_and_p1/b] [get_bd_pins dd1_or_p1/y]
  connect_bd_net -net dd1_or_s3s2_y [get_bd_pins dd1_and_t1/b] [get_bd_pins dd1_or_s3s2/y]
  connect_bd_net -net dd2_and2_m2a_y [get_bd_pins dd2_and2_m2a/y] [get_bd_pins dd2_or3_m1/b] [get_bd_pins dd2_or3_m2/a]
  connect_bd_net -net dd2_and2_m2b_y [get_bd_pins dd2_and2_m2b/y] [get_bd_pins dd2_or3_m2/b]
  connect_bd_net -net dd2_and2_m2c_y [get_bd_pins dd2_and2_m2c/y] [get_bd_pins dd2_or3_m2/c]
  connect_bd_net -net dd2_and2_m3a_y [get_bd_pins dd2_and2_m3a/y] [get_bd_pins dd2_or_m3/a]
  connect_bd_net -net dd2_and3_m1a_y [get_bd_pins dd2_and3_m1a/y] [get_bd_pins dd2_or3_m1/a]
  connect_bd_net -net dd2_and3_m1c_y [get_bd_pins dd2_and3_m1c/y] [get_bd_pins dd2_or3_m1/c]
  connect_bd_net -net dd2_and3_m3b_y [get_bd_pins dd2_and3_m3b/y] [get_bd_pins dd2_or_m3/b]
  connect_bd_net -net dd2_and_t0_y [get_bd_pins dd2_and_t0/y] [get_bd_pins dd2_or_t0/b]
  connect_bd_net -net dd2_or3_m1_y [get_bd_pins dd2_or3_m1/y] [get_bd_pins dec_and2_12/b] [get_bd_pins dec_and2_14/a] [get_bd_pins dec_and2_3/a] [get_bd_pins dec_and2_5/b] [get_bd_pins dec_and2_6/a] [get_bd_pins dec_and2_8/a] [get_bd_pins dec_or4_0/b] [get_bd_pins inv_m1/a]
  connect_bd_net -net dd2_or3_m2_y [get_bd_pins dd2_or3_m2/y] [get_bd_pins dec_and2_0/a] [get_bd_pins dec_and2_10/a] [get_bd_pins dec_and2_11/a] [get_bd_pins dec_and2_13/a] [get_bd_pins dec_and3_0/a] [get_bd_pins dec_or3_1/a] [get_bd_pins inv_m2/a]
  connect_bd_net -net dd2_or_m3_y [get_bd_pins dd2_or_m3/y] [get_bd_pins dec_or4_0/a] [get_bd_pins dec_or4_1/a] [get_bd_pins dec_or4_2/a] [get_bd_pins dec_or5_0/a]
  connect_bd_net -net dd2_or_p0s1_y [get_bd_pins dd2_and_t0/b] [get_bd_pins dd2_or_p0s1/y]
  connect_bd_net -net dd2_or_t0_y [get_bd_pins dd2_or_t0/y] [get_bd_pins hex1_or_c/b] [get_bd_pins inv_t0/a]
  connect_bd_net -net dec_and2_0_y [get_bd_pins dec_and2_0/y] [get_bd_pins dec_or4_0/c]
  connect_bd_net -net dec_and2_10_y [get_bd_pins dec_and2_10/y] [get_bd_pins dec_or4_1/c]
  connect_bd_net -net dec_and2_11_y [get_bd_pins dec_and2_11/y] [get_bd_pins dec_or4_1/d]
  connect_bd_net -net dec_and2_12_y [get_bd_pins dec_and2_12/y] [get_bd_pins dec_or4_2/b]
  connect_bd_net -net dec_and2_13_y [get_bd_pins dec_and2_13/y] [get_bd_pins dec_or4_2/c]
  connect_bd_net -net dec_and2_14_y [get_bd_pins dec_and2_14/y] [get_bd_pins dec_or4_2/d]
  connect_bd_net -net dec_and2_1_y [get_bd_pins dec_and2_1/y] [get_bd_pins dec_or4_0/d]
  connect_bd_net -net dec_and2_2_y [get_bd_pins dec_and2_2/y] [get_bd_pins dec_or3_0/b]
  connect_bd_net -net dec_and2_3_y [get_bd_pins dec_and2_3/y] [get_bd_pins dec_or3_0/c]
  connect_bd_net -net dec_and2_4_y [get_bd_pins dec_and2_4/y] [get_bd_pins dec_or5_0/b]
  connect_bd_net -net dec_and2_5_y [get_bd_pins dec_and2_5/y] [get_bd_pins dec_or5_0/c]
  connect_bd_net -net dec_and2_6_y [get_bd_pins dec_and2_6/y] [get_bd_pins dec_or5_0/d]
  connect_bd_net -net dec_and2_7_y [get_bd_pins dec_and2_7/y] [get_bd_pins dec_or2_0/a]
  connect_bd_net -net dec_and2_8_y [get_bd_pins dec_and2_8/y] [get_bd_pins dec_or2_0/b]
  connect_bd_net -net dec_and2_9_y [get_bd_pins dec_and2_9/y] [get_bd_pins dec_or4_1/b]
  connect_bd_net -net dec_and3_0_y [get_bd_pins dec_and3_0/y] [get_bd_pins dec_or5_0/e]
  connect_bd_net -net dec_or2_0_y [get_bd_ports d0_4] [get_bd_pins dec_or2_0/y]
  connect_bd_net -net dec_or3_0_y [get_bd_ports d0_1] [get_bd_pins dec_or3_0/y]
  connect_bd_net -net dec_or3_1_y [get_bd_ports d0_2] [get_bd_pins dec_or3_1/y]
  connect_bd_net -net dec_or4_0_y [get_bd_ports d0_0] [get_bd_pins dec_or4_0/y]
  connect_bd_net -net dec_or4_1_y [get_bd_ports d0_5] [get_bd_pins dec_or4_1/y]
  connect_bd_net -net dec_or4_2_y [get_bd_ports d0_6] [get_bd_pins dec_or4_2/y]
  connect_bd_net -net dec_or5_0_y [get_bd_ports d0_3] [get_bd_pins dec_or5_0/y]
  connect_bd_net -net fa0_and1_y [get_bd_pins fa0_and1/y] [get_bd_pins fa0_or/a]
  connect_bd_net -net fa0_and2_y [get_bd_pins fa0_and2/y] [get_bd_pins fa0_or/b]
  connect_bd_net -net fa0_or_y [get_bd_pins fa0_or/y] [get_bd_pins fa1_and2/b] [get_bd_pins fa1_xor2/b]
  connect_bd_net -net fa0_xor1_y [get_bd_pins fa0_and2/a] [get_bd_pins fa0_xor1/y] [get_bd_pins fa0_xor2/a]
  connect_bd_net -net fa0_xor2_y [get_bd_pins dec_and2_0/b] [get_bd_pins dec_and2_3/b] [get_bd_pins dec_and3_0/c] [get_bd_pins dec_or3_1/c] [get_bd_pins fa0_xor2/y] [get_bd_pins inv_m0/a]
  connect_bd_net -net fa1_and1_y [get_bd_pins fa1_and1/y] [get_bd_pins fa1_or/a]
  connect_bd_net -net fa1_and2_y [get_bd_pins fa1_and2/y] [get_bd_pins fa1_or/b]
  connect_bd_net -net fa1_or_y [get_bd_pins fa1_or/y] [get_bd_pins fa2_and2/b] [get_bd_pins fa2_xor2/b]
  connect_bd_net -net fa1_xor1_y [get_bd_pins fa1_and2/a] [get_bd_pins fa1_xor1/y] [get_bd_pins fa1_xor2/a]
  connect_bd_net -net fa1_xor2_y [get_bd_pins dd2_and2_m2c/b] [get_bd_pins dd2_and2_m3a/b] [get_bd_pins dd2_and3_m1a/c] [get_bd_pins dd2_or_p0s1/b] [get_bd_pins fa1_xor2/y] [get_bd_pins inv_s1/a]
  connect_bd_net -net fa2_and1_y [get_bd_pins fa2_and1/y] [get_bd_pins fa2_or/a]
  connect_bd_net -net fa2_and2_y [get_bd_pins fa2_and2/y] [get_bd_pins fa2_or/b]
  connect_bd_net -net fa2_or_y [get_bd_pins fa2_or/y] [get_bd_pins fa3_and2/b] [get_bd_pins fa3_xor2/b]
  connect_bd_net -net fa2_xor1_y [get_bd_pins fa2_and2/a] [get_bd_pins fa2_xor1/y] [get_bd_pins fa2_xor2/a]
  connect_bd_net -net fa2_xor2_y [get_bd_pins dd1_and2_p0a/b] [get_bd_pins dd1_or_p1/b] [get_bd_pins dd1_or_s3s2/b] [get_bd_pins fa2_xor2/y] [get_bd_pins inv_s2/a]
  connect_bd_net -net fa3_and1_y [get_bd_pins fa3_and1/y] [get_bd_pins fa3_or/a]
  connect_bd_net -net fa3_and2_y [get_bd_pins fa3_and2/y] [get_bd_pins fa3_or/b]
  connect_bd_net -net fa3_or_y [get_bd_pins dd1_and3_p0b/a] [get_bd_pins dd1_and3_p2/a] [get_bd_pins dd1_and_t1/a] [get_bd_pins fa3_or/y] [get_bd_pins inv_c4/a]
  connect_bd_net -net fa3_xor1_y [get_bd_pins fa3_and2/a] [get_bd_pins fa3_xor1/y] [get_bd_pins fa3_xor2/a]
  connect_bd_net -net fa3_xor2_y [get_bd_pins dd1_and3_p0b/b] [get_bd_pins dd1_and_p1/a] [get_bd_pins dd1_or_s3s2/a] [get_bd_pins fa3_xor2/y] [get_bd_pins inv_s3/a]
  connect_bd_net -net hex1_and_f_y [get_bd_ports d1_5] [get_bd_pins hex1_and_f/y]
  connect_bd_net -net hex1_or_ad_y [get_bd_ports d1_0] [get_bd_ports d1_3] [get_bd_pins hex1_or_ad/y]
  connect_bd_net -net hex1_or_c_y [get_bd_ports d1_2] [get_bd_pins hex1_or_c/y]
  connect_bd_net -net inv_c4_y [get_bd_pins dd1_and2_p0a/a] [get_bd_pins dd1_or_p1/a] [get_bd_pins inv_c4/y]
  connect_bd_net -net inv_m0_y [get_bd_pins dec_and2_1/b] [get_bd_pins dec_and2_11/b] [get_bd_pins dec_and2_14/b] [get_bd_pins dec_and2_2/b] [get_bd_pins dec_and2_4/b] [get_bd_pins dec_and2_6/b] [get_bd_pins dec_and2_7/b] [get_bd_pins dec_and2_8/b] [get_bd_pins dec_and2_9/b] [get_bd_pins inv_m0/y]
  connect_bd_net -net inv_m1_y [get_bd_pins dec_and2_10/b] [get_bd_pins dec_and2_13/b] [get_bd_pins dec_and2_2/a] [get_bd_pins dec_and2_9/a] [get_bd_pins dec_and3_0/b] [get_bd_pins dec_or3_1/b] [get_bd_pins inv_m1/y]
  connect_bd_net -net inv_m2_y [get_bd_pins dec_and2_1/a] [get_bd_pins dec_and2_12/a] [get_bd_pins dec_and2_4/a] [get_bd_pins dec_and2_5/a] [get_bd_pins dec_and2_7/a] [get_bd_pins dec_or3_0/a] [get_bd_pins inv_m2/y]
  connect_bd_net -net inv_p0_y [get_bd_pins dd2_and3_m3b/b] [get_bd_pins inv_p0/y]
  connect_bd_net -net inv_p1_y [get_bd_pins dd2_and2_m2b/a] [get_bd_pins dd2_and3_m1a/b] [get_bd_pins inv_p1/y]
  connect_bd_net -net inv_p2_y [get_bd_pins dd2_and3_m1a/a] [get_bd_pins inv_p2/y]
  connect_bd_net -net inv_s1_y [get_bd_pins dd2_and2_m2a/b] [get_bd_pins dd2_and3_m1c/c] [get_bd_pins dd2_and3_m3b/c] [get_bd_pins inv_s1/y]
  connect_bd_net -net inv_s2_y [get_bd_pins dd1_and3_p0b/c] [get_bd_pins dd1_and3_p2/c] [get_bd_pins inv_s2/y]
  connect_bd_net -net inv_s3_y [get_bd_pins dd1_and3_p2/b] [get_bd_pins inv_s3/y]
  connect_bd_net -net inv_sw0_y [get_bd_pins inv_sw0/y] [get_bd_pins or2_const1/b]
  connect_bd_net -net inv_t0_y [get_bd_ports d1_4] [get_bd_pins hex1_and_f/b] [get_bd_pins hex1_or_ad/b] [get_bd_pins inv_t0/y]
  connect_bd_net -net inv_t1_y [get_bd_pins hex1_and_f/a] [get_bd_pins hex1_or_c/a] [get_bd_pins inv_t1/y]
  connect_bd_net -net or2_const1_y [get_bd_ports d1_1] [get_bd_ports seg_d0] [get_bd_ports seg_d1] [get_bd_pins or2_const1/y]
  connect_bd_net -net sw0_1 [get_bd_ports sw0] [get_bd_pins fa0_and1/a] [get_bd_pins fa0_xor1/a] [get_bd_pins inv_sw0/a] [get_bd_pins or2_const1/a]
  connect_bd_net -net sw1_1 [get_bd_ports sw1] [get_bd_pins fa1_and1/a] [get_bd_pins fa1_xor1/a]
  connect_bd_net -net sw2_1 [get_bd_ports sw2] [get_bd_pins fa2_and1/a] [get_bd_pins fa2_xor1/a]
  connect_bd_net -net sw3_1 [get_bd_ports sw3] [get_bd_pins fa3_and1/a] [get_bd_pins fa3_xor1/a]
  connect_bd_net -net sw4_1 [get_bd_ports sw4] [get_bd_pins fa0_and1/b] [get_bd_pins fa0_xor1/b]
  connect_bd_net -net sw5_1 [get_bd_ports sw5] [get_bd_pins fa1_and1/b] [get_bd_pins fa1_xor1/b]
  connect_bd_net -net sw6_1 [get_bd_ports sw6] [get_bd_pins fa2_and1/b] [get_bd_pins fa2_xor1/b]
  connect_bd_net -net sw7_1 [get_bd_ports sw7] [get_bd_pins fa3_and1/b] [get_bd_pins fa3_xor1/b]

  # Create address segments


  # Restore current instance
  current_bd_instance $oldCurInst

  validate_bd_design
  save_bd_design
}
# End of create_root_design()


##################################################################
# MAIN FLOW
##################################################################

create_root_design ""


