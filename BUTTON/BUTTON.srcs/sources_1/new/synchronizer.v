`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/02/2025 07:49:11 PM
// Design Name: 
// Module Name: synchronizer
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


module synchronizer
    #(parameter stages = 2)(
    input clk ,
    input reset_n ,
    input D ,
    output Q
    );
    
    reg [stages -1 : 0] q_reg , q_next ;
    
    always@(posedge(clk),negedge(reset_n))
    begin
        if(~reset_n)
            q_reg <= 'b0 ;
        else
            q_reg <= q_next ;
    end
    always@(*)
        q_next = {D,q_reg[stages-1:1]};
        
    assign Q = q_reg[0];
endmodule

