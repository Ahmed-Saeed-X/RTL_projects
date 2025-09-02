`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/30/2025 11:28:47 PM
// Design Name: 
// Module Name: Ram_2ports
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


module Ram_2ports
    #(parameter ADDR_WIDTH = 3 , DATA_WIDTH = 8)(
    input clk ,
    input we ,
    input  [ADDR_WIDTH -1 : 0] r_addr ,
    input  [ADDR_WIDTH -1 : 0] w_addr ,
    input  [DATA_WIDTH -1 : 0] w_data ,
    output [DATA_WIDTH -1 : 0] r_data 
    );
    
    reg [DATA_WIDTH -1 : 0] memory [0: 2**ADDR_WIDTH -1]; 
    
    //write port (Synch)
    always@(posedge clk)
    begin
        if(we)
            memory[w_addr] <= w_data;
    end
    
    //read port (Asynch) 
    assign r_data =  memory[r_addr] ;
endmodule



