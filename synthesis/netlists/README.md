## Netlist Statistics

The netlist files have been parsed to extract statistics for each combination of synthesis tool, age, and speed setting. The 'Total Area' is a summation of each cell's area from a technology library lookup table.

### Individual Netlist Metrics

| Design Name | Tool | Age | Speed | Gate Count | Flop Count | Total Area (µm²) |
|-------------|------|-----|-------|------------|------------|------------------|
| aes | toolB | new | fast | 163575 | 6720 | 225547.86 |
| basicrsa | toolB | new | fast | 53560 | 8723 | 106256.70 |
| des | toolB | new | fast | 15670 | 1984 | 27491.82 |
| edge | toolB | new | fast | 18510 | 3003 | 40258.09 |
| ibex | toolB | new | fast | 11508 | 2028 | 25882.58 |
| open8 | toolB | new | fast | 2116 | 225 | 3968.31 |
| present | toolB | new | fast | 642 | 152 | 1806.75 |
| sha3 | toolB | new | fast | 10431 | 2248 | 26479.87 |

### Summary Statistics

- **Total Netlists Processed:** 8
- **Average Gate Count:** 34501.50
- **Average Flop Count:** 3135.38
- **Average Total Area:** 57211.50 µm²
- **Biggest Netlist (Gates):** aes.toolB.new.fast (163575 gates)
- **Smallest Netlist (Gates):** present.toolB.new.fast (642 gates)
- **Biggest Netlist (Flops):** basicrsa.toolB.new.fast (8723 flops)
- **Smallest Netlist (Flops):** present.toolB.new.fast (152 flops)
- **Biggest Netlist (Area):** aes.toolB.new.fast (225547.86 µm²)
- **Smallest Netlist (Area):** present.toolB.new.fast (1806.75 µm²)
