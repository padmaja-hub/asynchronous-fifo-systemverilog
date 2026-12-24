timescale 1ns / 1ps
module fifo_status_tb;
    logic wr_clk, rd_clk;
    logic wr_reset, rd_reset;
    logic [4:0] wr_gray, rd_gray;
    logic fifo_full, fifo_empty;

    fifo_status #(.ADDR_WIDTH(4)) dut (
        .wr_clk(wr_clk), .wr_reset(wr_reset),
        .rd_clk(rd_clk), .rd_reset(rd_reset),
        .wr_gray(wr_gray), .rd_gray(rd_gray),
        .fifo_full(fifo_full), .fifo_empty(fifo_empty)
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
        wr_reset = 1'b1;
        rd_reset = 1'b1;
        wr_gray = 5'b00000;
        rd_gray = 5'b00000;
        #20;
        wr_reset = 1'b0;
        rd_reset = 1'b0;
        #20;
        wr_gray = 5'b00001;
        #30;
        rd_gray = 5'b00001;
        #30;
        $finish;
    end
endmodule
