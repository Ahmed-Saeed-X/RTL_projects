`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/02/2025 07:22:03 PM
// Design Name: 
// Module Name: timer_input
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


module timer_input
    #(parameter BITS = 15)(
    input clk ,
    input reset_n ,
    input enable ,
    input [BITS - 1 : 0] Final_Value ,
    output done
    );
    reg [BITS - 1 : 0] q_reg , q_next ;
    
    assign done = (q_reg == Final_Value);
    
    always@(posedge(clk), negedge(reset_n))
    begin
        if(~reset_n)
            q_reg <= 'b0 ;
        else if (enable)
            q_reg <= q_next ;
        else
            q_reg <= q_reg ;
    end
    
    always@(*)
    begin
        if(done)
            q_next = 'b0;
        else
        q_next = q_reg +1 ;
    end
endmodule

