# 4-Bit Up and Down Counter with Enable

Mini project files for the 4-bit Up/Down Counter with Enable.

## Files
- `schematic.png` — supplied CircuitVerse schematic screenshot
- `counter_4bit.v` — Verilog design
- `counter_4bit_tb.v` — testbench
- `counter_waveform.vcd` — generated waveform data (VCD)
- `waveform.png` — waveform preview

## Inputs / outputs
- `clock`: common clock; state updates on rising edge
- `enable`: 1 enables counting, 0 holds the count
- `up_down`: 1 counts upward, 0 counts downward
- `Q[3:0]`: 4-bit output

Up count: `0000 → 0001 → ... → 1111 → 0000`
Down count: `0000 → 1111 → ... → 0001 → 0000`

## Run on EDA Playground
1. Choose Verilog and an Icarus Verilog simulator.
2. Paste `counter_4bit.v` into the Design pane.
3. Paste `counter_4bit_tb.v` into the Testbench pane.
4. Enable EPWave and click Run.
5. In EPWave, use Get Signals to add `clock`, `enable`, `up_down`, and `Q`.

## Run locally (Icarus Verilog)
```bash
iverilog -g2012 -o sim counter_4bit.v counter_4bit_tb.v
vvp sim
gtkwave counter_waveform.vcd
```

## Important schematic note
The uploaded CircuitVerse diagram shows clock, enable and up/down controls, but no reset input. This implementation therefore does not add a reset. `Q` is initialized to zero for simulation/FPGA startup; remove the `initial` block or provide a reset if your target hardware requires it.
