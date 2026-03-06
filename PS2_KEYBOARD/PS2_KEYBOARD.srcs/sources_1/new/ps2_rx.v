`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/10/2025 12:59:17 AM
// Design Name: 
// Module Name: ps2_rx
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


module ps2_rx(
    input clk ,
    input reset_n ,
    input ps2c , ps2d ,
    input rx_en ,
    output [7:0] dout ,
    output reg rx_done_tick
    );
    
    //states
    localparam idle = 0 ;
    localparam dps = 1 ;
    localparam load = 2 ;
    
    // signal declaration 
    reg  [7:0] filter_reg ; 
    wire [7:0] filter_next ; 
    reg  f_ps2c_reg ; 
    wire f_ps2c_next ; 
    wire falling_edge ;
    
    reg  [1 : 0] state_reg , state_next ; 
    reg  [3:0] n_reg , n_next ; 
    reg  [10:0] b_reg, b_next; 
     
    
    //filter and falling-edge detection
    always@(posedge(clk) , negedge(reset_n))
    begin
        if(~reset_n)
        begin
            filter_reg <= 0 ;
            f_ps2c_reg <= 0 ;
        end
        else
        begin
            filter_reg <= filter_next ;
            f_ps2c_reg <= f_ps2c_next ;
        end
    end
    assign filter_next  = {ps2c,filter_reg[7:1]} ;
    assign f_ps2c_next  = (filter_reg == 8'b11111111) ? 1'b1 :
                          (filter_reg == 8'b00000000) ? 1'b0 : f_ps2c_reg;
    assign falling_edge = f_ps2c_reg & (~f_ps2c_next) ;
    
    // state logic
    always@(posedge(clk) , negedge(reset_n))
    begin
        if(~reset_n)
        begin
            state_reg <= 0 ;
            n_reg  <= 0 ;
            b_reg <= 0 ;
        end
        else
        begin
            state_reg <= state_next ;
            n_reg  <= n_next ;
            b_reg <= b_next ;
        end
    end
    
    
    // next state logic
    always@(*)
    begin
    state_next = state_reg ;
    n_next = n_reg ;
    b_next = b_reg ;
    rx_done_tick = 1'b0 ;
    
    case(state_reg)
    
    idle:   begin
            if(rx_en & falling_edge)
            begin
                b_next = {ps2d,b_reg[10:1]} ;
                n_next = 9 ;
                state_next = dps ;
            end
            end
            
    dps:    begin
            if(falling_edge)
            begin
                b_next = {ps2d,b_reg[10:1]} ;
                if(n_reg ==0)
                    state_next = load ;
                else
                    n_next = n_reg -1 ;
            end
            end
 
    load:   begin
            rx_done_tick = 1'b1 ;
            state_next = idle ;
            end
    endcase   
    end
    
    //output logic
    assign dout = b_reg [8:1] ;
    
endmodule
