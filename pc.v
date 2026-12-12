`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:05:43 11/06/2025 
// Design Name: 
// Module Name:    pc 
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
module pc(
    input clk,
    input reset,
    input [31:0]nextpc,
	 input en,
	 output [31:0]opaddress
    );
	 reg [31:0]pc;
	 
	 initial begin
	 pc<=32'h00003000;
	 end
	 
	 always@(posedge clk)
	 begin
	 if(reset==1)begin
	 pc<=32'h00003000;
	 end
	 else begin
	 if(en==1)begin
	 pc<=nextpc;
	          end
	      end
	 end
	 
	 assign opaddress=pc;


endmodule

