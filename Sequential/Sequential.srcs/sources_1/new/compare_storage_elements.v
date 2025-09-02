`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/21/2025 05:17:16 PM
// Design Name: 
// Module Name: compare_storage_elements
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


module compare_storage_elements(
    input  D ,
    input clk ,
    output Q1 , Q2 , Q3 ,
    output Q1_b , Q2_b , Q3_b
    );
    D_Latch D0 (
    .D(D) ,
    .clk(clk),
    .Q(Q1),
    .Q_b(Q1_b)
    );
    
    D_FF_neg D1 (
    .D(D) ,
    .clk(clk),
    .Q(Q2),
    .Q_b(Q2_b)
    );
    
    D_FF_pos D2 (
    .D(D) ,
    .clk(clk),
    .Q(Q3),
    .Q_b(Q3_b)
    );
endmodule
