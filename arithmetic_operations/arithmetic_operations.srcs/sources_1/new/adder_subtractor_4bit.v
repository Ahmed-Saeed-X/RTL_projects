`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/16/2025 02:19:50 PM
// Design Name: 
// Module Name: adder_subtractor_4bit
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


module adder_subtractor_4bit(
    input [3:0] X ,Y ,
    input add_n ,
    output [3:0] S ,
    output Cout
    );
    wire [3:0] Y_XORED ;
    assign Y_XORED[0] = Y[0] ^ add_n ;
    assign Y_XORED[1] = Y[1] ^ add_n ;
    assign Y_XORED[2] = Y[2] ^ add_n ;
    assign Y_XORED[3] = Y[3] ^ add_n ;
    
    rca_nbit #(.n(4)) A0 (
    .X(X) ,
    .Y(Y_XORED) ,
    .Cin(add_n),
    .S(S),
    .Cout(Cout)
    );
endmodule
