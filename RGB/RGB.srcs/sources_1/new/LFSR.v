`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/25/2025 10:48:53 PM
// Design Name: 
// Module Name: LFSR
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


module LFSR
    #(parameter N =3)(
    input clk ,
    input reset_n ,
    output [1: N] Q
    );
    
    reg [1: N] q_next ,q_reg ;
    wire taps ;
    
    always@(posedge(clk) , negedge(reset_n))
    begin
        if(~reset_n)
            q_reg <= 3'b1; //zero is not sllowed in this senarion >> it causes deadlock
        else
            q_reg <= q_next ;
    end
    
    //next state logic
    always@(*)
    begin
        q_next = {taps , q_next[1:N-1]};
    end
    
    // Output logic
    assign Q = q_reg;
    //-------------------------------------------------------------    
    // For maximum-length LSFR taps, check table 3 in the following:
    // https://www.xilinx.com/support/documentation/application_notes/xapp052.pdf
    
    // N = 3
    assign taps = q_reg[3] ^ q_reg[2];
    
    // N = 8
   // assign taps = Q_reg[8] ^ Q_reg[6] ^ Q_reg[5] ^ Q_reg[4];
    
endmodule
