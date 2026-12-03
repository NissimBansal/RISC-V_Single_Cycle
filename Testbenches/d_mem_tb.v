module d_mem_tb ();

reg [31:0] addr_dmem, DataB;
reg clk, MemRW, MASTER_RESET;
reg [2:0] RWCntrl;
wire [31:0] DataRead;

d_mem #(.DMEM_SIZE(32)) u5 (.addr_dmem(addr_dmem), .DataB(DataB), .clk(clk), .MemRW(MemRW), .MASTER_RESET(MASTER_RESET), .RWCntrl(RWCntrl), .DataRead(DataRead));

always #5 clk = ~clk;

initial begin
    {addr_dmem, DataB, clk, MemRW, RWCntrl, MASTER_RESET} = 37'b1;
    $monitor("time=%0t addr_dmem=0x%h DataB=0x%h MemRW=%b RWCntrl=%b DataRead=0x%h", $time, addr_dmem, DataB, MemRW, RWCntrl, DataRead);
    #10; MASTER_RESET = 1'b0;

    #10; MemRW = 1'b0;
    RWCntrl = 3'b010;
    addr_dmem = 32'h0000_0008;
    #10;
    RWCntrl = 3'b000;
    addr_dmem = 32'h0000_0021;
    #10;
    RWCntrl = 3'b101;
    addr_dmem = 32'h0000_0022;

    #10; MemRW = 1'b1;
    RWCntrl = 3'b010;
    addr_dmem = 32'h0000_0004;
    DataB = 32'haabb_ccdd;
    #10; 
    RWCntrl = 3'b000;
    addr_dmem = 32'h0000_0013;
    DataB = 32'h0044_0078;

    #10; MemRW = 1'b0;
    RWCntrl = 3'b010;
    addr_dmem = 32'h0000_0004;
    DataB = 32'h0;
    #10; 
    RWCntrl = 3'b010;
    addr_dmem = 32'h0000_0010;

    #10; $finish;

end

initial begin
    $dumpfile ("d_mem.vcd");
    $dumpvars (0,d_mem_tb);
end

endmodule