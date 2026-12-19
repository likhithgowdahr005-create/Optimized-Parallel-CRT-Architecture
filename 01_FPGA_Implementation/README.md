# FPGA Implementation

This folder contains the FPGA-side design and implementation files for the parallel CRT reconstruction architecture.

**Target device:** Xilinx Artix-7 XC7A35T  
**Tool:** Xilinx Vivado  
**Clock constraint used in the reported implementation:** 100 MHz

Include the relevant Verilog RTL, constraints, Vivado project files and implementation reports here. Keep FPGA simulation, synthesis and implementation evidence under `../04_Results_and_Screenshots/01_FPGA/`, separated by stage.

Reported resource use: 34 LUTs, 21 flip-flops and 15 slices. The report gives +5.566 ns worst setup slack at 100 MHz. The reported design-dependent dynamic power estimate is 3 mW; total on-chip power is 75 mW, including device static power.
