`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/21/2025 08:57:21 PM
// Design Name: 
// Module Name: D_FF_reset_n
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


module D_FF_reset_n(
    input D ,
    input clk ,
    input clear_n_syn ,
    input clear_n_asyn ,
    output Q  
    );
    
    reg q_reg , q_next ;
    
    always@(negedge(clk), negedge(clear_n_asyn))
    begin
        
        if(!clear_n_asyn)
            q_reg <= 1'b0;
        else
            q_reg <= q_next ;
    end 
    
    always@(D ,clear_n_syn )
    begin
        q_next =q_reg ;
        
        if(!clear_n_syn)
            q_next =  1'b0;
         else
            q_next = D ;
    end
    
     assign Q = q_reg ;
     
endmodule
