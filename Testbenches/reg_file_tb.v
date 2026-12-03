module reg_file_tb ();

reg [31:0] instr;
wire [31:0] ALU_output;
wire [31:0] DataA, DataB;
reg [3:0] ALUSel;
reg clk, MASTER_RESET, RegWEn;

always #5 clk = ~clk;

reg_file u9 (.instr(instr), .clk(clk), .RegWEn(RegWEn), .MASTER_RESET(MASTER_RESET), .DataD(ALU_output), .DataA(DataA), .DataB(DataB));
ALU u0 (.OperandA(DataA), .OperandB(DataB), .ALUSel(ALUSel), .ALU_output(ALU_output));

initial begin

    {clk, instr, ALUSel, RegWEn, MASTER_RESET} = 39'b1;
    $monitor("time = %0t instr=0x%h DataA=0x%h DataB=0x%h DataD=0x%h", $time, instr, DataA, DataB, ALU_output);
    #10; MASTER_RESET = 1'b0; RegWEn = 1'b1;

    #10; instr = 32'h007302B3; ALUSel = 4'b0000; 
    #10; instr = 32'h00548433; ALUSel = 4'b0000;
    #10; instr = 32'h00E464B3; ALUSel = 4'b0110;

    #10; $finish;
end

initial begin
    $dumpfile ("reg_file.vcd");
    $dumpvars (0,reg_file_tb);
end
    
endmodule