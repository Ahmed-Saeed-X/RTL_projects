`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/12/2025 12:10:05 AM
// Design Name: 
// Module Name: MAC_tb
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


module MAC_tb(
);

    reg clk;
    reg rst_n;
    reg signed [17:0] A;
    reg signed [17:0] B;
    reg signed [47:0] C;
    reg signed [17:0] D;

    wire signed [47:0] P_add;
    wire signed [47:0] P_sub;

    // Parameters
    localparam ADD = 0;
    localparam SUB = 1;

    // Instantiate ADD version
    MAC #( .ADD(ADD), .SUB(SUB), .OPERATION(ADD) ) mac_add (
        .clk(clk),
        .rst_n(rst_n),
        .A(A),
        .B(B),
        .C(C),
        .D(D),
        .P(P_add)
    );

    // Instantiate SUB version
    MAC #( .ADD(ADD), .SUB(SUB), .OPERATION(SUB) ) mac_sub (
        .clk(clk),
        .rst_n(rst_n),
        .A(A),
        .B(B),
        .C(C),
        .D(D),
        .P(P_sub)
    );

    // Clock generation
    always begin
        #5 clk = ~clk;
    end

    // Stimulus
    initial begin
        // init
        clk   = 0;
        rst_n = 0;
        A = 0; B = 0; C = 0; D = 0;
        #20;
        rst_n = 1;

        // Test case 1
        A = 18'sd5; B = 18'sd3; D = 18'sd10; C = 48'sd100;
        #80;
        
        rst_n = 0;
        #20
        rst_n = 1;

        // Test case 2
        A = -18'sd7; B = 18'sd4; D = 18'sd20; C = 48'sd50;
        #80;

        rst_n = 0;
        #20
        rst_n = 1;
        
        // Test case 3
        A = 18'sd0; B = 18'sd100; D = 18'sd50; C = -48'sd200;
        #80;

        rst_n = 0;
        #20
        rst_n = 1;
        
        // Test case 4
        A = -18'sd3; B = -18'sd8; D = -18'sd2; C = -48'sd50;
        #80;
        
        rst_n = 0;
        #20
        rst_n = 1;
        
        // Test case 5
        A = 18'sd1; B = -18'sd1; D = 18'sd0; C = 48'sd500;
        #80;
           
        rst_n = 0;
        #20
        rst_n = 1;
        
        // Test case 6
        A = 18'sd20000; B = 18'sd20000; D = 18'sd100; C = -48'sd70;
        #80;
          
        rst_n = 0;
        #20
        rst_n = 1;
        
        // Test case 7
        A = -18'sd131072; B = 18'sd131072; D = 18'sd1; C = 48'sd0;
        #80;

        $stop;
    end
endmodule