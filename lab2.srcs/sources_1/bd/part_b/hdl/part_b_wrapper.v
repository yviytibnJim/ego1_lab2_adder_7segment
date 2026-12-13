//Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2019.1 (win64) Build 2552052 Fri May 24 14:49:42 MDT 2019
//Date        : Tue Nov 10 17:43:41 2026
//Host        : JIM-LENOVO running 64-bit major release  (build 9200)
//Command     : generate_target part_b_wrapper.bd
//Design      : part_b_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module part_b_wrapper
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

  wire cin;
  wire cout;
  wire led_sw0;
  wire led_sw1;
  wire led_sw2;
  wire led_sw3;
  wire led_sw4;
  wire led_sw5;
  wire led_sw6;
  wire led_sw7;
  wire s0;
  wire s1;
  wire s2;
  wire s3;
  wire sw0;
  wire sw1;
  wire sw2;
  wire sw3;
  wire sw4;
  wire sw5;
  wire sw6;
  wire sw7;

  part_b part_b_i
       (.cin(cin),
        .cout(cout),
        .led_sw0(led_sw0),
        .led_sw1(led_sw1),
        .led_sw2(led_sw2),
        .led_sw3(led_sw3),
        .led_sw4(led_sw4),
        .led_sw5(led_sw5),
        .led_sw6(led_sw6),
        .led_sw7(led_sw7),
        .s0(s0),
        .s1(s1),
        .s2(s2),
        .s3(s3),
        .sw0(sw0),
        .sw1(sw1),
        .sw2(sw2),
        .sw3(sw3),
        .sw4(sw4),
        .sw5(sw5),
        .sw6(sw6),
        .sw7(sw7));
endmodule
