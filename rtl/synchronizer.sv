module synchronizer #(
    parameter int WIDTH = 5
) (
    input  logic             clk,
    input  logic             reset,
    input  logic [WIDTH-1:0] async_signal,
    output logic [WIDTH-1:0] sync_signal
);
    (* ASYNC_REG = "TRUE" *) logic [WIDTH-1:0] sync_ff1;
    (* ASYNC_REG = "TRUE" *) logic [WIDTH-1:0] sync_ff2;

    always_ff @(posedge clk) begin
        if (reset) begin
            sync_ff1 <= '0;
            sync_ff2 <= '0;
        end else begin
            sync_ff1 <= async_signal;
            sync_ff2 <= sync_ff1;
        end
    end

    assign sync_signal = sync_ff2;
endmodule
