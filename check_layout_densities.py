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
# innovus_script = "../scripts/innovus_abridged.tcl"
innovus_script = "../scripts/innovus.tcl"
db_dir = "layout_data/"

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
        # Mark the beginning of the table and skip past header
        if lines[i][0] == "|" and started_reading_table == False:
            started_reading_table = True
            i +=1
        # Get the count from all rows, skip past the stats at the end of the file
        elif lines[i][0] == "|":
            line = process_line(lines[i])
            design_sizes[f"{line['design']}.{line['tool']}.{line['age']}.{line['speed']}.v.gz"] = [int(line["gates"].strip()) + int(line["flops"].strip()), float(line["area"].strip())]
        i += 1

    return design_sizes

# Break down a readme line into its column data
def process_line(line):    
    components = line.strip().split("|")
    components = components[1:len(components) - 1]
    
    for i, component in enumerate(components):
        components[i] = component.strip()

    design, tool, age, speed, gates, flops, area = components
    return {"design": design, "tool": tool, "age": age, "speed": speed, "gates": gates, "flops": flops, "area": area}

# Extract the primary inputs and primary outputs from a netlist, while ensuring that arrays are bit-blasted into individual objects
def getprimlist(lines):
    priminlist = deque()
    primoutlist = deque()
    clk = ""

    decls = []
    collecting = False
    current = ""

    for line in lines:
        stripped = line.strip()

        if stripped.startswith("wire"):
            break

        if not collecting and re.match(r"^(input|output)\b", stripped):
            collecting = True
            current = stripped
        elif collecting:
            current += " " + stripped

        if collecting and ";" in stripped:
            decls.append(current)
            collecting = False
            current = ""

    for decl in decls:
        direction = "input" if decl.startswith("input") else "output"

        decl = decl.rstrip(";")
        decl = re.sub(r"^(input|output)\s+", "", decl)
        decl = re.sub(r"\b(wire|reg|logic|signed)\b", "", decl).strip()

        parts = [p.strip() for p in decl.split(",") if p.strip()]

        current_range = None

        for part in parts:
            m = re.match(r"^(\[\d+:\d+\])\s+(.+)$", part)
            if m:
                current_range = m.group(1)
                name = m.group(2).strip()
            else:
                name = part.strip()

            # Escaped identifier: already one complete name
            if name.startswith("\\"):
                item_names = [name]
            elif current_range:
                hi, lo = map(int, re.findall(r"\d+", current_range))
                step = 1 if lo <= hi else -1
                item_names = [f"{name}[{i}]" for i in range(lo, hi + step, step)]
            else:
                item_names = [name]

            for item in item_names:
                if direction == "input":
                    priminlist.append(item)
                    if "clk" in item.lower() or "clock" in item.lower():
                        clk = item
                else:
                    primoutlist.append(item)

    return priminlist, primoutlist, clk
# def getprimlist(lines):
#     priminlist = deque()
#     primoutlist = deque()
#     clk = ""
    
#     for l in lines:     
#         if 'input' in l or 'output' in l:
#             # Take out input and output keywords
#             temp = l.split(' ', 1)[1]
#             temp = temp.split(' ', 1)[1]
#             temp = temp.split(' ', 1)[1]
#             temp = temp.split(',')

#             for prim in temp:
#                 prim = prim.rstrip(';\n')
#                 if re.match('\[\d*:\d*]', prim):
#                     numbering, name = prim.split(' ')
#                     stop, start = re.findall('\d+', prim)
#                     for i in range(int(start), int(stop) + 1):
#                         # Separate the items so that pins with brackets go at the end of the list
#                         if 'input' in l:
#                             priminlist.append(name+'['+str(i)+']')
#                         else:
#                             primoutlist.append(name+'['+str(i)+']')
#                 else:
#                     # And pins without brackets go at the beginning of the list
#                     # Essentially, this sorts the returned PI/PO lists so that the arrays go at the end 
#                     if 'input' in l:
#                         priminlist.appendleft(prim.strip())

#                         # Take note of the clock signal 
#                         if 'clk' in l or 'clock' in l:
#                             clk = prim.strip()
#                     else:
#                         primoutlist.appendleft(prim.strip())
    
#         # Skip past the main body of netlist
#         if 'wire' in l:
#             break 

#     return priminlist, primoutlist, clk

def format_pin_for_tcl(pin):
    """
    Tcl interprets square brackets as command substitution, so bus pins
    must be enclosed in braces.
    """
    if pin.endswith("]"):
        return f"{{{pin}}}"

    return pin

# Examine every Cadence netlist in the resynth folder and input it to the Innovus script, which generates the layout coordinates for gates/standard cells
# If it's assumed that the input param is a list every time, then it doesn't matter if the user selects an individual netlist or a folder of netlists
def extract_features(netlists, folder_path, output_dir, area_ratio):
    # Grab the gate count (or more specifically, gate + FF count) from all rows in the resynth netlist stats file
    design_sizes = extract_stats(folder_path) # (netlist_dir)

    # Store checkPlace placement densities from each Innovus run.
    # Each entry is (design_name, density_percent).
    placement_densities = []
    placement_densities_with_fixed = []

    for netlist in netlists:
        parsed_name = parse_filename(os.path.basename(netlist))
        # Lop off the .v and the .gz but keep the dot notation for the rest of the name 
        filename_wo_extension = f"{parsed_name['design']}.{parsed_name['tool']}.{parsed_name['age']}.{parsed_name['speed']}"
        # os.path.splitext(os.path.splitext(os.path.basename(netlist))[0])[0]

        # Read the content of the netlist (unfortunately, this has to be done in order to extract the primary inputs and outputs/PIs and POs)
        netlist_content = []        
        with gzip.open(netlist, 'rt') as f:
            counter = 0
            clock_gate_toggled = False
            for line in f:
                # Skip past blank space
                if len(line) == 0 or line == "\n":
                    continue

                # Skip past clock gating modules   
                if 'module' in line and ('CLOCK_GATE' in line or 'generic_ram' in line or 'generic_rom' in line):
                    clock_gate_toggled = True
                if clock_gate_toggled:     
                    if 'endmodule' in line:
                        clock_gate_toggled = False
                    continue
                
                if 'module' in line:
                    temp = line.split(' ')
                    module_name = temp[1] 

                if 'wire' in line:
                    break

                netlist_content.append(line)

                # # Assume that any opening parentheses past the first line (reserved for module) marks the first appearance of a gate 
                # # When there's a gate, stop collecting lines because we're only interested in collecting the primary inputs and outputs right now 
                # if (counter > 1 and "(" in line):
                #     break
                # else:
                #     netlist_content.append(line)
                #     counter += 1

        # Extract the module input-output port names, which will be turned into the pin definition
        PIlist, POlist, clk = getprimlist(netlist_content)
        print(module_name)

        formatted_PIs = [format_pin_for_tcl(pin)for pin in PIlist]

        formatted_POs = [format_pin_for_tcl(pin)for pin in POlist]

        PIstring = " ".join(formatted_PIs)
        POstring = " ".join(formatted_POs)

        # Combined list used when PI/PO pins must share floorplan sides.
        all_pin_list = formatted_PIs + formatted_POs
        ALL_PIN_string = " ".join(all_pin_list)

        # # Join the PI/PO lists into single strings, while formatting them to fit the "editPin" param requirement 
        # PIstring = ""
        # POstring = ""
        # for PI in PIlist:
        #     PIstring = "".join([PIstring, f"{{{PI}}}", " "]) if (PI[-1] == "]") else "".join([PIstring, PI, " "])
        # for PO in POlist:
        #     POstring = "".join([POstring, f"{{{PO}}}", " "]) if (PO[-1] == "]") else "".join([POstring, PO, " "])

        # Constants taken from the Innovus script
        cellhgrid = 0.216
        fp_multiply = 5.0
        in_spacing = 2.016

        # Use number of gates and the estimated area from netlist database stats, to compute the possible layout dimension that is needed 
        # First, grab the estimated area
        area = design_sizes[os.path.basename(netlist)][1]
        # Second, consider area as 75% density and take sqrt of computed area
        density_dim = math.ceil(math.sqrt(area / area_ratio / (cellhgrid * fp_multiply)))

        # # First, grab the number of gates 
        # num_gates = design_sizes[os.path.basename(netlist)]
        # # Second, do a ratio calculation based on the relationship between the sha256 netlist and the # of rows in tutorial script
        # ratio_dim = math.ceil(math.sqrt(math.pow(165, 2) / 9222 * float(num_gates)))

        # Check for edge case where the PI or PO calculated length exceeds the area calculated dimension
        # This results in an "overflow," with too many pins on a side. In that case, the floorplan side length has to be bumped up 
        PI_length = in_spacing * len(PIlist)
        PO_length = in_spacing * len(POlist)
        # # Divide by two, because I assume that the pins for all PIs/POs can be distributed over two sides instead of being crammed into just one 
        # PI_dim = math.ceil(PI_dim / (cellhgrid * fp_multiply * 2.0))
        # PO_dim = math.ceil(PO_dim / (cellhgrid * fp_multiply * 2.0))
        # layout_dim = max([PI_dim, PO_dim, density_dim])
        # pin_overflow = (PI_dim * 2.0 > density_dim or PO_dim * 2.0 > density_dim)
        # print(PI_dim)
        # print(PO_dim)
        # print(density_dim)

        # Constants taken from the Innovus script
        cellhgrid = 0.216
        fp_multiply = 5.0
        in_spacing = 2.016

        # Physical length represented by one unit of FP_TARGET.
        dimension_scale = cellhgrid * fp_multiply

        # Physical side length of the area-based floorplan.
        density_side_length = density_dim * dimension_scale

        # Estimated pin lengths
        total_pin_length = PI_length + PO_length

        # Normal mode:
        #   all inputs on Left
        #   all outputs on Right
        #
        # This arrangement works only when each list fits independently on one side of the area-based floorplan.
        PI_fits_one_side = PI_length <= density_side_length
        PO_fits_one_side = PO_length <= density_side_length

        pin_overflow = not (PI_fits_one_side and PO_fits_one_side)

        if not pin_overflow:
            # The density-based dimension is sufficient, and the original Left/Right pin arrangement can be retained.
            layout_dim = density_dim
            pin_distribution_sides = 2
        else:
            # Inputs and outputs will be combined and spread around the perimeter. Determine how many sides of the area-based floorplan would be needed.
            pin_distribution_sides = math.ceil(total_pin_length / density_side_length)

            # Overflow mode should use at least two sides and no more than four.
            pin_distribution_sides = max(2, min(4, pin_distribution_sides))

            # Compute the minimum floorplan dimension required when all pins can use all four sides.
            four_side_pin_dim = math.ceil(total_pin_length / (dimension_scale * 4.0))

            # Enlarge the floorplan only if four sides of the density-based
            # floorplan still cannot accommodate all pins.
            layout_dim = max(density_dim, four_side_pin_dim)

        print(f"PI count: {len(PIlist)}")
        print(f"PO count: {len(POlist)}")
        print(f"Total pin count: {len(PIlist) + len(POlist)}")
        print(f"PI estimated length: {PI_length}")
        print(f"PO estimated length: {PO_length}")
        print(f"Total estimated pin length: {total_pin_length}")
        print(f"Area-based side length: {density_side_length}")
        print(f"Density dimension: {density_dim}")
        print(f"Final layout dimension: {layout_dim}")
        print(f"Pin overflow: {pin_overflow}")
        print(f"Pin distribution sides: {pin_distribution_sides}")

        # Initialize environment
        env = os.environ.copy()

        # Finally, save computed value as environment variable 
        env["LAYOUT_DIM"] = str(layout_dim)
        env["PIN_OVERFLOW"] = str(pin_overflow)

        # Setup parameter variables for the TCL script                
        env["ALL_PINS"] = ALL_PIN_string
        env["PIN_DISTRIBUTION_SIDES"] = str(pin_distribution_sides)
        env["IN_PINS"] = PIstring
        env["OUT_PINS"] = POstring
        env["CLK_NAME"] = clk
        env["NETLIST_PATH"] = netlist
        env["NETLIST_FILENAME"] = os.path.basename(netlist)   
        env["NETLIST_FILE_WOEXT"] = filename_wo_extension # Filename without extension
        
        env["DESIGN_NAME"] = module_name # parsed_name["design"]
        # Adjust period based on the synthesis clock speeds used in Resynth database
        env["CLK_PERIOD"] = "1000" if (parsed_name["speed"] == "fast") else "1000000"
        env["OUTPUT_DIR"] = output_dir

        print(env["NETLIST_FILENAME"])

        # Filter for Cadence Genus netlists, which are in the same family as the layout tool (check if this is necessary)
        if (parsed_name["tool"] != "toolB"):
            print(f"Skipping {os.path.basename(netlist)} because it is not a Cadence Genus-synthesized netlist")
            continue

        # Run Innovus script with environment variables as parameters.
        # Stream Innovus output to the console while also saving it so that
        # the checkPlace placement-density lines can be parsed after the run.
        try:
            path_run_dir = Path(run_dir).resolve()

            process = subprocess.Popen(
                [
                    "innovus",
                    "-files", innovus_script
                ],
                cwd=path_run_dir,
                env=env,
                stdout=subprocess.PIPE,
                stderr=subprocess.STDOUT,
                universal_newlines=True,
                bufsize=1
            )

            innovus_output = []

            for line in process.stdout:
                print(line, end="")
                innovus_output.append(line)

            return_code = process.wait()

            if return_code != 0:
                raise subprocess.CalledProcessError(return_code, process.args)

            full_output = "".join(innovus_output)

            # Example:
            # Placement Density:0.18%(188/103760)
            # Placement Density (including fixed std cells):1.20%(1260/104832)
            normal_density_pattern = re.compile(
                r"^\s*Placement Density\s*:\s*([0-9]+(?:\.[0-9]+)?)%",
                re.MULTILINE
            )
            fixed_density_pattern = re.compile(
                r"^\s*Placement Density\s*\(including fixed std cells\)\s*:\s*([0-9]+(?:\.[0-9]+)?)%",
                re.MULTILINE
            )

            normal_match = normal_density_pattern.search(full_output)
            fixed_match = fixed_density_pattern.search(full_output)

            if normal_match:
                normal_density = float(normal_match.group(1))
                placement_densities.append((filename_wo_extension, normal_density))
                print(f"Recorded Placement Density for {filename_wo_extension}: {normal_density:.2f}%")
            else:
                print(f"Warning: could not find Placement Density for {filename_wo_extension}")

            if fixed_match:
                fixed_density = float(fixed_match.group(1))
                placement_densities_with_fixed.append((filename_wo_extension, fixed_density))
                print(f"Recorded Placement Density including fixed std cells for {filename_wo_extension}: {fixed_density:.2f}%")
            else:
                print(f"Warning: could not find Placement Density (including fixed std cells) for {filename_wo_extension}")

        except subprocess.CalledProcessError as e:
            print(f"Error: failed to extract features for {filename_wo_extension}")
            print(f"Innovus exited with return code {e.returncode}")

    # Print placement-density results after all Innovus runs have completed.
    print("\n================ Placement Density Summary ================")

    print("\nPlacement Density:")
    if placement_densities:
        for design_name, density in placement_densities:
            print(f"  {design_name}: {density:.2f}%")
        density_values = [density for _, density in placement_densities]
        print(f"List: {density_values}")
        print(f"Average Placement Density: {sum(density_values) / len(density_values):.2f}%")
    else:
        print("  No Placement Density values were collected.")

    print("\nPlacement Density (including fixed std cells):")
    if placement_densities_with_fixed:
        for design_name, density in placement_densities_with_fixed:
            print(f"  {design_name}: {density:.2f}%")
        fixed_density_values = [density for _, density in placement_densities_with_fixed]
        print(f"List: {fixed_density_values}")
        print(f"Average Placement Density (including fixed std cells): {sum(fixed_density_values) / len(fixed_density_values):.2f}%")
    else:
        print("  No Placement Density (including fixed std cells) values were collected.")

# Make sure to run the source bash file for EDA tools before running this script
def main():
    parser = argparse.ArgumentParser(description="Generate layout for netlists and extract the standard cell coordinates as features.")
    parser.add_argument(
        "--folder",
        # default = "netlists",
        default = "synthesis/netlists",
        help="Select a folder of netlists to extract features from (write path)."
    )
    parser.add_argument(
        "--file",
        default = "-",
        help="Select an individual netlist to extract features from (write path)."
    )
    parser.add_argument(
        "--output-dir",
        default="layout_data/util_des",
        help="Directory where generated DEF/layout files will be written."
    )
    parser.add_argument(
        "--area-ratio",
        type=float,
        default=0.81,
        help="Divide estimated area of logic with this value to get the entire area of the floorplan."
    )
    args = parser.parse_args()

    netlists = []

    # # Prevent user from defining both params at once, which would be contradictory  
    # if (args.folder != "-" and args.file != "-"):
    #     print("You can't define a folder and file name at the same time.")
    if (args.file != "-"):
        netlists = [ os.path.abspath(args.file) ]
    else:
        netlists = [ os.path.abspath(os.path.join(args.folder, d)) for d in os.listdir(args.folder) if d.endswith('.v.gz')]

    # Only run the method when user has inputted the param in a valid manner
    if (len(netlists) > 0):
        extract_features(netlists, args.folder, args.output_dir, args.area_ratio)
    
if __name__ == "__main__":
    main()

