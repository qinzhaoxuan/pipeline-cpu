`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    12:21:48 11/20/2025 
// Design Name: 
// Module Name:    E 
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
module E(
input en,
input reset,
input reset_E,
input clk,
    input [31:0]pc,
    output [31:0]pc_E,
	 
    input [4:0]writeReg,
    output [4:0]writeReg_E,
	 
    input dataWriteInRegFrom,
    output dataWriteInRegFrom_E,
	 
    input ifWriteInReg,
    output ifWriteInReg_E,
	 
    input ifWriteInDM,
    output ifWriteInDM_E,
	 
    input [1:0]aluop,
    output [1:0]aluop_E,
	 
    input [31:0]data2,
    output [31:0]data2_E,
	 
    input [31:0]RD1,
    output [31:0]RD1_E,
	 
	 input [31:0]RD2,
    output [31:0]RD2_E,
	 
    input [6:0]ordernum,
    output [6:0]ordernum_E,
	 
	 input [4:0]rs,
	 input [4:0]rt,
	 output [4:0]rs_E,
	 output [4:0]rt_E,
	 
	 input [31:0]op,
	 output [31:0]op_E
    );
	 reg [31:0]pcreg;
	 reg [4:0]writeRegreg;
	 reg dataWriteInRegFromreg;
	 reg ifWriteInRegreg;
	 reg ifWriteInDMreg;
	 reg [1:0]aluopreg;
	 reg [31:0]data2reg;
	 reg [31:0]RD1reg;
	 reg [31:0]RD2reg;
	 reg [6:0]ordernumreg;
	 reg [4:0]rsreg;
	 reg [4:0]rtreg;
	 reg [31:0]opreg;

    assign pc_E=pcreg;
	 assign writeReg_E=writeRegreg;
	 assign dataWriteInRegFrom_E=dataWriteInRegFromreg;
	 assign ifWriteInReg_E=ifWriteInRegreg;
	 assign ifWriteInDM_E=ifWriteInDMreg;
	 assign aluop_E=aluopreg;
	 assign data2_E=data2reg;
	 assign RD1_E=RD1reg;
	 assign RD2_E=RD2reg;
	 assign ordernum_E=ordernumreg;
	 assign rs_E=rsreg;
	 assign rt_E=rtreg;
	 assign op_E=opreg;

always @(posedge clk)begin
if(reset==1||reset_E==1)begin
    pcreg<=0;
	 writeRegreg<=0;
	 dataWriteInRegFromreg<=0;
	 ifWriteInRegreg<=0;
	 ifWriteInDMreg<=0;
	 aluopreg<=0;
	 data2reg<=0;
	 RD1reg<=0;
	 RD2reg<=0;
	 ordernumreg<=7'b1111111;
	 rsreg<=0;
	 rtreg<=0;
	 opreg<=0;
            end
else begin
if(en==1)begin
    pcreg<=pc;
	 writeRegreg<=writeReg;
	 dataWriteInRegFromreg<=dataWriteInRegFrom;
	 ifWriteInRegreg<=ifWriteInReg;
	 ifWriteInDMreg<=ifWriteInDM;
	 aluopreg<=aluop;
	 data2reg<=data2;
	 RD1reg<=RD1;
	 RD2reg<=RD2;
	 ordernumreg<=ordernum;
	 rsreg<=rs;
	 rtreg<=rt;
	 opreg<=op;
         end
     end

end

endmodule
