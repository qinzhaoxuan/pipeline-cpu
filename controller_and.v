`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    18:18:54 11/05/2025 
// Design Name: 
// Module Name:    controller_and 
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
module controller_and(
    input [31:0]op,
    output add,
    output sub,
    output ori,
    output lw,
    output sw,
    output beq,
    output lui,
	 output jal,
	 output jr,
	 output _and,
	 output _or,
	 output slt,
	 output sltu,
	 output addi,
	 output andi,
	 output lb,
	 output lh,
	 output sb,
	 output sh,
	 output mult,
	 output multu,
	 output div,
	 output divu,
	 output mfhi,
	 output mflo,
	 output mthi,
	 output mtlo,
	 output bne,
	 output nop
    );
	 wire ifRorder;
	 assign ifRorder = (op[31]==0 && op[30]==0 && op[29]==0 && op[28]==0 && op[27]==0 && op[26]==0)?1'b1:1'b0;
	 
	 assign add = (ifRorder==1 && op[5]==1 && op[4]==0 && op[3]==0 && op[2]==0 && op[1]==0 && op[0]==0)?1'b1:1'b0;
	 assign sub = (ifRorder==1 && op[5]==1 && op[4]==0 && op[3]==0 && op[2]==0 && op[1]==1 && op[0]==0)?1'b1:1'b0;
	 assign ori = (op[31]==0 && op[30]==0 && op[29]==1 && op[28]==1 && op[27]==0 && op[26]==1)?1'b1:1'b0;
	 assign lw  = (op[31]==1 && op[30]==0 && op[29]==0 && op[28]==0 && op[27]==1 && op[26]==1)?1'b1:1'b0;
    assign sw  = (op[31]==1 && op[30]==0 && op[29]==1 && op[28]==0 && op[27]==1 && op[26]==1)?1'b1:1'b0;
    assign beq = (op[31]==0 && op[30]==0 && op[29]==0 && op[28]==1 && op[27]==0 && op[26]==0)?1'b1:1'b0;
	 assign lui = (op[31]==0 && op[30]==0 && op[29]==1 && op[28]==1 && op[27]==1 && op[26]==1)?1'b1:1'b0;
	 assign nop = (op==0)?1'b1:1'b0;
	 assign jal = (op[31]==0 && op[30]==0 && op[29]==0 && op[28]==0 && op[27]==1 && op[26]==1)?1'b1:1'b0;
	 assign jr = (ifRorder==1 && op[5]==0 && op[4]==0 && op[3]==1 && op[2]==0 && op[1]==0 && op[0]==0)?1'b1:1'b0;
	 
    assign _and = (ifRorder==1 && op[5]==1 && op[4]==0 && op[3]==0 && op[2]==1 && op[1]==0 && op[0]==0)?1'b1:1'b0;//
    assign _or = (ifRorder==1 && op[5]==1 && op[4]==0 && op[3]==0 && op[2]==1 && op[1]==0 && op[0]==1)?1'b1:1'b0;//
    assign slt = (ifRorder==1 && op[5]==1 && op[4]==0 && op[3]==1 && op[2]==0 && op[1]==1 && op[0]==0)?1'b1:1'b0;//
    assign sltu = (ifRorder==1 && op[5]==1 && op[4]==0 && op[3]==1 && op[2]==0 && op[1]==1 && op[0]==1)?1'b1:1'b0;//

// I-type 立即数指令
    assign addi = (op[31]==0 && op[30]==0 && op[29]==1 && op[28]==0 && op[27]==0 && op[26]==0)?1'b1:1'b0;//
    assign andi = (op[31]==0 && op[30]==0 && op[29]==1 && op[28]==1 && op[27]==0 && op[26]==0)?1'b1:1'b0;//

// 访存指令（字节/半字）
    assign lb = (op[31]==1 && op[30]==0 && op[29]==0 && op[28]==0 && op[27]==0 && op[26]==0)?1'b1:1'b0;//
    assign lh = (op[31]==1 && op[30]==0 && op[29]==0 && op[28]==0 && op[27]==0 && op[26]==1)?1'b1:1'b0;//
    assign sb = (op[31]==1 && op[30]==0 && op[29]==1 && op[28]==0 && op[27]==0 && op[26]==0)?1'b1:1'b0;//
    assign sh = (op[31]==1 && op[30]==0 && op[29]==1 && op[28]==0 && op[27]==0 && op[26]==1)?1'b1:1'b0;//

// 乘除指令
    assign mult = (ifRorder==1 && op[5]==0 && op[4]==1 && op[3]==1 && op[2]==0 && op[1]==0 && op[0]==0)?1'b1:1'b0;//
    assign multu = (ifRorder==1 && op[5]==0 && op[4]==1 && op[3]==1 && op[2]==0 && op[1]==0 && op[0]==1)?1'b1:1'b0;//
    assign div = (ifRorder==1 && op[5]==0 && op[4]==1 && op[3]==1 && op[2]==0 && op[1]==1 && op[0]==0)?1'b1:1'b0;//
    assign divu = (ifRorder==1 && op[5]==0 && op[4]==1 && op[3]==1 && op[2]==0 && op[1]==1 && op[0]==1)?1'b1:1'b0;//

// HI/LO 寄存器操作指令
    assign mfhi = (ifRorder==1 && op[5]==0 && op[4]==1 && op[3]==0 && op[2]==0 && op[1]==0 && op[0]==0)?1'b1:1'b0;
    assign mflo = (ifRorder==1 && op[5]==0 && op[4]==1 && op[3]==0 && op[2]==0 && op[1]==1 && op[0]==0)?1'b1:1'b0;
    assign mthi = (ifRorder==1 && op[5]==0 && op[4]==1 && op[3]==0 && op[2]==0 && op[1]==0 && op[0]==1)?1'b1:1'b0;
    assign mtlo = (ifRorder==1 && op[5]==0 && op[4]==1 && op[3]==0 && op[2]==0 && op[1]==1 && op[0]==1)?1'b1:1'b0;

// 分支指令
    assign bne = (op[31]==0 && op[30]==0 && op[29]==0 && op[28]==1 && op[27]==0 && op[26]==1)?1'b1:1'b0;

endmodule
