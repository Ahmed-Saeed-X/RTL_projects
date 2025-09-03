`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: Ahmed Saeed Mohamed
// 
// Create Date: 09/03/2025 02:58:58 AM
// Design Name: 
// Module Name: spi_master
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: SPI master with cpol/cpha support
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module spi_master
    #(parameter DATA_WIDTH = 8)(
    input clk ,
    input reset_n ,
    
    input start,                       // to start the process
    output spi_done_tick ,             // process ended flag
    output ready ,                     // ready to handle another process
    
    input [DATA_WIDTH -1 : 0] d_in ,   // data to transmit
    output [DATA_WIDTH -1 : 0] d_out , // received data
    
    input miso ,                       // serial input from the slave
    output mosi ,                      // serial output from the master
    input cpol ,                       // clock polarity
    input cpha ,                       // clock phase
    input [15:0]dvsr ,                 // half-period counter
    output sclk ,                      // spi clock
    output cs_n                        // slave select active low
    );
    
    // FSM states
    localparam idle = 0 ;
    localparam cpha_delay = 1 ;
    localparam p0 = 2 ;
    localparam p1 = 3 ;
    
    // registers
    reg [1:0] state_reg , state_next ;               // state register
    reg [$clog2(DATA_WIDTH)-1 : 0] n_reg , n_next ;  // bit counter
    reg [15:0] c_reg , c_next ;                      // clk devider counter
    reg [DATA_WIDTH -1 : 0] si_reg , si_next ;       // shift in register
    reg [DATA_WIDTH -1 : 0] so_reg , so_next ;       // shift out register
    reg sclk_reg , sclk_next ;                       // sclk register
    reg pclk;                                        // pre-clock register
    reg ready_i ;                                    
    reg spi_done_tick_i ;
    reg cs_n_reg , cs_n_next;                        // chip select
    
    //state logic 
    always@(posedge(clk), negedge(reset_n))
    begin
        if(~reset_n)
        begin
            state_reg <= idle ;
            n_reg <= 'b0 ;
            c_reg <= 'b0 ;
            si_reg <= 'b0 ;
            so_reg <= 'b0;
            sclk_reg <= 1'b0 ;
            cs_n_reg <= 1'b1 ;   // idle high- slave deselected in reset
        end
        else 
        begin
            state_reg <= state_next ;
            n_reg <= n_next ;
            c_reg <= c_next ;
            si_reg <= si_next ;
            so_reg <= so_next;
            sclk_reg <= sclk_next ;
             cs_n_reg <= cs_n_next ;
        
        end
    end
    
    
    //next state logic
    always@(*)
    begin
    state_next = state_reg ;
    n_next = n_reg ;
    c_next = c_reg ;
    si_next = si_reg ;
    so_next = so_reg ;
    ready_i = 1'b0;
    spi_done_tick_i = 1'b0;
    cs_n_next = cs_n_reg ;
    pclk = 1'b0;
    case(state_reg)
    idle:    begin
             ready_i = 1'b1;
             cs_n_next = 1'b1;  // keep slave deselected
             if(start)
             begin
                 c_next = 'b0 ;
                 n_next = 'b0 ;
                 so_next = d_in ;  // load transmitdata
                 cs_n_next = 1'b0; // select slave
                 if(cpha)
                     state_next = cpha_delay; // wait if CPHA=1
                 else
                     state_next = p0 ;
             end
             end
    
    cpha_delay:    begin
                   if(c_reg == dvsr)
                   begin
                       state_next = p0;
                       c_next = 'b0 ;
                   end
                   else
                       c_next = c_reg +1 ;
                   end     
    
    p0:    begin
           if(c_reg == dvsr)  // sample input on this edge
           begin
               si_next = {si_reg[DATA_WIDTH -2 : 0],miso}; 
               state_next = p1; 
               c_next = 'b0;           
           end
           else
               c_next = c_reg +1 ;
           end    
    
    
    p1:    begin
           if(c_reg == dvsr)  // shift output on this edge
           begin
               if(n_reg == DATA_WIDTH-1)   
               begin
                   state_next = idle ;
                   spi_done_tick_i = 1'b1;
                   cs_n_next = 1'b1; // release slave after done
               end
               else
               begin
                   so_next = {so_reg[DATA_WIDTH -2 : 0],1'b0}; 
                   state_next = p0;
                   n_next = n_reg +1 ; 
                   c_next = 'b0; 
               end           
           end
           else
               c_next = c_reg +1 ;
           end 

    
    endcase
    // SPI clock lookahead
    case (state_next)
    p0:  pclk = (cpha) ? 1'b1 : 1'b0;
    p1:  pclk = (!cpha) ? 1'b1 : 1'b0;
    default: pclk = 1'b0;
    endcase
    
    sclk_next = (cpol) ? ~pclk : pclk;
    
    end
    
    
    
  //output logic
  assign ready = ready_i ;
  assign spi_done_tick = spi_done_tick_i;
  assign d_out = si_reg ;
  assign mosi = so_reg[DATA_WIDTH-1];
  assign sclk = sclk_reg ;
  assign cs_n = cs_n_reg ;
endmodule
