`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/12/2025 03:58:26 PM
// Design Name: 
// Module Name: Array_Multiplier_nbit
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


module Array_Multiplier_nbit
    #(parameter N = 18)(
    input  signed [N-1:0] A,
    input  signed [N-1:0] B,
    output reg signed [(2*N)-1:0] Y
);

    // extract signs
    wire signA = A[N-1];
    wire signB = B[N-1];
    wire result_sign = signA ^ signB;  // XOR for result sign

    // absolute values
    wire signed [N-1:0] absA = (signA) ? (~A + 1'b1) : A;  
    wire signed [N-1:0] absB = (signB) ? (~B + 1'b1) : B;

    // unsigned multiply 
    reg [(2*N)-1:0] product;
    integer i;
    always @(*) begin
        product = 0;
        for (i = 0; i < N; i = i + 1) begin
            if (absB[i])
                product = product + (absA << i);
        end

        // adjust sign
        if (result_sign)
            Y = -product;
        else
            Y = product;
    end

endmodule