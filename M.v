`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    16:30:17 11/20/2025 
// Design Name: 
// Module Name:    M 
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
module M(
input en,
input reset,
input clk,
    input [31:0]pc,
    output [31:0]pc_M,
	 
    input [4:0]writeReg,
    output [4:0]writeReg_M,
	 
	 input dataWriteInRegFrom,
    output dataWriteInRegFrom_M,
	 
    input ifWriteInReg,
    output ifWriteInReg_M,
	 
    input ifWriteInDM,
    output ifWriteInDM_M,
	 
	 input [31:0]RD1,
    output [31:0]RD1_M,
	 
	 input [31:0]RD2,
    output [31:0]RD2_M,
	 
	 input [6:0]ordernum,
    output [6:0]ordernum_M,
	 
	 input [31:0]resultofALU,
	 output [31:0]resultofALU_M,
	 
	 input [31:0]op,
	 output [31:0]op_M,
	 
	 input [31:0]multresult,
	 output [31:0]multresult_M
    );
	 
	 reg [31:0]pcreg;
	 reg [4:0]writeRegreg;
	 reg dataWriteInRegFromreg;
	 reg ifWriteInRegreg;
	 reg ifWriteInDMreg;
	 reg [31:0]RD1reg;
	 reg [31:0]RD2reg;
	 reg [6:0]ordernumreg;
	 reg [31:0]resultofALUreg;
	 reg [31:0]opreg;
	 reg [31:0]multresultreg;

    assign pc_M=pcreg;
	 assign writeReg_M=writeRegreg;
	 assign dataWriteInRegFrom_M=dataWriteInRegFromreg;
	 assign ifWriteInReg_M=ifWriteInRegreg;
	 assign ifWriteInDM_M=ifWriteInDMreg;
	 assign RD1_M=RD1reg;
	 assign RD2_M=RD2reg;
	 assign ordernum_M=ordernumreg;
	 assign resultofALU_M=resultofALUreg;
	 assign op_M=opreg;
    assign multresult_M=multresultreg;
	 
always @(posedge clk)begin
if(reset==1)begin
    pcreg<=0;
	 writeRegreg<=0;
	 dataWriteInRegFromreg<=0;
	 ifWriteInRegreg<=0;
	 ifWriteInDMreg<=0;
	 RD1reg<=0;
	 RD2reg<=0;
	 ordernumreg<=7'b1111111;
	 resultofALUreg<=0;
	 opreg<=0;
	 multresultreg<=0;
            end
else begin
if(en==1)begin
    pcreg<=pc;
	 writeRegreg<=writeReg;
	 dataWriteInRegFromreg<=dataWriteInRegFrom;
	 ifWriteInRegreg<=ifWriteInReg;
	 ifWriteInDMreg<=ifWriteInDM;
	 RD1reg<=RD1;
	 RD2reg<=RD2;
	 ordernumreg<=ordernum;
	 resultofALUreg<=resultofALU;
	 opreg<=op;
	 multresultreg<=multresult;
         end
     end

end


endmodule
