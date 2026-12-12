`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:51:19 11/06/2025 
// Design Name: 
// Module Name:    dm 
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
module dm(
    input [11:0]address,
	 input [31:0]data,
	 input enable,
	 input reset,
	 input clk,
	 output [31:0]dataout
    );
	 reg [31:0]ram[0:4095];
	 integer i;
	 initial begin 
	 for(i=0;i<4096;i=i+1)begin
	 ram[i]<=0;
	 end
	 end
	 
	 always@(posedge clk)begin
	 if(reset==1)begin
	 for(i=0;i<4096;i=i+1)begin
	 ram[i]<=0;
	 end
	 end
	 if(enable==1&&reset!=1)begin
	 ram[address]<=data;
	 end
	 end
	 
	 assign dataout=ram[address];

endmodule
