# 4-bit Ripple Carry Adder using Verilog

## Overview
This project implements a 4-bit Ripple Carry Adder using Verilog HDL and structural modeling.

The design uses four 1-bit Full Adders connected in series to perform binary addition of two 4-bit numbers, including an external carry input (`cin`).

## Features
- 4-bit binary addition
- Structural modeling using Full Adder modules
- Carry propagation between stages
- External carry input (`cin`)
- 5-bit output consisting of carry-out and sum

## Design Architecture

The Ripple Carry Adder consists of four Full Adders:

- FA0 generates carry `c1`.
- FA1 receives `c1` and generates `c2`.
- FA2 receives `c2` and generates `c3`.
- FA3 receives `c3` and generates the final carry-out (`cout`).

## Module Interface

| Signal | Direction | Width | Description |
|---|---|---|---|
| a | Input | 4-bit | First operand |
| b | Input | 4-bit | Second operand |
| cin | Input | 1-bit | Carry input |
| sum | Output | 4-bit | Sum result |
| cout | Output | 1-bit | Final carry output |

## Simulation and Verification

The design was verified using a Verilog testbench.

**Simulation Tool:** EDA Playground  
**Simulator:** Icarus Verilog  
**Waveform Viewer:** EPWave

### Test Cases

| A | B | Cin | Expected Result |
|---|---|---|---|
| 0000 | 0000 | 0 | 00000 |
| 0101 | 0011 | 0 | 01000 |
| 1111 | 0001 | 0 | 10000 |
| 1010 | 0101 | 0 | 01111 |
| 1111 | 1111 | 0 | 11110 |
| 0011 | 0010 | 1 | 00110 |
| 1111 | 0000 | 1 | 10000 |

**Result:** All 7 test cases produced the expected outputs.
## waveform
<img width="1870" height="425" alt="image" src="https://github.com/user-attachments/assets/b60dab93-c8e7-4674-ab22-34e1774b3b80" />


## How to Run

1. Open [EDA Playground](https://www.edaplayground.com/).
2. Select Verilog as the language.
3. Select Icarus Verilog as the simulator.
4. Place the RTL design in the Design pane.
5. Place the testbench in the Testbench pane.
6. Enable Open EPWave after run.
7. Click Run to simulate the design.

## Concepts Learned
- Verilog HDL
- Structural Modeling
- Full Adder Design
- Module Instantiation
- Carry Propagation
- Ripple Carry Architecture
- Testbench Development
- RTL Simulation and Waveform Analysis

