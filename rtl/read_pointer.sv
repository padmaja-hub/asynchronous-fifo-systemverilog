module read_pointer #(
    parameter int ADDR_WIDTH = 4
) (
    input  logic                 rd_clk,
    input  logic                 rd_reset,
    input  logic                 rd_en,
    input  logic [ADDR_WIDTH:0]  wr_gray_sync,
    output logic [ADDR_WIDTH:0]  rd_bin,
    output logic [ADDR_WIDTH:0]  rd_gray,
    output logic                 fifo_empty
);
    logic [ADDR_WIDTH:0] rd_bin_next, rd_gray_next;
    logic fifo_empty_next;

    always_comb begin
        rd_bin_next = rd_bin;
        if (rd_en && !fifo_empty)
            rd_bin_next = rd_bin + 1'b1;
        rd_gray_next = rd_bin_next ^ (rd_bin_next >> 1);
    end

    always_comb begin
        fifo_empty_next = (rd_gray_next == wr_gray_sync);
    end

    always_ff @(posedge rd_clk) begin
        if (rd_reset) begin
            rd_bin     <= '0;
            rd_gray    <= '0;
            fifo_empty <= 1'b1;
        end else begin
            rd_bin     <= rd_bin_next;
            rd_gray    <= rd_gray_next;
            fifo_empty <= fifo_empty_next;
        end
    end
endmodule
