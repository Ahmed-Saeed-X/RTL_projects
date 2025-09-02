`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/19/2025 02:05:11 AM
// Design Name: 
// Module Name: mux_generic_1bit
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


module mux_generic_1bit
    #(parameter INS = 20)(
        input [INS - 1:0] w ,
        input [$clog2(INS) -1:0]s ,
        output reg f
    );
    
    integer k;
   always@(w , s)
   begin
   f = 'bx;       //this is a default value to avoid the latch 
       for(k=0;k<INS;k=k+1)
           if(k == s)
               f = w[k];
   end
endmodule
