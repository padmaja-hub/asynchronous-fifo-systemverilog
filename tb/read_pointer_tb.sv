timescale 1ns / 1ps
module read_pointer_tb;
    logic rd_clk, rd_reset, rd_en;
    logic [4:0] wr_gray_sync, rd_bin, rd_gray;
    logic fifo_empty;

    read_pointer #(.ADDR_WIDTH(4)) dut (
        .rd_clk(rd_clk), .rd_reset(rd_reset), .rd_en(rd_en),
        .wr_gray_sync(wr_gray_sync), .rd_bin(rd_bin),
        .rd_gray(rd_gray), .fifo_empty(fifo_empty)
    );

    initial begin
        rd_clk = 1'b0;
        forever #7 rd_clk = ~rd_clk;
    end

    initial begin
        rd_reset = 1'b1;
        rd_en = 1'b0;
        wr_gray_sync = 5'b00000;
        #20;
        rd_reset = 1'b0;
        #10;
        // Model a synchronized write pointer at Gray code 00001.
        wr_gray_sync = 5'b00001;
        rd_en = 1'b1;
        #60;
        rd_en = 1'b0;
        #20;
        $finish;
    end
endmodule
