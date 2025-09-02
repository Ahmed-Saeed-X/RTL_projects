`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/19/2025 11:37:11 PM
// Design Name: 
// Module Name: priority_encoder_generic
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


module priority_encoder_generic
    #(parameter n = 4)(
        input [n-1 : 0]w,
        output reg [$clog2(n)-1 : 0]y,
        output z
    );
    assign z = |w ;
    integer k ;
    always@(w)
    begin
        y = 'bx ;
        for(k = 0 ; k < n ; k = k+1)
            if(w[k])
                y = k ;     
    end
    
endmodule
