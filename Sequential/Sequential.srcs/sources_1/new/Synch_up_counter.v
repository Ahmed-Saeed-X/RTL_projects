`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/23/2025 11:42:19 AM
// Design Name: 
// Module Name: Synch_up_counter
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


module Synch_up_counter(
    input clk,
    input reset_n,
    output wire [3:0]Q , Q_b
    );
    
    wire [3:0] q_next;
    assign q_next[0] = 1'b1 ;    //if we set this to 0 then the counter is disabled 
    assign q_next[1] = q_next[0]&Q[0] ;
    assign q_next[2] = q_next[1]&Q[1] ;
    assign q_next[3] = q_next[2]&Q[2] ;
    T_FF FF0(
    .T(q_next[0]) ,
    .clk(clk) , 
    .reset_n(reset_n) ,
    .Q(Q[0]) ,
    .Q_b(Q_b[0])
    );
    T_FF FF1(
    .T(q_next[1]) ,
    .clk(clk) ,
    .reset_n(reset_n) ,
    .Q(Q[1]) ,
    .Q_b(Q_b[1])
    );
    T_FF FF2(
    .T(q_next[2]) ,
    .clk(clk) ,
    .reset_n(reset_n) ,
    .Q(Q[2]) ,
    .Q_b(Q_b[2])
    );
    T_FF FF3(
    .T(q_next[3]) ,
    .clk(clk) ,
    .reset_n(reset_n) ,
    .Q(Q[3]) ,
    .Q_b(Q_b[3])
    );
endmodule

