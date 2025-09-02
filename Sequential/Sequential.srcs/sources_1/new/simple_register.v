`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/21/2025 09:45:41 PM
// Design Name: 
// Module Name: simple_register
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


module simple_register
    #(parameter N = 4)(
        input  [N-1 : 0] I ,
        input  clk ,
        output [N-1 : 0] Q 
    );
    
    
    reg [N-1 :0] q_next , q_reg ;
    always@(posedge(clk))
    begin
        q_reg <= q_next ;
    end
    always@(I)
    begin
        q_next = I ;
    end
    assign Q = q_reg ;
    
    
    
    
    
    
    
    
    
    
    
    
    
    /* Structually
    genvar K ;
    generate 
        for(K = 0 ; K < N ; K = K + 1)
        begin
            D_FF_SET_RESET FF (
            .D(I[K]) ,
            .Q(Q[K]) ,
            .clk(clk),
            .set_n_synch(),
            .reset_n_asynch()
            
            );
        end
    endgenerate */
endmodule
