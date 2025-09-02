`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/25/2025 08:32:05 PM
// Design Name: 
// Module Name: RGB_Driver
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


module RGB_Driver
    #(parameter R = 8 )(
    input clk ,
    input reset_n ,
    input [R:0] red_duty, green_duty, blue_duty,
    output red_LED, green_LED, blue_LED
    );
    
    localparam Timer_Bits = 8;
    localparam Final_Value  = 195;
    
    //RED
    PWM_FINAL #(.R(R) , .Timer_Bits(Timer_Bits)) RED (
    .clk(clk) ,
    .reset_n(reset_n),
    .Final_Value(Final_Value),
    .duty(red_duty),
    .PWM_OUT(red_LED)
    );
    
    //GREEN
    PWM_FINAL #(.R(R) , .Timer_Bits(Timer_Bits)) GREEN (
    .clk(clk) ,
    .reset_n(reset_n),
    .Final_Value(Final_Value),
    .duty(green_duty),
    .PWM_OUT(green_LED)
    );
    
    //BLUE
    PWM_FINAL #(.R(R) , .Timer_Bits(Timer_Bits)) BLUE (
    .clk(clk) ,
    .reset_n(reset_n),
    .Final_Value(Final_Value),
    .duty(blue_duty),
    .PWM_OUT(blue_LED)
    );
    
    
endmodule
