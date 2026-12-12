`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    15:08:44 12/16/2025 
// Design Name: 
// Module Name:    mult 
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: 
//
// Dependencies: 
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
module mult(
    input [31:0] data1,
    input [31:0] data2,
    input start,
    input [1:0] order,
    input clk,
    input enhi,
    input enlo,
    input reset,
    output busy,
    output [31:0] lo,
    output [31:0] hi
);
    reg [63:0] result;  
    reg [4:0] busy_num;
    reg [31:0] lo_reg;
    reg [31:0] hi_reg;
	 reg en;
    
    assign busy = (busy_num > 0);
    assign lo = lo_reg;
    assign hi = hi_reg;
    
    always @(posedge clk) begin
        if(reset) begin
            result <= 64'b0;
            busy_num <= 5'b0;
            lo_reg <= 32'b0;
            hi_reg <= 32'b0;
				en<=0;
        end
        else begin
            // 计数器递减
            if(busy_num > 0) begin
                busy_num <= busy_num - 1;
            end
            
            // 写入操作
            if(enhi) begin
                hi_reg <= data1;
                busy_num = 1;
            end
            else if(enlo) begin
                lo_reg <= data1;
                busy_num = 1;
            end
            // 开始计算
            else if(start && busy_num == 0) begin
				    en=1;
                case(order)
                    2'b00: begin  // MULT: 有符号乘法
                        result <= ($signed(data1) * $signed(data2));
                        busy_num = 5;
                    end
                    2'b01: begin  // MULTU: 无符号乘法
                        result <= data1 * data2;
                        busy_num = 5;
                    end
                    2'b10: begin  // DIV: 有符号除法
                        if(data2 != 0) begin
                            result[31:0] <= $signed($signed(data1) / $signed(data2));  // 商
                            result[63:32] <= $signed($signed(data1) % $signed(data2)); // 余数
                            busy_num = 10;
                        end
                        else begin
                            // 除零处理
                            result <= 64'b0;
                            busy_num = 10;
                        end
                    end
                    2'b11: begin  // DIVU: 无符号除法
                        if(data2 != 0) begin
                            result[31:0] <= data1 / data2;    // 商
                            result[63:32] <= data1 % data2;   // 余数
                            busy_num = 10;
                        end
                        else begin
                            result <= 64'b0;
                            busy_num = 10;
                        end
                    end
                endcase
            end
            
            // 计算完成时更新输出
            if(busy_num == 1&&en==1) begin
                lo_reg <= result[31:0];
                hi_reg <= result[63:32];
					 en<=0;
            end
        end
    end
endmodule
