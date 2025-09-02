`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/18/2025 10:32:34 PM
// Design Name: 
// Module Name: complete_adder_subtracrot_tb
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


module complete_adder_subtracrot_tb(

    );
    // steps :
    // 1) Deeclare local reg for inputs and wire for outputs isntifier
    parameter n = 4  ; 
    reg  [n-1 :0] X ,Y ;
    reg  add_n ;
    wire [n-1 :0] S ;
    wire Cout , OverFlow ;
    // 2) Instantiate the module under test
    complete_adder_subtracrot #(.n(n)) UUT(
        .X(X) ,
        .Y(Y) ,
        .add_n(add_n),
        .S(S),
        .Cout(Cout),
        .OverFlow(OverFlow)
    );
    // 3) Specify a stop watch to stop the simulation
    initial 
    begin
     #40 $finish ;
    end
    // 4) Generate simuli, using intial and always
    initial
    begin
    add_n = 1'b0;
    X = 4'd5;
    Y = 4'd6 ; 
    
    #10;
    add_n = 1'b1;
    
    #10;
    X = 4'd6;
    Y = -4'd3;
   
    #10;
    add_n = 1'b0;
    X = -4'd4;
    Y = -4'd5;
    
    #10;
    end
     
    
    // 5) Display the output response (Test or Graphics OR BOTH)
 
endmodule
