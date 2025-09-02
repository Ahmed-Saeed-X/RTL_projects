`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/02/2025 07:42:46 PM
// Design Name: 
// Module Name: timer_parameter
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


module timer_parameter
    #(parameter Final_Value =255)(
    input clk ,
    input reset_n ,
    input enable ,
    output done
    );
    localparam BITS = $clog2(Final_Value) ;
    reg [BITS-1 : 0] state_reg , state_next ;
    
    always@(posedge(clk) , negedge(reset_n))
    begin
        if(~reset_n)
            state_reg <= 'b0 ;
        else if (enable)
            state_reg <= state_next ;
        else 
            state_reg <= state_reg ;
    end
    
    always@(*)
    begin
        if(done)
            state_next = 'b0 ;
        else
            state_next = state_reg +1 ;
    end
    
     assign done = (state_reg == Final_Value) ;
endmodule
