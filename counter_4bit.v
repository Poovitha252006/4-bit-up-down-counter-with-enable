// 4-bit Up/Down Counter with Enable
// Based on the supplied CircuitVerse schematic: Clock, Enable, Up/Down, Q[3:0].
// up_down = 1: count up; up_down = 0: count down.
// No reset input is shown in the supplied schematic.

module counter_4bit (
    input  wire       clock,
    input  wire       enable,
    input  wire       up_down,
    output reg  [3:0] Q
);

    // Simulation/FPGA power-up initialization to make the starting state defined.
    // Remove this initial block if targeting hardware that requires an external
    // reset or does not support register initialization.
    initial Q = 4'b0000;

    always @(posedge clock) begin
        if (enable) begin
            if (up_down)
                Q <= Q + 1'b1;
            else
                Q <= Q - 1'b1;
        end
        // enable=0: hold current state
    end

endmodule
