# 4-bit ALU

A 4-bit combinational ALU written in Verilog. It takes two 4-bit inputs and
a 3-bit select signal, and performs one of 8 operations.

## Ports
| Port | Direction | Description |
|---|---|---|
| a[3:0] | input | first operand |
| b[3:0] | input | second operand |
| sel[2:0] | input | selects the operation |
| out[3:0] | output | 4-bit result |

## Operations
| sel | Operation |
|---|---|
| 000 | a + b |
| 001 | a - b |
| 010 | a AND b |
| 011 | a OR b |
| 100 | a XOR b |
| 101 | NOT a |
| 110 | a shifted left by 1 |
| 111 | a shifted right by 1 |

## How it works
The design is combinational, so there is no clock and the output updates as
soon as the inputs change. A `case` statement on `sel` chooses which
operation's result goes to `out`, like an 8-to-1 multiplexer.

## Testbench
`tb_alu_4_bit.v` runs all 8 operations on a = 0101, b = 1001, then tests two
edge cases: 1111 + 0001 (overflow wraps to 0000) and 0000 - 0111 (underflow
wraps to 1001). Results are also printed with $monitor.

## Simulation
Simulated with Icarus Verilog on EDA Playground.

## Waveform
![waveform](waveform.png)

## What I learnt
- Building a combinational circuit with `always @(*)` and a `case` statement,
  where the select signal works like a multiplexer.
- Writing a testbench where each input change is followed by a delay (#10),
  so every value is held long enough to appear in the waveform.