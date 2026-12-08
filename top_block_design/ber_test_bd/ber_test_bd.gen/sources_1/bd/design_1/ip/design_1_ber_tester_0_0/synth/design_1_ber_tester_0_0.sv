// (c) Copyright 1995-2026 Xilinx, Inc. All rights reserved.
// 
// This file contains confidential and proprietary information
// of Xilinx, Inc. and is protected under U.S. and
// international copyright and other intellectual property
// laws.
// 
// DISCLAIMER
// This disclaimer is not a license and does not grant any
// rights to the materials distributed herewith. Except as
// otherwise provided in a valid license issued to you by
// Xilinx, and to the maximum extent permitted by applicable
// law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
// WITH ALL FAULTS, AND XILINX HEREBY DISCLAIMS ALL WARRANTIES
// AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
// BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
// INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
// (2) Xilinx shall not be liable (whether in contract or tort,
// including negligence, or under any other theory of
// liability) for any loss or damage of any kind or nature
// related to, arising under or in connection with these
// materials, including for any direct, or any indirect,
// special, incidental, or consequential loss or damage
// (including loss of data, profits, goodwill, or any type of
// loss or damage suffered as a result of any action brought
// by a third party) even if such damage or loss was
// reasonably foreseeable or Xilinx had been advised of the
// possibility of the same.
// 
// CRITICAL APPLICATIONS
// Xilinx products are not designed or intended to be fail-
// safe, or for use in any application requiring fail-safe
// performance, such as life-support or safety devices or
// systems, Class III medical devices, nuclear facilities,
// applications related to the deployment of airbags, or any
// other applications that could lead to death, personal
// injury, or severe property or environmental damage
// (individually and collectively, "Critical
// Applications"). Customer assumes the sole risk and
// liability of any use of Xilinx products in Critical
// Applications, subject only to applicable laws and
// regulations governing limitations on product liability.
// 
// THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
// PART OF THIS FILE AT ALL TIMES.
// 
// DO NOT MODIFY THIS FILE.


// IP VLNV: xilinx.com:user:ber_tester:1.0
// IP Revision: 52

(* X_CORE_INFO = "gtwizard_0_wrapper,Vivado 2022.2" *)
(* CHECK_LICENSE_TYPE = "design_1_ber_tester_0_0,gtwizard_0_wrapper,{}" *)
(* CORE_GENERATION_INFO = "design_1_ber_tester_0_0,gtwizard_0_wrapper,{x_ipProduct=Vivado 2022.2,x_ipVendor=xilinx.com,x_ipLibrary=user,x_ipName=ber_tester,x_ipVersion=1.0,x_ipCoreRevision=52,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED}" *)
(* IP_DEFINITION_SOURCE = "package_project" *)
(* DowngradeIPIdentifiedWarnings = "yes" *)
module design_1_ber_tester_0_0 (
  prbs_reset_in,
  gtrefclk_pad_n_in,
  gtrefclk_pad_p_in,
  sysclk_in_i,
  clk_100,
  gt0_rxusrclk2_out_i,
  rxp,
  rxn,
  txp,
  txn,
  sfp_tx_disable,
  sfp_los,
  qplllock_out,
  prbs_active_out,
  axi_snap_bits,
  axi_snap_errors,
  axi_snap_updated,
  err_flags_valid_out,
  toggle_gtx,
  toggle_axi_synced
);

input wire prbs_reset_in;
input wire gtrefclk_pad_n_in;
input wire gtrefclk_pad_p_in;
input wire sysclk_in_i;
input wire clk_100;
output wire gt0_rxusrclk2_out_i;
input wire rxp;
input wire rxn;
output wire txp;
output wire txn;
output wire sfp_tx_disable;
input wire sfp_los;
output wire qplllock_out;
output wire prbs_active_out;
output wire [63 : 0] axi_snap_bits;
output wire [47 : 0] axi_snap_errors;
output wire axi_snap_updated;
output wire err_flags_valid_out;
output wire toggle_gtx;
input wire toggle_axi_synced;

  gtwizard_0_wrapper inst (
    .prbs_reset_in(prbs_reset_in),
    .gtrefclk_pad_n_in(gtrefclk_pad_n_in),
    .gtrefclk_pad_p_in(gtrefclk_pad_p_in),
    .sysclk_in_i(sysclk_in_i),
    .clk_100(clk_100),
    .gt0_rxusrclk2_out_i(gt0_rxusrclk2_out_i),
    .rxp(rxp),
    .rxn(rxn),
    .txp(txp),
    .txn(txn),
    .sfp_tx_disable(sfp_tx_disable),
    .sfp_los(sfp_los),
    .qplllock_out(qplllock_out),
    .prbs_active_out(prbs_active_out),
    .axi_snap_bits(axi_snap_bits),
    .axi_snap_errors(axi_snap_errors),
    .axi_snap_updated(axi_snap_updated),
    .err_flags_valid_out(err_flags_valid_out),
    .toggle_gtx(toggle_gtx),
    .toggle_axi_synced(toggle_axi_synced)
  );
endmodule
