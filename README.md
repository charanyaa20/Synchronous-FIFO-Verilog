# Synchronous FIFO Design using Verilog HDL

## Project Overview
This project implements a 4-entry, 8-bit synchronous FIFO (First-In First-Out) using Verilog HDL.

A FIFO stores data in the order it is received. The first data written is the first data read.

## Design Specifications
- FIFO Depth: 4 entries
- Data Width: 8 bits
- Read Pointer: 2 bits
- Write Pointer: 2 bits
- Occupancy Counter: 3 bits
- Status Flags: Full and Empty

## Features
- Synchronous read and write operations
- Read and write pointer management
- Full and empty flag detection
- Asynchronous-independent data storage using clocked logic

## Tools Used
- Verilog HDL
- EDA Playground
- Icarus Verilog
- Yosys

## Simulation Results

The design was simulated using Icarus Verilog.

**Observed output:**

```text
Read data = 10
Read data = 20
Read data = 30
FULL = 0, EMPTY = 1
```

The simulation confirmed that the three written data values were read in the correct order and that the FIFO was empty after the read operations.

## RTL Synthesis
RTL synthesis was performed using Yosys to examine the synthesized hardware representation.

## Learning Outcomes
- Understanding FIFO architecture
- Working with read and write pointers
- Implementing full and empty status flags
- Writing Verilog testbenches
- Performing basic RTL simulation and synthesis
