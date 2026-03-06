`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/12/2025 04:26:29 PM
// Design Name: 
// Module Name: Array_Multiplier_nbit_tb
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


module Array_Multiplier_nbit_tb;

    parameter N = 18;

    reg  signed [N-1:0] A, B;
    wire signed [(2*N)-1:0] Y;

    // DUT
    Array_Multiplier_nbit #(N) dut (
        .A(A),
        .B(B),
        .Y(Y)
    );

    initial begin
        // Apply test vectors
        A = 18'sd7;     B = -18'sd1;     #10;
        A = -18'sd7;    B = -18'sd2;     #10;
        
        A = 18'sd5;     B = 18'sd3;      #10;
        A = -18'sd5;    B = 18'sd3;      #10;
        A = 18'sd0;     B = 18'sd123;    #10;
        A = 18'sd1000;  B = 18'sd1000;   #10;
        A = -18'sd131072;  B = 18'sd131072;   #10;

        $stop; // end simulation
    end

endmodule