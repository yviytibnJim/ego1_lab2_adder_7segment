
################################################################
# This is a generated script based on design: part_a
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
# source part_a_script.tcl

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
set design_name part_a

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
  set v0 [ create_bd_port -dir I v0 ]
  set v1 [ create_bd_port -dir I v1 ]
  set v2 [ create_bd_port -dir I v2 ]
  set v3 [ create_bd_port -dir I v3 ]

  # Create instance: and2_const0, and set properties
  set and2_const0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 and2_const0 ]

  # Create instance: ca_and2_a1, and set properties
  set ca_and2_a1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 ca_and2_a1 ]

  # Create instance: ca_and2_a2, and set properties
  set ca_and2_a2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 ca_and2_a2 ]

  # Create instance: comp_and2, and set properties
  set comp_and2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 comp_and2 ]

  # Create instance: comp_or2, and set properties
  set comp_or2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 comp_or2 ]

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

  # Create instance: inv_m0, and set properties
  set inv_m0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 inv_m0 ]

  # Create instance: inv_m1, and set properties
  set inv_m1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 inv_m1 ]

  # Create instance: inv_m2, and set properties
  set inv_m2 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 inv_m2 ]

  # Create instance: inv_v0, and set properties
  set inv_v0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 inv_v0 ]

  # Create instance: inv_v1, and set properties
  set inv_v1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 inv_v1 ]

  # Create instance: inv_z, and set properties
  set inv_z [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_inv:1.0 inv_z ]

  # Create instance: mux0_and0, and set properties
  set mux0_and0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 mux0_and0 ]

  # Create instance: mux0_and1, and set properties
  set mux0_and1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 mux0_and1 ]

  # Create instance: mux0_or, and set properties
  set mux0_or [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 mux0_or ]

  # Create instance: mux1_and0, and set properties
  set mux1_and0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 mux1_and0 ]

  # Create instance: mux1_and1, and set properties
  set mux1_and1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 mux1_and1 ]

  # Create instance: mux1_or, and set properties
  set mux1_or [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 mux1_or ]

  # Create instance: mux2_and0, and set properties
  set mux2_and0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 mux2_and0 ]

  # Create instance: mux2_and1, and set properties
  set mux2_and1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 mux2_and1 ]

  # Create instance: mux2_or, and set properties
  set mux2_or [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 mux2_or ]

  # Create instance: mux3_and0, and set properties
  set mux3_and0 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 mux3_and0 ]

  # Create instance: mux3_and1, and set properties
  set mux3_and1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_and2:1.0 mux3_and1 ]

  # Create instance: mux3_or, and set properties
  set mux3_or [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 mux3_or ]

  # Create instance: or2_const1, and set properties
  set or2_const1 [ create_bd_cell -type ip -vlnv xilinx.com:xup:xup_or2:1.0 or2_const1 ]

  # Create port connections
  connect_bd_net -net and2_const0_y [get_bd_ports d1_6] [get_bd_pins and2_const0/y] [get_bd_pins mux3_and1/b]
  connect_bd_net -net ca_and2_a1_y [get_bd_pins ca_and2_a1/y] [get_bd_pins mux1_and1/b]
  connect_bd_net -net ca_and2_a2_y [get_bd_pins ca_and2_a2/y] [get_bd_pins mux2_and1/b]
  connect_bd_net -net comp_and2_y [get_bd_pins comp_and2/y] [get_bd_pins inv_z/a] [get_bd_pins mux0_and1/a] [get_bd_pins mux1_and1/a] [get_bd_pins mux2_and1/a] [get_bd_pins mux3_and1/a]
  connect_bd_net -net comp_or2_y [get_bd_pins comp_and2/b] [get_bd_pins comp_or2/y]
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
  connect_bd_net -net inv_m0_y [get_bd_pins dec_and2_1/b] [get_bd_pins dec_and2_11/b] [get_bd_pins dec_and2_14/b] [get_bd_pins dec_and2_2/b] [get_bd_pins dec_and2_4/b] [get_bd_pins dec_and2_6/b] [get_bd_pins dec_and2_7/b] [get_bd_pins dec_and2_8/b] [get_bd_pins dec_and2_9/b] [get_bd_pins inv_m0/y]
  connect_bd_net -net inv_m1_y [get_bd_pins dec_and2_10/b] [get_bd_pins dec_and2_13/b] [get_bd_pins dec_and2_2/a] [get_bd_pins dec_and2_9/a] [get_bd_pins dec_and3_0/b] [get_bd_pins dec_or3_1/b] [get_bd_pins inv_m1/y]
  connect_bd_net -net inv_m2_y [get_bd_pins dec_and2_1/a] [get_bd_pins dec_and2_12/a] [get_bd_pins dec_and2_4/a] [get_bd_pins dec_and2_5/a] [get_bd_pins dec_and2_7/a] [get_bd_pins dec_or3_0/a] [get_bd_pins inv_m2/y]
  connect_bd_net -net inv_v0_y [get_bd_pins and2_const0/b] [get_bd_pins inv_v0/y] [get_bd_pins or2_const1/b]
  connect_bd_net -net inv_v1_y [get_bd_pins ca_and2_a1/b] [get_bd_pins inv_v1/y]
  connect_bd_net -net inv_z_y [get_bd_ports d1_0] [get_bd_ports d1_3] [get_bd_ports d1_4] [get_bd_ports d1_5] [get_bd_pins inv_z/y] [get_bd_pins mux0_and0/a] [get_bd_pins mux1_and0/a] [get_bd_pins mux2_and0/a] [get_bd_pins mux3_and0/a]
  connect_bd_net -net mux0_and0_y [get_bd_pins mux0_and0/y] [get_bd_pins mux0_or/a]
  connect_bd_net -net mux0_and1_y [get_bd_pins mux0_and1/y] [get_bd_pins mux0_or/b]
  connect_bd_net -net mux0_or_y [get_bd_pins dec_and2_0/b] [get_bd_pins dec_and2_3/b] [get_bd_pins dec_and3_0/c] [get_bd_pins dec_or3_1/c] [get_bd_pins inv_m0/a] [get_bd_pins mux0_or/y]
  connect_bd_net -net mux1_and0_y [get_bd_pins mux1_and0/y] [get_bd_pins mux1_or/a]
  connect_bd_net -net mux1_and1_y [get_bd_pins mux1_and1/y] [get_bd_pins mux1_or/b]
  connect_bd_net -net mux1_or_y [get_bd_pins dec_and2_12/b] [get_bd_pins dec_and2_14/a] [get_bd_pins dec_and2_3/a] [get_bd_pins dec_and2_5/b] [get_bd_pins dec_and2_6/a] [get_bd_pins dec_and2_8/a] [get_bd_pins dec_or4_0/b] [get_bd_pins inv_m1/a] [get_bd_pins mux1_or/y]
  connect_bd_net -net mux2_and0_y [get_bd_pins mux2_and0/y] [get_bd_pins mux2_or/a]
  connect_bd_net -net mux2_and1_y [get_bd_pins mux2_and1/y] [get_bd_pins mux2_or/b]
  connect_bd_net -net mux2_or_y [get_bd_pins dec_and2_0/a] [get_bd_pins dec_and2_10/a] [get_bd_pins dec_and2_11/a] [get_bd_pins dec_and2_13/a] [get_bd_pins dec_and3_0/a] [get_bd_pins dec_or3_1/a] [get_bd_pins inv_m2/a] [get_bd_pins mux2_or/y]
  connect_bd_net -net mux3_and0_y [get_bd_pins mux3_and0/y] [get_bd_pins mux3_or/a]
  connect_bd_net -net mux3_and1_y [get_bd_pins mux3_and1/y] [get_bd_pins mux3_or/b]
  connect_bd_net -net mux3_or_y [get_bd_pins dec_or4_0/a] [get_bd_pins dec_or4_1/a] [get_bd_pins dec_or4_2/a] [get_bd_pins dec_or5_0/a] [get_bd_pins mux3_or/y]
  connect_bd_net -net or2_const1_y [get_bd_ports d1_1] [get_bd_ports d1_2] [get_bd_ports seg_d0] [get_bd_ports seg_d1] [get_bd_pins or2_const1/y]
  connect_bd_net -net v0_1 [get_bd_ports v0] [get_bd_pins and2_const0/a] [get_bd_pins inv_v0/a] [get_bd_pins mux0_and0/b] [get_bd_pins mux0_and1/b] [get_bd_pins or2_const1/a]
  connect_bd_net -net v1_1 [get_bd_ports v1] [get_bd_pins ca_and2_a2/b] [get_bd_pins comp_or2/b] [get_bd_pins inv_v1/a] [get_bd_pins mux1_and0/b]
  connect_bd_net -net v2_1 [get_bd_ports v2] [get_bd_pins ca_and2_a1/a] [get_bd_pins ca_and2_a2/a] [get_bd_pins comp_or2/a] [get_bd_pins mux2_and0/b]
  connect_bd_net -net v3_1 [get_bd_ports v3] [get_bd_pins comp_and2/a] [get_bd_pins mux3_and0/b]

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


