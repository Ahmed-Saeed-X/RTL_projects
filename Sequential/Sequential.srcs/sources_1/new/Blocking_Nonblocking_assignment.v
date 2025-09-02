`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/21/2025 07:43:09 PM
// Design Name: 
// Module Name: Blocking_Nonblocking_assignment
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


module Blocking_Nonblocking_assignment(
    input D ,
    input clk ,
    output reg Q1 , Q2 ,
    output Q1_b , Q2_b 
    );
    
    assign Q1_b = ~Q1 ; // this is a continuous assignment 
    assign Q2_b = ~Q2 ;
    always@(posedge(clk))
    begin
    /* The Non blocking assignment " <= " means that the order doesn't matter
       and every thing is evaluated at the end using the original values while entering
       the always block //
       in the other side inside an always the normal assignment (The blocking one = )
       is orderd and evaluated in order */  
       
        Q1 <= D  ;
        Q2 <= Q1 ;
    end
endmodule
