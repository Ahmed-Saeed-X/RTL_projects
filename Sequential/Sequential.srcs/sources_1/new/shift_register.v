`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/21/2025 11:24:43 PM
// Design Name: 
// Module Name: shift_register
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


module shift_register
    #(parameter N = 4)(
    input SI ,
    input clk ,
    output [N-1 :0] Q ,
    output SO
    );
    reg [N-1 : 0] q_next , q_reg ;
    always@(posedge(clk))
    begin
        q_reg <= q_next ;
    end
    
    always@(SI , q_reg )
    begin
        // right shift
        q_next = {SI , q_reg[ N-1 : 1]} ;
      /* left shift 
         q_next = {q_reg[ N-2 : 0] , SI} ;
      */
    end
    assign Q = q_reg ;
    assign SO = q_reg[0]; //for right shift
  //assign SO = q_reg[N-1]; //for right shift
    
endmodule
