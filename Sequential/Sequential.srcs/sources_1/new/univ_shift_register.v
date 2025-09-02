`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/21/2025 11:59:13 PM
// Design Name: 
// Module Name: univ_shift_register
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


module univ_shift_register
    #(parameter N =4 )(
    input [N-1 : 0] I, // for a load
    input MSB_IN , //for a right shift
    input LSB_IN , //for a lift shift
    input clk ,
    input clear_n ,
    input [1:0] S ,
    output [N-1 : 0] Q,
    output OR ,
    output OL
    );
    reg  [N-1 : 0] q_next , q_reg ;
    always@(negedge(clk) ,negedge(clear_n))
    begin
        if(!clear_n)
            q_reg <= 1'b0 ;
        else 
            q_reg <= q_next; 
    end
    always@(*)
    begin
         q_next = q_reg;
    /*
        if(S == 0) //no change
            q_next = q_reg ;
        else if (S == 1) //right shift
            q_next = {MSB_IN ,q_reg[N-1 : 1]};
        else if (S == 2) //left shift
            q_next = {q_reg[N-2 : 0],LSB_IN};
        else if (S == 3) //load
            q_next = I;
        else 
            q_next = q_reg ;
      */
      
      case (S)
        2'b00: q_next = q_reg;                          // hold
        2'b01: q_next = {MSB_IN, q_reg[N-1:1]};         // shift right
        2'b10: q_next = {q_reg[N-2:0], LSB_IN};         // shift left
        2'b11: q_next = I;                              // load
        default: q_next = q_reg;
      endcase
    end 
    assign Q = q_reg ;
    assign OR = q_reg[0] ;
    assign OL = q_reg[N-1] ;
endmodule
