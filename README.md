# Zynq Audio DSP Pipeline

A Verilog-based digital signal processing (DSP) project developed as part of a Hardware/Software Co-Design course.

The project implements an audio signal processing pipeline using Vivado IP cores and custom Verilog modules. It combines audio samples stored in memory with DDS-generated signals, transfers data between different clock domains, and processes the resulting stream using an FFT IP core.

## Project Overview

The main processing stages are:

1. Audio recording and sampling, followed by generation of a memory initialization file (`.coe`).
2. Generation of 1 MHz sine and cosine signals using a DDS IP core.
3. Multiplication of the DDS signals by audio samples stored in BRAM/ROM.
4. Clock-domain crossing from 50 MHz to 100 MHz using a FIFO.
5. Frequency-domain analysis using an FFT IP core.

## System Architecture

```text
Audio Samples (BRAM/ROM)
          |
          v
      DDS Signals
   (1 MHz Sine/Cosine)
          |
          v
   Verilog Multipliers
          |
          v
    FIFO (50 MHz
       to 100 MHz)
          |
          v
       FFT IP
          |
          v
  Frequency-Domain Data
```

## Main Configuration

| Component | Configuration |
|---|---|
| Development Tool | Xilinx Vivado |
| Hardware Description Language | Verilog |
| DDS Output Frequency | 1 MHz |
| DDS Clock Frequency | 50 MHz |
| Sine Output Width | 16 bits |
| Cosine Output Width | 16 bits |
| FIFO Input Clock | 50 MHz |
| FIFO Output Clock | 100 MHz |
| FFT Frame Size | 1024 samples |

## Implementation Details

### 1. Memory and Audio Data

Audio samples are stored in BRAM/ROM and initialized using a COE file.

The memory testbench verifies reading data from addresses 0 to 64000.

### 2. DDS and Multiplication

A DDS IP core generates 1 MHz sine and cosine signals.

Custom Verilog modules implement multiplication, including a Booth multiplier. The multiplication modules were tested with different input values.

### 3. FIFO and Clock-Domain Crossing

A FIFO is used to transfer data between the 50 MHz and 100 MHz clock domains.

The controller and pattern generator manage data transactions using AXI-Stream control signals, including `valid` and `last`.

### 4. FFT Processing

The processed data is sent to an FFT IP core through an AXI-Stream interface.

The FIFO collects a complete frame of 1024 samples before the FFT processing begins.

The FFT output is represented in a 32-bit complex format:

- Bits [31:16]: Real component
- Bits [15:0]: Imaginary component

The output values represent frequency-domain information. Their magnitude can be calculated to analyze the frequency components of the input signal.

## Verification and Testbenches

The project includes separate testbenches for the main modules:

| Testbench | Purpose |
|---|---|
| `tb_blk_mem.v` | BRAM read operation |
| `tb_dds.v` | DDS sine and cosine generation |
| `tb_booth_multiplier.v` | Booth multiplier verification |
| `tb_lfsr.v` | LFSR sequence generation |
| `tb_pattern.v` | Pattern generator |
| `tb_pl_module.v` | FIFO and FFT integration |
| `tb_mul_cancat.v` | Multiplier output concatenation |

The individual modules were tested, and the integrated FIFO–FFT processing was verified.

The first non-zero FFT output was observed after approximately 569,540 ns in simulation, consistent with frame collection and FFT processing latency.

## Repository Structure

```text
zynq-audio-dsp-pipeline/
│
├── codes/
│   ├── booth_multiplier.v
│   ├── control_blk_mem.v
│   ├── controller.v
│   ├── counte_all.v
│   ├── counter.v
│   ├── lfsr.v
│   ├── PaterrnGenerator.v
│   └── PL_Module.v
│
├── testbenches/
│   ├── tb_blk_mem.v
│   ├── tb_booth_multiplier.v
│   ├── tb_dds.v
│   ├── tb_lfsr.v
│   ├── tb_mul_cancat.v
│   ├── tb_pattern.v
│   └── tb_pl_module.v
│
├── others/
│   ├── BRAM_init.coe
│   └── const.xdc
│
├── README.md
└── LICENSE
```

## Limitations and Future Improvements

- Add detailed simulation waveforms and FFT output plots.
- Document the exact Vivado IP core configurations.
- Add instructions for reproducing the simulation.
- Impr

ove documentation of the hardware implementation and resource utilization.

## Academic Context

This project was developed as an individual course assignment for **Hardware/Software Co-Design** at Razi University.

**Author:** Shaya Barfi

**Instructor:** Dr. Behrouz Abdoli

**Date:** December 2025
