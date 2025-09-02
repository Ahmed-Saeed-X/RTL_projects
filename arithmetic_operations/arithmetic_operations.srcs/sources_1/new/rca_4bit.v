`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/16/2025 02:40:00 AM
// Design Name: 
// Module Name: rca_4bit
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


module rca_4bit(
    input  [3:0] X ,
    input  [3:0] Y ,
    input  Cin ,
    output [3:0] S ,
    output Cout
    );
    wire C1,C2,C3 ;
    full_adder FA0 (
    .X(X[0]),
    .Y(Y[0]),
    .Cin(Cin),
    .S(S[0]),
    .Cout(C1) 
    );
    
    full_adder FA1 (
    .X(X[1]),
    .Y(Y[1]),
    .Cin(C1),
    .S(S[1]),
    .Cout(C2) 
    );
    
    full_adder FA2 (
    .X(X[2]),
    .Y(Y[2]),
    .Cin(2),
    .S(S[2]),
    .Cout(C3) 
    );
    
    full_adder FA3 (
    .X(X[3]),
    .Y(Y[3]),
    .Cin(C3),
    .S(S[3]),
    .Cout(Cout) 
    );
    
    
endmodule
