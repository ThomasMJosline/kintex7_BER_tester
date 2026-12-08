-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
-- Date        : Mon Dec  7 13:05:06 2026
-- Host        : DESKTOP-2RT19H6 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               d:/Thomas/gtx_ip/base_gtx_comma_align/ber_test_bd/ber_test_bd/ber_test_bd.gen/sources_1/bd/design_1/ip/design_1_ber_tester_0_0/design_1_ber_tester_0_0_stub.vhdl
-- Design      : design_1_ber_tester_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7k325tffg900-2
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity design_1_ber_tester_0_0 is
  Port ( 
    prbs_reset_in : in STD_LOGIC;
    gtrefclk_pad_n_in : in STD_LOGIC;
    gtrefclk_pad_p_in : in STD_LOGIC;
    sysclk_in_i : in STD_LOGIC;
    clk_100 : in STD_LOGIC;
    gt0_rxusrclk2_out_i : out STD_LOGIC;
    rxp : in STD_LOGIC;
    rxn : in STD_LOGIC;
    txp : out STD_LOGIC;
    txn : out STD_LOGIC;
    sfp_tx_disable : out STD_LOGIC;
    sfp_los : in STD_LOGIC;
    qplllock_out : out STD_LOGIC;
    prbs_active_out : out STD_LOGIC;
    axi_snap_bits : out STD_LOGIC_VECTOR ( 63 downto 0 );
    axi_snap_errors : out STD_LOGIC_VECTOR ( 47 downto 0 );
    axi_snap_updated : out STD_LOGIC;
    err_flags_valid_out : out STD_LOGIC;
    toggle_gtx : out STD_LOGIC;
    toggle_axi_synced : in STD_LOGIC
  );

end design_1_ber_tester_0_0;

architecture stub of design_1_ber_tester_0_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "prbs_reset_in,gtrefclk_pad_n_in,gtrefclk_pad_p_in,sysclk_in_i,clk_100,gt0_rxusrclk2_out_i,rxp,rxn,txp,txn,sfp_tx_disable,sfp_los,qplllock_out,prbs_active_out,axi_snap_bits[63:0],axi_snap_errors[47:0],axi_snap_updated,err_flags_valid_out,toggle_gtx,toggle_axi_synced";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "gtwizard_0_wrapper,Vivado 2022.2";
begin
end;
