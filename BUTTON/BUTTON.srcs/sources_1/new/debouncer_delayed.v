`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/02/2025 07:46:04 PM
// Design Name: 
// Module Name: debouncer_delayed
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


module debouncer_delayed(
    input clk ,
    input reset_n ,
    input noisy ,
    output debounced
    );
    
    wire timer_reset ,timer_done ;
    
    debouncer_delayed_FSM debouncer0 (
     .clk(clk) ,
     .reset_n(reset_n) ,
     .noisy(noisy) ,
     .timer_done(timer_done) ,
     .debounced(debounced) ,
     .timer_reset(timer_reset)
    );
    
    timer_parameter #(.Final_Value(1_999_999)) timer0 (
     .clk(clk) ,
     .reset_n(~timer_reset) ,
     .enable(~timer_reset) ,
     .done(timer_done)
    );
endmodule
