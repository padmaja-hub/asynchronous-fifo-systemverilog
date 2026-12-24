timescale 1ns / 1ps
module async_fifo_tb;
    localparam int DATA_WIDTH = 8;
    localparam int ADDR_WIDTH = 4;
    localparam int FIFO_DEPTH = 1 << ADDR_WIDTH;

    logic wr_clk, wr_reset, wr_en;
    logic [DATA_WIDTH-1:0] wr_data;
    logic fifo_full;
    logic rd_clk, rd_reset, rd_en;
    logic [DATA_WIDTH-1:0] rd_data;
    logic fifo_empty;
    integer i;
    integer errors;

    async_fifo #(.DATA_WIDTH(DATA_WIDTH), .ADDR_WIDTH(ADDR_WIDTH)) dut (
        .wr_clk(wr_clk), .wr_reset(wr_reset), .wr_en(wr_en),
        .wr_data(wr_data), .fifo_full(fifo_full),
        .rd_clk(rd_clk), .rd_reset(rd_reset), .rd_en(rd_en),
        .rd_data(rd_data), .fifo_empty(fifo_empty)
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
        errors = 0;
        wr_reset = 1'b1; rd_reset = 1'b1;
        wr_en = 1'b0; rd_en = 1'b0; wr_data = '0;

        $display("========================================");
        $display("       ASYNCHRONOUS FIFO TEST");
        $display("========================================");

        #30;
        wr_reset = 1'b0;
        rd_reset = 1'b0;
        #20;

        if (fifo_empty !== 1'b1) begin
            $display("ERROR: FIFO should be EMPTY after reset.");
            errors = errors + 1;
        end
        if (fifo_full !== 1'b0) begin
            $display("ERROR: FIFO should NOT be FULL after reset.");
            errors = errors + 1;
        end

        $display("Writing %0d values", FIFO_DEPTH);
        for (i = 1; i <= FIFO_DEPTH; i = i + 1) begin
            @(negedge wr_clk);
            wr_en = 1'b1;
            wr_data = i[DATA_WIDTH-1:0];
            @(posedge wr_clk);
            #1;
            $display("WRITE %0d: %h FULL=%b", i, wr_data, fifo_full);
        end

        @(negedge wr_clk);
        wr_en = 1'b0;
        wr_data = '0;
        #20;

        if (fifo_full !== 1'b1) begin
            $display("ERROR: FIFO should be FULL after 16 writes.");
            errors = errors + 1;
        end else $display("PASS: FIFO FULL asserted.");

        // An extra write request must not advance the FIFO.
        @(negedge wr_clk);
        wr_en = 1'b1;
        wr_data = 8'hAA;
        @(posedge wr_clk);
        #1;
        if (fifo_full !== 1'b1) begin
            $display("ERROR: FIFO did not remain FULL.");
            errors = errors + 1;
        end else $display("PASS: 17th write blocked.");
        @(negedge wr_clk);
        wr_en = 1'b0;

        // Allow the synchronized write pointer to reach the read domain.
        #50;
        $display("Reading %0d values", FIFO_DEPTH);
        for (i = 1; i <= FIFO_DEPTH; i = i + 1) begin
            @(negedge rd_clk);
            rd_en = 1'b1;
            @(posedge rd_clk);
            #1;
            $display("READ %0d: %h EMPTY=%b", i, rd_data, fifo_empty);
            if (rd_data !== i[DATA_WIDTH-1:0]) begin
                $display("ERROR: expected %h, received %h",
                         i[DATA_WIDTH-1:0], rd_data);
                errors = errors + 1;
            end
        end

        @(negedge rd_clk);
        rd_en = 1'b0;
        #30;

        if (fifo_empty !== 1'b1) begin
            $display("ERROR: FIFO should be EMPTY after 16 reads.");
            errors = errors + 1;
        end else $display("PASS: FIFO EMPTY asserted.");

        $display("----------------------------------------");
        if (errors == 0)
            $display("ALL DIRECTED TESTS PASSED");
        else
            $display("TEST FAILED: %0d error(s)", errors);
        $display("----------------------------------------");
        $finish;
    end
endmodule
