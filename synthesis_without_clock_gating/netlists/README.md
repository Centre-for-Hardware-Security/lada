## Netlist Statistics

The netlist files have been parsed to extract statistics for each combination of synthesis tool, age, and speed setting. The 'Total Area' is a summation of each cell's area from a technology library lookup table.

### Individual Netlist Metrics

| Design Name | Tool | Age | Speed | Gate Count | Flop Count | Total Area (µm²) |
|-------------|------|-----|-------|------------|------------|------------------|
| aes | toolB | new | fast | 163575 | 6720 | 225547.86 |
| basicrsa | toolB | new | fast | 65014 | 8715 | 117522.94 |
| des | toolB | new | fast | 15670 | 1984 | 27491.82 |
| edge | toolB | new | fast | 20885 | 2932 | 43165.96 |
| ibex | toolB | new | fast | 15310 | 2305 | 32984.81 |
| open8 | toolB | new | fast | 2356 | 208 | 4193.89 |
| opentitan | toolB | new | fast | 124890 | 22621 | 272094.31 |
| present | toolB | new | fast | 814 | 151 | 2130.08 |
| sha3 | toolB | new | fast | 10614 | 2245 | 27653.82 |

### Summary Statistics

- **Total Netlists Processed:** 9
- **Average Gate Count:** 46569.78
- **Average Flop Count:** 5320.11
- **Average Total Area:** 83642.83 µm²
- **Biggest Netlist (Gates):** aes.toolB.new.fast (163575 gates)
- **Smallest Netlist (Gates):** present.toolB.new.fast (814 gates)
- **Biggest Netlist (Flops):** opentitan.toolB.new.fast (22621 flops)
- **Smallest Netlist (Flops):** present.toolB.new.fast (151 flops)
- **Biggest Netlist (Area):** opentitan.toolB.new.fast (272094.31 µm²)
- **Smallest Netlist (Area):** present.toolB.new.fast (2130.08 µm²)
