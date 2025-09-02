`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/30/2025 11:31:41 PM
// Design Name: 
// Module Name: Ram_3ports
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


module Ram_3ports
    #(parameter ADDR_WIDTH = 3 , DATA_WIDTH = 8)(
    input clk ,
    input we ,
    input  [ADDR_WIDTH -1 : 0] r_addr0 ,
    input  [ADDR_WIDTH -1 : 0] r_addr1 ,
    input  [ADDR_WIDTH -1 : 0] w_addr ,
    input  [DATA_WIDTH -1 : 0] w_data ,
    output [DATA_WIDTH -1 : 0] r_data0 ,
    output reg [DATA_WIDTH -1 : 0] r_data1 
    );
    
    reg [DATA_WIDTH -1 : 0] memory [0: 2**ADDR_WIDTH -1]; 
    
    //write port & read port 1 (Synch)
    always@(posedge (clk))
    begin
        if(we)
            memory[w_addr] <= w_data;
            
        r_data1 <=  memory[r_addr1] ;
    end
    
    //read port (Asynch) 
    assign r_data0 =  memory[r_addr0] ;
    
endmodule