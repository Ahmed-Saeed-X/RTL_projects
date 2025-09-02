`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/17/2025 06:00:10 AM
// Design Name: 
// Module Name: arithmetic_operators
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


module arithmetic_operators
    #(parameter n = 4)(
    input  [n-1 : 0] x , y ,
    output [n-1 : 0] s ,
    output cout , overflow 
    );
    
  //  assign s = x + y ;
    wire [n : 0] sum ;
    assign sum      = {1'b0, x} + {1'b0, y} ; //we didn't acctuly need this expansion because it happens in its own 
   /* assign s        = sum [n-1 :0] ;
    assign cout     = sum [n] ; */
    assign {cout , s} = x + y ;
    assign overflow = (x[n-1] & y[n-1] & ~s[n-1]) | (~x[n-1] & ~y[n-1] & s[n-1]);


endmodule
