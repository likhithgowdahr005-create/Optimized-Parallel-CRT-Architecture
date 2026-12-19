# Results and Screenshots

This folder should preserve the original result screenshots and organise them by platform and workflow stage.

## FPGA evidence

Place FPGA-only evidence under `01_FPGA/`, grouped by stage where useful:
- RTL / simulation
- Vivado synthesis
- implementation and timing
- device view / board validation

## ASIC evidence

Place ASIC-only evidence under `02_ASIC/`, grouped by stage:
- RTL simulation (SimVision)
- Genus synthesis
- Innovus floorplan and power planning
- placement, clock-tree synthesis and physical-design checks

## Selected comparison figures

![FPGA and ASIC comparison](../figures/fpga_asic_comparison.png)

![Power breakdown](../figures/power_breakdown.png)

## Evidence handling

Retain original screenshot filenames and image quality. Do not relabel a screenshot based only on appearance; classify it from the visible tool, report heading or workflow context. If classification is uncertain, place it in a clearly named `To_Be_Classified/` folder until verified.

The images in the root `figures/` folder are selected figure crops exported from the final project report for README display. They are not a replacement for the original result screenshots.
