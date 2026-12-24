module async_fifo #(
    parameter int DATA_WIDTH = 8,
    parameter int ADDR_WIDTH = 4
) (
    input  logic                  wr_clk,
    input  logic                  wr_reset,
    input  logic                  wr_en,
    input  logic [DATA_WIDTH-1:0] wr_data,
    output logic                  fifo_full,

    input  logic                  rd_clk,
    input  logic                  rd_reset,
    input  logic                  rd_en,
    output logic [DATA_WIDTH-1:0] rd_data,
    output logic                  fifo_empty
);
    logic [ADDR_WIDTH:0] wr_bin, wr_gray;
    logic [ADDR_WIDTH:0] rd_bin, rd_gray;
    logic [ADDR_WIDTH:0] rd_gray_sync, wr_gray_sync;

    write_pointer #(.ADDR_WIDTH(ADDR_WIDTH)) write_pointer_inst (
        .wr_clk(wr_clk), .wr_reset(wr_reset), .wr_en(wr_en),
        .rd_gray_sync(rd_gray_sync), .wr_bin(wr_bin),
        .wr_gray(wr_gray), .fifo_full(fifo_full)
    );

    read_pointer #(.ADDR_WIDTH(ADDR_WIDTH)) read_pointer_inst (
        .rd_clk(rd_clk), .rd_reset(rd_reset), .rd_en(rd_en),
        .wr_gray_sync(wr_gray_sync), .rd_bin(rd_bin),
        .rd_gray(rd_gray), .fifo_empty(fifo_empty)
    );

    synchronizer #(.WIDTH(ADDR_WIDTH+1)) rd_to_wr_sync (
        .clk(wr_clk), .reset(wr_reset),
        .async_signal(rd_gray), .sync_signal(rd_gray_sync)
    );

    synchronizer #(.WIDTH(ADDR_WIDTH+1)) wr_to_rd_sync (
        .clk(rd_clk), .reset(rd_reset),
        .async_signal(wr_gray), .sync_signal(wr_gray_sync)
    );

    fifo_memory #(.DATA_WIDTH(DATA_WIDTH), .ADDR_WIDTH(ADDR_WIDTH)) fifo_memory_inst (
        .wr_clk(wr_clk), .rd_clk(rd_clk),
        .wr_en(wr_en && !fifo_full),
        .rd_en(rd_en && !fifo_empty),
        .wr_addr(wr_bin[ADDR_WIDTH-1:0]),
        .rd_addr(rd_bin[ADDR_WIDTH-1:0]),
        .wr_data(wr_data), .rd_data(rd_data)
    );
endmodule
