`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    18:37:55 11/05/2025 
// Design Name: 
// Module Name:    controller_or 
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
module controller_or(
    input add,
    input sub,
    input ori,
    input lw,
    input sw,
    input beq,
    input lui,
    input jal,
    input jr,
    input _and,//
    input _or,
    input slt,
    input sltu,
    input addi,
    input andi,//
    input lb,
    input lh,
    input sb,
    input sh,
    input mult,
    input multu,
    input div,
    input divu,
    input mfhi,
    input mflo,
    input mthi,
    input mtlo,
    input bne,

    output RtOrRd,
    output aluData2From,
    output dataWriteInRegFrom,
    output ifWriteInReg,
    output ifWriteInDM,
    output ExpOp,
    output [1:0]aluop,
	 output [6:0]ordernum
    );
	 assign RtOrRd = (add==1||sub==1||_and==1||_or==1||slt==1||sltu==1||mfhi==1||mflo==1)?1'b1:1'b0;
    assign aluData2From = (ori==1||lw==1||sw==1||lui==1||andi==1||addi==1||lb==1||lh==1||sb==1||sh==1)?1'b1:1'b0;
    assign dataWriteInRegFrom = (lw==1||lb==1||lh==1)?1'b1:1'b0;
    assign ifWriteInReg = (jal==1||add==1||sub==1||ori==1||lw==1||lb==1||lh==1||lui==1||_and==1||andi==1||_or==1||slt==1||sltu==1||addi==1||mfhi==1||mflo==1)?1'b1:1'b0;
    assign ifWriteInDM = (sw==1||sb==1||sh==1)?1'b1:1'b0;
    assign ExpOp = (beq==1||lw==1||lb==1||lh==1||sw==1||sb==1||sh==1||addi==1||bne==1)?1'b1:1'b0;//add和sub应该用不到吧，可能是无关的bug
    assign aluop[1] = (ori==1||lui==1||_or==1)?1'b1:1'b0;
	 assign aluop[0] = (sub==1||lui==1)?1'b1:1'b0;
	 
	 assign ordernum = (add==1'b1)?7'd0:
                  (sub==1'b1)?7'd1:
                  (ori==1'b1)?7'd2:
                  (lw ==1'b1)?7'd3:
                  (sw ==1'b1)?7'd4:
                  (beq==1'b1)?7'd5:
                  (lui==1'b1)?7'd6:
                  (jal==1'b1)?7'd7:
                  (jr ==1'b1)?7'd8:
                  (_and==1'b1)?7'd9:
                  (_or==1'b1)?7'd10:
                  (slt==1'b1)?7'd11:
                  (sltu==1'b1)?7'd12:
                  (addi==1'b1)?7'd13:
                  (andi==1'b1)?7'd14:
                  (lb==1'b1)?7'd15:
                  (lh==1'b1)?7'd16:
                  (sb==1'b1)?7'd17:
                  (sh==1'b1)?7'd18:
                  (mult==1'b1)?7'd19:
                  (multu==1'b1)?7'd20:
                  (div==1'b1)?7'd21:
                  (divu==1'b1)?7'd22:
                  (mfhi==1'b1)?7'd23:
                  (mflo==1'b1)?7'd24:
                  (mthi==1'b1)?7'd25:
                  (mtlo==1'b1)?7'd26:
                  (bne==1'b1)?7'd27:

                  7'b1111111;
    
endmodule
