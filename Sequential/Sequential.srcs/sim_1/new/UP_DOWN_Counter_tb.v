`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/23/2025 02:25:48 PM
// Design Name: 
// Module Name: UP_DOWN_Counter_tb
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


module UP_DOWN_Counter_tb(

    );
    localparam BITS = 4;
    
        reg clk ;
        reg reset_n ;
        reg enable;
        reg UP ; //if 1 then up, else down
        wire [BITS -1 : 0] Q ;
        
     UP_DOWN_Counter #(.BITS(BITS)) uut0 (
        .clk(clk) ,
        .reset_n(reset_n) ,
        .enable(enable),
        .UP(UP) , 
        .Q(Q)
     );
     
     initial
        #400 $stop ;
     
     localparam T = 10 ;
     always
     begin
     clk = 1'b1;
     #(T/2);
     clk = 1'b0;
     #(T/2);
     end
     
     initial
     begin
       reset_n = 1'b0 ;
       enable = 1'b0;
       UP = 1'b1;
       #2 reset_n = 1'b1 ;
       
       repeat(2) @(negedge(clk))
       enable = 1'b1;
       
       wait(Q == 15)
       enable = 1'b0;
       
       repeat(2) @(negedge(clk))
       UP = 1'b0;
       enable = 1'b1;
       
     end
     
     
endmodule
