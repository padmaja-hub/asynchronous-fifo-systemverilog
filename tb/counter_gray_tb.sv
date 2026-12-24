timescale 1ns / 1ps
module counter_gray_tb;
    logic clk, reset;
    logic [3:0] binary_count, gray_count;

    counter_gray #(.WIDTH(4)) dut (
        .clk(clk), .reset(reset),
        .binary_count(binary_count), .gray_count(gray_count)
    );

    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    initial begin
        reset = 1'b1;
        #20;
        reset = 1'b0;
        #200;
        $finish;
    end
endmodule
