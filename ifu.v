`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    17:49:00 11/05/2025 
// Design Name: 
// Module Name:    ifu 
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
module ifu(
    input clk,
    input reset,
	 input en,
    input [31:0]nextpc,
	 output [31:0]pcout
    );
	 wire [31:0]opaddress;
	 pc pc(.clk(clk),.reset(reset),.nextpc(nextpc),.opaddress(opaddress),.en(en));
	 assign pcout=opaddress;


endmodule
