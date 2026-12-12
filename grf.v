`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    18:48:50 11/05/2025 
// Design Name: 
// Module Name:    grf 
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
module grf(
    input [4:0]A1,
    input [4:0]A2,
    input [4:0]A3,
    input [31:0]WD,
    output [31:0]RD1,
    output [31:0]RD2,
    input clk,
    input reset,
    input enable
    );
reg [31:0]register[0:31];
integer i;


assign RD1=register[A1];
assign RD2=register[A2];

initial begin
for(i=0;i<32;i=i+1)begin
register[i]<=0;
end
end

always@(posedge clk)begin
if(reset==1)begin
for(i=0;i<32;i=i+1)begin
register[i]<=0;
end
end
if(enable==1&&A3!=5'b00000&&reset!=1)begin
register[A3]<=WD;
end
end

endmodule
