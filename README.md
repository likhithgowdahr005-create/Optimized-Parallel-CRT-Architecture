# Optimised Parallel CRT Architecture for Cryptographic Applications

**FPGA and ASIC implementation of a parallel Chinese Remainder Theorem (CRT) reconstruction kernel**

This repository contains the implementation, verification evidence and documentation for the final-year ECE project at Dayananda Sagar Academy of Technology and Management (DSATM), Bengaluru.

> **Scope note:** This project implements and evaluates a CRT reconstruction kernel relevant to RSA-CRT decryption. It is not a complete RSA encryption/decryption processor.

## Project overview

For the pairwise-coprime moduli set `{3, 5, 7}`, the dynamic range is `M = 105`. The reconstruction is:

\[
x = (70a_1 + 21a_2 + 15a_3) \bmod 105
\]

The architecture uses precomputed coefficients, evaluates the three residue products concurrently, and completes reduction using a subtraction-based finite-state machine (FSM), avoiding a run-time modular inverse and divider.

## Architecture and implementation evidence

![RTL simulation waveform](figures/rtl_simulation_waveform.png)

*RTL simulation example: residues (2, 3, 4) reconstruct to x = 53.*

### FPGA implementation — Xilinx Artix-7 XC7A35T

![Vivado RTL schematic](figures/fpga_rtl_schematic.png)

![Vivado device view](figures/fpga_device_view.png)

### ASIC physical design — Cadence Innovus, 90 nm

![Innovus placed and routed design](figures/innovus_placed_routed.png)

![Innovus clock tree](figures/innovus_clock_tree.png)

## Key results

| Metric | FPGA | ASIC |
|---|---:|---:|
| Platform / flow | Artix-7 XC7A35T, Vivado | 90 nm, Genus + Innovus |
| Logic resources | 34 LUTs, 21 FFs, 15 slices | 243 cells after synthesis |
| Area | 15 slices | 1760.55 µm² synthesis area |
| Maximum frequency estimate | ~225 MHz | ~519 MHz register-to-register |
| Mean latency | 4 cycles | 4 cycles |
| Dynamic power estimate | 3 mW | 0.62–0.78 mW |
| Energy per conversion | ~120 pJ | ~4.9–6.3 pJ |

![FPGA and ASIC comparison](figures/fpga_asic_comparison.png)

![Power breakdown](figures/power_breakdown.png)

**Interpretation:** Under the report's evaluation assumptions, the ASIC timing estimate is about 2.3× faster and its estimated dynamic energy per conversion is about 19–24× lower. The FPGA power estimate is vectorless and low-confidence; the comparison uses different implementation technologies and activity assumptions. See the final report for the detailed constraints and caveats.

## Verification

- Exhaustive functional simulation covers all 105 valid residue triples.
- Reported latency ranges from 3 to 5 clock cycles, with a mean of 4.0 cycles.
- The design is not pipelined; it accepts a new operand set after `valid` is issued.

## Repository structure

- `01_FPGA_Implementation/` — FPGA RTL, constraints, Vivado project and implementation notes.
- `02_ASIC_Synthesis/` — Genus synthesis inputs, scripts, mapped netlist and reports.
- `03_ASIC_Physical_Design/` — Innovus physical-design inputs, outputs and reports.
- `04_Results_and_Screenshots/` — organised FPGA and ASIC result evidence.
- `05_Documentation/` — final report and supporting project documentation.
- `figures/` — selected figure crops from the final project report, embedded in these READMEs.

## Team

- Brunda T S — 1DT23EC015
- Dhruthi S — 1DT23EC022
- Likhith Gowda H R — 1DT23EC050

**Project guide:** Dr. Vasudeva G.

## Tools

Verilog HDL, Xilinx Vivado, Cadence Genus, Cadence Innovus and Cadence SimVision.

## Limitations and future work

The report identifies input-to-register timing as an area for improvement. Future work includes input registering or pipelining, a wider operand/moduli study, complete RSA-CRT integration, post-route activity-based power analysis and comparison against a non-parallel baseline.

## Documentation

Refer to `05_Documentation/` for the final project report and supporting material.
