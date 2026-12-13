-- Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2019.1 (win64) Build 2552052 Fri May 24 14:49:42 MDT 2019
-- Date        : Tue Nov 10 16:47:47 2026
-- Host        : JIM-LENOVO running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub -rename_top part_a_dec_or5_0_0 -prefix
--               part_a_dec_or5_0_0_ part_c_dec_or5_0_0_stub.vhdl
-- Design      : part_c_dec_or5_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7a35tcsg324-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity part_a_dec_or5_0_0 is
  Port ( 
    a : in STD_LOGIC;
    b : in STD_LOGIC;
    c : in STD_LOGIC;
    d : in STD_LOGIC;
    e : in STD_LOGIC;
    y : out STD_LOGIC
  );

end part_a_dec_or5_0_0;

architecture stub of part_a_dec_or5_0_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "a,b,c,d,e,y";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "xup_or5,Vivado 2019.1";
begin
end;
