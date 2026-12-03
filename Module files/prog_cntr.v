module prog_cntr (input [31:0] instr_addr_ALU,
                  input PCSel, clk, MASTER_RESET,
                  output reg [31:0] instr_addr)
;

always @ (*) begin
    if (MASTER_RESET) instr_addr <= 32'b0;
end
always @ (posedge clk) begin
    if (PCSel) instr_addr <= instr_addr_ALU; // send address from ALU
    else instr_addr <= instr_addr + 4; // goes to the next instruction in i_mem
end

endmodule