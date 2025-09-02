`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/21/2025 09:11:34 PM
// Design Name: 
// Module Name: D_FF_SET_RESET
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


module D_FF_SET_RESET(
    input D ,
    input clk ,
    input set_n_synch ,  
    input reset_n_asynch ,
    output Q , Q_b 
    );
    
    reg q_next , q_reg ;
    always@(negedge(clk), negedge(reset_n_asynch))
    begin
        if(!reset_n_asynch)
            q_reg <= 1'b0 ;
        else 
            q_reg <= q_next ;
    end
    always@(D , set_n_synch)
    begin 
        if(!set_n_synch)
            q_next = 1'b1 ;
        else 
            q_next = D ;
    end
    assign Q   = q_reg ;
    assign Q_b = ~Q ;
endmodule
