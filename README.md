# Retr68k

A Motorola 68000-based breadboard computer aspiring to become a single-board computer (SBC).

## Overview

Retr68k is a homebrew computer built around the Motorola 68000 CPU. It currently exists as a breadboard prototype with the goal of evolving into a proper single-board computer design.

## Hardware

- **CPU:** Motorola 68000
- **MFP:** MC68901 (Multi-Function Peripheral) providing UART and timers
- **ROM:** W29C040 flash
- **RAM:** 1 MiB (mapped at 0x100000)
- **Address decoding:** GAL-based glue logic

## Software

The firmware is written in C and 68000 assembly. It currently includes:

- UART serial output via the MC68901
- RAM test routines (pattern and address tests)
- Hex and decimal print utilities
- Basic vector table and reset/startup code

## Building

Requires an `m68k-elf` cross-compilation toolchain (GCC). A crosstool-ng configuration is included for building the toolchain.

```
make
```

This produces `rom_high.bin` and `rom_low.bin` suitable for programming into split ROM chips.

## Project Structure

- `main.c` — Main firmware entry point and test routines
- `drivers/` — Hardware drivers (MC68901 MFP)
- `reset.asm` — Reset and startup assembly code
- `vector_table.asm` — 68000 exception vector table
- `rom.ld` — Linker script
- `gal/` — GAL equations for address decoding
- `pcb/` — PCB design files
- `build-util/` — Build utilities (ROM splitter, etc.)

## License

This is a personal hobby project. No formal license has been applied yet.
