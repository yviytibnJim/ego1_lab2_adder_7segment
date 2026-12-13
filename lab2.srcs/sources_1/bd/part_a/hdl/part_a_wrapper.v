//Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2019.1 (win64) Build 2552052 Fri May 24 14:49:42 MDT 2019
//Date        : Tue Nov 10 17:42:11 2026
//Host        : JIM-LENOVO running 64-bit major release  (build 9200)
//Command     : generate_target part_a_wrapper.bd
//Design      : part_a_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module part_a_wrapper
   (d0_0,
    d0_1,
    d0_2,
    d0_3,
    d0_4,
    d0_5,
    d0_6,
    d1_0,
    d1_1,
    d1_2,
    d1_3,
    d1_4,
    d1_5,
    d1_6,
    seg_d0,
    seg_d1,
    v0,
    v1,
    v2,
    v3);
  output d0_0;
  output d0_1;
  output d0_2;
  output d0_3;
  output d0_4;
  output d0_5;
  output d0_6;
  output d1_0;
  output d1_1;
  output d1_2;
  output d1_3;
  output d1_4;
  output d1_5;
  output d1_6;
  output seg_d0;
  output seg_d1;
  input v0;
  input v1;
  input v2;
  input v3;

  wire d0_0;
  wire d0_1;
  wire d0_2;
  wire d0_3;
  wire d0_4;
  wire d0_5;
  wire d0_6;
  wire d1_0;
  wire d1_1;
  wire d1_2;
  wire d1_3;
  wire d1_4;
  wire d1_5;
  wire d1_6;
  wire seg_d0;
  wire seg_d1;
  wire v0;
  wire v1;
  wire v2;
  wire v3;

  part_a part_a_i
       (.d0_0(d0_0),
        .d0_1(d0_1),
        .d0_2(d0_2),
        .d0_3(d0_3),
        .d0_4(d0_4),
        .d0_5(d0_5),
        .d0_6(d0_6),
        .d1_0(d1_0),
        .d1_1(d1_1),
        .d1_2(d1_2),
        .d1_3(d1_3),
        .d1_4(d1_4),
        .d1_5(d1_5),
        .d1_6(d1_6),
        .seg_d0(seg_d0),
        .seg_d1(seg_d1),
        .v0(v0),
        .v1(v1),
        .v2(v2),
        .v3(v3));
endmodule
