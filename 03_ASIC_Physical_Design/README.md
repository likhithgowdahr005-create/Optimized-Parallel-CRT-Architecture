# ASIC Physical Design

**Physical-design tool:** Cadence Innovus 21.15  
**Technology:** 90 nm

## Physical-design evidence

![Innovus placed and routed design](../figures/innovus_placed_routed.png)

*Innovus screenshot of the placed and routed design with the power network.*

![Innovus clock tree](../figures/innovus_clock_tree.png)

*Clock tree with one clock root driving the 20 register sinks.*

## Reported physical-design results

| Metric | Result |
|---|---:|
| Placed instances | 405 |
| Standard-cell area | 2403.91 µm² |
| Placement density | 94.41% |
| Unplaced instances | 0 |
| Post-CTS setup WNS (all paths) | −0.194 ns |
| Register-to-register WNS | +0.072 ns |
| Hold WNS | +0.049 ns |
| Design-rule violations | 0 |

The report notes six setup-violating input paths and no hold violations. The reported design checks show zero DRVs and zero checkDesign violations.

## Suggested contents

Store Innovus floorplan and power-planning outputs, placement and CTS results, routed design database, exported physical-design files and sign-off/check reports here. Do not put Genus-only synthesis reports here.
