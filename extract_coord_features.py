import os
import sys
import subprocess
import gzip
import argparse
import re
from pathlib import Path

# Built off run_synthesis from resynth project

# Check for -report mode
report_only = "-report" in sys.argv

netlists_dir = "../resynth/netlists"
run_dir = "innovus/run/"

innovus_script = "../scripts/innovus.tcl"

# Parse filename to extract design, tool, age, and speed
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

# Examine every Cadence netlist in the resynth folder and input it to the Innovus script, which generates the layout coordinates for gates/standard cells
# If it's assumed that the input param is a list every time, then it doesn't matter if the user selects an individual netlist or a folder of netlists
def extract_features(netlists):
    # # Track all expected netlists
    # expected_netlists = []

    for netlist in netlists:
        # Setup parameter variables for the TCL script
        env = os.environ.copy()
        env["NETLIST_PATH"] = netlist
        env["NETLIST_FILENAME"] = os.path.basename(netlist)
        env["DESIGN_NAME"] = parse_filename(os.path.basename(netlist))["design"] 
        print(env["NETLIST_FILENAME"])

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
        "--folder-name",
        default = "-",
        help="Select a folder of netlists to extract features from (write path)."
    )
    parser.add_argument(
        "--file-name",
        default = "-",
        help="Select an individual netlist to extract features from (write path)."
    )
    args = parser.parse_args()

    netlists = []

    # Prevent user from defining both params at once, which would be contradictory  
    if (args.folder_name != "-" and args.file_name != "-"):
        print("You can't define a folder and file name at the same time.")
    elif (args.file_name != "-"):
        netlists = [ os.path.abspath(args.file_name) ]
    else:
        netlists = [ os.path.abspath(os.path.join(netlists_dir, d)) for d in os.listdir(netlists_dir) if d.endswith('.v.gz')]

    # Only run the method when user has inputted the param in a valid manner
    if (len(netlists) > 0):
        extract_features(netlists)
    
if __name__ == "__main__":
    main()