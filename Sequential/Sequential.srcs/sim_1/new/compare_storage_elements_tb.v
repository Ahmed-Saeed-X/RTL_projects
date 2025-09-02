`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/21/2025 05:28:04 PM
// Design Name: 
// Module Name: compare_storage_elements_tb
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


module compare_storage_elements_tb(

    );
    
    // steps :
    // 1) Deeclare local reg for inputs and wire for outputs isntifier
    reg  clk , D ;
    wire Q_latch , Q_ff_neg , Q_ff_pos , Q_latch_b , Q_ff_neg_b , Q_ff_pos_b ;
     
    // 2) Instantiate the module under test
    compare_storage_elements T0(
    .clk(clk),
    .D(D),
    .Q1(Q_latch),
    .Q2(Q_ff_neg),
    .Q3(Q_ff_pos),
    .Q1_b(Q_latch_b),
    .Q2_b(Q_ff_neg_b),
    .Q3_b(Q_ff_pos_b)
    );

    // 4) Generate simuli, using intial and always
    // Clock generation
    localparam T = 20 ;  // Clock period
    always
    begin
    clk = 1'b0;
    #(T/2);
    clk = 1'b1;
    #(T/2);
    end
    initial 
    begin
        D = 1'b1;
        #(2*T) 
        D = 1'b0;
        #(1*T)  
        D = 1'b1;
        #(1*T)  
        D = 1'b0;
        @(posedge(clk));
        D = 1'b0;
        #2  
        D = 1'b0;
        #3  
        D = 1'b1;
        #4  
        D = 1'b0;
        
        repeat(2) @(negedge(clk));
         D=1'b1;
         
         
        #20 $stop;
        
    end
    // 5) Display the output response (Test or Graphics OR BOTH)
 

endmodule
