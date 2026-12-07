`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.12.2026 04:07:07
// Design Name: 
// Module Name: alu_8bit_shared_iso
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


 module alu_8bit_shared_iso(
    input clk,
    input rst,
    input en,
    input [7:0] a,
    input [7:0] b,
    input [3:0] op_code,
    output reg [7:0] alu_out
    );
    
    //operand isolation
    wire [7:0] a_iso;
    wire [7:0] b_iso;
    wire [3:0] op_iso;
    assign a_iso = en ? a : 8'b0;
    assign b_iso = en ? b : 8'b0;
    assign op_iso = en ? op_code : 4'b0;
    
    reg [7:0] alu_comb;
    reg [7:0] arithmetic_b;
    reg carry_in;
    // Combinational ALU Logigc
    always@(*) begin
    //default assignments
    alu_comb = 8'b0;
    arithmetic_b = 8'b0;
    carry_in = 1'b0;
    // shared arithmetic oprandq selection
    case(op_iso)
    4'b0000: begin
    arithmetic_b = b_iso;
    carry_in = 1'b0;
    end
    4'b0001: begin
    arithmetic_b = ~b_iso;
    carry_in = 1'b1;
    end
    4'b0010: begin
    arithmetic_b = 8'b0;
    carry_in = 1'b1;
    end
    4'b0011: begin
    arithmetic_b = 8'hff;
    carry_in = 1'b0;
    end
    default: begin
    arithmetic_b = 8'b0;
    carry_in = 1'b0;
    end
    endcase
    // one shared arithmetic datapath 
    if(op_code[3:2] == 2'b00)begin
    alu_comb = a_iso + arithmetic_b +carry_in;
    end
    // other ALU operations
    else begin
    case(op_iso)
       4'b0100: alu_comb = a_iso & b_iso;
       4'b0101: alu_comb = a_iso | b_iso;
       4'b0110: alu_comb = ~a_iso;
       4'b0111: alu_comb = a_iso ^ b_iso;
       4'b1000: alu_comb = ~(a_iso ^ b_iso);
       4'b1001: alu_comb = a_iso << b_iso;
       4'b1010: alu_comb = a_iso >> b_iso;
       4'b1011: alu_comb = a_iso == b_iso;
       4'b1100: alu_comb = a_iso > b_iso;
       4'b1101: alu_comb = a_iso < b_iso;
       4'b1110: alu_comb = a_iso & ~b_iso;
       4'b1111: alu_comb = a_iso | ~b_iso;
       default: alu_comb = 8'b0;
       endcase
       end
       end 
       //Clocked output with synchronous reset and enable
       always @(posedge clk)  begin
         if(rst)
             alu_out <= 8'b0;
         else if(en)
             alu_out <= alu_comb;
        end   
endmodule
