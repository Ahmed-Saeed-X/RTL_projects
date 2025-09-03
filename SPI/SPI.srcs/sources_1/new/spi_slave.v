`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/03/2025 05:20:09 AM
// Design Name: 
// Module Name: spi_slave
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
//good 

module spi_slave 
     #(parameter DATA_WIDTH = 8)(
    input  clk,
    input  reset_n,

    input  spi_en,                          // Enable the SPI slave
    output spi_done_tick,                   // process ended flag (pulse)
    output ready,                           // ready to handle another process

    input  [DATA_WIDTH-1:0] d_in,          // data to transmit from slave
    output [DATA_WIDTH-1:0] d_out,         // received data by slave

    output miso,
    input  mosi,
    input  cpol,
    input  cpha,
    input  sclk,
    input  cs_n                             // Chip Select (active low)
);

    localparam idle = 0;
    localparam cpha_delay = 1;
    localparam p0 = 2;
    localparam p1 = 3;

    // FSM state + datapath registers
    reg [1:0] state_reg, state_next;
    reg [$clog2(DATA_WIDTH)-1 : 0] n_reg, n_next;
    reg [DATA_WIDTH-1 : 0] si_reg, si_next;
    reg [DATA_WIDTH-1 : 0] so_reg, so_next;
    reg ready_i;
    reg spi_done_tick_i;

    // ----------------------------
    // sclk synchronizer + edge detect
    // ----------------------------
    wire sclk_synch;
    reg  sclk_d;              //sclk delayed (the previous level)
    wire sclk_rise, sclk_fall;
    wire sample_on_posedge;
    wire sample_event, shift_event;

   
    synchronizer S0 (
    .clk(clk),
    .reset_n(reset_n),
    .D(sclk),
    .Q(sclk_synch)
    );

    assign sclk_rise =  sclk_synch & ~sclk_d;
    assign sclk_fall = ~sclk_synch &  sclk_d;
    assign sample_on_posedge = (cpol == cpha);
    assign sample_event = sample_on_posedge ? sclk_rise : sclk_fall;
    assign shift_event  = sample_on_posedge ? sclk_fall : sclk_rise;

    // state logic
    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) 
            begin
            state_reg <= idle;
            n_reg     <= 'b0;
            si_reg    <= 'b0;
            so_reg    <= 'b0;
            sclk_d    <= 1'b0;
            end 
        else 
            begin
            state_reg <= state_next;
            n_reg     <= n_next;
            si_reg    <= si_next;
            so_reg    <= so_next;
            sclk_d    <= sclk_synch;  // keep previous for edge detect
        end
    end

    // next-state logic
    always @(*) begin
        // defaults
        state_next = state_reg;
        n_next = n_reg;
        si_next = si_reg;
        so_next = so_reg;
        ready_i = 1'b0;
        spi_done_tick_i = 1'b0;

        case (state_reg)
            idle: 
                begin
                ready_i = 1'b1;
                if (~cs_n && spi_en) 
                    begin
                    so_next = d_in; // Load data to transmit
                    si_next = 'b0; // Clear received data buffer
                    n_next  = 'b0; // Reset bit counter
                    if (cpha) 
                    begin
                        state_next = cpha_delay;
                    end 
                    else 
                    begin
                        state_next = p0;
                    end
                    end
                end

            cpha_delay: 
                begin
                // In CPHA=1 mode, the first clock edge is for sampling/shifting
                // We just need to wait for the first clock edge to transition to p0
                if (sample_event || shift_event) 
                begin
                    state_next = p0;
                end
                end

            p0: 
                begin
                if (sample_event) 
                    begin
                    si_next = { si_reg[DATA_WIDTH-2:0], mosi }; // Sample MOSI
                    state_next = p1;
                    end
                end

            p1: 
                begin
                if (shift_event) 
                    begin
                    if (n_reg == DATA_WIDTH-1) 
                        begin
                        spi_done_tick_i = 1'b1;
                        state_next = idle;
                        end
                    else 
                        begin
                        so_next = { so_reg[DATA_WIDTH-2:0], 1'b0 }; // Shift out MISO
                        n_next = n_reg + 1;
                        state_next = p0;
                        end
                    end
                end
        endcase

        // CS aborts immediately
        if (cs_n) 
            begin
            state_next = idle;
            spi_done_tick_i = 1'b0; // No completion if aborted
            n_next = 'b0;
            si_next = 'b0;
            so_next = 'b0;
        end
    end

    // outputs
    assign ready = ready_i;
    assign spi_done_tick = spi_done_tick_i;
    assign d_out = si_reg;
    assign miso = so_reg[DATA_WIDTH-1];

endmodule



