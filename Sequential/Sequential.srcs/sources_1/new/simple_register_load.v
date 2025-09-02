`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/21/2025 10:11:44 PM
// Design Name: 
// Module Name: simple_register_load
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


module simple_register_load
    #(parameter N = 4)(
        input  [N-1 : 0] I ,
        input  clk ,
        input  load ,
        output [N-1 : 0] Q 
    );
    
    
    reg [N-1 :0] q_next , q_reg ;
    always@(posedge(clk))
    begin
        q_reg <= q_next ;
    end
    always@(I , load ,q_reg )
    begin
        if(load)
            q_next = I ;
        else 
            q_next = q_reg ;
    end
    assign Q = q_reg ;
    
endmodule
