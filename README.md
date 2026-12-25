
# Optimised Parallel CRT Architecture for Cryptographic Applications

**FPGA and ASIC Implementation of a Parallel Chinese Remainder Theorem (CRT) Reconstruction Kernel**

<p align="center">
  <strong>Final Year Project | Electronics and Communication Engineering</strong><br>
  Dayananda Sagar Academy of Technology and Management (DSATM), Bengaluru
</p>

---

## 1. Project Overview

This project presents the design, verification and implementation of an optimised parallel Chinese Remainder Theorem (CRT) reconstruction architecture for cryptographic applications, particularly RSA-CRT.

The proposed architecture uses parallel residue computation and a subtraction-based finite-state machine (FSM) to perform CRT reconstruction efficiently. The design is implemented and evaluated using FPGA and ASIC design methodologies.

> **Scope:** This project implements and evaluates a CRT reconstruction kernel relevant to RSA-CRT decryption. It does not implement a complete RSA encryption/decryption processor.

## 2. Problem Statement

Conventional CRT reconstruction architectures may involve computationally expensive modular arithmetic operations, including modular inverses and division.

The objective of this project is to develop an optimised parallel architecture that reduces computational complexity by using precomputed CRT coefficients, concurrent residue-product evaluation and an FSM-based modular reduction approach.


## 3. Mathematical Formulation

The proposed architecture considers the following pairwise-coprime moduli:

$$
m_1=3,\quad m_2=5,\quad m_3=7
$$

The total dynamic range is:

$$
M=m_1 \times m_2 \times m_3=105
$$

The CRT reconstruction equation is:

$$
x=(70a_1+21a_2+15a_3)\bmod 105
$$

Where:

- $a_1,a_2,a_3$ are the input residues.
- 70, 21 and 15 are the precomputed CRT coefficients.
- $x$ is the reconstructed integer in the range 0 to 104.


The architecture evaluates the three residue products concurrently and performs modular reduction using a subtraction-based FSM.

## 4. Proposed Architecture

### Key Design Features

- Parallel evaluation of three residue products.
- Precomputed CRT reconstruction coefficients.
- FSM-based subtraction modular reduction.
- No run-time modular inverse calculation.
- No run-time hardware divider.
- Synchronous RTL implementation.

### RTL Simulation

![RTL Simulation Waveform](figures/rtl_simulation_waveform.png)

*Example: Input residues (2, 3, 4) reconstruct to x = 53.*

## 5. FPGA Implementation

**Target Device:** Xilinx Artix-7 XC7A35T  
**Design Tool:** Xilinx Vivado  
**Description Language:** Verilog HDL

The RTL architecture was simulated, synthesised and implemented using the Vivado design environment.

### FPGA Implementation Evidence

![Vivado RTL Schematic](figures/fpga_rtl_schematic.png)

*RTL schematic of the proposed architecture.*

![Vivado Device View](figures/fpga_device_view.png)

*FPGA implementation and device view.*

### FPGA Resource Utilisation

| Parameter | Result |
|---|---:|
| LUTs | 34 |
| Flip-Flops | 21 |
| Slices | 15 |
| Maximum frequency estimate | ~225 MHz |
| Mean latency | 4 cycles |
| Dynamic power estimate | ~3 mW |

## 6. ASIC Implementation

**Technology:** 90 nm  
**Synthesis Tool:** Cadence Genus  
**Physical Design Tool:** Cadence Innovus  
**Simulation Tool:** Cadence SimVision

The RTL design was taken through the ASIC design flow, including synthesis and physical design.

### ASIC Design Flow

1. RTL design and functional verification.
2. Logic synthesis using Cadence Genus.
3. Technology mapping and netlist generation.
4. Floorplanning and power planning.
5. Placement and clock tree synthesis.
6. Routing and physical implementation.
7. Timing, area and power analysis.

### Physical Design Evidence

![Innovus Placed and Routed Design](figures/asic_placed_routed.png)

*ASIC physical design implementation.*

![Innovus Clock Tree](figures/asic_clock_tree.png)

*Clock tree synthesis result.*

### ASIC Performance Results

| Parameter | Result |
|---|---:|
| Technology node | 90 nm |
| Synthesised cell count | 243 |
| Synthesis area | 1760.55 µm² |
| Register-to-register frequency estimate | ~519 MHz |
| Mean latency | 4 cycles |
| Estimated dynamic power | ~0.62–0.78 mW |

## 7. FPGA vs ASIC Comparison

| Metric | FPGA | ASIC |
|---|---:|---:|
| Implementation platform | Artix-7 XC7A35T | 90 nm |
| Logic resources | 34 LUTs, 21 FFs | 243 cells |
| Reported area | 15 slices | 1760.55 µm² synthesis area |
| Frequency estimate | ~225 MHz | ~519 MHz |
| Mean latency | 4 cycles | 4 cycles |
| Estimated dynamic power | ~3 mW | ~0.62–0.78 mW |
| Estimated energy/conversion | ~120 pJ | ~4.9–6.3 pJ |

![FPGA and ASIC Comparison](figures/fpga_asic_performance.png)

*Performance comparison between FPGA and ASIC implementations.*

![Power Breakdown](figures/power_analysis.png)

*ASIC power distribution.*

### Result Interpretation

Under the evaluation assumptions used in the project reports, the ASIC implementation demonstrates an approximately 2.3× higher frequency estimate than the FPGA implementation.

The estimated ASIC energy per conversion is approximately 19–24× lower than the FPGA estimate.

These comparisons should be interpreted with care because FPGA and ASIC implementations use different technologies, estimation methods and activity assumptions. The FPGA power estimate is vectorless and has limited confidence.

The reported ASIC synthesis area is distinguished from post-placement physical area. Detailed implementation constraints and measurement assumptions are provided in the final project report.

## 8. Functional Verification

The architecture was verified through exhaustive functional simulation.

### Verification Summary

- All 105 valid residue combinations were covered.
- Functional outputs were checked against the expected CRT reconstruction.
- Reported latency ranges from 3 to 5 clock cycles.
- Mean reconstruction latency is 4 clock cycles.
- The design is not pipelined.
- A new operand set is accepted after the previous transaction completes and the valid output is issued.

## 9. Repository Structure

```text
Optimized-Parallel-CRT-Architecture/
│
├── 01_FPGA_Implementation/
│
├── 02_ASIC_Synthesis/
│
├── 03_ASIC_Physical_Design/
│
├── 04_Results_and_Screenshots/
│
├── 05_Documentation/
│
├── figures/
│
├── README.md
├── LICENSE
└── .gitignore
```

### Directory Description

| Directory | Description |
|---|---|
| 01_FPGA_Implementation | FPGA RTL, constraints, Vivado project and reports |
| 02_ASIC_Synthesis | Genus synthesis inputs, scripts, netlist and reports |
| 03_ASIC_Physical_Design | Innovus physical design files and reports |
| 04_Results_and_Screenshots | FPGA and ASIC implementation evidence |
| 05_Documentation | Final project report and supporting documentation |
| figures | Images used in the repository documentation |

## 10. Tools and Technologies

| Category | Tools |
|---|---|
| Hardware Description Language | Verilog HDL |
| FPGA Design | Xilinx Vivado |
| ASIC Synthesis | Cadence Genus |
| ASIC Physical Design | Cadence Innovus |
| Functional Simulation | Cadence SimVision |
| Target FPGA | Xilinx Artix-7 XC7A35T |
| ASIC Technology | 90 nm |

## 11. Limitations and Future Scope

The current implementation demonstrates a CRT reconstruction kernel for a fixed three-modulus system.

Potential future improvements include:

- Input registering and pipelining to improve timing.
- Extension to wider operands and additional moduli.
- Integration with a complete RSA-CRT cryptographic architecture.
- Post-route, activity-based power analysis.
- Comparison against a non-parallel CRT baseline.
- Further optimisation of area, timing and power.

## 12. Project Team

**Department:** Electronics and Communication Engineering  
**Institution:** Dayananda Sagar Academy of Technology and Management (DSATM), Bengaluru

| Team Member | USN |
|---|---|
| Brunda T S | 1DT23EC015 |
| Dhruthi S | 1DT23EC022 |
| Likhith Gowda H R | 1DT23EC050 |

**Project Guide:** Dr. Vasudeva G.

## 13. Documentation

For detailed design methodology, implementation reports, simulation results and project documentation, refer to:

[`05_Documentation/`](05_Documentation/)

## 14. Acknowledgement

We sincerely thank our project guide, faculty members and the Department of Electronics and Communication Engineering at DSATM for their guidance and support throughout this project.

---

**Project Domain:** VLSI Design | FPGA | ASIC | Cryptographic Hardware | RTL Design
