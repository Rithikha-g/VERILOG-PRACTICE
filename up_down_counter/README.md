# 4-bit Up/Down Counter

A synchronous 4-bit counter written in Verilog. It counts up or down on each
rising clock edge and can be paused or reset.

## Ports
| Port | Direction | Description |
|---|---|---|
| clk | input | clock, counting happens on the rising edge |
| rst | input | synchronous reset, sets count to 0 |
| en | input | enable, count holds its value when 0 |
| up_down | input | 1 = count up, 0 = count down |
| count[3:0] | output | 4-bit counter value |

## How it works
- On every rising clock edge, if rst is 1, count resets to 0.
- Otherwise, if en is 1, count goes up by 1 (up_down = 1) or down by 1 (up_down = 0).
- If en is 0, count keeps its value.
- The counter wraps around: 15 goes to 0 counting up, and 0 goes to 15 counting down.

## Testbench
The testbench (`testbench.v`) checks: reset, counting up with overflow,
counting down with underflow, enable hold, and reset in the middle of operation.

## Simulation
Simulated with Icarus Verilog on EDA Playground. To run it, compile both
`.v` files and view the dumped waveform (dump.vcd) in GTKWave or EPWave.

## Waveform
![waveform](waveform.png)

## What I learned
Sequential logic with `always @(posedge clk)`, non-blocking assignments,
synchronous reset, and writing a self-driving testbench.