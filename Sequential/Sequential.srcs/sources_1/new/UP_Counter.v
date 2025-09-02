`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/23/2025 12:26:27 PM
// Design Name: 
// Module Name: UP_Counter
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


module UP_Counter
    #(parameter BITS =4)(
    input clk ,
    input reset_n ,
    output [BITS -1 : 0]Q
    );
    reg [BITS -1 : 0] q_next , q_reg ;
    
    always@(posedge(clk) , negedge(reset_n))
    begin
        if(~reset_n)
            q_reg <= 'b0 ;
        else 
            q_reg <= q_next;
    end
    always@(q_reg)
    begin
        q_next = q_reg + 1 ;  // '-' for down counter 
    end
    
    assign Q = q_reg ;
endmodule
