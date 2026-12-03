module top_module (input MASTER_RESET, clk);

wire [31:0] OperandA, OperandB, ALU_output, DataA, DataB, instr_addr, DataD, immediate, instr, addr_dmem, DataRead, instr_addr_ALU;
wire [3:0] ALUSel;
wire [1:0] WBSel;
wire [2:0] RWCntrl;
wire ASel, BSel, BrUn, BrEq, BrLT, MemRW, RegWEn, PCSel;

assign addr_dmem = ALU_output;
assign instr_addr_ALU = ALU_output;

ALU u0 (.OperandA(OperandA), .OperandB(OperandB), .ALUSel(ALUSel), .ALU_output(ALU_output));

ASel_Mux u1 (.DataA(DataA), .instr_addr(instr_addr), .ASel(ASel), .OperandA(OperandA));

brnch_comp u2 (.DataA(DataA), .DataB(DataB), .BrUn(BrUn), .BrEq(BrEq), .BrLT(BrLT));

BSel_Mux u3 (.DataB(DataB), .immediate(immediate), .BSel(BSel), .OperandB(OperandB));

cntrl_unit u4 (.BrLT(BrLT), .BrEq(BrEq), .instr(instr), .ASel(ASel), .BSel(BSel), .MemRW(MemRW), .RegWEn(RegWEn), .BrUn(BrUn), .WBSel(WBSel), .RWCntrl(RWCntrl), .PCSel(PCSel), .ALUSel(ALUSel));

d_mem #(.DMEM_SIZE(32)) u5 (.addr_dmem(addr_dmem), .DataB(DataB), .clk(clk), .MemRW(MemRW), .MASTER_RESET(MASTER_RESET), .RWCntrl(RWCntrl), .DataRead(DataRead));

i_mem #(.IMEM_SIZE(16)) u6 (.MASTER_RESET(MASTER_RESET), .instr_addr(instr_addr), .instr(instr)); // works perfectly in simulation

imm_gen u7 (.instr(instr), .immediate(immediate));

prog_cntr u8 (.instr_addr_ALU(instr_addr_ALU), .clk(clk), .MASTER_RESET(MASTER_RESET), .PCSel(PCSel), .instr_addr(instr_addr));

reg_file u9 (.instr(instr), .clk(clk), .RegWEn(RegWEn), .MASTER_RESET(MASTER_RESET), .DataD(DataD), .DataA(DataA), .DataB(DataB));

WBSelMux u10 (.ALU_output(ALU_output), .DataRead(DataRead), .instr_addr(instr_addr), .WBSel(WBSel), .DataD(DataD)); // works perfectly in simulation

endmodule