import os
import sys
import subprocess
import gzip
import argparse
import re
import math
from pathlib import Path
from collections import deque

# Built off run_synthesis from resynth project

# Directories
netlists_dir = "../resynth/netlists"
run_dir = "innovus/run/"
innovus_script = "../scripts/innovus.tcl"

# Parse filename to extract design, tool, age, and speed
# Modified version of the resynth method
def parse_filename(fname):
    match = re.match(r"(.*)\.(tool\w+)\.(old|new)\.(fast|slow)\.obfuscated\.v\.gz", fname)
    if match:
        return {
            "design": match.group(1),
            "tool": match.group(2),
            "age": match.group(3),
            "speed": match.group(4)
        }
    # Handle alternative case for non-blinded netlists
    else:
        match = re.match(r"(.*)\.(tool\w+)\.(old|new)\.(fast|slow)\.v\.gz", fname)
        if (match):
            return {
            "design": match.group(1),
            "tool": match.group(2),
            "age": match.group(3),
            "speed": match.group(4)
        }
        else:
            return None

# Parse netlist stats file from resynth and collect all gate count information
def extract_stats(directory):
    # Read the file contents
    readme_filename = "README.md"
    readme = os.path.join(directory, readme_filename)
    lines = open(readme).readlines()

    # Setup loop vars
    line_counter = 0
    design_sizes = {}
    started_reading_table = False

    # Read every row and get the design name with gate count as key-value pair
    i = 0
    while i < len(lines):
        # # Skip all lines until we reach the beginning of the table
        # if lines[i][0] != "|" and not started_reading_table:
        #     i += 1
        #     continue
        # Mark the beginning of the table and skip past header
        if lines[i][0] == "|" and started_reading_table == False:
            started_reading_table = True
            i +=1
        # Get the count from all rows, skip past the stats at the end of the file
        elif lines[i][0] == "|":
            line = process_line(lines[i])
            design_sizes[f"{line['design']}.{line['tool']}.{line['age']}.{line['speed']}.v.gz"] = int(line["gates"].strip()) + int(line["flops"].strip())
        i += 1
        
    return design_sizes

# Break down a readme line into its column data
def process_line(line):    
    components = line.strip().split("|")
    components = components[1:len(components) - 1]
    
    for i, component in enumerate(components):
        components[i] = component.strip()

    design, tool, age, speed, gates, flops, area = components
    return {"design": design, "tool": tool, "age": age, "speed": speed, "gates": gates, "flops": flops}

# Extract the primary inputs and primary outputs from a netlist, while ensuring that arrays are bit-blasted into individual objects
def getprimlist(lines):
    priminlist = deque()
    primoutlist = deque()
    for l in lines:
        if 'input' in l or 'output' in l:
            # Take out input and output keywords
            temp = l.split(' ', 1)[1]
            temp = temp.split(' ', 1)[1]
            temp = temp.split(' ', 1)[1]
            temp = temp.split(',')

            for prim in temp:
                prim = prim.rstrip(';\n')
                if re.match('\[\d*:\d*]', prim):
                    numbering, name = prim.split(' ')
                    stop, start = re.findall('\d+', prim)
                    for i in range(int(start), int(stop) + 1):
                        # Separate the items so that pins with brackets go at the end of the list
                        if 'input' in l:
                            priminlist.append(name+'['+str(i)+']')
                        else:
                            primoutlist.append(name+'['+str(i)+']')
                else:
                    # And pins without brackets go at the beginning of the list
                    # Essentially, this sorts the returned PI/PO lists so that the arrays go at the end 
                    if 'input' in l:
                        priminlist.appendleft(prim.strip())
                    else:
                        primoutlist.appendleft(prim.strip())

    return priminlist, primoutlist

# Examine every Cadence netlist in the resynth folder and input it to the Innovus script, which generates the layout coordinates for gates/standard cells
# If it's assumed that the input param is a list every time, then it doesn't matter if the user selects an individual netlist or a folder of netlists
def extract_features(netlists):
    # Grab the gate count (or more specifically, gate + FF count) from all rows in the resynth netlist stats file
    design_sizes = extract_stats(netlists_dir)

    for netlist in netlists:
        # Read the content of the netlist (unfortunately, this has to be done in order to extract the primary inputs and outputs/PIs and POs)
        netlist_content = []        
        with gzip.open(netlist, 'rt') as f:
            counter = 0
            for line in f:
                # Assume that any opening parentheses past the first line (reserved for module) marks the first appearance of a gate 
                # When there's a gate, stop collecting lines because we're only interested in collecting the primary inputs and outputs right now 
                if (counter > 1 and "(" in line):
                    break
                else:
                    netlist_content.append(line)
                    counter += 1

        # Extract the module input-output port names, which will be turned into the pin definition
        PIlist, POlist = getprimlist(netlist_content)

        # Join the PI/PO lists into single strings, while formatting them to fit the "editPin" param requirement 
        PIstring = ""
        POstring = ""
        for PI in PIlist:
            PIstring = "".join([PIstring, f"{{{PI}}}", " "]) if (PI[-1] == "]") else "".join([PIstring, PI, " "])
        for PO in POlist:
            POstring = "".join([POstring, f"{{{PO}}}", " "]) if (PO[-1] == "]") else "".join([POstring, PO, " "])

        # Setup parameter variables for the TCL script
        env = os.environ.copy()
        env["IN_PINS"] = PIstring
        env["OUT_PINS"] = POstring

        parsed_name = parse_filename(os.path.basename(netlist))
        env["NETLIST_PATH"] = netlist
        env["NETLIST_FILENAME"] = os.path.basename(netlist)
        env["DESIGN_NAME"] = parsed_name["design"]

        # Use number of gates to estimate the layout dimension that is needed 
        # First, grab the number of gates 
        num_gates = design_sizes[os.path.basename(netlist)]
        # Second, do a ratio calculation based on the relationship between the sha256 netlist and the # of rows in tutorial script
        layout_dim = math.ceil(math.sqrt(math.pow(165, 2) / 9222 * float(num_gates)))
        # Finally, save computed value as environment variable 
        env["LAYOUT_DIM"] = str(layout_dim)

        print(env["NETLIST_FILENAME"])

        # Filter for Cadence Genus netlists, which are in the same family as the layout tool (check if this is necessary)
        if (parsed_name["tool"] != "toolB"):
            print(f"Skipping {os.path.basename(netlist)} because it is not a Cadence Genus-synthesized netlist")
            continue

        # Run Innovus script with environment variables as parameters
        try:
            path_run_dir = Path(run_dir).resolve()

            subprocess.run(
            [
                "innovus",
                "-files", innovus_script
            ],
            cwd = path_run_dir,
            env=env,          
            check=True
            )
        except subprocess.CalledProcessError as e:
            print(f"Error: failed to extract features for {design}")
            print("STDOUT:\n", e.stdout)
            print("STDERR:\n", e.stderr)
        
# Make sure to run the source bash file for EDA tools before running this script
def main():
    parser = argparse.ArgumentParser(description="Generate layout for netlists and extract the standard cell coordinates as features.")
    parser.add_argument(
        "--folder",
        default = "-",
        help="Select a folder of netlists to extract features from (write path)."
    )
    parser.add_argument(
        "--file",
        default = "-",
        help="Select an individual netlist to extract features from (write path)."
    )
    args = parser.parse_args()

    netlists = []

    # Prevent user from defining both params at once, which would be contradictory  
    if (args.folder != "-" and args.file != "-"):
        print("You can't define a folder and file name at the same time.")
    elif (args.file != "-"):
        netlists = [ os.path.abspath(args.file) ]
    else:
        netlists = [ os.path.abspath(os.path.join(args.folder, d)) for d in os.listdir(args.folder) if d.endswith('.v.gz')]

    # Only run the method when user has inputted the param in a valid manner
    if (len(netlists) > 0):
        extract_features(netlists)
    
if __name__ == "__main__":
    main()