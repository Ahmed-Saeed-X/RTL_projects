`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/27/2025 09:02:39 PM
// Design Name: 
// Module Name: Mux_4x1_nbits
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


module Mux_4x1_nbits
    #(parameter N = 4)(
    input [N-1 : 0] w0,w1,w2,w3,
    input[1:0] s ,
    output reg [N-1 : 0] f
    );
    
    
    always@(w0,w1,w2,w3,s)
    begin
         f = 'bx;                 
        case(s)
            2'b00: f = w0;
            2'b01: f = w1;
            2'b10: f = w2;
            2'b11: f = w3;           
            default: f = 'bx;
        endcase    
    end
    
endmodule
