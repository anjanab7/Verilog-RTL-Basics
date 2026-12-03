## Synchronous LIFO

## Description
A parameterized synchronous LIFO (Last-In First-Out) implemented using Verilog HDL.
The design supports synchronous push and pop operations with stack pointer management and status flag generation.

## Features
- Parameterized data width and LIFO depth
- Stack pointer management
- Full and empty flag generation
- Synchronous push and pop operations
- Simultaneous push and pop handling

## Parameters
- M : Data width in bytes (total data width = M × 8 bits)
- N : LIFO depth

## Input Signals
- clk : Clock signal
- rst_n : Active-low reset
- push : Push enable
- wr_data : Input data
- pop : Pop enable

## Output Signals
- full : Indicates LIFO is full
- empty : Indicates LIFO is empty
- rd_data : Output data

## RTL Concepts
- Memory arrays
- Stack pointer
- Occupancy counter
- Sequential logic
- Parameterized RTL design

## Files
- syn_lifo.v : LIFO RTL implementation
- syn_lifo_tb.v : LIFO testbench

## Simulation
Simulated using Verilog HDL on EDA Playground.
