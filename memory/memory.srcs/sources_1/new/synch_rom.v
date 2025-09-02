`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/31/2025 12:10:11 AM
// Design Name: 
// Module Name: synch_rom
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

//this synch is to use BRAM as a ROM
module synch_rom(
    input clk ,
    input [2:0]addr,
    output reg [1:0]data
    );
    (*rom_style = "block"*)reg [1:0] rom [0:7]; //This Hack is to use the BRAM as a ROM and it is a synthesiser directve
    
    initial
    begin   
        $readmemb("truth_table.mem",rom);
    end    
        
    always@(posedge(clk))
    begin
       data <= rom[addr];
    end
    
    //----------- Begin Cut here for INSTANTIATION Template ---// INST_TAG
fifo_generator_0 your_instance_name (
  .clk(clk),      // input wire clk
  .srst(srst),    // input wire srst
  .din(din),      // input wire [7 : 0] din
  .wr_en(wr_en),  // input wire wr_en
  .rd_en(rd_en),  // input wire rd_en
  .dout(dout),    // output wire [7 : 0] dout
  .full(full),    // output wire full
  .empty(empty)  // output wire empty
);


endmodule
