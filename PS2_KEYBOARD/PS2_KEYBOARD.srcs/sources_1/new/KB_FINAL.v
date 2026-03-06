`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/10/2025 06:44:18 PM
// Design Name: 
// Module Name: KB_FINAL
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


module KB_FINAL(
    input clk ,
    input reset_n ,
    input ps2c , ps2d ,
    output tx
    );
    
    wire rd_fifo ;    
    wire [8:0] r_data ;
    wire fifo_empty ;
    
    kb KB0(
    .clk(clk) ,
    .reset_n(reset_n) ,
    .ps2c(ps2c) , 
    .ps2d(ps2d) ,
    .rd_fifo(rd_fifo) ,
    .r_data(r_data) ,
    .fifo_empty(fifo_empty)
    );
    
    wire [7:0] ascii ;
    ascii_converter CONVERTER0( 
	.r_data(r_data),
	.ascii(ascii)
    );
    
    wire tx_full;
    UART #(.DBIT(8),.SB_TICK(16)) UART0 (
    .clk(clk),
    .reset_n(reset_n),
    
    .rx(1),
    .r_data(),
    .rx_empty(),
    .rd_uart(0),
    
    .w_data(ascii),
    .wr_uart(~fifo_empty),
    .tx_full(tx_full),
    .tx(tx),
    .TIMER_FINAL_VALUE(11'd650)
    );
    
    assign rd_fifo = ~fifo_empty & ~tx_full;
    
endmodule
