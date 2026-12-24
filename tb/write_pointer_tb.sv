timescale 1ns / 1ps
module write_pointer_tb;
    logic wr_clk, wr_reset, wr_en;
    logic [4:0] rd_gray_sync, wr_bin, wr_gray;
    logic fifo_full;

    write_pointer #(.ADDR_WIDTH(4)) dut (
        .wr_clk(wr_clk), .wr_reset(wr_reset), .wr_en(wr_en),
        .rd_gray_sync(rd_gray_sync), .wr_bin(wr_bin),
        .wr_gray(wr_gray), .fifo_full(fifo_full)
    );

    initial begin
        wr_clk = 1'b0;
        forever #5 wr_clk = ~wr_clk;
    end

    initial begin
        wr_reset = 1'b1;
        wr_en = 1'b0;
        rd_gray_sync = 5'b00000;
        #20;
        wr_reset = 1'b0;
        wr_en = 1'b1;
        #60;
        wr_en = 1'b0;
        #20;
        $finish;
    end
endmodule
