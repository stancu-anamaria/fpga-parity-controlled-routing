# FPGA Parity-Controlled Data Routing System
SystemVerilog FPGA routing system using multiplexers, demultiplexers, and parity-controlled logic.

# Overview

This project implements a parity-controlled digital routing system in SystemVerilog, designed using Vivado and targeted for FPGA implementation.

The design is based on a modular architecture that includes multiplexers, demultiplexers, parity checking logic, and combinational routing control.

## Functional Description

The circuit determines whether each input bit is routed to the output with the same index or to the opposite output. The routing behavior depends on the parity of the `data` signal.

The parity checker returns `0` when the input number is even and `1` when the input number is odd. The parity result controls how the input signals are routed to the outputs.

## Architecture

The system is composed of the following modules:

- `Top.sv` — Top-level structural module connecting all components
- `Mux2.sv` — 2-input multiplexer
- `MUX4.sv` — Hierarchical 4-input multiplexer
- `Demux.sv` — Demultiplexer routing module
- `Parity_calc.sv` — Parity checker module
- `tb_Top.sv` — Testbench for simulation
- `constraints.xdc` — FPGA pin constraints

## FPGA Inputs

| FPGA Resource | Signal |
|---|---|
| BTN0 | in0 |
| BTN1 | in1 |
| BTN2 | in2 |
| BTN3 | in3 |
| SW[1:0] | sel |
| SW[5:2] | data |

## Simulation

The project includes a SystemVerilog testbench used to verify:
- parity behavior
- signal routing
- multiplexer functionality
- demultiplexer selection logic

## Tools Used

- SystemVerilog
- Vivado Design Suite
- FPGA development board
- Digital logic design principles
