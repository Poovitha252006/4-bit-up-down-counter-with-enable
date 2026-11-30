`timescale 1ns/1ps

module counter_4bit_tb;
    reg clock;
    reg enable;
    reg up_down;
    wire [3:0] Q;

    counter_4bit DUT (
        .clock(clock),
        .enable(enable),
        .up_down(up_down),
        .Q(Q)
    );

    // 10 ns clock period
    initial begin
        clock = 1'b0;
        forever #5 clock = ~clock;
    end

    initial begin
        $dumpfile("counter_waveform.vcd");
        $dumpvars(0, counter_4bit_tb);

        enable  = 1'b0;
        up_down = 1'b1;

        // Up-count through rollover: 0 ... 15 ... 0
        #12;
        enable = 1'b1;
        repeat (18) @(negedge clock);

        // Disable: output must hold
        enable = 1'b0;
        repeat (3) @(negedge clock);

        // Down-count through underflow: 0 ... 15
        enable  = 1'b1;
        up_down = 1'b0;
        repeat (18) @(negedge clock);

        // Disable and finish
        enable = 1'b0;
        repeat (3) @(negedge clock);
        #1;
        $finish;
    end

    initial begin
        $monitor("t=%0t clock=%b enable=%b up_down=%b Q=%b",
                 $time, clock, enable, up_down, Q);
    end
endmodule
