`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.12.2026 04:21:33
// Design Name: 
// Module Name: tb_alu_8bit_shared_iso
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

module tb_alu_8bit_shared_iso;

    reg clk;
    reg en;
    reg rst;
    reg [7:0] a, b;
    reg [3:0] op_code;
    wire [7:0] alu_out;
    integer errors;
// DUT instantiation
    alu_8bit_shared_iso dut (
        .clk(clk),
        .rst(rst),
        .en(en),
        .a(a),
        .b(b),
        .op_code(op_code),
        .alu_out(alu_out)
    );
    //clock generation
     initial clk =0;
     always #5 clk = ~clk;
     
     //operation checking task
    task check_operation;
        input [3:0] operation;
        input [7:0] operand_a;
        input [7:0] operand_b;
        input [7:0] expected;
        begin
              op_code = operation;
            a = operand_a;
            b = operand_b;
           #1;
        @(posedge clk);
        #1;
            if (alu_out !== expected) begin
                $display("FAIL: OP=%b A=%h B=%h GOT=%h EXPECTED=%h",
                         operation, operand_a, operand_b, alu_out, expected);
                errors = errors + 1;
            end
            else begin
                $display("PASS: OP=%b RESULT=%h",
                         operation, alu_out);
            end
        end
    endtask
// MAIN TESTBENCH
    initial begin
      #110;
        errors = 0;
        rst = 1;
        en = 0;
        a = 0;
        b = 0;
        op_code = 4'b0000;
        // synchronous reset test
         #1;
        @(posedge clk);
        #1;
         if (alu_out !== 8'h00) begin
                $display("RESET TEST FAILD");
                errors = errors + 1;
            end
            else begin
                $display("RESET TEST PASSED");
            end
           rst = 0;
           en = 1;
        // Arithmetic operations
        check_operation(4'b0000, 8'hA5,8'h3C,8'hE1);
        check_operation(4'b0001, 8'hA5,8'h3C,8'h69);
        check_operation(4'b0010, 8'hA5,8'h00,8'hA6);
        check_operation(4'b0011, 8'hA5,8'h00,8'hA4);
        // Logical operations
       check_operation(4'b0100, 8'hA5,8'h3C,8'h24);
        check_operation(4'b0101, 8'hA5,8'h3C,8'hBD);
        check_operation(4'b0110, 8'hA5,8'h00,8'h5A);
        check_operation(4'b0111, 8'hA5,8'h00,8'hA5);
        check_operation(4'b1000, 8'hA5,8'h3C,8'h66);

        // Shift operations
        check_operation(4'b1001, 8'hA5,8'h03,8'h28);
        check_operation(4'b1010, 8'hA5,8'h03,8'h14);
        // Comparison operations
        check_operation(4'b1011, 8'hA5,8'hA5,8'h01);
        check_operation(4'b1100, 8'hA5,8'h3C,8'h01);
        check_operation(4'b1101, 8'hA5,8'h00,8'h00);
        // Inverted B operations
       check_operation(4'b1110, 8'hA5,8'h3C,8'h81);
        check_operation(4'b1111, 8'hA5,8'h3C,8'hE7);
        
        // operand isolation test
        $display("\n--- OPERAND ISOLATION TEST---");
          @(negedge clk)
        en = 0;
        a = 8'hFF;
        b = 8'hAA;
        op_code = 4'b1111;
        #1;
        @(posedge clk);
        #1;
        if((dut.a_iso != 8'h00) || 
          (dut.b_iso != 8'h00) || 
          (dut.op_iso != 4'b0000)) begin
            $display("ERROR: operand isolation faild");
            errors = errors + 1;
        end
        else begin
               $display("PASS: operand isolation successfully");
         end
         // OUTPUT HOLD TEST
         if (alu_out != 8'hE7) begin
             $display("OUTPUT HOLD TEST FAILD");
             errors = errors + 1;
             end
         else begin
             $display("OUTPUT HOLD TEST PASSED");
         end
         // final result
        if(errors == 0)begin
            $display("ALL TESTS PASSED");
        end
        else begin
            $display("TOTAL ERRORS = %0d",errors);
            $display("-------------------------------");
        end
            #10;
            $finish;          
    end
endmodule
