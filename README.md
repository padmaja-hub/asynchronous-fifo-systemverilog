# Asynchronous FIFO — SystemVerilog

A parameterized dual-clock FIFO design for transferring data safely between independent clock domains.

## Overview

The design addresses clock-domain crossing (CDC) between write and read logic operating on unrelated clocks. Gray-coded read and write pointers are synchronized across clock domains to support reliable full and empty status generation.

## Key Design Concepts

- Independent write and read clock domains
- Binary pointers for local address progression
- Gray-code pointer conversion for CDC synchronization
- Multi-stage pointer synchronizers
- Full and empty detection
- Reset and read/write control logic

## Verification Focus

The design is intended to be verified with independent write and read clocks. Important checks include:

- Write and read pointer progression
- Empty detection after reset
- Full detection at FIFO capacity
- Correct data ordering during readout
- Simultaneous read/write operation
- Reset behavior and clock-domain interaction

## Tools

- SystemVerilog
- Xilinx Vivado
- RTL simulation

## Repository Status

This repository currently contains project documentation. Add the synthesizable RTL source, self-checking testbench, simulation scripts, and waveform screenshots before treating this repository as a complete reproducible design.

## Author

Padmaja Naramshetti
