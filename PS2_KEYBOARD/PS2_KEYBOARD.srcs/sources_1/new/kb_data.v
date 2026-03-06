`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/10/2025 04:11:29 PM
// Design Name: 
// Module Name: kb_data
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


module kb_data(
    input  clk ,
    input  reset_n ,
    input  [7:0] din ,
    input  rx_done_tick ,
    output [8:0] w_data ,
    output wr 
    );
    
    //states 
    localparam idle = 0 ;
    localparam scan = 1 ;
    localparam break = 2 ;
    
    reg [1:0] state_reg , state_next ;
    reg [8:0] w_data_reg , w_data_next ;
    reg wr_reg , wr_next ;
    reg shift_reg , shift_next ;
    
    //state logic
    always@(posedge(clk) , negedge(reset_n))
    begin
        if(~reset_n)
        begin
            state_reg <= 0 ;
            w_data_reg <= 9'b0 ;
            wr_reg <= 1'b0 ;
            shift_reg <= 1'b0 ;
        end
        else
        begin
            state_reg <= state_next ;
            w_data_reg <=  w_data_next ;
            wr_reg <= wr_next ;
            shift_reg <= shift_next ;
        end
    end
    
    //next satte logic 
    always@(*)
    begin
    state_next = state_reg ;
    shift_next = shift_reg ;
    w_data_next = w_data_reg ;
    wr_next = 0 ;
    case(state_reg)
    idle:   begin
            if(rx_done_tick)
            begin
                if(din == 8'hf0)
                    state_next = break ;
                else if (din == 8'h12 || din == 8'h59)
                begin
                    state_next = scan ;
                    shift_next = 1'b1 ;
                end
                else
                begin
                    w_data_next = {1'b0,din};
                    wr_next = 1;
                    state_next = scan ;
                end
            end
            end
    
    
    scan:   begin
            if(rx_done_tick)
            begin
                if(din == 8'hf0)
                    state_next = break ;
                else if (din == 8'h12 || din == 8'h59)
                begin
                    shift_next = 1'b1 ;
                end
                else
                begin
                    w_data_next = {shift_reg,din};
                    wr_next = 1;
                end
            end
            end

    break:  begin
            if(rx_done_tick)
            begin
                if (din == 8'h12 || din == 8'h59)
                    shift_next = 1'b0 ;
                state_next = idle;
            end
            end 
    endcase
    end
    
    //output logic 
    assign wr = wr_reg ;
    assign w_data = w_data_reg ;
    
endmodule
