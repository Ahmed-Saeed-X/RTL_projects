`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/23/2025 03:44:25 PM
// Design Name: 
// Module Name: BCD_Counter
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


module BCD_Counter(
    input clk ,
    input reset_n ,
    input enable ,
    output [3:0] Q ,
    output done 
    );
    reg [3:0] q_next , q_reg ;
    always@(posedge(clk),negedge(reset_n))
    begin
        if(~reset_n)
            q_reg <= 4'b0;
        else if (enable)
            q_reg <= q_next ;
        else
            q_reg <= q_reg ;
    end
    always@(*)
    begin
        q_next = q_reg ;
        if(done)
            q_next = 4'b0 ;
        else 
            q_next = q_reg +1 ;
    end
    
    assign Q = q_reg ;
    assign done = (q_reg == 9);
endmodule
