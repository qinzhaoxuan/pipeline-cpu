`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    17:05:05 11/20/2025 
// Design Name: 
// Module Name:    W 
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
module W(
input en,
input reset,
input clk,
    input [31:0]pc,
    output [31:0]pc_W,
	 
    input [4:0]writeReg,
    output [4:0]writeReg_W,
	 
	 input [6:0]ordernum,
    output [6:0]ordernum_W,
	 
	 input ifWriteInReg,
    output ifWriteInReg_W,
	 
	 input [31:0]result,
	 output [31:0]result_W,
	 
	 input [31:0]op,
	 output [31:0]op_W
    );
	 
	 reg [31:0]pcreg;
	 reg [4:0]writeRegreg;
	 reg ifWriteInRegreg;
	 reg [6:0]ordernumreg;
	 reg [31:0]resultreg;
	 reg [31:0]opreg;

    assign pc_W=pcreg;
	 assign writeReg_W=writeRegreg;
	 assign ifWriteInReg_W=ifWriteInRegreg;
	 assign ordernum_W=ordernumreg;
	 assign result_W=resultreg;
	 assign op_W=opreg;

always @(posedge clk)begin
if(reset==1)begin
    pcreg<=0;
	 writeRegreg<=0;
	 ifWriteInRegreg<=0;
	 ordernumreg<=7'b1111111;
	 resultreg<=0;
	 opreg<=0;
            end
else begin
if(en==1)begin
    pcreg<=pc;
	 writeRegreg<=writeReg;
	 ifWriteInRegreg<=ifWriteInReg;
	 ordernumreg<=ordernum;
	 resultreg<=result;
	 opreg<=op;
         end
     end

end


endmodule
