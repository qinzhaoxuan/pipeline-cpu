`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    17:46:19 11/05/2025 
// Design Name: 
// Module Name:    mips 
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
`define add   0
`define sub   1
`define ori   2
`define lw    3
`define sw    4
`define beq   5
`define lui   6
`define jal   7
`define jr    8
`define _and  9
`define _or   10
`define slt   11
`define sltu  12
`define addi  13
`define andi  14
`define lb    15
`define lh    16
`define sb    17
`define sh    18
`define mult  19
`define multu 20
`define div   21
`define divu  22
`define mfhi  23
`define mflo  24
`define mthi  25
`define mtlo  26
`define bne   27

module mips(
    input clk,
    input reset, 
	 input [31:0] i_inst_rdata,
    input [31:0] m_data_rdata,
    output [31:0] i_inst_addr,
    output [31:0] m_data_addr,
    output [31:0] m_data_wdata,
    output [3 :0] m_data_byteen,
    output [31:0] m_inst_addr,
    output w_grf_we,
    output [4:0] w_grf_addr,
    output [31:0] w_grf_wdata,
    output [31:0] w_inst_addr
    );
	 wire en_pc;
	 wire en_D;
	 wire [31:0]pc_D;
	 wire [31:0]op_D;
	 wire [31:0]nextpc; 
	 wire [31:0]pc;
	 wire [31:0]op;
	 ifu ifu(.clk(clk),.reset(reset),.nextpc(nextpc),.pcout(pc),.en(en_pc));
	 assign i_inst_addr=pc;
	 assign op=i_inst_rdata;
	 D D(.clk(clk),.reset(reset),.en(en_D),.pc(pc),.op(op),.pc_D(pc_D),.op_D(op_D));
	 
	 wire en_E;
	 wire reset_E;
	 wire RtOrRd;
    wire aluData2From;
    wire dataWriteInRegFrom;
    wire ifWriteInReg;
    wire ifWriteInDM;
    wire ExpOp;
    wire [1:0]aluop;
    wire [6:0]ordernum;
	 controller controller(.observe(op_D),
	  .RtOrRd(RtOrRd),
     .aluData2From(aluData2From),
     .dataWriteInRegFrom(dataWriteInRegFrom),
     .ifWriteInReg(ifWriteInReg),
     .ifWriteInDM(ifWriteInDM),
     .ExpOp(ExpOp),
     .aluop(aluop),
	  .ordernum(ordernum));

	  wire [4:0]rs;
	  wire [4:0]rt;
	  wire [4:0]rd;
	  wire [31:0]RD1;
	  wire [31:0]RD1_D;
	  wire [31:0]RD2;
	  wire [31:0]RD2_D;
	  assign rs=op_D[25:21];
	  assign rt=op_D[20:16];
	  assign rd=op_D[15:11];
	  wire [4:0]A3;
	  wire [31:0]WD;
	  wire ifWriteInReg_W;
	  grf grf(.A1(rs),.A2(rt),.A3(A3),.RD1(RD1_D),.RD2(RD2_D),.WD(WD),.clk(clk),.reset(reset),.enable(ifWriteInReg_W));
	  assign w_grf_we=ifWriteInReg_W;
	  assign w_grf_addr=A3;
	  assign w_grf_wdata=WD;
	  assign w_inst_addr=pc_W;
	  
	  wire [15:0]offset;
	  wire [31:0]immediate;
	  assign offset=op_D[15:0];
	  ext ext(.offset(offset),.ext(ExpOp),.immediate(immediate));
	  wire [31:0]data2;
	  assign data2=(aluData2From==1)?immediate:RD2;
	  wire [4:0]writeReg;
	  assign writeReg=(ordernum==`jal)?5'b11111:(RtOrRd==0)?rt:rd;
	  
	 wire [31:0]pc_E;
	 wire [4:0]writeReg_E;
	 wire dataWriteInRegFrom_E;
	 wire ifWriteInReg_E;
	 wire ifWriteInDM_E;
	 wire [1:0]aluop_E;
	 wire [31:0]data2_E;
	 wire [31:0]RD1_E;
	 wire [31:0]RD2_E;
	 
	 wire [31:0]data2_E_MIDDLE;
	 wire [31:0]RD1_E_MIDDLE;
	 wire [31:0]RD2_E_MIDDLE;
	 
	 wire [6:0]ordernum_E;
	 wire [4:0]rs_E;
	 wire [4:0]rt_E;
	 wire [31:0]op_E;
	  
	  E E(.clk(clk),.reset(reset),.reset_E(reset_E),.en(en_E),.pc(pc_D),.pc_E(pc_E),
	  .writeReg(writeReg),.writeReg_E(writeReg_E),
	  .dataWriteInRegFrom(dataWriteInRegFrom),.dataWriteInRegFrom_E(dataWriteInRegFrom_E),
	  .ifWriteInReg(ifWriteInReg),.ifWriteInReg_E(ifWriteInReg_E),
	  .ifWriteInDM(ifWriteInDM),.ifWriteInDM_E(ifWriteInDM_E),
	  .aluop(aluop),.aluop_E(aluop_E),
	  .data2(data2),.data2_E(data2_E_MIDDLE),
	  .RD1(RD1),.RD1_E(RD1_E_MIDDLE),
	  .RD2(RD2),.RD2_E(RD2_E_MIDDLE),
	  .ordernum(ordernum),.ordernum_E(ordernum_E),
	  .rs(rs),.rs_E(rs_E),
	  .rt(rt),.rt_E(rt_E),
	  .op(op_D),.op_E(op_E)
	  );
	  
	 wire en_M;
	 wire [31:0]resultofALU;
	 wire [31:0]resultofALU_MIDDLE;
	 alu alu(.data1(RD1_E),.data2(data2_E),.order(aluop_E),.result(resultofALU_MIDDLE),.greater(),.equal(),.less());
	 
	 wire sltu_result;
	 assign sltu_result=(RD1_E<RD2_E)?1'b1:1'b0;
	 wire slt_result;
	 assign slt_result=($signed(RD1_E)<$signed(RD2_E))?1'b1:1'b0;
	 assign resultofALU = (ordernum_E==`sltu)?{31'b0,sltu_result}:
	                      (ordernum_E==`slt)?({31'b0,slt_result}):
								 (ordernum_E==`_and||ordernum_E==`andi)?RD1_E&data2_E:
								 (ordernum_E==`jal)?pc_E+8:
								  resultofALU_MIDDLE;
	 wire [31:0]pc_M;
	 wire [4:0]writeReg_M;
	 wire dataWriteInRegFrom_M;
	 wire ifWriteInReg_M;
	 wire ifWriteInDM_M;
	 wire [31:0]RD1_M;
	 wire [31:0]RD2_M;
	 wire [6:0]ordernum_M;
	 wire [31:0]resultofALU_M;
	 wire [31:0]op_M;
	 
	 wire [31:0]multresult;
	 wire [31:0]multresult_M;
	 wire [31:0]lo;
	 wire [31:0]hi;
	 wire start;
	 assign start=(ordernum_E==`mult||ordernum_E==`multu||ordernum_E==`div||ordernum_E==`divu||ordernum_E==`mthi||ordernum_E==`mtlo)?1'b1:1'b0;
	 wire busy;
	 wire [1:0]order_mult;
	 assign order_mult=(ordernum_E==`mult)?2'b00:
	                   (ordernum_E==`multu)?2'b01:
							 (ordernum_E==`div)?2'b10:
	                    2'b11;
							  
	 wire enhi;
	 wire enlo;
	 assign enhi=(ordernum_E==`mthi)?1'b1:1'b0;
	 assign enlo=(ordernum_E==`mtlo)?1'b1:1'b0;
	 mult mult(.data1(RD1_E),.data2(data2_E),.lo(lo),.hi(hi),.start(start),.busy(busy),.order(order_mult),.clk(clk),.enhi(enhi),.enlo(enlo),.reset(reset));
	 assign multresult=(ordernum_E==`mfhi)?hi:(ordernum_E==`mflo)?lo:0;
	 
	 
	 M M(.clk(clk),.reset(reset),.en(en_M),.pc(pc_E),.pc_M(pc_M),.writeReg(writeReg_E),.writeReg_M(writeReg_M),
	  .dataWriteInRegFrom(dataWriteInRegFrom_E),.dataWriteInRegFrom_M(dataWriteInRegFrom_M),
	  .ifWriteInReg(ifWriteInReg_E),.ifWriteInReg_M(ifWriteInReg_M),
	  .ifWriteInDM(ifWriteInDM_E),.ifWriteInDM_M(ifWriteInDM_M),
	  .RD1(RD1_E),.RD1_M(RD1_M),
	  .RD2(RD2_E),.RD2_M(RD2_M),
	  .ordernum(ordernum_E),.ordernum_M(ordernum_M),
	  .resultofALU(resultofALU),.resultofALU_M(resultofALU_M),
	  .op(op_E),.op_M(op_M),
	  .multresult(multresult),.multresult_M(multresult_M)
	  );
	  
	 wire en_W; 
	 wire [31:0]dataofDM;
	 wire [31:0]dataofDM_MIDDLE;
	 
	 wire [3:0]byte_M;
	 assign byte_M[3]=((ordernum_M==`sb&&resultofALU_M[1:0]==3)||(ordernum_M==`sh&&resultofALU_M[1:0]==2)||ordernum_M==`sw)?1'b1:1'b0;
	 assign byte_M[2]=((ordernum_M==`sb&&resultofALU_M[1:0]==2)||(ordernum_M==`sh&&resultofALU_M[1:0]==2)||ordernum_M==`sw)?1'b1:1'b0;
	 assign byte_M[1]=((ordernum_M==`sb&&resultofALU_M[1:0]==1)||(ordernum_M==`sh&&resultofALU_M[1:0]==0)||ordernum_M==`sw)?1'b1:1'b0;
	 assign byte_M[0]=((ordernum_M==`sb&&resultofALU_M[1:0]==0)||(ordernum_M==`sh&&resultofALU_M[1:0]==0)||ordernum_M==`sw)?1'b1:1'b0;
	 
	
	 assign dataofDM_MIDDLE=m_data_rdata;
	 assign m_data_addr=resultofALU_M;
	 assign m_data_wdata=(ordernum_M==`sh)?{{2{RD2_M[15:0]}}}:(ordernum_M==`sb)?{{4{RD2_M[7:0]}}}:RD2_M;
	 assign m_data_byteen=byte_M;
	 assign m_inst_addr=pc_M;
	 wire [2:0]op_dmext;            
	 assign op_dmext=(ordernum_M==`lb)?2:
	                 (ordernum_M==`lh)?4:
						   1'b0;
	 dmext dmext(.A(resultofALU_M[1:0]),.Din(dataofDM_MIDDLE),.op(op_dmext),.Dout(dataofDM));
	 
	 wire [31:0]result_in_reg;
	 assign result_in_reg=(ordernum_M==`mfhi||ordernum_M==`mflo)?multresult_M:(dataWriteInRegFrom_M==1)?dataofDM:resultofALU_M;
	 wire [31:0]pc_W;
	 wire [4:0]writeReg_W;
	 //wire ifWriteInReg_W; 在grf模块上方引入
	 wire [6:0]ordernum_W;
	 wire [31:0]result_W;
	 wire [31:0]op_W;
	 
	 W W(.clk(clk),.reset(reset),.en(en_W),.pc(pc_M),.pc_W(pc_W),.writeReg(writeReg_M),.writeReg_W(writeReg_W),
	  .ifWriteInReg(ifWriteInReg_M),.ifWriteInReg_W(ifWriteInReg_W),
	  .ordernum(ordernum_M),.ordernum_W(ordernum_W),
	  .result(result_in_reg),.result_W(result_W),
	  .op(op_M),.op_W(op_W)
	  );
	  assign A3=writeReg_W;
	  assign WD=result_W;
	  assign nextpc=(ordernum==`jal)?{pc_D[31:28],op_D[25:0],2'b00}:(ordernum==`jr)?RD1:((ordernum==`beq&&RD1==RD2)||(ordernum==`bne&&RD1!=RD2))?(pc_D+4+{immediate[29:0],2'b00}):(pc+4);
	  
	  //阻塞
	  assign en_pc=((ordernum==`beq||ordernum==`jr||ordernum==`bne)&&ifWriteInReg_E==1&&(writeReg_E==rs||writeReg_E==rt))?1'b0:
	               ((ordernum_E==`lw||ordernum_E==`lb||ordernum_E==`lh)&&((writeReg_E==rs&&(ordernum!=`jal))||(writeReg_E==rt&&(ordernum==`add||
						                                                                                                             ordernum==`sub||
																																										 ordernum==`sw||
																																										 ordernum==`sb||
																																										 ordernum==`sh||
																																										 ordernum==`beq||
																																										 ordernum==`bne||
																																										 ordernum==`_and||
																																										 ordernum==`_or||
																																										 ordernum==`slt||
																																										 ordernum==`sltu||
																																										 ordernum==`mult||
																																										 ordernum==`multu||
																																										 ordernum==`div||
																																										 ordernum==`divu))))?1'b0:
						((ordernum==`beq||ordernum==`jr||ordernum==`bne)&&(ordernum_M==`lw||ordernum_M==`lb||ordernum_M==`lh)&&(writeReg_M==rs||writeReg_M==rt))?1'b0:
						((ordernum==`mult||ordernum==`multu||ordernum==`div||ordernum==`divu||ordernum==`mfhi||ordernum==`mflo||ordernum==`mthi||ordernum==`mtlo)&&(busy==1||start==1))?1'b0:
						 1'b1;
	  assign en_D= ((ordernum==`beq||ordernum==`jr||ordernum==`bne)&&ifWriteInReg_E==1&&(writeReg_E==rs||writeReg_E==rt))?1'b0:
	               ((ordernum_E==`lw||ordernum_E==`lb||ordernum_E==`lh)&&((writeReg_E==rs&&(ordernum!=`jal))||(writeReg_E==rt&&(ordernum==`add||
						                                                                                                             ordernum==`sub||
																																										 ordernum==`sw||
																																										 ordernum==`sb||
																																										 ordernum==`sh||
																																										 ordernum==`beq||
																																										 ordernum==`bne||
																																										 ordernum==`_and||
																																										 ordernum==`_or||
																																										 ordernum==`slt||
																																										 ordernum==`sltu||
																																										 ordernum==`mult||
																																										 ordernum==`multu||
																																										 ordernum==`div||
																																										 ordernum==`divu))))?1'b0:
						((ordernum==`beq||ordernum==`jr||ordernum==`bne)&&(ordernum_M==`lw||ordernum_M==`lb||ordernum_M==`lh)&&(writeReg_M==rs||writeReg_M==rt))?1'b0:
						((ordernum==`mult||ordernum==`multu||ordernum==`div||ordernum==`divu||ordernum==`mfhi||ordernum==`mflo||ordernum==`mthi||ordernum==`mtlo)&&(busy==1||start==1))?1'b0:
						 1'b1;
	assign reset_E=((ordernum==`beq||ordernum==`jr||ordernum==`bne)&&ifWriteInReg_E==1&&(writeReg_E==rs||writeReg_E==rt))?1'b1:
	               ((ordernum_E==`lw||ordernum_E==`lb||ordernum_E==`lh)&&((writeReg_E==rs&&(ordernum!=`jal))||(writeReg_E==rt&&(ordernum==`add||
						                                                                                                             ordernum==`sub||
																																										 ordernum==`sw||
																																										 ordernum==`sb||
																																										 ordernum==`sh||
																																										 ordernum==`beq||
																																										 ordernum==`bne||
																																										 ordernum==`_and||
																																										 ordernum==`_or||
																																										 ordernum==`slt||
																																										 ordernum==`sltu||
																																										 ordernum==`mult||
																																										 ordernum==`multu||
																																										 ordernum==`div||
																																										 ordernum==`divu))))?1'b1:
						((ordernum==`beq||ordernum==`jr||ordernum==`bne)&&(ordernum_M==`lw||ordernum_M==`lb||ordernum_M==`lh)&&(writeReg_M==rs||writeReg_M==rt))?1'b1:
						((ordernum==`mult||ordernum==`multu||ordernum==`div||ordernum==`divu||ordernum==`mfhi||ordernum==`mflo||ordernum==`mthi||ordernum==`mtlo)&&(busy==1||start==1))?1'b1:
						 1'b0;
	  assign en_E=1;
	  assign en_M=1;
	  assign en_W=1;
	  //阻塞
	  
	  //转发
	  wire RD1MtoD;
	  wire RD1WtoD;
	  wire RD2MtoD;
	  wire RD2WtoD;
     assign RD1MtoD=((ordernum==`beq||ordernum==`jr||ordernum==`bne)&&ifWriteInReg_M==1&&writeReg_M==rs&&ordernum_M!=`lw&&ordernum_M!=`lb&&ordernum_M!=`lh&&writeReg_M!=0)?1'b1:1'b0;
	  assign RD2MtoD=((ordernum==`beq||ordernum==`jr||ordernum==`bne)&&ifWriteInReg_M==1&&writeReg_M==rt&&ordernum_M!=`lw&&ordernum_M!=`lb&&ordernum_M!=`lh&&writeReg_M!=0)?1'b1:1'b0;
	  assign RD1WtoD=(ifWriteInReg_W==1&&writeReg_W==rs&&writeReg_W!=0)?1'b1:1'b0;
	  assign RD2WtoD=(ifWriteInReg_W==1&&writeReg_W==rt&&writeReg_W!=0)?1'b1:1'b0;
	  
	  assign RD1=(RD1MtoD==1&&ordernum_M!=`mfhi&&ordernum_M!=`mflo)?resultofALU_M:
	             (RD1MtoD==1&&(ordernum_M==`mfhi||ordernum_M==`mflo))?multresult_M:
	             (RD1WtoD==1)?result_W:
					 RD1_D;
	  assign RD2=(RD2MtoD==1&&ordernum_M!=`mfhi&&ordernum_M!=`mflo)?resultofALU_M:
	             (RD2MtoD==1&&(ordernum_M==`mfhi||ordernum_M==`mflo))?multresult_M:
	             (RD2WtoD==1)?result_W:
					 RD2_D;
					 
	  wire RD1MtoE;
	  wire RD1WtoE;
	  wire RD2MtoE;
	  wire RD2WtoE;
	  
	  assign RD1MtoE=(ifWriteInReg_M==1&&writeReg_M==rs_E&&ordernum_M!=`lw&&writeReg_M!=0)?1'b1:1'b0;//M中指令写入且写入E中rs寄存器，且M不为lw
	  assign RD2MtoE=((ordernum_E==`add||
	                   ordernum_E==`sub||
							 ordernum_E==`sw||
							 ordernum_E==`sb||
							 ordernum_E==`sh||
							 ordernum_E==`_and||
							 ordernum_E==`_or||
							 ordernum_E==`slt||
							 ordernum_E==`sltu||
							 ordernum_E==`mult||
							 ordernum_E==`multu||
							 ordernum_E==`div||
							 ordernum_E==`divu)&&ifWriteInReg_M==1&&writeReg_M==rt_E&&ordernum_M!=`lw&&writeReg_M!=0)?1'b1:1'b0;//M中指令写入且写入E中rt寄存器（rt寄存器值被使用），且M不为lw
	  assign RD1WtoE=(ifWriteInReg_W==1&&writeReg_W==rs_E&&writeReg_W!=0)?1'b1:1'b0;
	  assign RD2WtoE=((ordernum_E==`add||
	                   ordernum_E==`sub||
							 ordernum_E==`sw||
							 ordernum_E==`sb||
							 ordernum_E==`sh||
							 ordernum_E==`_and||
							 ordernum_E==`_or||
							 ordernum_E==`slt||
							 ordernum_E==`sltu||
							 ordernum_E==`mult||
							 ordernum_E==`multu||
							 ordernum_E==`div||
							 ordernum_E==`divu)&&ifWriteInReg_W==1&&writeReg_W==rt_E&&writeReg_W!=0)?1'b1:1'b0;
	  assign RD1_E=(RD1MtoE==1&&ordernum_M!=`mfhi&&ordernum_M!=`mflo)?resultofALU_M:
	               (RD1MtoE==1&&(ordernum_M==`mfhi||ordernum_M==`mflo))?multresult_M:
	               (RD1WtoE==1)?result_W:
			          RD1_E_MIDDLE;
	  assign data2_E=(RD2MtoE==1&&ordernum_E!=`sw&&ordernum_E!=`sb&&ordernum_E!=`sh&&ordernum_M!=`mfhi&&ordernum_M!=`mflo)?resultofALU_M:
	                 (RD2MtoE==1&&ordernum_E!=`sw&&ordernum_E!=`sb&&ordernum_E!=`sh&&(ordernum_M==`mfhi||ordernum_M==`mflo))?multresult_M:
	                 (RD2WtoE==1&&ordernum_E!=`sw&&ordernum_E!=`sb&&ordernum_E!=`sh)?result_W://此处为对用了rt数据，但是不是在alu中使用的特判（sw）,等价为非“data2是扩展后的立即数时，但该指令之后会使用rt值（该判断在是否转发时判断，确认转发的均使用rt值）”
					      data2_E_MIDDLE;
	  assign RD2_E=(RD2MtoE==1&&ordernum_M!=`mfhi&&ordernum_M!=`mflo)?resultofALU_M:
	               (RD2MtoE==1&&(ordernum_M==`mfhi||ordernum_M==`mflo))?multresult_M:
	               (RD2WtoE==1)?result_W:
				   	 RD2_E_MIDDLE;
	  //转发
	  
endmodule


