`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/02/2025 07:47:53 PM
// Design Name: 
// Module Name: Edge_Detector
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


module Edge_Detector(
    input clk ,
    input reset_n ,
    input level ,
    output p_edge , n_edge , _edge
    );
    
    reg state_next , state_reg ;
    localparam s0 = 0;
    localparam s1 = 1 ;
    
    
    //state
    always@(posedge(clk) , negedge(reset_n))
    begin
        if(~reset_n)
            state_reg <= s0 ;
        else
            state_reg <= state_next ;
    end
    
    //next_state
    always@(*)
    begin
        state_next = state_reg ;
        case(state_reg)
         s0:  if(level)
                state_next = s1 ;
              else
                state_next = s0 ;
         s1: if(level)
                state_next = s1 ;
              else
                state_next = s0 ;
         default: state_next = state_reg ;
        endcase
    end
    assign p_edge = (state_reg == s0) & level ;
    assign n_edge = (state_reg == s1) & (~level) ;
    assign _edge = p_edge | n_edge ;
endmodule

