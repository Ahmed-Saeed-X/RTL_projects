`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/21/2025 04:58:40 PM
// Design Name: 
// Module Name: D_Latch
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


module D_Latch(
    input D ,
    input clk ,
    output reg Q ,
    output  Q_b
    );
    
    assign Q_b = ~Q;   //continuous assignment 
    always@(D ,clk)
    begin
    Q = Q ;
    if(clk)
        Q = D ; 
    else 
        Q = Q ;
    end 
    
    
endmodule
