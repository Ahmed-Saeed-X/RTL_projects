`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/12/2025 05:35:00 PM
// Design Name: 
// Module Name: CLA_Add_Sub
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


module CLA_Add_Sub#(parameter N = 18)(
    input  signed [N-1:0] A,
    input  signed [N-1:0] B,
    input  SUB,   // 0 = Add, 1 = Sub
    output signed [N-1:0] Sum,
    output Cout
);

    wire signed [N-1:0] B_eff;   //(inverted if SUB=1)
    wire [N-1:0] G, P;    
    wire [N:0]C;       

    
    assign B_eff = B ^ {N{SUB}};  
    assign C[0]  = SUB;           

    // Generate & Propagate
    genvar k;
    generate
        for (k = 0 ; k<N ; k=k+1) begin : GP
            assign G[k] = A[k] & B_eff[k];
            assign P[k] = A[k] ^ B_eff[k];
        end
    endgenerate

    // Carry Look-Ahead Logic
    generate
        for (k=0; k<N; k=k+1) begin : CARRY
            assign C[k+1] = G[k] | (P[k] & C[k]);
        end
    endgenerate

    // Sum bits
    assign Sum = P ^ C[N-1:0];

    // Final carry out
    assign Cout = C[N];

endmodule