`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/12/2025 05:44:23 PM
// Design Name: 
// Module Name: CLA_Add_Sub_tb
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


module CLA_Add_Sub_tb(

    );
   
    parameter N = 18;
    
    // Inputs
    reg signed [N-1:0] A;
    reg signed [N-1:0] B;
    reg                SUB;
    
    // Outputs
    wire signed [N-1:0] Sum;
    wire                Cout;
    
    // Instantiate the DUT
    CLA_Add_Sub #(N) dut (
        .A(A),
        .B(B),
        .SUB(SUB),
        .Sum(Sum),
        .Cout(Cout)
    );
    
    initial begin
       
        // Test 1: Positive + Positive
        A = 18'sd100000;
        B = 18'sd50000;
        SUB = 1'b0;   // Add
        #10;
        
        // Test 2: Positive - Positive
        A = 18'sd100000;
        B = 18'sd50000;
        SUB = 1'b1;   // Subtract
        #10;
        
        // Test 3: Negative + Positive
        A = -18'sd30000;
        B = 18'sd20000;
        SUB = 1'b0;   // Add
        #10;
        
        // Test 4: Negative - Positive
        A = -18'sd30000;
        B = 18'sd20000;
        SUB = 1'b1;   // Subtract
        #10;
        
        // Test 5: Positive - Negative
        A = 18'sd30000;
        B = -18'sd20000;
        SUB = 1'b1;   // Subtract
        #10;
        
        // Test 6: Negative - Negative
        A = -18'sd30000;
        B = -18'sd20000;
        SUB = 1'b1;   // Subtract
        #10;
        
        // Test 7: Max and Min values
        A = 18'sd131071;  // max positive
        B = -18'sd131072; // max negative
        SUB = 1'b0;        // Add
        #10;

        A = -18'sd131072; // max negative
        B = 18'sd131071;  // max positive
        SUB = 1'b1;        // Subtract
        #10;

        $finish;
    end

endmodule