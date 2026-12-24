timescale 1ns / 1ps
module fifo_memory_tb;
    logic wr_clk, rd_clk;
    logic wr_en, rd_en;
    logic [3:0] wr_addr, rd_addr;
    logic [7:0] wr_data, rd_data;

    fifo_memory #(.DATA_WIDTH(8), .ADDR_WIDTH(4)) dut (
        .wr_clk(wr_clk), .rd_clk(rd_clk),
        .wr_en(wr_en), .rd_en(rd_en),
        .wr_addr(wr_addr), .rd_addr(rd_addr),
        .wr_data(wr_data), .rd_data(rd_data)
    );

    initial begin
        wr_clk = 1'b0;
        forever #5 wr_clk = ~wr_clk;
    end

    initial begin
        rd_clk = 1'b0;
        forever #7 rd_clk = ~rd_clk;
    end

    initial begin
        wr_en = 1'b0; rd_en = 1'b0;
        wr_addr = 4'd0; rd_addr = 4'd0; wr_data = 8'h00;
        #10;
        wr_en = 1'b1; wr_addr = 4'd0; wr_data = 8'hA5;
        #10 wr_en = 1'b0;
        #10;
        wr_en = 1'b1; wr_addr = 4'd1; wr_data = 8'h3C;
        #10 wr_en = 1'b0;
        #10;
        rd_en = 1'b1; rd_addr = 4'd0;
        #14 rd_en = 1'b0;
        #10;
        rd_en = 1'b1; rd_addr = 4'd1;
        #14 rd_en = 1'b0;
        #20;
        $finish;
    end
endmodule
