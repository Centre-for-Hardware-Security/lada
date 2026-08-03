## Netlist Statistics

The netlist files have been parsed to extract statistics for each combination of synthesis tool, age, and speed setting. The 'Total Area' is a summation of each cell's area from a technology library lookup table.

### Individual Netlist Metrics

| Design Name | Tool | Age | Speed | Gate Count | Flop Count | Total Area (µm²) |
|-------------|------|-----|-------|------------|------------|------------------|
| aes | toolB | new | fast | 163575 | 6720 | 225547.86 |
| aes_cypher | toolB | new | fast | 10597 | 535 | 15313.13 |
| basicrsa | toolB | new | fast | 53560 | 8723 | 106256.70 |
| des | toolB | new | fast | 15670 | 1984 | 27491.82 |
| dma_ahb64 | toolB | new | fast | 6064 | 2245 | 20071.40 |
| dna_sequence_aligner | toolB | new | fast | 24243 | 2879 | 42097.23 |
| edge | toolB | new | fast | 18510 | 3003 | 40258.09 |
| EF_AES | toolB | new | fast | 9589 | 3029 | 32090.48 |
| eth_mac | toolB | new | fast | 14150 | 11688 | 73439.57 |
| ibex | toolB | new | fast | 12025 | 1997 | 26397.20 |
| keccak | toolB | new | fast | 18475 | 2215 | 43319.51 |
| mips32r1 | toolB | new | fast | 20933 | 1906 | 37069.83 |
| oc8051 | toolB | new | fast | 7325 | 3053 | 23701.43 |
| open8 | toolB | new | fast | 2116 | 225 | 3968.31 |
| opentitan | toolB | new | fast | 91563 | 23034 | 238054.27 |
| othello | toolB | new | fast | 12460 | 5072 | 40468.47 |
| present | toolB | new | fast | 642 | 152 | 1806.75 |
| qrisc32 | toolB | new | fast | 11549 | 1579 | 22229.22 |
| rc4 | toolB | new | fast | 8448 | 2411 | 23998.85 |
| riscv_ss_32 | toolB | new | fast | 68528 | 5115 | 117362.96 |
| RS_dec | toolB | new | fast | 7733 | 7915 | 48738.23 |
| sha3 | toolB | new | fast | 10431 | 2248 | 26479.87 |
| sha3_fast | toolB | new | fast | 18475 | 2215 | 43319.51 |
| sha3_slow | toolB | new | fast | 10431 | 2248 | 26479.87 |
| sha512 | toolB | new | fast | 14351 | 2200 | 27773.01 |
| sxp | toolB | new | fast | 8477 | 1887 | 21573.15 |
| Top_PipelinedCipher | toolB | new | fast | 101116 | 10850 | 184876.93 |
| warp | toolB | new | fast | 11615 | 1723 | 24478.54 |
| wb_dma | toolB | new | fast | 2986 | 553 | 6106.07 |
| xge_mac | toolB | new | fast | 25088 | 21982 | 136929.64 |
| xtea | toolB | new | fast | 11046 | 268 | 14441.47 |
| zipcpu | toolB | new | fast | 13956 | 2258 | 28273.83 |

### Summary Statistics

- **Total Netlists Processed:** 32
- **Average Gate Count:** 25178.97
- **Average Flop Count:** 4497.25
- **Average Total Area:** 54700.41 µm²
- **Biggest Netlist (Gates):** aes.toolB.new.fast (163575 gates)
- **Smallest Netlist (Gates):** present.toolB.new.fast (642 gates)
- **Biggest Netlist (Flops):** opentitan.toolB.new.fast (23034 flops)
- **Smallest Netlist (Flops):** present.toolB.new.fast (152 flops)
- **Biggest Netlist (Area):** opentitan.toolB.new.fast (238054.27 µm²)
- **Smallest Netlist (Area):** present.toolB.new.fast (1806.75 µm²)
