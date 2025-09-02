`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/24/2025 04:21:39 PM
// Design Name: 
// Module Name: PWM_FINAL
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


module PWM_FINAL
    #(parameter R = 8 , Timer_Bits = 15)(
    input clk ,
    input reset_n ,
    input [Timer_Bits -1 : 0] Final_Value ,
    input [R : 0] duty ,
    output PWM_OUT
    );
    wire tick ;
    reg [R - 1 : 0] q_reg , q_next ;
    reg d_reg , d_next ;
    
     // Prescalar Timer
    timer_input #(.BITS(Timer_Bits)) timer0 (
        .clk(clk),
        .reset_n(reset_n),
        .enable(1'b1),
        .Final_Value(Final_Value),
        .done(tick)
    );
    
    //UP COUNTER
    always@(posedge(clk),negedge(reset_n))
    begin
        if(~reset_n)
        begin
            q_reg <= 'b0 ;
            d_reg <= 1'b0 ;
        end
        else if (tick)
        begin
            q_reg <= q_next ;
            d_reg <= d_next ;
        end
        else
        begin
            q_reg <= q_reg ;
            d_reg <= d_reg ;
        end        
    end
    
    //next state logic 
    always@(*)
    begin
        d_next = (q_reg < duty);
        q_next = q_reg +1 ;
    end
    
    // output logic
    assign PWM_OUT = d_reg ;
endmodule
