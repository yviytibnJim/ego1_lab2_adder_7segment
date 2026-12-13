//Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2019.1 (win64) Build 2552052 Fri May 24 14:49:42 MDT 2019
//Date        : Tue Nov 10 17:42:11 2026
//Host        : JIM-LENOVO running 64-bit major release  (build 9200)
//Command     : generate_target part_a.bd
//Design      : part_a
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "part_a,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=part_a,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=47,numReposBlks=47,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=0,numPkgbdBlks=0,bdsource=USER,synth_mode=OOC_per_IP}" *) (* HW_HANDOFF = "part_a.hwdef" *) 
module part_a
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

  wire and2_const0_y;
  wire ca_and2_a1_y;
  wire ca_and2_a2_y;
  wire comp_and2_y;
  wire comp_or2_y;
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
  wire inv_m0_y;
  wire inv_m1_y;
  wire inv_m2_y;
  wire inv_v0_y;
  wire inv_v1_y;
  wire inv_z_y;
  wire mux0_and0_y;
  wire mux0_and1_y;
  wire mux0_or_y;
  wire mux1_and0_y;
  wire mux1_and1_y;
  wire mux1_or_y;
  wire mux2_and0_y;
  wire mux2_and1_y;
  wire mux2_or_y;
  wire mux3_and0_y;
  wire mux3_and1_y;
  wire mux3_or_y;
  wire or2_const1_y;
  wire v0_1;
  wire v1_1;
  wire v2_1;
  wire v3_1;

  assign d0_0 = dec_or4_0_y;
  assign d0_1 = dec_or3_0_y;
  assign d0_2 = dec_or3_1_y;
  assign d0_3 = dec_or5_0_y;
  assign d0_4 = dec_or2_0_y;
  assign d0_5 = dec_or4_1_y;
  assign d0_6 = dec_or4_2_y;
  assign d1_0 = inv_z_y;
  assign d1_1 = or2_const1_y;
  assign d1_2 = or2_const1_y;
  assign d1_3 = inv_z_y;
  assign d1_4 = inv_z_y;
  assign d1_5 = inv_z_y;
  assign d1_6 = and2_const0_y;
  assign seg_d0 = or2_const1_y;
  assign seg_d1 = or2_const1_y;
  assign v0_1 = v0;
  assign v1_1 = v1;
  assign v2_1 = v2;
  assign v3_1 = v3;
  part_a_and2_const0_0 and2_const0
       (.a(v0_1),
        .b(inv_v0_y),
        .y(and2_const0_y));
  part_a_ca_and2_a1_0 ca_and2_a1
       (.a(v2_1),
        .b(inv_v1_y),
        .y(ca_and2_a1_y));
  part_a_ca_and2_a2_0 ca_and2_a2
       (.a(v2_1),
        .b(v1_1),
        .y(ca_and2_a2_y));
  part_a_comp_and2_0 comp_and2
       (.a(v3_1),
        .b(comp_or2_y),
        .y(comp_and2_y));
  part_a_comp_or2_0 comp_or2
       (.a(v2_1),
        .b(v1_1),
        .y(comp_or2_y));
  part_a_dec_and2_0_0 dec_and2_0
       (.a(mux2_or_y),
        .b(mux0_or_y),
        .y(dec_and2_0_y));
  part_a_dec_and2_1_0 dec_and2_1
       (.a(inv_m2_y),
        .b(inv_m0_y),
        .y(dec_and2_1_y));
  part_a_dec_and2_10_0 dec_and2_10
       (.a(mux2_or_y),
        .b(inv_m1_y),
        .y(dec_and2_10_y));
  part_a_dec_and2_11_0 dec_and2_11
       (.a(mux2_or_y),
        .b(inv_m0_y),
        .y(dec_and2_11_y));
  part_a_dec_and2_12_0 dec_and2_12
       (.a(inv_m2_y),
        .b(mux1_or_y),
        .y(dec_and2_12_y));
  part_a_dec_and2_13_0 dec_and2_13
       (.a(mux2_or_y),
        .b(inv_m1_y),
        .y(dec_and2_13_y));
  part_a_dec_and2_14_0 dec_and2_14
       (.a(mux1_or_y),
        .b(inv_m0_y),
        .y(dec_and2_14_y));
  part_a_dec_and2_2_0 dec_and2_2
       (.a(inv_m1_y),
        .b(inv_m0_y),
        .y(dec_and2_2_y));
  part_a_dec_and2_3_0 dec_and2_3
       (.a(mux1_or_y),
        .b(mux0_or_y),
        .y(dec_and2_3_y));
  part_a_dec_and2_4_0 dec_and2_4
       (.a(inv_m2_y),
        .b(inv_m0_y),
        .y(dec_and2_4_y));
  part_a_dec_and2_5_0 dec_and2_5
       (.a(inv_m2_y),
        .b(mux1_or_y),
        .y(dec_and2_5_y));
  part_a_dec_and2_6_0 dec_and2_6
       (.a(mux1_or_y),
        .b(inv_m0_y),
        .y(dec_and2_6_y));
  part_a_dec_and2_7_0 dec_and2_7
       (.a(inv_m2_y),
        .b(inv_m0_y),
        .y(dec_and2_7_y));
  part_a_dec_and2_8_0 dec_and2_8
       (.a(mux1_or_y),
        .b(inv_m0_y),
        .y(dec_and2_8_y));
  part_a_dec_and2_9_0 dec_and2_9
       (.a(inv_m1_y),
        .b(inv_m0_y),
        .y(dec_and2_9_y));
  part_a_dec_and3_0_0 dec_and3_0
       (.a(mux2_or_y),
        .b(inv_m1_y),
        .c(mux0_or_y),
        .y(dec_and3_0_y));
  part_a_dec_or2_0_0 dec_or2_0
       (.a(dec_and2_7_y),
        .b(dec_and2_8_y),
        .y(dec_or2_0_y));
  part_a_dec_or3_0_0 dec_or3_0
       (.a(inv_m2_y),
        .b(dec_and2_2_y),
        .c(dec_and2_3_y),
        .y(dec_or3_0_y));
  part_a_dec_or3_1_0 dec_or3_1
       (.a(mux2_or_y),
        .b(inv_m1_y),
        .c(mux0_or_y),
        .y(dec_or3_1_y));
  part_a_dec_or4_0_0 dec_or4_0
       (.a(mux3_or_y),
        .b(mux1_or_y),
        .c(dec_and2_0_y),
        .d(dec_and2_1_y),
        .y(dec_or4_0_y));
  part_a_dec_or4_1_0 dec_or4_1
       (.a(mux3_or_y),
        .b(dec_and2_9_y),
        .c(dec_and2_10_y),
        .d(dec_and2_11_y),
        .y(dec_or4_1_y));
  part_a_dec_or4_2_0 dec_or4_2
       (.a(mux3_or_y),
        .b(dec_and2_12_y),
        .c(dec_and2_13_y),
        .d(dec_and2_14_y),
        .y(dec_or4_2_y));
  part_a_dec_or5_0_0 dec_or5_0
       (.a(mux3_or_y),
        .b(dec_and2_4_y),
        .c(dec_and2_5_y),
        .d(dec_and2_6_y),
        .e(dec_and3_0_y),
        .y(dec_or5_0_y));
  part_a_inv_m0_0 inv_m0
       (.a(mux0_or_y),
        .y(inv_m0_y));
  part_a_inv_m1_0 inv_m1
       (.a(mux1_or_y),
        .y(inv_m1_y));
  part_a_inv_m2_0 inv_m2
       (.a(mux2_or_y),
        .y(inv_m2_y));
  part_a_inv_v0_0 inv_v0
       (.a(v0_1),
        .y(inv_v0_y));
  part_a_inv_v1_0 inv_v1
       (.a(v1_1),
        .y(inv_v1_y));
  part_a_inv_z_0 inv_z
       (.a(comp_and2_y),
        .y(inv_z_y));
  part_a_mux0_and0_0 mux0_and0
       (.a(inv_z_y),
        .b(v0_1),
        .y(mux0_and0_y));
  part_a_mux0_and1_0 mux0_and1
       (.a(comp_and2_y),
        .b(v0_1),
        .y(mux0_and1_y));
  part_a_mux0_or_0 mux0_or
       (.a(mux0_and0_y),
        .b(mux0_and1_y),
        .y(mux0_or_y));
  part_a_mux1_and0_0 mux1_and0
       (.a(inv_z_y),
        .b(v1_1),
        .y(mux1_and0_y));
  part_a_mux1_and1_0 mux1_and1
       (.a(comp_and2_y),
        .b(ca_and2_a1_y),
        .y(mux1_and1_y));
  part_a_mux1_or_0 mux1_or
       (.a(mux1_and0_y),
        .b(mux1_and1_y),
        .y(mux1_or_y));
  part_a_mux2_and0_0 mux2_and0
       (.a(inv_z_y),
        .b(v2_1),
        .y(mux2_and0_y));
  part_a_mux2_and1_0 mux2_and1
       (.a(comp_and2_y),
        .b(ca_and2_a2_y),
        .y(mux2_and1_y));
  part_a_mux2_or_0 mux2_or
       (.a(mux2_and0_y),
        .b(mux2_and1_y),
        .y(mux2_or_y));
  part_a_mux3_and0_0 mux3_and0
       (.a(inv_z_y),
        .b(v3_1),
        .y(mux3_and0_y));
  part_a_mux3_and1_0 mux3_and1
       (.a(comp_and2_y),
        .b(and2_const0_y),
        .y(mux3_and1_y));
  part_a_mux3_or_0 mux3_or
       (.a(mux3_and0_y),
        .b(mux3_and1_y),
        .y(mux3_or_y));
  part_a_or2_const1_0 or2_const1
       (.a(v0_1),
        .b(inv_v0_y),
        .y(or2_const1_y));
endmodule
