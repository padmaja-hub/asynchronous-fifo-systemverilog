module fifo_status #(
    parameter int ADDR_WIDTH = 4
) (
    input  logic                wr_clk,
    input  logic                wr_reset,
    input  logic                rd_clk,
    input  logic                rd_reset,
    input  logic [ADDR_WIDTH:0] wr_gray,
    input  logic [ADDR_WIDTH:0] rd_gray,
    output logic                fifo_full,
    output logic                fifo_empty
);
    logic [ADDR_WIDTH:0] rd_gray_sync1, rd_gray_sync2;
    logic [ADDR_WIDTH:0] wr_gray_sync1, wr_gray_sync2;

    always_ff @(posedge wr_clk) begin
        if (wr_reset) begin
            rd_gray_sync1 <= '0;
            rd_gray_sync2 <= '0;
        end else begin
            rd_gray_sync1 <= rd_gray;
            rd_gray_sync2 <= rd_gray_sync1;
        end
    end

    always_ff @(posedge rd_clk) begin
        if (rd_reset) begin
            wr_gray_sync1 <= '0;
            wr_gray_sync2 <= '0;
        end else begin
            wr_gray_sync1 <= wr_gray;
            wr_gray_sync2 <= wr_gray_sync1;
        end
    end

    always_comb fifo_empty = (rd_gray == wr_gray_sync2);

    always_comb begin
        fifo_full = (wr_gray == {
            ~rd_gray_sync2[ADDR_WIDTH:ADDR_WIDTH-1],
             rd_gray_sync2[ADDR_WIDTH-2:0]
        });
    end

    initial begin
        assert (ADDR_WIDTH >= 2)
            else $error("ADDR_WIDTH must be at least 2");
    end
endmodule
