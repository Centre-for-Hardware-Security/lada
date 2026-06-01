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
# designs_dir = "../designs"
# netlists_dir = "../netlists"

innovus_script = "../scripts/innovus.tcl"
# genus_script_new = "../scripts/genus_new.tcl"
# genus_script_old = "../scripts/genus_old.tcl"
# dc_script_new = "../scripts/DC_new.tcl"
# dc_script_old = "../scripts/DC_old.tcl"

innovus_path = "/afs/ece.cmu.edu/support/cds/share/image/usr/cds/innovus-21.16/bin/innovus"
# innovus_path = "/afs/ece.cmu.edu/support/cds/share/image/usr/cds/innovus-21.16/tools.lnx86"

# genus_new_path = "/afs/ece/support/cds/share/image/usr/cds/ddi-23.10/bin/genus"
# genus_old_path = "/afs/ece.cmu.edu/support/cds/share/image/usr/cds/ARCHIVED/rc-14.25/bin/rc"
# dc_new_path = "/afs/ece/support/synopsys/synopsys.release/Foundation-V/syn/V-2023.12-SP5-3/linux64/syn/bin/dc_shell-xg-t"
# dc_old_path = "/afs/ece/support/synopsys/synopsys.release/syn-vC-2009.06-SP5/bin/dc_shell-xg-t"

# speeds = ["slow", "fast"]

# List of (tool_binary_path, tcl_script_path, tool_name, version_name)
# tools = [
#     (dc_new_path,    dc_script_new,    "toolB", "new"),
#     (dc_old_path,    dc_script_old,    "toolB", "old"),
#     (genus_new_path, genus_script_new, "toolA", "new"),
#     (genus_old_path, genus_script_old, "toolA", "old")
# ]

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
        env["DESIGN_NAME"] = parse_filename(os.path.basename(netlist))["design"] # Path(netlist).name.removesuffix("".join(file_path.suffixes))
        print(env["NETLIST_FILENAME"])

        try:
            path_run_dir = Path(run_dir).resolve()

            # subprocess.run(cmd, cwd=path_run_dir, env = env, check=True)
            subprocess.run(
            [
                "innovus",
                "-files", innovus_script
            ],
            cwd = path_run_dir,
            env=env,          
            check=True
            )

            # result = subprocess.run(
            #     [innovus_path, "-f", innovus_script],
            #     env=env,
            #     check=True,
            #     stdout=subprocess.PIPE,
            #     stderr=subprocess.PIPE,
            #     universal_newlines=True
            # )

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

    if (args.folder_name != "-" and args.file_name != "-"):
        # Raise exception
        print("Exception (temp)")
    elif (args.file_name != "-"):
        netlists = [ os.path.abspath(args.file_name) ]
        # netlists = [ args.file_name ]
    else:
        netlists = [ os.path.abspath(os.path.join(netlists_dir, d)) for d in os.listdir(netlists_dir) if d.endswith('.v.gz')]
        # netlists = [d for d in os.listdir(netlists_dir) if d.endswith('.v.gz')]

        # designs = [d for d in os.listdir(designs_dir) if os.path.isdir(os.path.join(designs_dir, d))]

    extract_features(netlists)
    
if __name__ == "__main__":
    main()

# for design in designs:
#     for speed in speeds:
#         for (tool_path, tcl_script, tool_name, version_name) in tools:
#             netlist_name = f"{design}.{tool_name}.{version_name}.{speed}.v.gz"
#             netlist_path = os.path.join(netlists_dir, netlist_name)
#             expected_netlists.append((netlist_name, netlist_path))

#             if os.path.exists(netlist_path):
#                 if report_only:
#                     try:
#                         with gzip.open(netlist_path, 'rt') as f:
#                             line_count = sum(1 for _ in f)
#                         print(f"{netlist_name}: {line_count} lines")
#                     except Exception as e:
#                         print(f"{netlist_name}: Error reading file — {e}")
#                 else:
#                     print(f"Skipping '{design}' at speed '{speed}' with {version_name} {tool_name}: netlist already exists.")
#                 continue
#             else:
#                 if report_only:
#                     print(f"{netlist_name}: Netlist not found")

#             if report_only:
#                 continue  # Skip synthesis in report mode

#             print(f"\nSynthesizing design '{design}' at speed '{speed}' using {version_name} {tool_name}")
#             env = os.environ.copy()
#             env["DESIGN"] = design
#             env["SPEED"] = speed

#             try:
#                 result = subprocess.run(
#                     [tool_path, "-f", tcl_script],
#                     env=env,
#                     check=True,
#                     stdout=subprocess.PIPE,
#                     stderr=subprocess.PIPE,
#                     universal_newlines=True
#                 )

#                 if os.path.exists(netlist_path):
#                     with gzip.open(netlist_path, 'rt') as f:
#                         line_count = sum(1 for _ in f)
#                     print(f"Done: {design} at {speed} ({tool_name}-{version_name}) — {line_count} lines in netlist\n")
#                 else:
#                     print(f"Done: {design} at {speed} ({tool_name}-{version_name}) — Netlist file not found\n")

#             except subprocess.CalledProcessError as e:
#                 print(f"Error: {design} at {speed} ({tool_name}-{version_name})")
#                 print("STDOUT:\n", e.stdout)
#                 print("STDERR:\n", e.stderr)

# print(f"\nTotal number of designs: {len(designs)}")

# # Final check for any still-missing netlists
# missing_netlists = []
# for netlist_name, netlist_path in expected_netlists:
#     if not os.path.exists(netlist_path):
#         missing_netlists.append(netlist_name)

# if missing_netlists:
#     print("\nMissing netlists:")
#     for net in missing_netlists:
#         print("  -", net)
