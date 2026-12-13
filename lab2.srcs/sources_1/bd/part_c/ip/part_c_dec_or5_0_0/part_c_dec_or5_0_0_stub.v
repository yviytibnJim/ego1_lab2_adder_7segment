// Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2019.1 (win64) Build 2552052 Fri May 24 14:49:42 MDT 2019
// Date        : Tue Nov 10 16:47:47 2026
// Host        : JIM-LENOVO running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub -rename_top part_c_dec_or5_0_0 -prefix
//               part_c_dec_or5_0_0_ part_c_dec_or5_0_0_stub.v
// Design      : part_c_dec_or5_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7a35tcsg324-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "xup_or5,Vivado 2019.1" *)
module part_c_dec_or5_0_0(a, b, c, d, e, y)
/* synthesis syn_black_box black_box_pad_pin="a,b,c,d,e,y" */;
  input a;
  input b;
  input c;
  input d;
  input e;
  output y;
endmodule
