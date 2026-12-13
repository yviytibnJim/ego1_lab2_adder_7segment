//Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2019.1 (win64) Build 2552052 Fri May 24 14:49:42 MDT 2019
//Date        : Tue Nov 17 16:15:32 2026
//Host        : JIM-LENOVO running 64-bit major release  (build 9200)
//Command     : generate_target part_c_wrapper.bd
//Design      : part_c_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module part_c_wrapper
   (cin,
    d0_0,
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
    sw0,
    sw1,
    sw2,
    sw3,
    sw4,
    sw5,
    sw6,
    sw7);
  input cin;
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
  input sw0;
  input sw1;
  input sw2;
  input sw3;
  input sw4;
  input sw5;
  input sw6;
  input sw7;

  wire cin;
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
  wire sw0;
  wire sw1;
  wire sw2;
  wire sw3;
  wire sw4;
  wire sw5;
  wire sw6;
  wire sw7;

  part_c part_c_i
       (.cin(cin),
        .d0_0(d0_0),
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
        .sw0(sw0),
        .sw1(sw1),
        .sw2(sw2),
        .sw3(sw3),
        .sw4(sw4),
        .sw5(sw5),
        .sw6(sw6),
        .sw7(sw7));
endmodule
