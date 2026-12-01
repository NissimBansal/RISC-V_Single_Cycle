module prog_cntr_tb ();

reg [31:0] instr_addr_ALU;
reg clk, PCSel, MASTER_RESET;
wire [31:0] instr_addr;
integer i;

prog_cntr u8 (.instr_addr_ALU(instr_addr_ALU), .clk(clk), .MASTER_RESET(MASTER_RESET), .PCSel(PCSel), .instr_addr(instr_addr));

always #5 clk = ~clk;

initial begin
    {clk, PCSel, instr_addr_ALU, MASTER_RESET} = 35'b1; 
    #2 MASTER_RESET = 1'b0;
    
    $monitor("time=%0t PCSel=%b instr_addr_ALU=0x%h instr_addr=0x%h", $time, PCSel, instr_addr_ALU, instr_addr);

    #5; instr_addr_ALU = 32'h007302B3;
    #10; PCSel = 1'b1;
    #10; PCSel = 1'b0;
    #2; instr_addr_ALU = 32'h00A4C433;
    #10; PCSel = 1'b1;
    #10; PCSel = 1'b0;

    #10 $finish;
end

initial begin
    $dumpfile ("prog_cntr.vcd");
    $dumpvars (0,prog_cntr_tb);
end

endmodule