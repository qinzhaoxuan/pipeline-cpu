`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    16:01:13 12/16/2025 
// Design Name: 
// Module Name:    dmext 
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
module dmext(
    input [1:0]A,
    input [31:0]Din,
    input [2:0]op,
    output [31:0]Dout
    );
	 
	 reg [31:0]dataOut;
	 reg [7:0]middle_e;
	 reg [15:0]middle_et;
	 always @(*)begin
	 if(op==0)begin
	 dataOut=Din;
	 end
	 else if(op==1)begin
	 middle_e=Din[A*8+:8];
	 dataOut={24'b0,middle_e};
	 end
	 else if(op==2)begin
	 middle_e=Din[A*8+:8];
	 dataOut={{24{middle_e[7]}},middle_e};
	 end
	 
	 else if(op==3)begin
	 middle_et=Din[A*8+:16];
	 dataOut={16'b0,middle_et};
	 end
	 else if(op==4)begin
	 middle_et=Din[A*8+:16];
	 dataOut={{16{middle_et[15]}},middle_et};
	 end
	 
	 end
	 assign Dout=dataOut;


endmodule
