`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/10/2025 06:11:01 PM
// Design Name: 
// Module Name: kb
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


module kb(
    input clk ,
    input reset_n ,
    input ps2c , ps2d ,
    input rd_fifo ,
    output [8:0] r_data ,
    output fifo_empty
    );
    
    wire rx_done_tick ;
    wire [7:0]dout ;
    
    ps2_rx rx0(
    .clk(clk) ,
    .reset_n(reset_n) ,
    .ps2c(ps2c) ,
    .ps2d(ps2d) ,
    .rx_en(1) ,
    .dout(dout) ,
    .rx_done_tick(rx_done_tick)
    );
    
    wire [8:0]w_data ;
    wire wr ;
    
    kb_data kb_data0(
    .clk(clk) ,
    .reset_n(reset_n) ,
    .din(dout) ,
    .rx_done_tick(rx_done_tick) ,
    .w_data(w_data) ,
    .wr(wr)
    );
    
    
    fifo_generator_1 kb_fifo (
    .clk(clk),      // input wire clk
    .srst(~reset_n),    // input wire srst
    .din(w_data),      // input wire [8 : 0] din
    .wr_en(wr),  // input wire wr_en
    .rd_en(rd_fifo),  // input wire rd_en
    .dout(r_data),    // output wire [8 : 0] dout
    .full(),    // output wire full
    .empty(fifo_empty)  // output wire empty
);
endmodule
