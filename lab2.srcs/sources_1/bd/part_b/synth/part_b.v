//Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2019.1 (win64) Build 2552052 Fri May 24 14:49:42 MDT 2019
//Date        : Tue Nov 10 17:43:41 2026
//Host        : JIM-LENOVO running 64-bit major release  (build 9200)
//Command     : generate_target part_b.bd
//Design      : part_b
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "part_b,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=part_b,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=20,numReposBlks=20,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=0,numPkgbdBlks=0,bdsource=USER,synth_mode=OOC_per_IP}" *) (* HW_HANDOFF = "part_b.hwdef" *) 
module part_b
   (cin,
    cout,
    led_sw0,
    led_sw1,
    led_sw2,
    led_sw3,
    led_sw4,
    led_sw5,
    led_sw6,
    led_sw7,
    s0,
    s1,
    s2,
    s3,
    sw0,
    sw1,
    sw2,
    sw3,
    sw4,
    sw5,
    sw6,
    sw7);
  input cin;
  output cout;
  output led_sw0;
  output led_sw1;
  output led_sw2;
  output led_sw3;
  output led_sw4;
  output led_sw5;
  output led_sw6;
  output led_sw7;
  output s0;
  output s1;
  output s2;
  output s3;
  input sw0;
  input sw1;
  input sw2;
  input sw3;
  input sw4;
  input sw5;
  input sw6;
  input sw7;

  wire cin_1;
  wire fa0_and1_y;
  wire fa0_and2_y;
  wire fa0_or_y;
  wire fa0_xor1_y;
  wire fa0_xor2_y;
  wire fa1_and1_y;
  wire fa1_and2_y;
  wire fa1_or_y;
  wire fa1_xor1_y;
  wire fa1_xor2_y;
  wire fa2_and1_y;
  wire fa2_and2_y;
  wire fa2_or_y;
  wire fa2_xor1_y;
  wire fa2_xor2_y;
  wire fa3_and1_y;
  wire fa3_and2_y;
  wire fa3_or_y;
  wire fa3_xor1_y;
  wire fa3_xor2_y;
  wire sw0_1;
  wire sw1_1;
  wire sw2_1;
  wire sw3_1;
  wire sw4_1;
  wire sw5_1;
  wire sw6_1;
  wire sw7_1;

  assign cin_1 = cin;
  assign cout = fa3_or_y;
  assign led_sw0 = sw0_1;
  assign led_sw1 = sw1_1;
  assign led_sw2 = sw2_1;
  assign led_sw3 = sw3_1;
  assign led_sw4 = sw4_1;
  assign led_sw5 = sw5_1;
  assign led_sw6 = sw6_1;
  assign led_sw7 = sw7_1;
  assign s0 = fa0_xor2_y;
  assign s1 = fa1_xor2_y;
  assign s2 = fa2_xor2_y;
  assign s3 = fa3_xor2_y;
  assign sw0_1 = sw0;
  assign sw1_1 = sw1;
  assign sw2_1 = sw2;
  assign sw3_1 = sw3;
  assign sw4_1 = sw4;
  assign sw5_1 = sw5;
  assign sw6_1 = sw6;
  assign sw7_1 = sw7;
  part_b_fa0_and1_0 fa0_and1
       (.a(sw0_1),
        .b(sw4_1),
        .y(fa0_and1_y));
  part_b_fa0_and2_0 fa0_and2
       (.a(fa0_xor1_y),
        .b(cin_1),
        .y(fa0_and2_y));
  part_b_fa0_or_0 fa0_or
       (.a(fa0_and1_y),
        .b(fa0_and2_y),
        .y(fa0_or_y));
  part_b_fa0_xor1_0 fa0_xor1
       (.a(sw0_1),
        .b(sw4_1),
        .y(fa0_xor1_y));
  part_b_fa0_xor2_0 fa0_xor2
       (.a(fa0_xor1_y),
        .b(cin_1),
        .y(fa0_xor2_y));
  part_b_fa1_and1_0 fa1_and1
       (.a(sw1_1),
        .b(sw5_1),
        .y(fa1_and1_y));
  part_b_fa1_and2_0 fa1_and2
       (.a(fa1_xor1_y),
        .b(fa0_or_y),
        .y(fa1_and2_y));
  part_b_fa1_or_0 fa1_or
       (.a(fa1_and1_y),
        .b(fa1_and2_y),
        .y(fa1_or_y));
  part_b_fa1_xor1_0 fa1_xor1
       (.a(sw1_1),
        .b(sw5_1),
        .y(fa1_xor1_y));
  part_b_fa1_xor2_0 fa1_xor2
       (.a(fa1_xor1_y),
        .b(fa0_or_y),
        .y(fa1_xor2_y));
  part_b_fa2_and1_0 fa2_and1
       (.a(sw2_1),
        .b(sw6_1),
        .y(fa2_and1_y));
  part_b_fa2_and2_0 fa2_and2
       (.a(fa2_xor1_y),
        .b(fa1_or_y),
        .y(fa2_and2_y));
  part_b_fa2_or_0 fa2_or
       (.a(fa2_and1_y),
        .b(fa2_and2_y),
        .y(fa2_or_y));
  part_b_fa2_xor1_0 fa2_xor1
       (.a(sw2_1),
        .b(sw6_1),
        .y(fa2_xor1_y));
  part_b_fa2_xor2_0 fa2_xor2
       (.a(fa2_xor1_y),
        .b(fa1_or_y),
        .y(fa2_xor2_y));
  part_b_fa3_and1_0 fa3_and1
       (.a(sw3_1),
        .b(sw7_1),
        .y(fa3_and1_y));
  part_b_fa3_and2_0 fa3_and2
       (.a(fa3_xor1_y),
        .b(fa2_or_y),
        .y(fa3_and2_y));
  part_b_fa3_or_0 fa3_or
       (.a(fa3_and1_y),
        .b(fa3_and2_y),
        .y(fa3_or_y));
  part_b_fa3_xor1_0 fa3_xor1
       (.a(sw3_1),
        .b(sw7_1),
        .y(fa3_xor1_y));
  part_b_fa3_xor2_0 fa3_xor2
       (.a(fa3_xor1_y),
        .b(fa2_or_y),
        .y(fa3_xor2_y));
endmodule
