`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.03.2026 15:56:41
// Design Name: 
// Module Name: prbs_data_gen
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


module prbs_data_gen(

    input clk,
    input aresetn,
    
    output [31:0] prbs_out
    );

reg [22:0] LFSR_state;

wire [22:0] LFSR_next_state;


// -------LFSR output----------
assign prbs_out[31:9] = LFSR_state;
genvar k;
generate
    for (k=0; k<9; k=k+1) begin : loopa
        assign prbs_out[k] = LFSR_state[k+9] ^ LFSR_state[k+14];
    end
endgenerate
// -----------------------------



// --------LFSR next state-------
genvar i;
generate
    for (i=0; i<9; i=i+1) begin : loopb
        assign LFSR_next_state[i] = LFSR_state[i+4] ^ LFSR_state[i+14];
        assign LFSR_next_state[i+14] = LFSR_state[i] ^ LFSR_state[i+5];
    end
endgenerate

genvar j;
generate
    for (j=9; j<14; j=j+1) begin : loopc
        assign LFSR_next_state[j] = LFSR_state[j-9] ^ LFSR_state[j+4] ^ LFSR_state[j+9];
    end
endgenerate
//--------------------------------


always @(posedge clk or negedge aresetn) begin
    if (!aresetn) begin
        LFSR_state <= 23'h7FFFFF; 
    end else begin
        LFSR_state <= LFSR_next_state;
    end
end


//reg [31:0] prbs_out_i;

//wire [31:0] pattern [0:15];
//assign pattern[0] = 32'hAAAAAAAA;
//assign pattern[1] = 32'h55555555;
//assign pattern[2] = 32'h12345678;
//assign pattern[3] = 32'h87654321;
//assign pattern[4] = 32'hbbbbbbbb;
//assign pattern[5] = 32'hcccccccc;
//assign pattern[6] = 32'hdddddddd;
//assign pattern[7] = 32'heeeeeeee;
//assign pattern[8] = 32'hffffffff;
//assign pattern[9] = 32'h33333333;
//assign pattern[10] = 32'habababab;
//assign pattern[11] = 32'hcdcdcdcd;
//assign pattern[12] = 32'hefefefef;
//assign pattern[13] = 32'h22232503;
//assign pattern[14] = 32'h25fa1085;
//assign pattern[15] = 32'h44444444;

//reg [3:0] count;
//always @(posedge clk or negedge aresetn) begin
//    if (!aresetn) begin
//       count <= 4'b0;
//    end
//    else begin
//        count <= count + 1'b1;
//    end
//end

//assign prbs_out = pattern[count];



//always @(posedge clk or negedge aresetn) begin
//    if (!aresetn) begin
//       prbs_out_i <= 31'd1;
//    end
//    else begin
//        prbs_out_i <= {prbs_out_i[30:0], prbs_out_i[31]};
//    end
//end
//assign prbs_out = prbs_out_i;


endmodule
 

