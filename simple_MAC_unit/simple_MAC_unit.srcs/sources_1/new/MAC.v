`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/11/2025 08:49:56 PM
// Design Name: 
// Module Name: MAC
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


module MAC  
    #(parameter ADD = 0, SUB = 1, OPERATION = ADD)(
    input  clk ,
    input  rst_n ,
    input  signed [17:0] A,
    input  signed [17:0] B,    
    input  signed [47:0] C,
    input  signed [17:0] D,
    output signed [47:0] P
    );
    
    //states reg
    reg  signed [17:0] d_reg , d_next;
    reg  signed [17:0] b_reg , b_next;
    reg  signed [17:0] a_reg , a_next;
    reg  signed [47:0] c_reg1 , c_next1;
    reg  signed [47:0] c_reg2 , c_next2;
    reg  signed [47:0] c_reg3 , c_next3;
    
    reg  signed [17:0] mul_reg1, mul_next1;
    reg  signed [17:0] mul_reg2, mul_next2;
    reg  signed [35:0] mul_out_reg , mul_out_next;
    reg  signed [47:0] p_reg , p_next ;
    
    
    
    //stage 2 preparations
    wire signed [17:0] first_add ;
    CLA_Add_Sub #(.N(18)) add1(
             .A(d_reg),
             .B(b_reg),
             .SUB(ADD),   
             .Sum(first_add),
             .Cout()
             );
    wire signed [17:0] first_sub ;
    CLA_Add_Sub #(.N(18)) sub1(
             .A(d_reg),
             .B(b_reg),
             .SUB(SUB),   
             .Sum(first_sub),
             .Cout()
             );
     
     
     //stage 3 preparations 
     wire signed [35:0] mul1 ;
     Array_Multiplier_nbit #(.N(18)) mul(
    .A(mul_reg1),
    .B(mul_reg2),
    .Y(mul1)
    );
     
      
     //stage 4 preparations
    wire  signed [47:0]mul_out_extended ;
    assign mul_out_extended = mul_out_reg ;
    wire signed [47:0] second_add ;
    CLA_Add_Sub #(.N(48)) add2(
             .A(mul_out_extended),
             .B(c_reg3),
             .SUB(ADD),   
             .Sum(second_add),
             .Cout()
             );       
     wire signed [47:0] second_sub ;
    CLA_Add_Sub #(.N(48)) sub2(
             .A(mul_out_extended),
             .B(c_reg3),
             .SUB(SUB),   
             .Sum(second_sub),
             .Cout()
             );
             
             
    //state logic
    always@(posedge(clk) , negedge(rst_n))
    begin
        if(~rst_n)
        begin
            d_reg       <= 0 ;
            b_reg       <= 0 ;
            a_reg       <= 0 ;
            c_reg1      <= 0 ;
            c_reg2      <= 0 ;
            c_reg3      <= 0 ;
            mul_reg1    <= 0 ;
            mul_reg2    <= 0 ;
            mul_out_reg <= 0 ; 
            p_reg       <= 0 ;
        end
        else
        begin
            d_reg       <= d_next ;
            b_reg       <= b_next ;
            a_reg       <= a_next ;
            c_reg1      <= c_next1 ;
            c_reg2      <= c_next2 ;
            c_reg3      <= c_next3 ;
            mul_reg1    <= mul_next1 ;
            mul_reg2    <= mul_next2 ;
            mul_out_reg <= mul_out_next ; 
            p_reg       <= p_next ;
        end
    end
    
    //next state logic
    always@(*)
    begin
        // stage 1
        d_next = D;
        b_next = B;
        a_next = A;
        c_next1 = C;
        
        //stage 2
        case (OPERATION)
            ADD: mul_next1 = first_add ;
            SUB: mul_next1 = first_sub;
            default: mul_next1 = d_reg; // default safe path
        endcase
    
        mul_next2 = a_reg ;
        c_next2 = c_reg1;
        
        
        //stage 3
        mul_out_next = mul1 ;
        c_next3 = c_reg2;
        
        
        //stage 4
        case (OPERATION)
            ADD: p_next = second_add;
            SUB: p_next = second_sub;
            default: p_next = p_reg; 
        endcase
            
    end
    
    //output logic
    assign P = p_reg ;
endmodule
