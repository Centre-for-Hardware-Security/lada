## Netlist Statistics

The netlist files have been parsed to extract statistics for each combination of synthesis tool, age, and speed setting. The 'Total Area' is a summation of each cell's area from a technology library lookup table.

### Individual Netlist Metrics

| Design Name | Tool | Age | Speed | Gate Count | Flop Count | Total Area (µm²) |
|-------------|------|-----|-------|------------|------------|------------------|
| ae18_core | toolB | new | fast | 4734 | 1094 | 11635.53 |
| aes | toolB | new | slow | 10444 | 260 | 14823.27 |
| mips32r1 | toolB | old | fast | 22568 | 1859 | 39537.27 |
| rc4 | toolB | old | slow | 14735 | 2143 | 27617.54 |
| sha3_slow | toolB | new | fast | 10628 | 2246 | 27668.98 |

### Summary Statistics

- **Total Netlists Processed:** 5
- **Average Gate Count:** 12621.80
- **Average Flop Count:** 1520.40
- **Average Total Area:** 24256.52 µm²
- **Biggest Netlist (Gates):** mips32r1.toolB.old.fast (22568 gates)
- **Smallest Netlist (Gates):** ae18_core.toolB.new.fast (4734 gates)
- **Biggest Netlist (Flops):** sha3_slow.toolB.new.fast (2246 flops)
- **Smallest Netlist (Flops):** aes.toolB.new.slow (260 flops)
- **Biggest Netlist (Area):** mips32r1.toolB.old.fast (39537.27 µm²)
- **Smallest Netlist (Area):** ae18_core.toolB.new.fast (11635.53 µm²)
