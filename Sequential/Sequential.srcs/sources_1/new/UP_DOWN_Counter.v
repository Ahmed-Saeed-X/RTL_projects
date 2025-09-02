`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/23/2025 02:16:50 PM
// Design Name: 
// Module Name: UP_DOWN_Counter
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


module UP_DOWN_Counter
    #(parameter BITS = 4)(
        input clk ,
        input reset_n ,
        input enable,
        input UP , //if 1 then up, else down
        output [BITS -1 : 0] Q
    );
    reg [BITS -1 : 0] q_next , q_reg ;
    always@(posedge(clk),negedge(reset_n))
    begin
        if(~reset_n)
            q_reg <= 'b0;
        else if (enable)
            q_reg <= q_next ;
        else
            q_reg <= q_reg ;
    end
    always@(q_reg , UP)
    begin
        q_next = q_reg ;
        if(UP)
            q_next = q_reg +1 ;
        else 
            q_next = q_reg -1 ;
    end
    
        assign Q = q_reg ;
endmodule
