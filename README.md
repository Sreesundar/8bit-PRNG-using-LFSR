# 8-Bit Pseudo-Random Number Generator Using LFSR

A simple RTL implementation of an **8-bit Linear Feedback Shift Register (LFSR)** that generates a deterministic pseudo-random bit sequence. The design is written in Verilog HDL and functionally simulated using Synopsys VCS.

## Project Overview

A Linear Feedback Shift Register is a sequential digital circuit that shifts its stored bits on each active clock edge. A feedback bit is calculated using XOR operations on selected register stages and shifted back into the register.

This project implements an 8-bit LFSR with:
- **Register width:** 8 bits
- **Feedback taps:** bits 7, 5, 4, and 3
- **Feedback function:** `random_out[7] ^ random_out[5] ^ random_out[4] ^ random_out[3]`
- **Initial seed:** `8'b00000001`
- **Reset:** Active-high asynchronous reset
- **HDL:** Verilog
- **Simulator:** Synopsys VCS

The output sequence is deterministic: the same initial seed and clock sequence produce the same sequence of states.

## Repository Structure

```text
8bit-PRNG-using-LFSR/
├── docs/
│   └── 8-Bit LFSR PRNG.pdf    # Project report
├── simulation/
│   └── lfsr_waveform.png     # Simulation waveform screenshot
├── lfsr.v                    # LFSR RTL design
├── lfsr_tb.v                 # Verilog testbench
├── README.md                 # Project documentation
├── LICENSE                   # MIT License
└── .gitignore                # Excludes generated simulation files
```

## Project Report

The complete project report, including the design explanation and simulation documentation, is available here:

[**View / Download the 8-Bit LFSR PRNG Project Report (PDF)**](docs/8-Bit%20LFSR%20PRNG.pdf)

## RTL Design

The design uses an 8-bit register, an XOR-based feedback network, and a clocked process. When reset is asserted, the register is initialized to the seed value. On each rising edge of the clock, the register shifts and the calculated feedback bit enters the least significant position.

## Functional Simulation

The RTL can be compiled and simulated with Synopsys VCS.

### Compile

```bash
vcs -full64 -sverilog lfsr.v lfsr_tb.v -o simv
```

### Run

```bash
./simv
```

The testbench drives the clock and reset, observes the generated states, and can produce a VCD waveform dump if VCD recording is enabled in the testbench.

### View the VCD waveform

If the testbench generates `lfsr_wave.vcd`, open it using a waveform viewer such as GTKWave:

```bash
gtkwave lfsr_wave.vcd
```

The VCD file is a simulation dump generated locally; it is separate from the PNG waveform screenshot committed in the `simulation/` folder.

## Simulation Waveform

The following waveform screenshot was obtained using Synopsys VCS and viewed in Synopsys DVE.

![LFSR Simulation Waveform](simulation/lfsr_waveform.png)

## Verification

Functional verification is performed by applying reset, providing clock cycles, and observing the LFSR output. The waveform can be used to inspect state transitions and confirm that the register shifts according to the RTL feedback equation.

> Note: This repository documents RTL-level functional simulation. It does not claim transistor-level CMOS implementation, physical layout, or measured power, performance, and area (PPA) results.

## Applications

- Pseudo-random test-pattern generation
- Digital circuit testing
- Built-in self-test (BIST) concepts
- Scrambling and sequence generation
- Introductory study of sequential digital circuits

## Tools Used

- Verilog HDL
- Synopsys VCS
- Synopsys DVE (waveform viewing)
- GTKWave (optional VCD waveform viewer)
- Git and GitHub

## License

This project is licensed under the MIT License. See [LICENSE](LICENSE) for details.
