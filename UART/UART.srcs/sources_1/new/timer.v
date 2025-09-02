`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/31/2025 03:03:49 PM
// Design Name: 
// Module Name: timer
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


module timer
    #(parameter BITS = 15)(
    input clk ,
    input reset_n ,
    input enable ,
    input [BITS -1 : 0] FINAL_VALUE ,
    output done 
    );
    reg [BITS -1 : 0] state_reg , state_next ;
    
    //output logic
    assign done = (state_reg==FINAL_VALUE) ;  
    
    //state logic
    always@(posedge(clk) , negedge(reset_n))
    begin
        if(~reset_n)
            state_reg <= 'b0 ;
        else if(enable)
            state_reg <= state_next ;
        else
            state_reg <= state_reg ; 
    end
    
    //next state logic
    always@(*)
    begin
        if(done)
            state_next = 'b0 ;
        else
            state_next = state_reg +1 ;
    end
    
endmodule
