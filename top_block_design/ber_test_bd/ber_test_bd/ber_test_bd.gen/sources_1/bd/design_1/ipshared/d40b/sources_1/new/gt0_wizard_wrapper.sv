`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.03.2026 17:26:47
// Design Name: 
// Module Name: gt0_wizard_wrapper
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module gtwizard_0_wrapper(
    
    input prbs_reset_in,    
        
    input gtrefclk_pad_n_in,
    input gtrefclk_pad_p_in,
    
    input sysclk_in_i,
    
    input clk_100,
    output gt0_rxusrclk2_out_i,

    input rxp,
    input rxn,
    
    output txp,
    output txn,
    
    output sfp_tx_disable,
    input sfp_los,

    output qplllock_out,
    
    output prbs_active_out,
    
    output reg  [63:0] axi_snap_bits,
    output reg  [47:0] axi_snap_errors,
    output reg axi_snap_updated,
    
    output err_flags_valid_out,
    
    output reg toggle_gtx,
    input toggle_axi_synced

    );
    
   //----- DRP ports -----
//   wire    [8:0]   gt0_drpaddr_i;
//   wire    [15:0]  gt0_drpdi_i;
//   wire    [15:0]  gt0_drpdo_i;
//   wire            gt0_drpen_i;
//   wire            gt0_drprdy_i;
//   wire            gt0_drpwe_i;

   localparam [28:0] ONE_SEC_CYCLES = 29'd312_500_000;     //  29'd312_499_999 for 10gbps  29'd312_499_99 for 1gbps     value = line_rate/32

   
   wire            gt0_tx_mmcm_lock_out_i;
   wire            gt0_rx_fsm_reset_done_out_i;    // TX channel not enabled
   wire            gt0_tx_fsm_reset_done_out_i;    // Check in ILA

   wire            gt0_txusrclk_out_i;
   wire            gt0_txusrclk2_out_i;
   wire            gt0_rxusrclk_out_i; 
   wire    [15:0]  gt0_drpdo_out_i;
   wire            gt0_drprdy_out_i;
   wire    [7:0]   gt0_dmonitorout_out_i;  
   
   wire            gt0_eyescandataerror_out_i;   
   
   wire    [6:0]   gt0_rxmonitorout_out_i;   
   
   wire            gt0_rxoutclkfabric_out_i;   //-- 
   wire            gt0_txoutclkfabric_out_i;
   
   wire            gt0_rxresetdone_out_i;     
   wire            gt0_txresetdone_out_i;
   
   wire            gt0_txoutclkpcs_out_i;   
   
   wire            gt0_qplllock_out_i;
   wire            gt0_qpllrefclklost_out_i;
   
   wire            gt0_qplloutclk_out_i;   
   wire            gt0_qplloutrefclk_out_i;   //--
      

   
   wire  [2:0]       gt0_rxbufstatus_out_i;
   
   wire             gt0_rxbyteisaligned_out_i;
   wire             gt0_rxbyterealign_out_i;
   wire             gt0_rxcommadet_out_i;
   wire             gt0_rxpcommaalignen_in;
   wire             gt0_rxmcommaalignen_in;
   
   wire             gt0_rxchariscomma_out_i;

   wire  [1:0]      gt0_txbufstatus_out_i;
   
   
   
   wire  [3:0]      txcharisk_out;
   wire             prbs_active;
  
   wire             gt0_rxcdrhold_in;
   
// ------ wires to data_gen and data_check-----
wire [31:0] prbs_out;
wire [31:0] checker_in;
wire [31:0] err_flags;
wire err_flags_valid;
wire [22:0] chk_state_out;
wire [22:0] chk_state_next_out;
wire [31:0] predicted_out;
wire [22:0] tx_state_out;



assign prbs_aresetn = (prbs_reset_in == 1'b1) ? 1'b0 : 1'b1;
//---------------------------------------------   
   
// ------------------------

    (* ASYNC_REG = "TRUE" *)reg             gt0_rxresetdone_r;
    (* ASYNC_REG = "TRUE" *)reg             gt0_rxresetdone_r2;
    (* ASYNC_REG = "TRUE" *)reg             gt0_rxresetdone_r3;

 gtwizard_0  gtwizard_0_i
    (
     .soft_reset_tx_in(1'b0), // input wire soft_reset_tx_in
     .soft_reset_rx_in(1'b0), // input wire soft_reset_rx_in
     .dont_reset_on_data_error_in(1'b0), // input wire dont_reset_on_data_error_in

     .q2_clk0_gtrefclk_pad_n_in(gtrefclk_pad_n_in), // input wire q2_clk0_gtrefclk_pad_n_in
     .q2_clk0_gtrefclk_pad_p_in(gtrefclk_pad_p_in), // input wire q2_clk0_gtrefclk_pad_p_in

     .gt0_tx_mmcm_lock_out(gt0_tx_mmcm_lock_out_i), // output wire gt0_tx_mmcm_lock_out
     .gt0_rx_mmcm_lock_out(gt0_rx_mmcm_lock_out), // output wire gt0_rx_mmcm_lock_out               /////    
     .gt0_tx_fsm_reset_done_out(gt0_tx_fsm_reset_done_out_i), // output wire gt0_tx_fsm_reset_done_out
     .gt0_rx_fsm_reset_done_out(gt0_rx_fsm_reset_done_out_i), // output wire gt0_rx_fsm_reset_done_out
     .gt0_data_valid_in(1'b1), // input wire gt0_data_valid_in
 
    .gt0_txusrclk_out(gt0_txusrclk_out_i), // output wire gt0_txusrclk_out
    .gt0_txusrclk2_out(gt0_txusrclk2_out_i), // output wire gt0_txusrclk2_out
    .gt0_rxusrclk_out(gt0_rxusrclk_out_i), // output wire gt0_rxusrclk_out
    .gt0_rxusrclk2_out(gt0_rxusrclk2_out_i), // output wire gt0_rxusrclk2_out
    //_________________________________________________________________________
    //GT0  (X0Y10)
    //____________________________CHANNEL PORTS________________________________
    //-------------------------- Channel - DRP Ports  --------------------------
        .gt0_drpaddr_in                 (9'd0), // input wire [8:0] gt0_drpaddr_in
        .gt0_drpdi_in                   (16'd0), // input wire [15:0] gt0_drpdi_in
        .gt0_drpdo_out                  (gt0_drpdo_out_i), // output wire [15:0] gt0_drpdo_out
        .gt0_drpen_in                   (1'b0), // input wire gt0_drpen_in
        .gt0_drprdy_out                 (gt0_drprdy_out_i), // output wire gt0_drprdy_out
        .gt0_drpwe_in                   (1'b0), // input wire gt0_drpwe_in
    //------------------------- Digital Monitor Ports --------------------------
        .gt0_dmonitorout_out            (gt0_dmonitorout_out_i), // output wire [7:0] gt0_dmonitorout_out
        
    //--------------- FPGA TX Interface Datapath Configuration  ----------------
        .gt0_tx8b10ben_in               (1'b1), // input wire gt0_tx8b10ben_in
        
    //----------------------------- Loopback Ports -----------------------------
        .gt0_loopback_in                (3'b000), // input wire [2:0] gt0_loopback_in
   
    //--------------------------- PCI Express Ports ----------------------------
        .gt0_rxrate_in                  (3'b0), // input wire [2:0] gt0_rxrate_in

    //------------------- RX Initialization and Reset Ports --------------------
        .gt0_eyescanreset_in            (1'b0), // input wire gt0_eyescanreset_in
        .gt0_rxuserrdy_in               (1'b1), // input wire gt0_rxuserrdy_in
    //------------------------ RX Margin Analysis Ports ------------------------
        .gt0_eyescandataerror_out       (gt0_eyescandataerror_out_i), // output wire gt0_eyescandataerror_out
        .gt0_eyescantrigger_in          (1'b0), // input wire gt0_eyescantrigger_in
        
     //----------------------- Receive Ports - CDR Ports ------------------------
        .gt0_rxcdrhold_in               (1'b0), // input wire gt0_rxcdrhold_in      ADD rxcdrhold control
    //---------------- Receive Ports - FPGA RX interface Ports -----------------
        .gt0_rxdata_out                 (checker_in), // output wire [31:0] gt0_rxdata_out
        
    //----------------- Receive Ports - Pattern Checker Ports ------------------
        .gt0_rxprbserr_out              (gt0_rxprbserr_out), // output wire gt0_rxprbserr_out               ////////////
        .gt0_rxprbssel_in               (gt0_rxprbssel_in), // input wire [2:0] gt0_rxprbssel_in            ////////////
     //----------------- Receive Ports - Pattern Checker ports ------------------
        .gt0_rxprbscntreset_in          (gt0_rxprbscntreset_in), // input wire gt0_rxprbscntreset_in        ///////////

    //------------------------- Receive Ports - RX AFE -------------------------
        .gt0_gtxrxp_in                  (rxp), // input wire gt0_gtxrxp_in
    //---------------------- Receive Ports - RX AFE Ports ----------------------
        .gt0_gtxrxn_in                  (rxn), // input wire gt0_gtxrxn_in
        
    //----------------- Receive Ports - RX Buffer Bypass Ports -----------------
        .gt0_rxbufreset_in              (1'b0), // input wire gt0_rxbufreset_in
        .gt0_rxbufstatus_out            (gt0_rxbufstatus_out_i), // output wire [2:0] gt0_rxbufstatus_out
    //------------ Receive Ports - RX Byte and Word Alignment Ports ------------
        .gt0_rxbyteisaligned_out        (gt0_rxbyteisaligned_out_i), // output wire gt0_rxbyteisaligned_out
        .gt0_rxbyterealign_out          (gt0_rxbyterealign_out_i), // output wire gt0_rxbyterealign_out
        .gt0_rxcommadet_out             (gt0_rxcommadet_out_i), // output wire gt0_rxcommadet_out
        .gt0_rxpcommaalignen_in         (gt0_rxpcommaalignen_in), // input wire gt0_rxpcommaalignen_in
    //------------------- Receive Ports - RX Equalizer Ports -------------------
        .gt0_rxdfelpmreset_in           (1'b0), // input wire gt0_rxdfelpmreset_in
        .gt0_rxmonitorout_out           (gt0_rxmonitorout_out_i), // output wire [6:0] gt0_rxmonitorout_out
        .gt0_rxmonitorsel_in            (2'b0), // input wire [1:0] gt0_rxmonitorsel_in
        
    //---------- Receive Ports - RX Fabric ClocK Output Control Ports ----------
        .gt0_rxratedone_out             (gt0_rxratedone_out), // output wire gt0_rxratedone_out
        
    //------------- Receive Ports - RX Fabric Output Control Ports -------------
        .gt0_rxoutclkfabric_out         (gt0_rxoutclkfabric_out_i), // output wire gt0_rxoutclkfabric_out
    //----------- Receive Ports - RX Initialization and Reset Ports ------------
        .gt0_gtrxreset_in               (1'b0), // input wire gt0_gtrxreset_in
        .gt0_rxpcsreset_in              (1'b0), // input wire gt0_rxpcsreset_in
        .gt0_rxpmareset_in              (1'b0), // input wire gt0_rxpmareset_in
        
    //---------------- Receive Ports - RX Margin Analysis ports ----------------
        .gt0_rxlpmen_in                 (1'b1), // input wire gt0_rxlpmen_in                      ////////////        
    //--------------- Receive Ports - RX Polarity Control Ports ----------------
        .gt0_rxpolarity_in              (1'b0), // input wire gt0_rxpolarity_in    
        
    //----------------- Receive Ports - RX8B/10B Decoder Ports -----------------
       // .gt0_rxcharisk_out              (gt0_rxcharisk_out), // output wire [3:0] gt0_rxcharisk_out         /////////////
   
     //-------------------- Receive Ports - RX gearbox ports --------------------
        .gt0_rxslide_in                 (1'b0), // input wire gt0_rxslide_in
                        
    //------------ Receive Ports -RX Initialization and Reset Ports ------------
        .gt0_rxresetdone_out            (gt0_rxresetdone_out_i), // output wire gt0_rxresetdone_out
    //---------------------- TX Configurable Driver Ports ----------------------
        .gt0_txpostcursor_in            (5'b00000), // input wire [4:0] gt0_txpostcursor_in
        .gt0_txprecursor_in             (5'b00000), // input wire [4:0] gt0_txprecursor_in
    //------------------- TX Initialization and Reset Ports --------------------
        .gt0_gttxreset_in               (1'b0), // input wire gt0_gttxreset_in
        .gt0_txuserrdy_in               (1'b1), // input wire gt0_txuserrdy_in
        
    //------------------- Transmit Ports - PCI Express Ports -------------------
        .gt0_txrate_in                  (3'b0), // input wire [2:0] gt0_txrate_in
        
     //---------------- Transmit Ports - Pattern Generator Ports ----------------
        .gt0_txprbsforceerr_in          (gt0_txprbsforceerr_in), // input wire gt0_txprbsforceerr_in         ///////////////
        
    //-------------------- Transmit Ports - TX Buffer Ports --------------------
        .gt0_txbufstatus_out            (gt0_txbufstatus_out_i), // output wire [1:0] gt0_txbufstatus_out
        
    //------------- Transmit Ports - TX Configurable Driver Ports --------------
        .gt0_txdiffctrl_in              (4'b1111), // input wire [3:0] gt0_txdiffctrl_in
    //---------------- Transmit Ports - TX Data Path interface -----------------
        .gt0_txdata_in                  (prbs_out), // input wire [31:0] gt0_txdata_in
    //-------------- Transmit Ports - TX Driver and OOB signaling --------------
        .gt0_gtxtxn_out                 (txn), // output wire gt0_gtxtxn_out
        .gt0_gtxtxp_out                 (txp), // output wire gt0_gtxtxp_out
    //--------- Transmit Ports - TX Fabric Clock Output Control Ports ----------
        .gt0_txoutclkfabric_out         (gt0_txoutclkfabric_out_i), // output wire gt0_txoutclkfabric_out
        .gt0_txoutclkpcs_out            (gt0_txoutclkpcs_out_i), // output wire gt0_txoutclkpcs_out
        .gt0_txratedone_out             (gt0_txratedone_out), // output wire gt0_txratedone_out
        
     //------------------- Transmit Ports - TX Gearbox Ports --------------------
     //   .gt0_txcharisk_in               (txcharisk_out), // input wire [3:0] gt0_txcharisk_in
        
    //----------- Transmit Ports - TX Initialization and Reset Ports -----------
        .gt0_txpcsreset_in              (1'b0), // input wire gt0_txpcsreset_in
        .gt0_txpmareset_in              (1'b0), // input wire gt0_txpmareset_in
        .gt0_txresetdone_out            (gt0_txresetdone_out_i), // output wire gt0_txresetdone_out
    //--------------- Transmit Ports - TX Polarity Control Ports ---------------
        .gt0_txpolarity_in              (1'b0), // input wire gt0_txpolarity_in
        
    //---------------- Transmit Ports - pattern Generator Ports ----------------
        .gt0_txprbssel_in               (gt0_txprbssel_in), // input wire [2:0] gt0_txprbssel_in                ////////////////
                
    //____________________________COMMON PORTS________________________________
    .gt0_qplllock_out(gt0_qplllock_out_i), // output wire gt0_qplllock_out
    .gt0_qpllrefclklost_out(gt0_qpllrefclklost_out_i), // output wire gt0_qpllrefclklost_out
    .gt0_qplloutclk_out(gt0_qplloutclk_out_i), // output wire gt0_qplloutclk_out 
    .gt0_qplloutrefclk_out(gt0_qplloutrefclk_out_i), // output wire gt0_qplloutrefclk_out
    .sysclk_in(sysclk_in) // input wire sysclk_in

);

 

//    IBUFDS IBUFDS_SYS_CLK
//     (
//        .I  (sysclk_in_p),
//        .IB (sysclk_in_n),
//        .O  (sysclk_in_i)
//     );

    BUFG SYS_CLK_BUFG
    (
        .I                              (sysclk_in_i),
        .O                              (sysclk_in) 
    );


assign qplllock_out = gt0_qplllock_out_i;


always @(posedge gt0_rxusrclk2_out_i or negedge gt0_rxresetdone_out_i)
    begin
        if (!gt0_rxresetdone_out_i)
        begin
            gt0_rxresetdone_r    <= 1'b0;
            gt0_rxresetdone_r2   <= 1'b0;
            gt0_rxresetdone_r3   <= 1'b0;
        end
        else
        begin
            gt0_rxresetdone_r    <=  gt0_rxresetdone_out_i;
            gt0_rxresetdone_r2   <=  gt0_rxresetdone_r;
            gt0_rxresetdone_r3   <=  gt0_rxresetdone_r2;
        end
    end


assign sfp_tx_disable = 1'b0;

//---------- data gen and data checker inst----
data_gen_wrapper(
    .clk                (gt0_txusrclk2_out_i),
    .aresetn            (prbs_aresetn & gt0_txresetdone_out_i),
    .rxbyteisaligned    (gt0_rxbyteisaligned_out_i),
    .rx_pcommaalignen   (gt0_rxpcommaalignen_in),
    .rx_mcommaalignen   (gt0_rxmcommaalignen_in),
    .txdata             (prbs_out),
    .txcharisk          (txcharisk_out),
    .prbs_active        (prbs_active)
);

assign prbs_active_out = prbs_active;

prbs_data_checker checker_inst(
    .clk(gt0_rxusrclk2_out_i),
    .aresetn(gt0_rxresetdone_r3 & prbs_aresetn ),
    .rx_data(checker_in),
    .err_flags(err_flags),
    .err_flags_valid(err_flags_valid),
    .chk_state_out(chk_state_out),
    .chk_state_next_out(chk_state_next_out),
    .predicted_out(predicted_out),
    .tx_state_out(tx_state_out)
);


   // =========================================================================
   // Helper Function: Counts set bits ('1's) in a 32-bit vector
   // =========================================================================
   function [5:0] count_ones_32(input [31:0] val);
       integer i;
       begin
           count_ones_32 = 6'd0;
           for (i = 0; i < 32; i = i + 1) begin
               count_ones_32 = count_ones_32 + val[i];
           end
       end
   endfunction

   // Diagnostic Reset Signal
   wire rx_diag_reset_n;
   assign rx_diag_reset_n = gt0_rxresetdone_r3 & prbs_aresetn;

   // =========================================================================
   // 1. RX Bit Counter Logic
   // =========================================================================
   reg [63:0] rx_bit_counter;
   reg [63:0] rx_bit_counter_out;

   always @(posedge gt0_rxusrclk2_out_i or negedge rx_diag_reset_n) begin
       if (!rx_diag_reset_n) begin
           rx_bit_counter       <= 64'd0;
           rx_bit_counter_out   <= 64'd0;
       end else if (err_flags_valid) begin
           rx_bit_counter       <= rx_bit_counter + 64'd32;
           rx_bit_counter_out   <= rx_bit_counter + 64'd32;
       end
   end

   // =========================================================================
   // 2. RX Error Counter Logic
   // =========================================================================
   reg [47:0] rx_error_counter;
   reg [47:0] rx_error_counter_out;

   always @(posedge gt0_rxusrclk2_out_i or negedge rx_diag_reset_n) begin
       if (!rx_diag_reset_n) begin
           rx_error_counter     <= 47'd0;
           rx_error_counter_out <= 47'd0;
       end else if (err_flags_valid) begin
           rx_error_counter     <= rx_error_counter + count_ones_32(err_flags);
           rx_error_counter_out <= rx_error_counter + count_ones_32(err_flags);
       end
   end

assign err_flags_valid_out = err_flags_valid;



reg [28:0]  sec_timer_gtx;
reg [111:0] shadow_data_gtx;


always @(posedge gt0_rxusrclk2_out_i or negedge rx_diag_reset_n) begin
    if (!rx_diag_reset_n) begin
        sec_timer_gtx   <= 29'd0;
        shadow_data_gtx <= 112'd0;
        toggle_gtx      <= 1'b0;
    end else begin
        if (err_flags_valid) begin
            if (sec_timer_gtx >= ONE_SEC_CYCLES) begin
                sec_timer_gtx   <= 29'd1;
                shadow_data_gtx <= {rx_error_counter, rx_bit_counter};
                toggle_gtx      <= ~toggle_gtx; // Invert toggle every second
            end else begin
                sec_timer_gtx   <= sec_timer_gtx + 1'b1;
            end
        end
    end
end


reg toggle_axi_d1;


always @(posedge clk_100 or negedge rx_diag_reset_n) begin
    if (!rx_diag_reset_n) begin
        toggle_axi_d1    <= 1'b0;
        axi_snap_bits    <= 64'd0;
        axi_snap_errors  <= 48'd0;
        axi_snap_updated <= 1'b0;
    end else begin
        toggle_axi_d1 <= toggle_axi_synced;

        // Detect when toggle changes (0->1 or 1->0)
        if (toggle_axi_synced ^ toggle_axi_d1) begin
            axi_snap_bits    <= shadow_data_gtx[63:0];
            axi_snap_errors  <= shadow_data_gtx[111:64];
            axi_snap_updated <= ~axi_snap_updated; // Toggle flag for MicroBlaze
        end
    end
end

ila_0 ila_inst(
.clk         (gt0_rxusrclk2_out_i),
.probe0      (sfp_tx_disable),
.probe1      (gt0_qplllock_out_i),
.probe2      (gt0_txresetdone_out_i),
.probe3      (gt0_rxresetdone_out_i),
.probe4      (gt0_tx_fsm_reset_done_out_i),
.probe5      (gt0_rx_fsm_reset_done_out_i), 
.probe6      (gt0_tx_mmcm_lock_out_i),
.probe7      (1'b0),
.probe8      (gt0_rxresetdone_r3),
.probe9      (gt0_qpllrefclklost_out_i),
.probe10     (prbs_out),
.probe11     (checker_in),
.probe12     (err_flags),
.probe13     (err_flags_valid),
.probe14     (sfp_los),
.probe15     (prbs_aresetn),
.probe16     (gt0_rxbyteisaligned_out_i),  
.probe17     (gt0_rxpcommaalignen_in),  
.probe18     (prbs_active), 
.probe19     (gt0_rxcommadet_out_i),
.probe20     (gt0_rxbufstatus_out_i),
.probe21     (gt0_rxcharisk_out_i),
.probe22     (gt0_rxbyterealign_out_i),
.probe23     (predicted_out),
.probe24     (tx_state_out),
.probe25     (chk_state_out),
.probe26     (chk_state_next_out),
.probe27     (gt0_rxmcommaalignen_in),
.probe28     (rx_bit_counter), // input wire [63:0]  probe28 
.probe29     (rx_error_counter), // input wire [47:0]  probe29
.probe30     (sec_timer_gtx), // input wire [28:0]  probe30 
.probe31     (shadow_data_gtx[63:0]), // input wire [63:0]  probe31 
.probe32     (shadow_data_gtx[111:64]), // input wire [47:0]  probe32
.probe33     (toggle_gtx),
.probe34     (toggle_axi_d1),
.probe35     (axi_snap_updated)
);
 
 
 
endmodule
