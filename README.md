# Asynchronous FIFO — SystemVerilog

A parameterized dual-clock FIFO design for transferring data between independent write and read clock domains.

## Architecture

- Binary read and write pointers address the storage array.
- Gray-coded pointers cross clock domains through two-stage synchronizers.
- The write domain generates `fifo_full`; the read domain generates `fifo_empty`.
- The memory uses a synchronous write port and a registered synchronous read port.

## Repository structure

- `rtl/`: synthesizable FIFO RTL modules.
- `docs/observed_waveform_results.md`: observations from the GTKWave recording supplied on 2026-12-24.

## Default configuration

| Parameter | Default |
|---|---:|
| DATA_WIDTH | 8 |
| ADDR_WIDTH | 4 |
| FIFO depth | 16 entries |

## Simulation evidence

The supplied GTKWave recording visibly shows an 8-bit data path, 16-entry depth, read data progressing from `01` through `10` (hex), and a displayed `errors` value of zero. See [observed waveform results](docs/observed_waveform_results.md).

This is a record of the supplied waveform, not a statement that the repository has been independently rebuilt or regression-tested in this commit.

## Important design notes

- The two resets are active-high and synchronous to their respective clock domains.
- System integration should define a coordinated reset strategy; reset deassertion should be synchronized independently in each clock domain.
- Gray-code synchronizer attributes do not replace physical CDC timing/skew constraints.
- `ADDR_WIDTH` must be at least 2 for the standard full-detection slice used here.
- Memory contents and `rd_data` are not reset; data is meaningful only after an accepted read.

## Tools

SystemVerilog; intended for RTL simulation with Verilator and waveform inspection with GTKWave.
