# lada

This project aims to reverse engineer the register groupings from individual flip-flops in the gate-level netlist, by utilizing netlist structural features and layout locality data. 

The paper title is "LaDA: Reverse Engineering Registers through Layout and Dataflow Analysis." It has been accepted in DATE 2027.

## How to cite

```
@inproceedings{xu2027,
  author={Xu, Kevin and Pagliarini, Samuel},
  booktitle={2027 Design, Automation \& Test in Europe Conference \& Exhibition (DATE)}, 
  title={{LADA: Reverse Engineering Registers through Layout and Dataflow Analysis}}, 
  year={2027},
  volume={},
  number={},
  pages={},
  doi={}}
```

## Directory Hierarchy

Explanations of relevant folders, the data's locations, and instructions for replicating the experiments.

### ff_coords

List of secondary files containing the FF cell coordinates for the netlists, extracted from the `layout_data` folder for use in LaDA.

### ff_group_viewer

Register visualization tool that plots the FF cell coordinates. Run with:

`./scripts/run.sh --software-gl --coords-folder ../ff_coords --groups-folder dana_outputs`

### hal

Cloned HAL repository containing the LaDA tool as a plugin.

### layout_data 

DEF and verilog netlists corresponding to the benchmark designs 

### main

Source code for lefdef modification that saves the FF cell coordinates into csv files

### synthesis

Scripts for synthesizing the netlists with clock gating. Location of benchmark netlists. 

### `run_dana_batch.py`

Executes either LaDA or DANA on a specified folder of netlists, and outputs the register grouping txt files and a csv of the NMI and purity results for all designs. For LaDA tool calls, there must be a corresponding folder of FF cell coordinate csvs. 

**Parameters:**
* `folder`
  Folder location of the benchmark netlists.

* `--layout-analysis`  
  Toggle on LaDA for locality data-based analysis.

* `--library`  
  Choose either the ASAP7 or LSI10k cell library.
  **Default:** `asap7`

* `--layout-dir`  
  Folder location of cell coordinate data files.
  **Default:** `ff_coords`

* `--output-dir`  
  Destination directory of the register grouping txt file results and the NMI and purity csv.

Example usage for calling LaDA on a folder of benchmarks in `hal`:
`python run_dana_batch.py asap7-dana-benchmarks --layout-analysis --library asap7`
