`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/23/2025 05:23:30 PM
// Design Name: 
// Module Name: timer_parameter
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


module timer_parameter   
    #(parameter FINAL_VALUE = 255)(
    input clk ,
    input reset_n ,
    input enable ,
    output [$clog2(FINAL_VALUE) - 1:0] Q , //don't need it any more 
    output done
    );
    
    localparam BITS = $clog2(FINAL_VALUE);
    
    reg [BITS-1 :0] q_next , q_reg ;
    
    assign Q = q_reg ;
    assign done = (q_reg == FINAL_VALUE);
    
    always@(posedge(clk),negedge(reset_n))
    begin
        if(~reset_n)
            q_reg <= 'b0;
        else if (enable)
            q_reg <= q_next ;
        else
            q_reg <= q_reg ;
    end
    always@(*)
    begin
        q_next = q_reg ;
        if(done)
            q_next = 'b0 ;
        else 
            q_next = q_reg +1 ;
    end
    
endmodule
