# ASIC Synthesis

**Synthesis tool:** Cadence Genus 21.14  
**Technology library:** 90 nm

## Synthesis flow

The Verilog RTL is elaborated, constrained using the SDC file, synthesised and technology-mapped to the 90 nm standard-cell library. The flow produces a mapped netlist and area, power and timing reports.

## Reported synthesis results

| Metric | Result |
|---|---:|
| Cell count | 243 |
| Cell area | 1760.55 µm² |
| Total power estimate | 0.791 mW |
| Internal power | 0.556 mW |
| Switching power | 0.225 mW |
| Leakage power | 0.0099 mW |
| Register-to-register frequency estimate | ~519 MHz |

The report uses a 2 ns clock target and documents an input-to-register setup timing deficit. The register-to-register timing estimate should not be confused with full input-to-output interface timing closure.

## Suggested contents

Store the Genus TCL scripts, RTL input, SDC constraints, mapped Verilog netlist and Genus area/gate/power/timing reports here. Do not place Innovus floorplan or placement screenshots in this folder.
