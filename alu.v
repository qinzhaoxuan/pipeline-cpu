`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    18:01:58 11/05/2025 
// Design Name: 
// Module Name:    alu 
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
module alu(
    input [31:0]data1,
    input [31:0]data2,
    input [1:0]order,
    output [31:0]result,
	 output greater,
	 output equal,
	 output less
    );
	 
	 assign result = (order == 2'b00)?data1+data2
	                :(order == 2'b01)?data1-data2
						 :(order == 2'b10)?data1|data2
						 :(order == 2'b11)?{data2[15:0],16'h0000}
						 :0;
	 assign greater = ($signed(data1)>$signed(data2) && order==2'b11)?1'b1:1'b0;
	 assign equal   = (data1 == data2 && order==2'b11)?1'b1:1'b0;
	 assign less    = ($signed(data1)<$signed(data2) && order==2'b11)?1'b1:1'b0;


endmodule
