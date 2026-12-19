# Results and Screenshots

Store original result images and reports in the correct platform and implementation-stage folders. Do not mix FPGA evidence with ASIC evidence.

Suggested structure:

```text
04_Results_and_Screenshots/
├── 01_FPGA/
│   ├── 01_Simulation/
│   ├── 02_Synthesis/
│   ├── 03_Implementation/
│   └── 04_Hardware_Validation/
└── 02_ASIC/
    ├── 01_Simulation/
    ├── 02_Synthesis/
    └── 03_Physical_Design/
        ├── Floorplan_and_Layout/
        ├── Clock_Tree_and_Routing/
        └── Timing_Power_and_Verification/
```

Classify each image by what the screenshot actually shows. Preserve the original image quality and filenames. If an image cannot be confidently classified, place it temporarily in `To_Be_Classified/` rather than guessing.
