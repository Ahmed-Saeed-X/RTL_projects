`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/17/2025 04:12:19 AM
// Design Name: 
// Module Name: complete_adder_subtracrot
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

module complete_adder_subtracrot
    #(parameter n = 4)
    (
        input  [n-1 : 0] X ,Y ,
        input  add_n ,
        output [n-1 : 0] S ,
        output Cout ,
        output OverFlow 
    );
    
    wire [n-1 : 0] XORED_Y ;
    
    generate 
    genvar k ; 
    for (k=0 ; k<n ; k=k+1)
    begin : bit
    assign XORED_Y[k] = Y[k] ^ add_n ;
    end
    endgenerate
    
    rca_nbit #(.n(n)) A0
    (
        .X(X) ,
        .Y(XORED_Y) ,
        .Cin(add_n),
        .S(S),
        .Cout(Cout)
    );
    
    assign OverFlow = (X[n-1] & XORED_Y[n-1] & ~S[n-1]) |(~X[n-1] & ~XORED_Y[n-1] & S[n-1]) ;
    
endmodule
