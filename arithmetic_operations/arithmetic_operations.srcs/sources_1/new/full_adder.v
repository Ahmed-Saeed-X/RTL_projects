`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/16/2025 02:20:46 AM
// Design Name: 
// Module Name: full_adder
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


module full_adder(
    input X , Y ,Cin ,
    output S , Cout
    );
    wire S1 ;
    wire C1 ;
    wire C2 ;
    
    half_adder HA0(
    .X(X) ,
    .Y(Y) ,
    .S(S1) ,
    .C (C1) 
    );
    
    half_adder HA1(
    .X(Cin) ,
    .Y(S1) ,
    .S(S) ,
    .C (C2) 
    );
    
    assign Cout = C1 | C2 ;
    
endmodule
