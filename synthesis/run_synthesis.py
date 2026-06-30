import os
import sys
import subprocess
import gzip

# Check for -report mode
report_only = "-report" in sys.argv

designs_dir = "designs"
netlists_dir = "netlists"

# genus_script_new = "synthesis_scripts/genus_new.tcl"
# genus_script_old = "synthesis_scripts/genus_old.tcl"
dc_script_new = "synthesis_scripts/DC_new.tcl"
dc_script_old = "synthesis_scripts/DC_old.tcl"

speeds = ["fast"]

# List of (tool_binary_path, tcl_script_path, tool_name, version_name)
tools = [
    (dc_new_path,    dc_script_new,    "toolB", "new"),
    (dc_old_path,    dc_script_old,    "toolB", "old") #,
    # (genus_new_path, genus_script_new, "toolA", "new") #,
    # (genus_old_path, genus_script_old, "toolA", "old")
]

designs = [d for d in os.listdir(designs_dir) if os.path.isdir(os.path.join(designs_dir, d))]

# Track all expected netlists
expected_netlists = []

def collect_verilog_files(design_path):
    rtl_files = []
    for root, _, files in os.walk(design_path):
        for f in files:
            if f.endswith((".v", ".sv")):
                rtl_files.append(os.path.join(root, f))
    return sorted(rtl_files)

def guess_top_module(design):
    # Override problematic cases here
    top_overrides = {
        "aes": "aes_128",
        "des": "des"
        "edge": "edge_core",
        "ibex": "ibex_top",
        "open8": "Open8", # Open8_CPU
        "present": "PresentEnc",
        "sha3": "keccak",

    }
    return top_overrides.get(design, design)

designs = [
    d for d in os.listdir(designs_dir)
    if os.path.isdir(os.path.join(designs_dir, d))
]

expected_netlists = []

for design in designs:
    design_path = os.path.join(designs_dir, design)
    rtl_files = collect_verilog_files(design_path)

    if not rtl_files:
        print(f"Skipping {design}: no Verilog/SystemVerilog files found")
        continue

    top_module = guess_top_module(design)

    for speed in speeds:
        for (tool_path, tcl_script, tool_name, version_name) in tools:
            netlist_name = f"{design}.{tool_name}.{version_name}.{speed}.v"
            netlist_path = os.path.join(netlists_dir, netlist_name)
            expected_netlists.append((netlist_name, netlist_path))

            if os.path.exists(netlist_path):
                print(f"Skipping '{design}' at speed '{speed}': netlist already exists.")
                continue

            if report_only:
                print(f"{netlist_name}: Netlist not found")
                continue

            print(f"\nSynthesizing '{design}' top={top_module} at {speed}")

            env = os.environ.copy()
            env["DESIGN"] = design
            env["TOP_MODULE"] = top_module
            env["RTL_FILES"] = " ".join(rtl_files)
            env["SPEED"] = str(speed)
            env["NETLIST_DIR"] = netlists_dir

            try:
                result = subprocess.run(
                    [tool_path, "-f", tcl_script],
                    env=env,
                    check=True,
                    stdout=subprocess.PIPE,
                    stderr=subprocess.PIPE,
                    universal_newlines=True
                )
            except subprocess.CalledProcessError as e:
                print(f"Error: {design} at {speed}")
                print("STDOUT:\n", e.stdout)
                print("STDERR:\n", e.stderr)

print(f"\nTotal number of designs: {len(designs)}")

# Final check for any still-missing netlists
missing_netlists = []
for netlist_name, netlist_path in expected_netlists:
    if not os.path.exists(netlist_path):
        missing_netlists.append(netlist_name)

if missing_netlists:
    print("\nMissing netlists:")
    for net in missing_netlists:
        print("  -", net)
