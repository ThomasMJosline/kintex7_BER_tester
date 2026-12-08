//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
//Date        : Mon Dec  7 12:59:18 2026
//Host        : DESKTOP-2RT19H6 running 64-bit major release  (build 9200)
//Command     : generate_target design_1_wrapper.bd
//Design      : design_1_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module design_1_wrapper
   (clk_in_n,
    clk_in_p,
    gtrefclk_pad_n_in,
    gtrefclk_pad_p_in,
    reset,
    rs232_uart_rxd,
    rs232_uart_txd,
    rxn,
    rxp,
    sfp_los,
    sfp_tx_disable,
    txn,
    txp);
  input clk_in_n;
  input clk_in_p;
  input gtrefclk_pad_n_in;
  input gtrefclk_pad_p_in;
  input reset;
  input rs232_uart_rxd;
  output rs232_uart_txd;
  input rxn;
  input rxp;
  input sfp_los;
  output sfp_tx_disable;
  output txn;
  output txp;

  wire clk_in_n;
  wire clk_in_p;
  wire gtrefclk_pad_n_in;
  wire gtrefclk_pad_p_in;
  wire reset;
  wire rs232_uart_rxd;
  wire rs232_uart_txd;
  wire rxn;
  wire rxp;
  wire sfp_los;
  wire sfp_tx_disable;
  wire txn;
  wire txp;

  design_1 design_1_i
       (.clk_in_n(clk_in_n),
        .clk_in_p(clk_in_p),
        .gtrefclk_pad_n_in(gtrefclk_pad_n_in),
        .gtrefclk_pad_p_in(gtrefclk_pad_p_in),
        .reset(reset),
        .rs232_uart_rxd(rs232_uart_rxd),
        .rs232_uart_txd(rs232_uart_txd),
        .rxn(rxn),
        .rxp(rxp),
        .sfp_los(sfp_los),
        .sfp_tx_disable(sfp_tx_disable),
        .txn(txn),
        .txp(txp));
endmodule
