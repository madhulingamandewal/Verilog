# 8×8 SRAM Design Using Verilog HDL

## Project Overview
This project implements an **8×8 Static Random Access Memory (SRAM)** using Verilog HDL. The design supports Read, Write, and Reset operations and is simulated using EDA Playground with EPWave waveform analysis.

## Memory Specifications

| Parameter | Description |
|---|---|
| Memory Type | SRAM (Static RAM) |
| Memory Organization | 8 × 8 |
| Total Capacity | 64 Bits |
| Address Width | 3 Bits |
| Data Width | 8 Bits |
| Clock | Positive Edge Triggered |
| Reset | Synchronous, Active High |
| Read Operation | Synchronous |
| Write Operation | Synchronous |

## Features
- 8 memory locations, each storing 8 bits.
- Synchronous Read operation.
- Synchronous Write operation.
- Active-high Reset operation.
- Clock-based memory access.
- Verilog testbench for functional verification.

## Control Signals

| Signal | Function |
|---|---|
| `clk` | Clock input |
| `rst` | Reset signal |
| `we` | Write Enable |
| `re` | Read Enable |
| `addr` | Memory address |
| `data_in` | Input data |
| `data_out` | Output data |

## Memory Operations

**1. Reset Operation:** When `rst = 1`, all memory locations and output data are cleared to zero.

**2. Write Operation:** When `we = 1`, input data is stored at the selected memory address on the rising edge of the clock.

**3. Read Operation:** When `we = 0` and `re = 1`, data is read from the selected memory address on the rising edge of the clock.

## Simulation Results

The design is simulated using EDA Playground and the output waveforms are verified using EPWave.

![8x8 SRAM Simulation Waveform](sram.png)

*Figure: EPWave simulation waveform of 8×8 SRAM showing Read, Write and Reset operations.*

## Tools Used
- Verilog HDL
- EDA Playground
- Icarus Verilog Simulator
- EPWave

## Conclusion
The project successfully demonstrates the design and simulation of an 8×8 SRAM using Verilog HDL. The implementation verifies synchronous Read, Write, and Reset operations through simulation waveforms.
