`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/23/2025 01:57:49 AM
// Design Name: 
// Module Name: ASynch_up_counter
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


module ASynch_up_counter(
    input clk,
    input reset_n,
    output [3:0]Q , Q_b
    );
    T_FF FF0(
    .T(1'b1) ,
    .clk(clk) , 
    .reset_n(reset_n) ,
    .Q(Q[0]) ,
    .Q_b(Q_b[0])
    );
    T_FF FF1(
    .T(1'b1) ,
    .clk(Q_b[0]) , 
    .reset_n(reset_n) ,
    .Q(Q[1]) ,
    .Q_b(Q_b[1])
    );
    T_FF FF2(
    .T(1'b1) ,
    .clk(Q_b[1]) , 
    .reset_n(reset_n) ,
    .Q(Q[2]) ,
    .Q_b(Q_b[2])
    );
    T_FF FF3(
    .T(1'b1) ,
    .clk(Q_b[2]) , 
    .reset_n(reset_n) ,
    .Q(Q[3]) ,
    .Q_b(Q_b[3])
    );
endmodule
