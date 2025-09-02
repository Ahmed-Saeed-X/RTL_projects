`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/22/2025 11:52:29 PM
// Design Name: 
// Module Name: T_FF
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


module T_FF(
    input T ,
    input clk , 
    input reset_n ,
    output Q , Q_b 
    );
    
    localparam C2Q_delay = 2;  //clock to Q delay //this is only for simulation purposees 
    wire q_next ;
    reg q_reg ;
    always@(posedge(clk),negedge(reset_n))
    begin
        if(!reset_n)
            q_reg <= 1'b0 ;
        else
            #C2Q_delay q_reg <= q_next ;
    end
    assign q_next = q_reg ^T;
    assign Q = q_reg ;
    assign Q_b = ~Q ;
endmodule
