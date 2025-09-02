`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/02/2025 07:44:58 PM
// Design Name: 
// Module Name: debouncer_delayed_FSM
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


module debouncer_delayed_FSM(
    input clk ,
    input reset_n ,
    input noisy ,
    input timer_done ,
    output debounced ,
    output timer_reset
    );
    
    reg [1:0] state_reg , state_next ;
    localparam s0 = 0 ;
    localparam s1 = 1 ;
    localparam s2 = 2 ;
    localparam s3 = 3 ;
    
    //state 
    always@(posedge(clk), negedge(reset_n))
    begin
        if(~reset_n)
            state_reg <= s0 ;
        else 
            state_reg <= state_next ;
    end
    
    //next state
    always@(*)
    begin
        state_next = state_reg ;   
        case(state_reg)
            s0: if(~noisy)
                    state_next = s0 ;
                else if (noisy)
                    state_next = s1 ;
            s1: if(~noisy)
                    state_next = s0 ;
                else if (noisy & (~timer_done))
                    state_next = s1 ;
                else if (noisy & (timer_done))
                    state_next = s2 ;   
            s2: if(noisy)
                    state_next = s2 ;
                else if (~noisy)
                    state_next = s3 ;
            s3: if(noisy)
                    state_next = s2 ;
                else if ((~noisy) & (~timer_done))
                    state_next = s3 ;
                else if ((~noisy) & (timer_done))
                    state_next = s0 ;
            default: state_next = state_reg ;
        endcase
    end
    
    //output logic
    assign debounced = (state_reg == s2) | (state_reg == s3) ;
    assign timer_reset = (state_reg == s2) | (state_reg == s0) ;
endmodule

