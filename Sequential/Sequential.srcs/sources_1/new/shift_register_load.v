`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/21/2025 11:35:04 PM
// Design Name: 
// Module Name: shift_register_load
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


module shift_register_load
    #(parameter N = 4)(
    input SI ,
    input clk ,
    input load ,
    input [N-1 : 0] I,
    input reset_n , //Asynch
    output [N-1 :0] Q ,
    output SO
    );
    
    reg [N-1 : 0] q_reg , q_next ;
    
    always@(negedge(clk) , negedge(reset_n))
    begin
        if(!reset_n)
            q_reg <= 1'b0 ;
        else
            q_reg <= q_next ;
    end
    always@(SI , q_reg , load)
    begin
        if(load)
            q_next = I ;
        else 
            //shift right
            q_next = {SI , q_reg[ N-1 : 1]} ;
          /*
             left shift 
            q_next = {q_reg[N-2 : 0] , SI};
          */
    end
    assign Q = q_reg ;
    assign SO = q_reg[0];
    //assign SO = q_reg[N-1];
endmodule
