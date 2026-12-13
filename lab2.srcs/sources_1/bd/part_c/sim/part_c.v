//Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2019.1 (win64) Build 2552052 Fri May 24 14:49:42 MDT 2019
//Date        : Tue Nov 17 16:15:32 2026
//Host        : JIM-LENOVO running 64-bit major release  (build 9200)
//Command     : generate_target part_c.bd
//Design      : part_c
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "part_c,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=part_c,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=81,numReposBlks=81,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=0,numPkgbdBlks=0,bdsource=USER,synth_mode=OOC_per_IP}" *) (* HW_HANDOFF = "part_c.hwdef" *) 
module part_c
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

  wire cin_1;
  wire dd1_and2_p0a_y;
  wire dd1_and3_p0b_y;
  wire dd1_and3_p2_y;
  wire dd1_and_p1_y;
  wire dd1_and_t1_y;
  wire dd1_or_p0_y;
  wire dd1_or_p1_y;
  wire dd1_or_s3s2_y;
  wire dd2_and2_m2a_y;
  wire dd2_and2_m2b_y;
  wire dd2_and2_m2c_y;
  wire dd2_and2_m3a_y;
  wire dd2_and3_m1a_y;
  wire dd2_and3_m1c_y;
  wire dd2_and3_m3b_y;
  wire dd2_and_t0_y;
  wire dd2_or3_m1_y;
  wire dd2_or3_m2_y;
  wire dd2_or_m3_y;
  wire dd2_or_p0s1_y;
  wire dd2_or_t0_y;
  wire dec_and2_0_y;
  wire dec_and2_10_y;
  wire dec_and2_11_y;
  wire dec_and2_12_y;
  wire dec_and2_13_y;
  wire dec_and2_14_y;
  wire dec_and2_1_y;
  wire dec_and2_2_y;
  wire dec_and2_3_y;
  wire dec_and2_4_y;
  wire dec_and2_5_y;
  wire dec_and2_6_y;
  wire dec_and2_7_y;
  wire dec_and2_8_y;
  wire dec_and2_9_y;
  wire dec_and3_0_y;
  wire dec_or2_0_y;
  wire dec_or3_0_y;
  wire dec_or3_1_y;
  wire dec_or4_0_y;
  wire dec_or4_1_y;
  wire dec_or4_2_y;
  wire dec_or5_0_y;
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
  wire hex1_and_f_y;
  wire hex1_or_ad_y;
  wire hex1_or_c_y;
  wire inv_c4_y;
  wire inv_m0_y;
  wire inv_m1_y;
  wire inv_m2_y;
  wire inv_p0_y;
  wire inv_p1_y;
  wire inv_p2_y;
  wire inv_s1_y;
  wire inv_s2_y;
  wire inv_s3_y;
  wire inv_sw0_y;
  wire inv_t0_y;
  wire inv_t1_y;
  wire or2_const1_y;
  wire sw0_1;
  wire sw1_1;
  wire sw2_1;
  wire sw3_1;
  wire sw4_1;
  wire sw5_1;
  wire sw6_1;
  wire sw7_1;

  assign cin_1 = cin;
  assign d0_0 = dec_or4_0_y;
  assign d0_1 = dec_or3_0_y;
  assign d0_2 = dec_or3_1_y;
  assign d0_3 = dec_or5_0_y;
  assign d0_4 = dec_or2_0_y;
  assign d0_5 = dec_or4_1_y;
  assign d0_6 = dec_or4_2_y;
  assign d1_0 = hex1_or_ad_y;
  assign d1_1 = or2_const1_y;
  assign d1_2 = hex1_or_c_y;
  assign d1_3 = hex1_or_ad_y;
  assign d1_4 = inv_t0_y;
  assign d1_5 = hex1_and_f_y;
  assign d1_6 = dd1_and_t1_y;
  assign seg_d0 = or2_const1_y;
  assign seg_d1 = or2_const1_y;
  assign sw0_1 = sw0;
  assign sw1_1 = sw1;
  assign sw2_1 = sw2;
  assign sw3_1 = sw3;
  assign sw4_1 = sw4;
  assign sw5_1 = sw5;
  assign sw6_1 = sw6;
  assign sw7_1 = sw7;
  part_c_dd1_and2_p0a_0 dd1_and2_p0a
       (.a(inv_c4_y),
        .b(fa2_xor2_y),
        .y(dd1_and2_p0a_y));
  part_c_dd1_and3_p0b_0 dd1_and3_p0b
       (.a(fa3_or_y),
        .b(fa3_xor2_y),
        .c(inv_s2_y),
        .y(dd1_and3_p0b_y));
  part_c_dd1_and3_p2_0 dd1_and3_p2
       (.a(fa3_or_y),
        .b(inv_s3_y),
        .c(inv_s2_y),
        .y(dd1_and3_p2_y));
  part_c_dd1_and_p1_0 dd1_and_p1
       (.a(fa3_xor2_y),
        .b(dd1_or_p1_y),
        .y(dd1_and_p1_y));
  part_c_dd1_and_t1_0 dd1_and_t1
       (.a(fa3_or_y),
        .b(dd1_or_s3s2_y),
        .y(dd1_and_t1_y));
  part_c_dd1_or_p0_0 dd1_or_p0
       (.a(dd1_and2_p0a_y),
        .b(dd1_and3_p0b_y),
        .y(dd1_or_p0_y));
  part_c_dd1_or_p1_0 dd1_or_p1
       (.a(inv_c4_y),
        .b(fa2_xor2_y),
        .y(dd1_or_p1_y));
  part_c_dd1_or_s3s2_0 dd1_or_s3s2
       (.a(fa3_xor2_y),
        .b(fa2_xor2_y),
        .y(dd1_or_s3s2_y));
  part_c_dd2_and2_m2a_0 dd2_and2_m2a
       (.a(dd1_and3_p2_y),
        .b(inv_s1_y),
        .y(dd2_and2_m2a_y));
  part_c_dd2_and2_m2b_0 dd2_and2_m2b
       (.a(inv_p1_y),
        .b(dd1_or_p0_y),
        .y(dd2_and2_m2b_y));
  part_c_dd2_and2_m2c_0 dd2_and2_m2c
       (.a(dd1_or_p0_y),
        .b(fa1_xor2_y),
        .y(dd2_and2_m2c_y));
  part_c_dd2_and2_m3a_0 dd2_and2_m3a
       (.a(dd1_and3_p2_y),
        .b(fa1_xor2_y),
        .y(dd2_and2_m3a_y));
  part_c_dd2_and3_m1a_0 dd2_and3_m1a
       (.a(inv_p2_y),
        .b(inv_p1_y),
        .c(fa1_xor2_y),
        .y(dd2_and3_m1a_y));
  part_c_dd2_and3_m1c_0 dd2_and3_m1c
       (.a(dd1_and_p1_y),
        .b(dd1_or_p0_y),
        .c(inv_s1_y),
        .y(dd2_and3_m1c_y));
  part_c_dd2_and3_m3b_0 dd2_and3_m3b
       (.a(dd1_and_p1_y),
        .b(inv_p0_y),
        .c(inv_s1_y),
        .y(dd2_and3_m3b_y));
  part_c_dd2_and_t0_0 dd2_and_t0
       (.a(dd1_and_p1_y),
        .b(dd2_or_p0s1_y),
        .y(dd2_and_t0_y));
  part_c_dd2_or3_m1_0 dd2_or3_m1
       (.a(dd2_and3_m1a_y),
        .b(dd2_and2_m2a_y),
        .c(dd2_and3_m1c_y),
        .y(dd2_or3_m1_y));
  part_c_dd2_or3_m2_0 dd2_or3_m2
       (.a(dd2_and2_m2a_y),
        .b(dd2_and2_m2b_y),
        .c(dd2_and2_m2c_y),
        .y(dd2_or3_m2_y));
  part_c_dd2_or_m3_0 dd2_or_m3
       (.a(dd2_and2_m3a_y),
        .b(dd2_and3_m3b_y),
        .y(dd2_or_m3_y));
  part_c_dd2_or_p0s1_0 dd2_or_p0s1
       (.a(dd1_or_p0_y),
        .b(fa1_xor2_y),
        .y(dd2_or_p0s1_y));
  part_c_dd2_or_t0_0 dd2_or_t0
       (.a(dd1_and3_p2_y),
        .b(dd2_and_t0_y),
        .y(dd2_or_t0_y));
  part_c_dec_and2_0_0 dec_and2_0
       (.a(dd2_or3_m2_y),
        .b(fa0_xor2_y),
        .y(dec_and2_0_y));
  part_c_dec_and2_1_0 dec_and2_1
       (.a(inv_m2_y),
        .b(inv_m0_y),
        .y(dec_and2_1_y));
  part_c_dec_and2_10_0 dec_and2_10
       (.a(dd2_or3_m2_y),
        .b(inv_m1_y),
        .y(dec_and2_10_y));
  part_c_dec_and2_11_0 dec_and2_11
       (.a(dd2_or3_m2_y),
        .b(inv_m0_y),
        .y(dec_and2_11_y));
  part_c_dec_and2_12_0 dec_and2_12
       (.a(inv_m2_y),
        .b(dd2_or3_m1_y),
        .y(dec_and2_12_y));
  part_c_dec_and2_13_0 dec_and2_13
       (.a(dd2_or3_m2_y),
        .b(inv_m1_y),
        .y(dec_and2_13_y));
  part_c_dec_and2_14_0 dec_and2_14
       (.a(dd2_or3_m1_y),
        .b(inv_m0_y),
        .y(dec_and2_14_y));
  part_c_dec_and2_2_0 dec_and2_2
       (.a(inv_m1_y),
        .b(inv_m0_y),
        .y(dec_and2_2_y));
  part_c_dec_and2_3_0 dec_and2_3
       (.a(dd2_or3_m1_y),
        .b(fa0_xor2_y),
        .y(dec_and2_3_y));
  part_c_dec_and2_4_0 dec_and2_4
       (.a(inv_m2_y),
        .b(inv_m0_y),
        .y(dec_and2_4_y));
  part_c_dec_and2_5_0 dec_and2_5
       (.a(inv_m2_y),
        .b(dd2_or3_m1_y),
        .y(dec_and2_5_y));
  part_c_dec_and2_6_0 dec_and2_6
       (.a(dd2_or3_m1_y),
        .b(inv_m0_y),
        .y(dec_and2_6_y));
  part_c_dec_and2_7_0 dec_and2_7
       (.a(inv_m2_y),
        .b(inv_m0_y),
        .y(dec_and2_7_y));
  part_c_dec_and2_8_0 dec_and2_8
       (.a(dd2_or3_m1_y),
        .b(inv_m0_y),
        .y(dec_and2_8_y));
  part_c_dec_and2_9_0 dec_and2_9
       (.a(inv_m1_y),
        .b(inv_m0_y),
        .y(dec_and2_9_y));
  part_c_dec_and3_0_0 dec_and3_0
       (.a(dd2_or3_m2_y),
        .b(inv_m1_y),
        .c(fa0_xor2_y),
        .y(dec_and3_0_y));
  part_c_dec_or2_0_0 dec_or2_0
       (.a(dec_and2_7_y),
        .b(dec_and2_8_y),
        .y(dec_or2_0_y));
  part_c_dec_or3_0_0 dec_or3_0
       (.a(inv_m2_y),
        .b(dec_and2_2_y),
        .c(dec_and2_3_y),
        .y(dec_or3_0_y));
  part_c_dec_or3_1_0 dec_or3_1
       (.a(dd2_or3_m2_y),
        .b(inv_m1_y),
        .c(fa0_xor2_y),
        .y(dec_or3_1_y));
  part_c_dec_or4_0_0 dec_or4_0
       (.a(dd2_or_m3_y),
        .b(dd2_or3_m1_y),
        .c(dec_and2_0_y),
        .d(dec_and2_1_y),
        .y(dec_or4_0_y));
  part_c_dec_or4_1_0 dec_or4_1
       (.a(dd2_or_m3_y),
        .b(dec_and2_9_y),
        .c(dec_and2_10_y),
        .d(dec_and2_11_y),
        .y(dec_or4_1_y));
  part_c_dec_or4_2_0 dec_or4_2
       (.a(dd2_or_m3_y),
        .b(dec_and2_12_y),
        .c(dec_and2_13_y),
        .d(dec_and2_14_y),
        .y(dec_or4_2_y));
  part_c_dec_or5_0_0 dec_or5_0
       (.a(dd2_or_m3_y),
        .b(dec_and2_4_y),
        .c(dec_and2_5_y),
        .d(dec_and2_6_y),
        .e(dec_and3_0_y),
        .y(dec_or5_0_y));
  part_c_fa0_and1_0 fa0_and1
       (.a(sw0_1),
        .b(sw4_1),
        .y(fa0_and1_y));
  part_c_fa0_and2_0 fa0_and2
       (.a(fa0_xor1_y),
        .b(cin_1),
        .y(fa0_and2_y));
  part_c_fa0_or_0 fa0_or
       (.a(fa0_and1_y),
        .b(fa0_and2_y),
        .y(fa0_or_y));
  part_c_fa0_xor1_0 fa0_xor1
       (.a(sw0_1),
        .b(sw4_1),
        .y(fa0_xor1_y));
  part_c_fa0_xor2_0 fa0_xor2
       (.a(fa0_xor1_y),
        .b(cin_1),
        .y(fa0_xor2_y));
  part_c_fa1_and1_0 fa1_and1
       (.a(sw1_1),
        .b(sw5_1),
        .y(fa1_and1_y));
  part_c_fa1_and2_0 fa1_and2
       (.a(fa1_xor1_y),
        .b(fa0_or_y),
        .y(fa1_and2_y));
  part_c_fa1_or_0 fa1_or
       (.a(fa1_and1_y),
        .b(fa1_and2_y),
        .y(fa1_or_y));
  part_c_fa1_xor1_0 fa1_xor1
       (.a(sw1_1),
        .b(sw5_1),
        .y(fa1_xor1_y));
  part_c_fa1_xor2_0 fa1_xor2
       (.a(fa1_xor1_y),
        .b(fa0_or_y),
        .y(fa1_xor2_y));
  part_c_fa2_and1_0 fa2_and1
       (.a(sw2_1),
        .b(sw6_1),
        .y(fa2_and1_y));
  part_c_fa2_and2_0 fa2_and2
       (.a(fa2_xor1_y),
        .b(fa1_or_y),
        .y(fa2_and2_y));
  part_c_fa2_or_0 fa2_or
       (.a(fa2_and1_y),
        .b(fa2_and2_y),
        .y(fa2_or_y));
  part_c_fa2_xor1_0 fa2_xor1
       (.a(sw2_1),
        .b(sw6_1),
        .y(fa2_xor1_y));
  part_c_fa2_xor2_0 fa2_xor2
       (.a(fa2_xor1_y),
        .b(fa1_or_y),
        .y(fa2_xor2_y));
  part_c_fa3_and1_0 fa3_and1
       (.a(sw3_1),
        .b(sw7_1),
        .y(fa3_and1_y));
  part_c_fa3_and2_0 fa3_and2
       (.a(fa3_xor1_y),
        .b(fa2_or_y),
        .y(fa3_and2_y));
  part_c_fa3_or_0 fa3_or
       (.a(fa3_and1_y),
        .b(fa3_and2_y),
        .y(fa3_or_y));
  part_c_fa3_xor1_0 fa3_xor1
       (.a(sw3_1),
        .b(sw7_1),
        .y(fa3_xor1_y));
  part_c_fa3_xor2_0 fa3_xor2
       (.a(fa3_xor1_y),
        .b(fa2_or_y),
        .y(fa3_xor2_y));
  part_c_hex1_and_f_0 hex1_and_f
       (.a(inv_t1_y),
        .b(inv_t0_y),
        .y(hex1_and_f_y));
  part_c_hex1_or_ad_0 hex1_or_ad
       (.a(dd1_and_t1_y),
        .b(inv_t0_y),
        .y(hex1_or_ad_y));
  part_c_hex1_or_c_0 hex1_or_c
       (.a(inv_t1_y),
        .b(dd2_or_t0_y),
        .y(hex1_or_c_y));
  part_c_inv_c4_0 inv_c4
       (.a(fa3_or_y),
        .y(inv_c4_y));
  part_c_inv_m0_0 inv_m0
       (.a(fa0_xor2_y),
        .y(inv_m0_y));
  part_c_inv_m1_0 inv_m1
       (.a(dd2_or3_m1_y),
        .y(inv_m1_y));
  part_c_inv_m2_0 inv_m2
       (.a(dd2_or3_m2_y),
        .y(inv_m2_y));
  part_c_inv_p0_0 inv_p0
       (.a(dd1_or_p0_y),
        .y(inv_p0_y));
  part_c_inv_p1_0 inv_p1
       (.a(dd1_and_p1_y),
        .y(inv_p1_y));
  part_c_inv_p2_0 inv_p2
       (.a(dd1_and3_p2_y),
        .y(inv_p2_y));
  part_c_inv_s1_0 inv_s1
       (.a(fa1_xor2_y),
        .y(inv_s1_y));
  part_c_inv_s2_0 inv_s2
       (.a(fa2_xor2_y),
        .y(inv_s2_y));
  part_c_inv_s3_0 inv_s3
       (.a(fa3_xor2_y),
        .y(inv_s3_y));
  part_c_inv_sw0_0 inv_sw0
       (.a(sw0_1),
        .y(inv_sw0_y));
  part_c_inv_t0_0 inv_t0
       (.a(dd2_or_t0_y),
        .y(inv_t0_y));
  part_c_inv_t1_0 inv_t1
       (.a(dd1_and_t1_y),
        .y(inv_t1_y));
  part_c_or2_const1_0 or2_const1
       (.a(sw0_1),
        .b(inv_sw0_y),
        .y(or2_const1_y));
endmodule
