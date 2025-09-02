`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/24/2025 04:41:55 PM
// Design Name: 
// Module Name: PWM_FINAL_tb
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


module PWM_FINAL_tb(

    );
    
    localparam R = 8;
    localparam Timer_Bits = 8;
    
    reg clk, reset_n;
    reg [R:0] duty;
    reg [Timer_Bits - 1:0] Final_Value;
    wire PWM_OUT;

    // Instantiate module under test    
    PWM_FINAL #(.R(R), .Timer_Bits(Timer_Bits)) uut (
        .clk(clk),
        .reset_n(reset_n),
        .duty(duty),
        .Final_Value(Final_Value),
        .PWM_OUT(PWM_OUT)
    );
    
    
    
    // Generating a clk signal
    localparam T = 10;
    always
    begin
        clk = 1'b0;
        #(T / 2);
        clk = 1'b1;
        #(T / 2);
    end
    
    
    // timer
    initial
        #(7 * 2**R * T * 200) $stop;
    
    initial
    begin
        // issue a quick reset for 2 ns
        reset_n = 1'b0;
        #2  
        reset_n = 1'b1;
        duty = 0.25 * (2**R);
        Final_Value = 8'd194;
        
        repeat(2 * 2**R * Final_Value) @(negedge clk);
        duty = 0.50 * (2**R);

        repeat(2 * 2**R * Final_Value) @(negedge clk);
        duty = 0.75 * (2**R);
            
    end    
    
    
endmodule
