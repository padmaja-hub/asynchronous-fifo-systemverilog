module write_pointer #(
    parameter int ADDR_WIDTH = 4
) (
    input  logic                 wr_clk,
    input  logic                 wr_reset,
    input  logic                 wr_en,
    input  logic [ADDR_WIDTH:0]  rd_gray_sync,
    output logic [ADDR_WIDTH:0]  wr_bin,
    output logic [ADDR_WIDTH:0]  wr_gray,
    output logic                 fifo_full
);
    logic [ADDR_WIDTH:0] wr_bin_next, wr_gray_next;
    logic fifo_full_next;

    always_comb begin
        wr_bin_next = wr_bin;
        if (wr_en && !fifo_full)
            wr_bin_next = wr_bin + 1'b1;
        wr_gray_next = wr_bin_next ^ (wr_bin_next >> 1);
    end

    always_comb begin
        fifo_full_next = (wr_gray_next == {
            ~rd_gray_sync[ADDR_WIDTH:ADDR_WIDTH-1],
             rd_gray_sync[ADDR_WIDTH-2:0]
        });
    end

    always_ff @(posedge wr_clk) begin
        if (wr_reset) begin
            wr_bin    <= '0;
            wr_gray   <= '0;
            fifo_full <= 1'b0;
        end else begin
            wr_bin    <= wr_bin_next;
            wr_gray   <= wr_gray_next;
            fifo_full <= fifo_full_next;
        end
    end

    initial begin
        assert (ADDR_WIDTH >= 2)
            else $error("ADDR_WIDTH must be at least 2");
    end
endmodule
