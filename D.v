`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    11:46:07 11/20/2025 
// Design Name: 
// Module Name:    D 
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
module D(
    input en,
	 input reset,
	 input clk,
    input [31:0]pc,
    input [31:0]op,
    output [31:0]pc_D,
    output [31:0]op_D
    );
reg [31:0]pcreg;
reg [31:0]opreg;
assign pc_D=pcreg;
assign op_D=opreg;

always @(posedge clk)begin
if(reset==1)begin
   pcreg<=0;
   opreg<=0;
            end
else begin
if(en==1)begin
   pcreg<=pc;
   opreg<=op;
         end
     end

end

endmodule
