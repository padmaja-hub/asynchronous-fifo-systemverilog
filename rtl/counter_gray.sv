module counter_gray #(
    parameter int WIDTH = 4
) (
    input  logic             clk,
    input  logic             reset,
    output logic [WIDTH-1:0] binary_count,
    output logic [WIDTH-1:0] gray_count
);
    always_ff @(posedge clk) begin
        if (reset)
            binary_count <= '0;
        else
            binary_count <= binary_count + 1'b1;
    end

    always_comb gray_count = binary_count ^ (binary_count >> 1);
endmodule
