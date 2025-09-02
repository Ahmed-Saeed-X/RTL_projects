`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/23/2025 02:08:42 AM
// Design Name: 
// Module Name: ASynch_up_counter_tb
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


module ASynch_up_counter_tb(

    );
    
    reg clk;
    reg reset_n;
    wire [3:0]Q , Q_b ;
    
    ASynch_up_counter uut (
    .clk(clk) ,
    .reset_n(reset_n) ,
    .Q(Q),
    .Q_b(Q_b)
    );
    initial
    begin
    #200 $stop;
    end
    
    localparam T =10;
    always
    begin
    clk = 1'b0;
    #(T/2) ;
    clk = 1'b1;
    #(T/2) ;
    end
    
    initial
    begin
    reset_n = 1'b 0 ;
    #2  reset_n = 1'b 1 ;
    end
endmodule
