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


## RTL and testbench inventory

### RTL
- `rtl/async_fifo.sv` — integrated asynchronous FIFO.
- `rtl/write_pointer.sv` — binary/Gray write pointer and full detection.
- `rtl/read_pointer.sv` — binary/Gray read pointer and empty detection.
- `rtl/synchronizer.sv` — two-stage pointer synchronizer.
- `rtl/fifo_memory.sv` — dual-clock storage.
- `rtl/counter_gray.sv` — standalone binary-to-Gray counter demonstration.
- `rtl/fifo_status.sv` — standalone combined status/synchronizer example; not instantiated by the integrated FIFO.

### Testbenches
- `tb/async_fifo_tb.sv` — directed 16-entry fill, full rejection, ordered readback, and empty check.
- `tb/write_pointer_tb.sv`
- `tb/read_pointer_tb.sv`
- `tb/synchronizer_tb.sv`
- `tb/fifo_memory_tb.sv`
- `tb/fifo_status_tb.sv`
- `tb/counter_gray_tb.sv`

## Verilator commands

Run from the repository root:

```bash
verilator --lint-only -Wall \
  rtl/async_fifo.sv rtl/write_pointer.sv rtl/read_pointer.sv \
  rtl/synchronizer.sv rtl/fifo_memory.sv \
  --top-module async_fifo
```

Build the integrated directed testbench:

```bash
verilator --binary -j 0 -Wall \
  rtl/async_fifo.sv rtl/write_pointer.sv rtl/read_pointer.sv \
  rtl/synchronizer.sv rtl/fifo_memory.sv tb/async_fifo_tb.sv \
  --top-module async_fifo_tb --timing --CFLAGS "-std=c++20" --trace
./obj_dir/Vasync_fifo_tb
```

The testbenches are committed source files. They have not yet been run as part of this repository update; record actual simulator output after executing the commands.
