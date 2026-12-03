# Synchronous FIFO

## Description
A parameterized synchronous FIFO (First-In First-Out) implemented using Verilog HDL.

The design supports synchronous write and read operations with pointer management and status flag generation.

## Features
- Parameterized data width and FIFO depth
- Write pointer and read pointer management
- Full and empty flag generation
- Synchronous read and write operations
- Simultaneous read and write handling

## Parameters
- `M`: Data width in bytes (total data width = M × 8 bits)
- `N`: FIFO depth

## Input Signals
- `clk`: Clock signal
- `rst_n`: Active-low reset
- `wr_en`: Write enable
- `wr_data`: Input data
- `rd_en`: Read enable

## Output Signals
- `full`: Indicates FIFO is full
- `empty`: Indicates FIFO is empty
- `rd_data`: Output data

## RTL Concepts
- Memory arrays
- Read and write pointers
- Occupancy counter
- Sequential logic
- Parameterized RTL design

## Files
- `syn_fifo.v`: FIFO RTL implementation
- `syn_fifo_tb.v`: FIFO testbench

## Simulation
Simulated using Verilog HDL on Cadence Xcelium.
