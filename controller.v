`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:30:01 11/06/2025 
// Design Name: 
// Module Name:    controller 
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
module controller(
    output RtOrRd,
    output aluData2From,
    output dataWriteInRegFrom,
    output ifWriteInReg,
    output ifWriteInDM,
    output ExpOp,
    output [1:0]aluop,
	 output [6:0]ordernum,
	 
    input [31:0]observe
    );
wire add;
wire sub;
wire ori;
wire lw;
wire sw;
wire beq;
wire lui;
wire jal;
wire jr;
wire _and;
wire _or;
wire slt;
wire sltu;
wire addi;
wire andi;
wire lb;
wire lh;
wire sb;
wire sh;
wire mult;
wire multu;
wire div;
wire divu;
wire mfhi;
wire mflo;
wire mthi;
wire mtlo;
wire bne;

controller_and first(
    .op(observe),
    .add(add),
    .sub(sub),
    .ori(ori),
    .lw(lw),
    .sw(sw),
    .beq(beq),
    .lui(lui),
    .jal(jal),
    .jr(jr),
    ._and(_and),
    ._or(_or),
    .slt(slt),
    .sltu(sltu),
    .addi(addi),
    .andi(andi),
    .lb(lb),
    .lh(lh),
    .sb(sb),
    .sh(sh),
    .mult(mult),
    .multu(multu),
    .div(div),
    .divu(divu),
    .mfhi(mfhi),
    .mflo(mflo),
    .mthi(mthi),
    .mtlo(mtlo),
    .bne(bne),
    .nop()
);

controller_or second(
    .add(add),
    .sub(sub),
    .ori(ori),
    .lw(lw),
    .sw(sw),
    .beq(beq),
    .lui(lui),
    .jal(jal),
    .jr(jr),
    ._and(_and),
    ._or(_or),
    .slt(slt),
    .sltu(sltu),
    .addi(addi),
    .andi(andi),
    .lb(lb),
    .lh(lh),
    .sb(sb),
    .sh(sh),
    .mult(mult),
    .multu(multu),
    .div(div),
    .divu(divu),
    .mfhi(mfhi),
    .mflo(mflo),
    .mthi(mthi),
    .mtlo(mtlo),
    .bne(bne),
    .RtOrRd(RtOrRd),
    .aluData2From(aluData2From),
    .dataWriteInRegFrom(dataWriteInRegFrom),
    .ifWriteInReg(ifWriteInReg),
    .ifWriteInDM(ifWriteInDM),
    .ExpOp(ExpOp),
    .aluop(aluop),
    .ordernum(ordernum)
);
	 

endmodule
