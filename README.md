# Optimized Parallel CRT Architecture for Cryptographic Applications Using FPGA and ASIC Methodology

A hardware implementation and comparative evaluation of a parallel Chinese Remainder Theorem (CRT) reconstruction architecture for cryptographic applications such as RSA.

## Project overview

This project implements a parallel CRT reconstruction unit using Verilog HDL. For the selected pairwise-coprime moduli set `{3, 5, 7}`, the architecture computes the three weighted residue terms concurrently using precomputed constants and performs division-free modular reduction using a finite-state machine (FSM).

The same RTL design was evaluated on:
- **FPGA:** Xilinx Artix-7 XC7A35T using Vivado.
- **ASIC:** 90 nm standard-cell flow using Cadence Genus and Innovus.

The CRT reconstruction block is a component relevant to RSA-CRT decryption. This project evaluates the reconstruction kernel; it is not a complete RSA encryption/decryption processor.

## Architecture

For the moduli set `{3, 5, 7}`, the product of the moduli is `M = 105`. The reconstruction equation implemented is:

`x = (70a₁ + 21a₂ + 15a₃) mod 105`

The constants are precomputed, the three residue products are evaluated in parallel, and the intermediate sum is reduced by at most two conditional subtractions of 105. The controller uses a three-state FSM. The reported conversion latency ranges from 3 to 5 clock cycles, with a mean of 4 cycles across the valid input set.

## Implementation tools and platform

| Area | Tools / platform |
|---|---|
| RTL design | Verilog HDL |
| FPGA implementation | Xilinx Vivado |
| FPGA device | Artix-7 XC7A35T |
| ASIC logic synthesis | Cadence Genus 21.14 |
| ASIC physical design | Cadence Innovus 21.15 |
| ASIC technology | 90 nm standard-cell flow |
| Functional verification | RTL simulation; exhaustive validation of 105 valid residue triples |

## Key results

### FPGA implementation — Artix-7 XC7A35T

| Metric | Reported result |
|---|---:|
| Slice LUTs | 34 |
| Flip-flops | 21 |
| Slices | 15 |
| Block RAM / DSP | 0 / 0 |
| Clock constraint | 100 MHz |
| Worst setup slack (WNS) | +5.566 ns |
| Design-dependent dynamic power estimate | 3 mW |
| Total on-chip power estimate | 75 mW |

The report notes that the Vivado power estimate has low confidence because input activity was not specified. The 75 mW total includes approximately 72 mW of device static power; the design-dependent dynamic estimate is 3 mW.

### ASIC logic synthesis — Cadence Genus, 90 nm

| Metric | Reported result |
|---|---:|
| Cell count | 243 |
| Standard-cell area | 1760.55 µm² |
| Total power estimate | 0.791 mW |
| Worst setup slack at 2 ns clock | −0.312 ns |
| Register-to-register maximum frequency estimate | Approximately 519 MHz |

### ASIC physical design — Cadence Innovus, 90 nm

| Metric | Reported result |
|---|---:|
| Placed instances | 405 |
| Unplaced instances | 0 |
| Standard-cell area | 2403.91 µm² |
| Placement density | 94.41% |
| Total power estimate | 0.6298 mW |
| Post-CTS setup WNS, all paths | −0.194 ns |
| Register-to-register setup WNS | +0.072 ns |
| Hold WNS | +0.049 ns |
| Design-rule / checkDesign violations | 0 |

**Note:** Genus synthesis and Innovus physical-design figures are separate flow stages and should not be treated as identical measurements. Power values in the report are tool estimates; the report recommends activity-based power analysis for improved confidence.

## FPGA and ASIC comparison

The report estimates approximately 2.3× higher operating frequency for the ASIC implementation and 19–24× lower dynamic energy per conversion compared with the FPGA implementation under the stated evaluation conditions. The ASIC post-CTS all-path setup WNS remains negative because of input-to-register paths; register-to-register setup WNS is positive.

## Repository structure

| Folder | Contents |
|---|---|
| `01_FPGA_Implementation/` | FPGA RTL, Vivado project and implementation files |
| `02_ASIC_Synthesis/` | ASIC synthesis inputs, Genus scripts, netlists and reports |
| `03_ASIC_Physical_Design/` | Innovus physical-design files, layout and reports |
| `04_Results_and_Screenshots/` | Categorised simulation, FPGA and ASIC result evidence |
| `05_Documentation/` | Final report and supporting project documentation |

See the README inside each folder for its contents and organisation.

## Team

| Team member | USN |
|---|---|
| Brunda T S | 1DT23EC015 |
| Dhruthi S | 1DT23EC022 |
| Likhith Gowda H R | 1DT23EC050 |

Individual task-wise contributions can be added after confirmation from the project team.

## Verification and limitations

- All 105 valid residue triples for the `{3, 5, 7}` moduli set were checked in simulation.
- The implementation and reported results concern the CRT reconstruction kernel, not a complete RSA core.
- Power values are tool estimates; the report identifies activity-based power analysis as future work.
- The report also identifies a sequential baseline, wider post-route validation and integration into a complete RSA-CRT decryption core as possible future work.

## Reference

The complete project report is included in `05_Documentation/` when added by the project team.

---
Department of Electronics and Communication Engineering  
Dayananda Sagar Academy of Technology and Management (DSATM)  
Visvesvaraya Technological University (VTU), 2026–2027
