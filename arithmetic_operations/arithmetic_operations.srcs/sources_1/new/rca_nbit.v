`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/16/2025 12:55:04 PM
// Design Name: 
// Module Name: rca_nbit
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


module rca_nbit
    #(parameter n = 4) //n=4 is the default value
    (
    input  [(n-1):0] X , Y ,
    input  Cin ,
    output [(n-1):0] S ,
    output Cout
    );
    wire [n :0] C ;
    assign  C[0] = Cin ;
    assign  Cout = C[n] ;
    generate
        genvar k ;  // genvar is an unsigned integer inside a generate
        for (k=0 ; k<n ; k=k+1)
        begin : stage
        full_adder FA (
        .X(X[k]) ,
        .Y(Y[k]) ,
        .Cin(C[k]),
        .S (S[k]) ,
        .Cout(C[k+1])
        );
        end
    endgenerate
    
    
endmodule
