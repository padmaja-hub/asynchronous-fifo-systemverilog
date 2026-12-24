timescale 1ns / 1ps
module synchronizer_tb;
    logic clk, reset;
    logic [3:0] async_signal, sync_signal;

    synchronizer #(.WIDTH(4)) dut (
        .clk(clk), .reset(reset),
        .async_signal(async_signal), .sync_signal(sync_signal)
    );

    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    initial begin
        reset = 1'b1;
        async_signal = 4'b0000;
        #20;
        reset = 1'b0;
        #12 async_signal = 4'b0001;
        #30 async_signal = 4'b0011;
        #30 async_signal = 4'b0110;
        #30 async_signal = 4'b0100;
        #30;
        $finish;
    end
endmodule
