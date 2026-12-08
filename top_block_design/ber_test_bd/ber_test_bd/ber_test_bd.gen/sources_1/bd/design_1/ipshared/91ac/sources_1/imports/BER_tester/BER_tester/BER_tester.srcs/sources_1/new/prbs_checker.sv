`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.09.2026 23:59:43
// Design Name: 
// Module Name: prbs_checker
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
module prbs_data_checker(
    input         clk,
    input         aresetn,

    input  [31:0] rx_data,       
    output [31:0] err_flags,       // 1 = mismatch at that bit position
    output        err_flags_valid, // low for first word after reset (no prior data yet)
    output [22:0] chk_state_out,
    output [22:0] chk_state_next_out,
    output [31:0] predicted_out,
    output [22:0] tx_state_out
    );

reg [22:0] chk_state;
reg        valid_r;
reg [22:0] tx_state;
reg [31:0] rx_data_r;

reg valid_r2;



//-------Next sequence prediction-----
wire [31:0] predicted;
assign predicted[31:9] = chk_state;

genvar k;
generate
    for (k=0; k<9; k=k+1) begin : predloop
        assign predicted[k] = chk_state[k+9] ^ chk_state[k+14];
    end
endgenerate
//-------------------------------------


assign err_flags = predicted ^ rx_data_r;
assign err_flags_valid = valid_r;


//---- Next prbs state-------

wire [22:0] chk_state_next;

genvar i;
generate
    for (i=0; i<9; i=i+1) begin : loopb
        assign chk_state_next[i] = tx_state[i+4] ^ tx_state[i+14];
        assign chk_state_next[i+14] = tx_state[i] ^ tx_state[i+5];
    end
endgenerate

genvar j;
generate
    for (j=9; j<14; j=j+1) begin : loopc
        assign chk_state_next[j] = tx_state[j-9] ^ tx_state[j+4] ^ tx_state[j+9];
    end
endgenerate
//----------------------------

localparam LOCK_MATCH_THRESHOLD = 3'd7;

reg [2:0] match_count;
wire      word_has_err = |err_flags;

always @(posedge clk or negedge aresetn) begin
    if (!aresetn) begin
        chk_state   <= 23'h0;
        valid_r     <= 1'b0;
        tx_state    <= 23'h0;
        rx_data_r   <= 32'h0;
        match_count <= 2'd0;
    end else begin
        // Pipeline data and compute state transitions
        
        chk_state <= chk_state_next;
        rx_data_r <= rx_data;

        // One-shot lock: once valid_r goes high, it stays high until aresetn
        if (!valid_r) begin
            tx_state  <= rx_data[31:9];
            // We search for PRBS sync only after leaving comma words
            if (rx_data_r != 32'h555550fa && !word_has_err) begin
                if (match_count == LOCK_MATCH_THRESHOLD - 1) begin
                    valid_r     <= 1'b1;  // Latches high for this reset cycle
                    match_count <= 3'd0;
                end else begin
                    match_count <= match_count + 1'b1;
                end
            end else begin
                match_count <= 3'd0;      // Reset search if any mismatch occurs
            end
        end else begin
            tx_state <= chk_state_next;
        end
    end
end


////
assign chk_state_out = chk_state;
assign chk_state_next_out = chk_state_next;
assign predicted_out = predicted;
assign tx_state_out = tx_state;

endmodule
