`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/02/2025 07:49:55 PM
// Design Name: 
// Module Name: Button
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


module Button(
    input clk ,
    input reset_n ,
    input noisy ,
    output debounced ,
    output p_edge , n_edge , _edge
    );
    wire synch_noisy ;
     synchronizer #(.stages(2)) SYNCH(
    .clk(clk) ,
    .reset_n(reset_n) ,
    .D(noisy) ,
    .Q(synch_noisy)
    );
    
    debouncer_delayed DD0 (
    .clk(clk) ,
    .reset_n(reset_n) ,
    .noisy(synch_noisy) ,
    .debounced(debounced)
    );
    
    Edge_Detector ED0 (
    .clk(clk) ,
    .reset_n(reset_n) ,
    .level(debounced) ,
    .p_edge(p_edge) ,
    .n_edge(n_edge) ,
    ._edge(_edge)
    );
endmodule