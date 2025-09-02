`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/16/2025 02:34:56 PM
// Design Name: 
// Module Name: adder_subtractor_nbit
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


module adder_subtractor_nbit
    #(parameter n = 16)
    (
        input  [n-1 : 0] X ,Y ,
        input  add_n ,
        output [n-1 : 0] S ,
        output Cout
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
    
endmodule
