`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/23/2025 01:27:24 PM
// Design Name: 
// Module Name: UP_Counter_tb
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


module UP_Counter_tb(

    );
    localparam BITS = 4 ;
    reg clk ;
    reg reset_n ;
    wire [BITS -1 :0]Q ;
    
    UP_Counter #(.BITS(BITS)) uut (
    .clk(clk),
    .reset_n(reset_n),
    .Q(Q)
    );
    
    initial
    begin
    #200 $stop ;
    end
    
    localparam T = 10;
    
    always
    begin
    clk = 1'b0 ;
    #(T/2) ;
    clk = 1'b1 ;
    #(T/2) ;
    end
    
    initial 
    begin
    reset_n = 1'b0 ;
    #2 reset_n = 1'b1 ;
    end
endmodule
