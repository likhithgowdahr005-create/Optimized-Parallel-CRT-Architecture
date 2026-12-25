# Optimized Parallel CRT Architecture for Cryptographic Applications

<p align="center"><b>FPGA Implementation | ASIC Synthesis | Physical Design</b></p>

An optimized parallel implementation of the Chinese Remainder Theorem (CRT) for cryptographic applications, with relevance to RSA-CRT computation, evaluated through FPGA and ASIC design methodologies.

---

## Project Overview

This project presents the design and implementation of a parallel CRT reconstruction architecture for cryptographic applications.

The design uses Verilog HDL and is evaluated through RTL simulation, FPGA implementation and an ASIC design flow. The work focuses on the architecture, functional verification, hardware implementation, and analysis of timing, power and area characteristics.

The implemented design provides a CRT reconstruction kernel relevant to RSA-CRT operations. It is not a complete RSA encryption or decryption processor.

## Objectives

- Study the mathematical principles of the Chinese Remainder Theorem and its application in RSA-CRT.
- Develop an optimized CRT architecture using Verilog HDL.
- Verify the RTL functionality through simulation.
- Implement the architecture on an FPGA platform.
- Perform ASIC synthesis and physical design.
- Analyse timing, power and area characteristics.
- Compare FPGA and ASIC implementation results.

## System Architecture

### Optimized Parallel CRT Architecture

<p align="center">
  <img src="figures/optimized_parallel_crt_architecture.png" alt="Optimized Parallel CRT Architecture">
</p>

The implemented CRT reconstruction uses the moduli 3, 5 and 7, with a combined modulus of 105.

The reconstruction is expressed as:

$$
x = (70a_1 + 21a_2 + 15a_3) \bmod 105
$$

The RTL datapath forms the three weighted terms and calculates their sum. A finite-state machine then performs modulo reduction through repeated subtraction of 105 until the result is within the required range.

The controller uses three states: IDLE, MULT and MOD. The final reconstructed value is provided through the output along with a valid signal.

## Design and Implementation Flow

### 1. FPGA Implementation

The FPGA workflow includes:

- Verilog RTL development.
- RTL architecture development.
- Functional simulation.
- RTL synthesis.
- FPGA implementation.
- Timing and resource utilization analysis.
- Hardware validation.

**Target FPGA:** Xilinx Artix-7 (XC7A35T)

**Tool:** Xilinx Vivado

### 2. ASIC Design Flow

The ASIC workflow includes:

- RTL simulation and functional verification.
- Logic synthesis using Cadence Genus.
- Floorplanning and placement.
- Clock Tree Synthesis (CTS).
- Routing and physical design.
- Timing and power analysis.
- Physical verification and design checks.

**Tools:** Cadence SimVision, Genus and Innovus.

## Tools and Technologies

| Category | Tools / Technologies |
|---|---|
| HDL | Verilog HDL |
| FPGA Design | Xilinx Vivado |
| FPGA Platform | Artix-7 XC7A35T |
| RTL Simulation | Cadence SimVision |
| ASIC Synthesis | Cadence Genus |
| Physical Design | Cadence Innovus |
| Cryptographic Application | RSA-CRT |
| Mathematical Technique | Chinese Remainder Theorem |

## Results and Performance Analysis

The FPGA and ASIC implementations are evaluated using the following parameters:

- Functional correctness.
- Hardware resource utilization.
- Timing performance.
- Power consumption.
- Area utilization.
- Physical design verification.

The implementation results and supporting reports are organised separately for FPGA and ASIC workflows.

### FPGA and ASIC Performance Comparison

<p align="center">
  <img src="figures/fpga_asic_performance.png" alt="FPGA and ASIC Performance Comparison">
</p>

### Power Analysis

<p align="center">   <img src="figures/fpga_asic_performance.png" alt="FPGA and ASIC Performance Comparison"> </p>

### FPGA RTL Architecture

<p align="center">   <img src="figures/fpga_asic_performance.png" alt="FPGA and ASIC Performance Comparison"> </p>

### ASIC Physical Design

<p align="center">
  <img src="figures/asic_placed_routed.png" alt="ASIC Placed and Routed Design">
</p>

### ASIC Clock Tree

<p align="center">
  <img src="figures/asic_clock_tree.png" alt="ASIC Clock Tree">
</p>

*Note: Refer to the detailed implementation reports and project documentation for the underlying measurements and analysis.*

## Repository Structure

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
│   ├── 01_FPGA/
│   │   ├── 01_Synthesis/
│   │   ├── 02_Implementation/
│   │   ├── 03_Hardware_Validation/
│   │   └── 04_RTL_Architecture/
│   │
│   └── 02_ASIC/
│       ├── 01_Simulation/
│       ├── 02_Synthesis/
│       └── 03_Physical_Design/
│           ├── Floorplan_and_Layout/
│           └── Timing_Power_and_Verification/
│
├── 05_Documentation/
│   ├── Final Project Report
│   └── README.md
│
├── figures/
│
├── .gitignore
└── README.md
```

## Project Documentation

The final-year project report provides detailed information about the mathematical formulation, proposed architecture, RTL design, functional verification, FPGA implementation, ASIC synthesis, physical design and performance analysis.

📄 **[Download Final Year Project Report](05_Documentation/Optimized Parallel CRT Architecture for Cryptographic Applications Using FPGA and ASIC Methodology.pdf)**

The report covers:

- CRT mathematical formulation.
- Proposed architecture.
- Verilog RTL design.
- Functional verification.
- FPGA implementation.
- ASIC synthesis and physical design.
- Performance analysis.
- Results, limitations and future scope.

## Future Scope

- Further optimization of CRT computation.
- Exploration of improved area, power and timing trade-offs.
- Evaluation using additional FPGA and ASIC technologies.
- Integration of the CRT reconstruction architecture into a more complete RSA-CRT processing system.

## Project Team

**Institution:** Dayananda Sagar Academy of Technology and Management (DSATM), Bengaluru.

### Team Members

| Name | USN |
|---|---|
| Brunda T S | 1DT23EC015 |
| Dhruthi S | 1DT23EC022 |
| Likhith Gowda H R | 1DT23EC050 |

### Project Guide

**Dr. Vasudeva G.**

## Acknowledgements

We express our sincere gratitude to our project guide, Dr. Vasudeva G., for his valuable guidance, encouragement and support throughout this project.
