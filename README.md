# Optimized Parallel CRT Architecture for Cryptographic Applications

                                                 **FPGA Implementation | ASIC Synthesis | Physical Design |** 

An optimized parallel implementation of the Chinese Remainder Theorem (CRT) for cryptographic applications, focusing on RSA modular exponentiation through FPGA and ASIC design methodologies.

---

## Project Overview

This project presents the design and implementation of an optimized parallel Chinese Remainder Theorem (CRT) architecture for accelerating cryptographic computations.

The proposed architecture applies CRT-based computation to RSA cryptographic operations, with the objective of improving computational efficiency through parallel processing.

The design is developed using Verilog HDL and evaluated through FPGA implementation and an ASIC design flow.

The project covers RTL development, functional verification, FPGA implementation, ASIC synthesis and physical design analysis.

## Objectives

- Study the mathematical principles of the Chinese Remainder Theorem and its application in RSA cryptography.
- Develop an optimized parallel CRT architecture using Verilog HDL.
- Verify the functionality of the RTL design through simulation.
- Implement the architecture on an FPGA platform.
- Perform ASIC synthesis and physical design.
- Analyse timing, power and area characteristics.
- Compare FPGA and ASIC implementation results.

## System Architecture

The project follows a parallel CRT-based computational approach for RSA-related operations.

### Optimised Parallel CRT Architecture

![Optimised Parallel CRT Architecture](figures/optimized_parallel_crt_architecture.png)

The implementation includes:

1. **Input Processing:** Accepts the required operands and parameters for CRT-based computation.
2. **Parallel Computation:** Performs the required modular operations through parallel processing paths.
3. **CRT Reconstruction:** Combines the intermediate results using the CRT reconstruction process.
4. **Output Generation:** Produces the final computational result.

The architecture is evaluated through RTL simulation, FPGA implementation and ASIC implementation workflows.

## Design and Implementation Flow

### 1. FPGA Implementation

The FPGA workflow includes:

- Verilog RTL development.
- RTL architecture and design verification.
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
| Application | RSA Cryptography |
| Mathematical Technique | Chinese Remainder Theorem |

## Results and Performance Analysis

The project evaluates FPGA and ASIC implementations using the following parameters:

- Functional correctness.
- Hardware resource utilization.
- Timing performance.
- Power consumption.
- Area utilization.
- Physical design verification.

The FPGA and ASIC results are documented separately to provide a clear comparison of their implementation characteristics.

### FPGA and ASIC Performance Comparison

![FPGA and ASIC Performance Comparison](figures/fpga_asic_performance.png)

### Power Analysis

![Power Analysis](figures/power_analysis.png)

### FPGA RTL Architecture

![FPGA RTL Schematic](figures/fpga_rtl_schematic.png)

### ASIC Physical Design

![ASIC Placed and Routed Design](figures/asic_placed_routed.png)

### ASIC Clock Tree Evidence

![ASIC Clock Tree](figures/asic_clock_tree.png)

*Note: Refer to the detailed result screenshots and final project report for the underlying measurements and implementation evidence.*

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
│   │   ├── 01_Simulation/
│   │   ├── 02_Synthesis/
│   │   ├── 03_Implementation/
│   │   ├── 04_Hardware_Validation/
│   │   └── 05_RTL_Architecture/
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
│   └── Selected Project Figures
│
├── .gitignore
└── README.md
```

## Project Documentation

The `05_Documentation` folder contains the final project report and supporting academic documentation.

The report covers:

- CRT mathematical formulation.
- Proposed parallel architecture.
- Verilog RTL design.
- Functional verification.
- FPGA implementation.
- ASIC synthesis and physical design.
- Performance analysis.
- Results, limitations and future scope.

## Future Scope

- Further optimization of parallel CRT computation.
- Exploration of improved area, power and timing trade-offs.
- Evaluation using additional FPGA and ASIC technologies.
- Further optimization of RSA cryptographic processing.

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

---
