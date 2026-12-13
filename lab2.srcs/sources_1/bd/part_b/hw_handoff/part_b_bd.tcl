
################################################################
# This is a generated script based on design: part_b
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
# source part_b_script.tcl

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
set design_name part_b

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
  set cout [ create_bd_port -dir O cout ]
  set led_sw0 [ create_bd_port -dir O led_sw0 ]
  set led_sw1 [ create_bd_port -dir O led_sw1 ]
  set led_sw2 [ create_bd_port -dir O led_sw2 ]
  set led_sw3 [ create_bd_port -dir O led_sw3 ]
  set led_sw4 [ create_bd_port -dir O led_sw4 ]
  set led_sw5 [ create_bd_port -dir O led_sw5 ]
  set led_sw6 [ create_bd_port -dir O led_sw6 ]
  set led_sw7 [ create_bd_port -dir O led_sw7 ]
  set s0 [ create_bd_port -dir O s0 ]
  set s1 [ create_bd_port -dir O s1 ]
  set s2 [ create_bd_port -dir O s2 ]
  set s3 [ create_bd_port -dir O s3 ]
  set sw0 [ create_bd_port -dir I sw0 ]
  set sw1 [ create_bd_port -dir I sw1 ]
  set sw2 [ create_bd_port -dir I sw2 ]
  set sw3 [ create_bd_port -dir I sw3 ]
  set sw4 [ create_bd_port -dir I sw4 ]
  set sw5 [ create_bd_port -dir I sw5 ]
  set sw6 [ create_bd_port -dir I sw6 ]
  set sw7 [ create_bd_port -dir I sw7 ]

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

  # Create port connections
  connect_bd_net -net cin_1 [get_bd_ports cin] [get_bd_pins fa0_and2/b] [get_bd_pins fa0_xor2/b]
  connect_bd_net -net fa0_and1_y [get_bd_pins fa0_and1/y] [get_bd_pins fa0_or/a]
  connect_bd_net -net fa0_and2_y [get_bd_pins fa0_and2/y] [get_bd_pins fa0_or/b]
  connect_bd_net -net fa0_or_y [get_bd_pins fa0_or/y] [get_bd_pins fa1_and2/b] [get_bd_pins fa1_xor2/b]
  connect_bd_net -net fa0_xor1_y [get_bd_pins fa0_and2/a] [get_bd_pins fa0_xor1/y] [get_bd_pins fa0_xor2/a]
  connect_bd_net -net fa0_xor2_y [get_bd_ports s0] [get_bd_pins fa0_xor2/y]
  connect_bd_net -net fa1_and1_y [get_bd_pins fa1_and1/y] [get_bd_pins fa1_or/a]
  connect_bd_net -net fa1_and2_y [get_bd_pins fa1_and2/y] [get_bd_pins fa1_or/b]
  connect_bd_net -net fa1_or_y [get_bd_pins fa1_or/y] [get_bd_pins fa2_and2/b] [get_bd_pins fa2_xor2/b]
  connect_bd_net -net fa1_xor1_y [get_bd_pins fa1_and2/a] [get_bd_pins fa1_xor1/y] [get_bd_pins fa1_xor2/a]
  connect_bd_net -net fa1_xor2_y [get_bd_ports s1] [get_bd_pins fa1_xor2/y]
  connect_bd_net -net fa2_and1_y [get_bd_pins fa2_and1/y] [get_bd_pins fa2_or/a]
  connect_bd_net -net fa2_and2_y [get_bd_pins fa2_and2/y] [get_bd_pins fa2_or/b]
  connect_bd_net -net fa2_or_y [get_bd_pins fa2_or/y] [get_bd_pins fa3_and2/b] [get_bd_pins fa3_xor2/b]
  connect_bd_net -net fa2_xor1_y [get_bd_pins fa2_and2/a] [get_bd_pins fa2_xor1/y] [get_bd_pins fa2_xor2/a]
  connect_bd_net -net fa2_xor2_y [get_bd_ports s2] [get_bd_pins fa2_xor2/y]
  connect_bd_net -net fa3_and1_y [get_bd_pins fa3_and1/y] [get_bd_pins fa3_or/a]
  connect_bd_net -net fa3_and2_y [get_bd_pins fa3_and2/y] [get_bd_pins fa3_or/b]
  connect_bd_net -net fa3_or_y [get_bd_ports cout] [get_bd_pins fa3_or/y]
  connect_bd_net -net fa3_xor1_y [get_bd_pins fa3_and2/a] [get_bd_pins fa3_xor1/y] [get_bd_pins fa3_xor2/a]
  connect_bd_net -net fa3_xor2_y [get_bd_ports s3] [get_bd_pins fa3_xor2/y]
  connect_bd_net -net sw0_1 [get_bd_ports led_sw0] [get_bd_ports sw0] [get_bd_pins fa0_and1/a] [get_bd_pins fa0_xor1/a]
  connect_bd_net -net sw1_1 [get_bd_ports led_sw1] [get_bd_ports sw1] [get_bd_pins fa1_and1/a] [get_bd_pins fa1_xor1/a]
  connect_bd_net -net sw2_1 [get_bd_ports led_sw2] [get_bd_ports sw2] [get_bd_pins fa2_and1/a] [get_bd_pins fa2_xor1/a]
  connect_bd_net -net sw3_1 [get_bd_ports led_sw3] [get_bd_ports sw3] [get_bd_pins fa3_and1/a] [get_bd_pins fa3_xor1/a]
  connect_bd_net -net sw4_1 [get_bd_ports led_sw4] [get_bd_ports sw4] [get_bd_pins fa0_and1/b] [get_bd_pins fa0_xor1/b]
  connect_bd_net -net sw5_1 [get_bd_ports led_sw5] [get_bd_ports sw5] [get_bd_pins fa1_and1/b] [get_bd_pins fa1_xor1/b]
  connect_bd_net -net sw6_1 [get_bd_ports led_sw6] [get_bd_ports sw6] [get_bd_pins fa2_and1/b] [get_bd_pins fa2_xor1/b]
  connect_bd_net -net sw7_1 [get_bd_ports led_sw7] [get_bd_ports sw7] [get_bd_pins fa3_and1/b] [get_bd_pins fa3_xor1/b]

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


