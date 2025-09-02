`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/23/2025 04:05:02 PM
// Design Name: 
// Module Name: multi_decade_counter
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


module multi_decade_counter(
    input clk ,
    input reset_n ,
    input enable ,
    output [3:0] ones ,tens ,  hundreds ,
    output done
    );
    wire done0 ,done1 , done2 ;
    wire enable0 , enable1 ,enable2 ;
    assign enable0 = enable ;
    assign enable1 = done0 & enable0 ;
    assign enable2 = done1 & enable1 ;
    assign done = done2 ;
    
    BCD_Counter D0 (
    .clk(clk),
    .reset_n(reset_n),
    .enable(enable0),
    .done(done0),
    .Q(ones)
    );
    BCD_Counter D1 (
    .clk(clk),
    .reset_n(reset_n),
    .enable(enable1),
    .done(done1),
    .Q(tens)
    );
    BCD_Counter D2 (
    .clk(clk),
    .reset_n(reset_n),
    .enable(enable2),
    .done(done2),
    .Q(hundreds)
    );
endmodule
