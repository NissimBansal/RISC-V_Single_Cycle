module d_mem #( parameter DMEM_SIZE = 32) 
              ( input [31:0] addr_dmem, DataB,
                input clk, MemRW, MASTER_RESET,
                input [2:0] RWCntrl,
                output reg [31:0] DataRead)
;

reg [31:0] Data_mem [DMEM_SIZE-1:0]; // array of DMEM_SIZE registers, each 32 bits/4 bytes wth each byte having a unique address
reg [29:0] word_addr;

always @ (*) begin
    if (MASTER_RESET) begin 
    Data_mem[2] = 32'hDEAD_BEEF; // uses little endian
    Data_mem[5] = 32'h0000_0000;
    Data_mem[6] = 32'hFFFF_FFFF;
    Data_mem[8] = 32'hCAFE_CAFE;
    Data_mem[12] = 32'h0800_0000;
    Data_mem[21] = 32'h2000_7201;
    Data_mem[29] = 32'h53FB_AC02;
    end
end

always @ (*) begin // load doesn't require clock
    if (!MemRW) begin // if we have to load data from d_mem
        word_addr = addr_dmem [31:2]; 
        case (RWCntrl) 
        3'b000 : case (addr_dmem[1:0]) // lb
                    2'b00 : DataRead = {{24{Data_mem[word_addr][7]}},Data_mem[word_addr][7:0]};
                    2'b01 : DataRead = {{24{Data_mem[word_addr][15]}},Data_mem[word_addr][15:8]};
                    2'b10 : DataRead = {{24{Data_mem[word_addr][23]}},Data_mem[word_addr][23:16]};
                    2'b11 : DataRead = {{24{Data_mem[word_addr][31]}},Data_mem[word_addr][31:24]};
                endcase
        3'b001 : case (addr_dmem[1:0]) // lh
                    2'b00 : DataRead = {{16{Data_mem[word_addr][15]}},Data_mem[word_addr][15:0]};
                    2'b10 : DataRead = {{16{Data_mem[word_addr][31]}},Data_mem[word_addr][31:16]};
                endcase
        3'b010 : DataRead <= Data_mem[word_addr]; // lw
        3'b100 : case (addr_dmem[1:0]) // lbu
                    2'b00 : DataRead = {{24'b0},Data_mem[word_addr][7:0]};
                    2'b01 : DataRead = {{24'b0},Data_mem[word_addr][15:8]};
                    2'b10 : DataRead = {{24'b0},Data_mem[word_addr][23:16]};
                    2'b11 : DataRead = {{24'b0},Data_mem[word_addr][31:24]};
                endcase
        3'b101 : case (addr_dmem[1:0]) // lhu
                    2'b00 : DataRead = {{16'b0},Data_mem[word_addr][15:0]};
                    2'b10 : DataRead = {{16'b0},Data_mem[word_addr][31:16]};
                endcase
        default : DataRead <= Data_mem[word_addr];
        endcase
    end
end

always @ (posedge clk) begin // store requires clock pulse
    if (MemRW) begin // if we have to store data into d_mem
        word_addr = addr_dmem [31:2];
        case (RWCntrl) 
        3'b000 : case (addr_dmem[1:0]) // sb
                    2'b00 : Data_mem[word_addr][7:0] <= DataB[7:0];
                    2'b01 : Data_mem[word_addr][15:8] <= DataB[7:0];
                    2'b10 : Data_mem[word_addr][23:16] <= DataB[7:0];
                    2'b11 : Data_mem[word_addr][31:24] <= DataB[7:0];
                endcase
        3'b001 : case (addr_dmem[1:0]) // sh
                    2'b00 : Data_mem[word_addr][15:0] <= DataB[15:0];
                    2'b10 : Data_mem[word_addr][31:16] <= DataB[15:0];
                endcase
        3'b010 : Data_mem[word_addr] <= DataB; // sw
        default : Data_mem[word_addr] <= DataB;
        endcase
    end
end

endmodule