// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Mon Dec  7 13:05:06 2026
// Host        : DESKTOP-2RT19H6 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               d:/Thomas/gtx_ip/base_gtx_comma_align/ber_test_bd/ber_test_bd/ber_test_bd.gen/sources_1/bd/design_1/ip/design_1_ber_tester_0_0/design_1_ber_tester_0_0_stub.v
// Design      : design_1_ber_tester_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7k325tffg900-2
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "gtwizard_0_wrapper,Vivado 2022.2" *)
module design_1_ber_tester_0_0(prbs_reset_in, gtrefclk_pad_n_in, 
  gtrefclk_pad_p_in, sysclk_in_i, clk_100, gt0_rxusrclk2_out_i, rxp, rxn, txp, txn, sfp_tx_disable, 
  sfp_los, qplllock_out, prbs_active_out, axi_snap_bits, axi_snap_errors, axi_snap_updated, 
  err_flags_valid_out, toggle_gtx, toggle_axi_synced)
/* synthesis syn_black_box black_box_pad_pin="prbs_reset_in,gtrefclk_pad_n_in,gtrefclk_pad_p_in,sysclk_in_i,clk_100,gt0_rxusrclk2_out_i,rxp,rxn,txp,txn,sfp_tx_disable,sfp_los,qplllock_out,prbs_active_out,axi_snap_bits[63:0],axi_snap_errors[47:0],axi_snap_updated,err_flags_valid_out,toggle_gtx,toggle_axi_synced" */;
  input prbs_reset_in;
  input gtrefclk_pad_n_in;
  input gtrefclk_pad_p_in;
  input sysclk_in_i;
  input clk_100;
  output gt0_rxusrclk2_out_i;
  input rxp;
  input rxn;
  output txp;
  output txn;
  output sfp_tx_disable;
  input sfp_los;
  output qplllock_out;
  output prbs_active_out;
  output [63:0]axi_snap_bits;
  output [47:0]axi_snap_errors;
  output axi_snap_updated;
  output err_flags_valid_out;
  output toggle_gtx;
  input toggle_axi_synced;
endmodule
