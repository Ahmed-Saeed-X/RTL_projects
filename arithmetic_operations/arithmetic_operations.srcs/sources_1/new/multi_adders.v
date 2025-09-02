`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/16/2025 01:16:20 PM
// Design Name: 
// Module Name: multi_adders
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


module multi_adders(
    input   [15:0] A ,B ,
    output  [15:0] S_ab ,
    output  C_out_ab  ,
    
     
    input   [33:0] X ,Y ,
    output  [33:0] S_xy ,
    output  C_out_xy
    
    );
    
    rca_nbit #(.n(16)) adder_16 (
    .X(A)   ,
    .Y(B)   ,
    .Cin(0) ,
    .S(S_ab)   ,
    .Cout(C_out_ab)
    );
    rca_nbit #(.n(33)) adder_34 (
    .X(X)   ,
    .Y(Y)   ,
    .Cin(0) ,
    .S(S_xy)   ,
    .Cout(C_out_xy)
    );
endmodule
