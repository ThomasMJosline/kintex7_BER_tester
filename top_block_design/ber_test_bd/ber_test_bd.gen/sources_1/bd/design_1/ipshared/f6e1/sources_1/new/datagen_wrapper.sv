`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.03.2026 11:05:03
// Design Name: 
// Module Name: datagen_wrapper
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


module data_gen_wrapper (
    // Clock & Reset (Must be driven by GTX TXUSRCLK2)
    input  wire        clk,               // GTX TXUSRCLK2
    input  wire        aresetn,           // Active-low reset (e.g. tx_resetdone)
    
    // Status Input from GTX RX
    input  wire        rxbyteisaligned,   // High when GTX RX detects and locks comma
    
    // Control Outputs to GTX RX PCS
    output reg         rx_pcommaalignen,  // Enable positive comma alignment
    output reg         rx_mcommaalignen,  // Enable negative comma alignment
    //output reg         rx_commadeten,     // Enable comma detection
    
    // Outputs to GTX Transceiver TX Datapath
    output reg  [31:0] txdata,            // 32-bit parallel data to GTX TX
    output reg  [3:0]  txcharisk,         // K-character flags (1 bit per byte)
    
    // Status Flag to RX PRBS Checker
    output reg         prbs_active        // High when PRBS transmission has started
);

    // =========================================================================
    // 1. Internal PRBS Generator Instance
    // =========================================================================
    wire [31:0] prbs_out_w;
    reg         gen_aresetn;

    // Instantiate your custom PRBS-23 Generator
    prbs_data_gen u_prbs_gen (
        .clk      (clk),
        .aresetn  (gen_aresetn),
        .prbs_out (prbs_out_w)
    );


    localparam [31:0] P_COMMA = 32'h0000017C;
    localparam [3:0]  COMMA_ENABLE = 4'b0001;

    // =========================================================================
    // 2. Control State Machine
    // =========================================================================
    localparam ST_SEND_COMMA  = 2'b00;
    localparam ST_FREEZE_ALIGN= 2'b01;
    localparam ST_SEND_PRBS   = 2'b10;

    reg [1:0] state;
    reg [5:0] freeze_timer;

    always @(posedge clk or negedge aresetn) begin
        if (!aresetn) begin
            state            <= ST_SEND_COMMA;
            //rx_commadeten    <= 1'b1;
            rx_pcommaalignen <= 1'b1;
            rx_mcommaalignen <= 1'b1;
            gen_aresetn      <= 1'b0; // Keep generator reset during comma phase
            prbs_active      <= 1'b0;
            freeze_timer     <= 6'd0;
            txdata           <= P_COMMA;
            txcharisk        <= COMMA_ENABLE;
        end else begin
            case (state)

                // -------------------------------------------------------------
                // ST_SEND_COMMA: Transmit K28.5 commas and wait for RX lock
                // -------------------------------------------------------------
                ST_SEND_COMMA: begin
                    txdata           <= P_COMMA;
                    txcharisk        <= COMMA_ENABLE;
                    //rx_commadeten    <= 1'b1;
                    rx_pcommaalignen <= 1'b1;
                    rx_mcommaalignen <= 1'b1;
                    gen_aresetn      <= 1'b0;
                    prbs_active      <= 1'b0;

                    // Transition when GTX RX signals successful byte alignment
                    if (rxbyteisaligned) begin
                        state <= ST_FREEZE_ALIGN;
                    end
                end

                // -------------------------------------------------------------
                // ST_FREEZE_ALIGN: Lock alignment position & stabilize PCS
                // -------------------------------------------------------------
                ST_FREEZE_ALIGN: begin
                    txdata           <= P_COMMA;
                    txcharisk        <= COMMA_ENABLE;
                    
                    // Freeze RX byte alignment per UG476 instructions
                    rx_pcommaalignen <= 1'b0;
                    rx_mcommaalignen <= 1'b0;
                    //rx_commadeten    <= 1'b1;

                    

                    // Wait 32 cycles total for PCS pipeline stabilization
                    if (freeze_timer == 6'd32) begin
                        state       <= ST_SEND_PRBS;
                        prbs_active <= 1'b1;
                        gen_aresetn <= 1'b1;
                    end else begin
                        freeze_timer <= freeze_timer + 1'b1;
                    end
                end

                // -------------------------------------------------------------
                // ST_SEND_PRBS: Transmit continuous PRBS payload data
                // -------------------------------------------------------------
                ST_SEND_PRBS: begin
                    txdata           <= prbs_out_w;  // Connect PRBS generator
                    txcharisk        <= 4'b0000;     // All bytes are payload
                    gen_aresetn      <= 1'b1;
                    rx_pcommaalignen <= 1'b0;        // Alignment remains frozen
                    rx_mcommaalignen <= 1'b0;
                    //rx_commadeten    <= 1'b1;
                    prbs_active      <= 1'b1;
                end

                default: state <= ST_SEND_COMMA;
            endcase
        end
    end

endmodule
