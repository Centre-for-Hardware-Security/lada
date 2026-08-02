import os
import sys
import subprocess
import gzip
import tempfile
from pathlib import Path


# Check for -report mode
report_only = "-report" in sys.argv

designs_dir = "dana_benchmarks_rtl"
netlists_dir = "netlists"
run_dir = "run"

# genus_script_new = "synthesis_scripts/genus_new.tcl"
# genus_script_old = "synthesis_scripts/genus_old.tcl"
dc_script_new = "DC_new.tcl"
dc_script_old = "DC_old.tcl"

genus_new_path = "/afs/ece/support/cds/share/image/usr/cds/ddi-23.10/bin/genus"
genus_old_path = "/afs/ece.cmu.edu/support/cds/share/image/usr/cds/ARCHIVED/rc-14.25/bin/rc"
dc_new_path = "/afs/ece/support/synopsys/synopsys.release/Foundation-V/syn/V-2023.12-SP5-3/linux64/syn/bin/dc_shell-xg-t"
dc_old_path = "/afs/ece/support/synopsys/synopsys.release/syn-vC-2009.06-SP5/bin/dc_shell-xg-t"
# dc_old_path = "/afs/ece.cmu.edu/support/synopsys/synopsys.release/Foundation-O/2018.06/syn/O-2018.06-SP2/bin/dc_shell-xg-t"

speeds = ["fast"]

# List of (tool_binary_path, tcl_script_path, tool_name, version_name)
tools = [
    (dc_new_path,    dc_script_new,    "toolB", "new") #,
    # (dc_old_path,    dc_script_old,    "toolB", "old") #,
    # (genus_new_path, genus_script_new, "toolA", "new") #,
    # (genus_old_path, genus_script_old, "toolA", "old")
]

designs = [d for d in os.listdir(designs_dir) if os.path.isdir(os.path.join(designs_dir, d))]

# Track all expected netlists
expected_netlists = []

VERILOG_EXTS = {".v"}
SYSTEMVERILOG_EXTS = {".sv"}
VHDL_EXTS = {".vhd", ".vhdl"}
RTL_EXTS = VERILOG_EXTS | SYSTEMVERILOG_EXTS | VHDL_EXTS

def collect_rtl_files(design_path):
    """Return all supported RTL files below design_path, sorted for repeatability."""
    rtl_files = []
    for root, _, files in os.walk(design_path):
        for filename in files:
            ext = Path(filename).suffix.lower()
            if ext in RTL_EXTS:
                rtl_files.append(os.path.abspath(os.path.join(root, filename)))
    return sorted(rtl_files)


def classify_rtl_language(rtl_files):
    """Classify the design language based on file extensions."""
    has_v = any(Path(f).suffix.lower() in VERILOG_EXTS for f in rtl_files)
    has_sv = any(Path(f).suffix.lower() in SYSTEMVERILOG_EXTS for f in rtl_files)
    has_vhdl = any(Path(f).suffix.lower() in VHDL_EXTS for f in rtl_files)

    if has_vhdl and (has_v or has_sv):
        return "mixed"
    if has_vhdl:
        return "vhdl"
    if has_sv:
        # Treat .sv as SystemVerilog. A design can have both .v and .sv.
        return "sverilog"
    if has_v:
        return "verilog"
    return "unknown"


def write_rtl_filelist(design, rtl_files):
    """Write one path per line to avoid quoting problems with spaces in paths."""
    filelist_dir = os.path.abspath(os.path.join("synthesis_filelists"))
    os.makedirs(filelist_dir, exist_ok=True)
    filelist_path = os.path.join(filelist_dir, f"{design}.rtl_files.f")
    with open(filelist_path, "w", encoding="utf-8") as fp:
        for rtl_file in rtl_files:
            fp.write(rtl_file + "\n")
    return filelist_path

def guess_top_module(design):
    # Override problematic cases here
    top_overrides = {
        "aes": "aes_128",
        "des": "des",
        "edge": "Edge_Core",
        "ibex": "ibex_core", # "ibex_top",
        "open8": "Open8_CPU", # Open8
        "present": "PresentEnc",
        "sha3": "keccak",
        "basicrsa": "RSACypher" # rsa_top
    }
    return top_overrides.get(design, design)

designs = [
    d for d in os.listdir(designs_dir)
    if os.path.isdir(os.path.join(designs_dir, d))
]

for design in designs:
    design_path = os.path.join(designs_dir, design)
    rtl_files = collect_rtl_files(design_path)

    if not rtl_files:
        print(f"Skipping {design}: no Verilog/SystemVerilog files found")
        continue

    top_module = guess_top_module(design)
    rtl_language = classify_rtl_language(rtl_files)
    rtl_filelist = write_rtl_filelist(design, rtl_files)

    for speed in speeds:
        for (tool_path, tcl_script, tool_name, version_name) in tools:
            netlist_name = f"{design}.{tool_name}.{version_name}.{speed}.v"
            netlist_path = os.path.join(netlists_dir, netlist_name)
            netlist_gz_path = netlist_path + ".gz"
            expected_netlists.append((netlist_name, netlist_path))

            print(netlist_path)

            if os.path.exists(netlist_path) or os.path.exists(netlist_gz_path):
                print(f"Skipping '{design}' at speed '{speed}': netlist already exists.")
                continue

            if report_only:
                print(f"{netlist_name}: Netlist not found")
                continue

            print(f"\nSynthesizing '{design}' top={top_module} at {speed}")
            print(f"  RTL files: {len(rtl_files)}")
            print(f"  RTL filelist: {rtl_filelist}")

            env = os.environ.copy()
            env["DESIGN"] = design
            env["TOP_MODULE"] = top_module
            env["RTL_LANGUAGE"] = rtl_language
            env["SPEED"] = str(speed)
            env["NETLIST_DIR"] = os.path.abspath(netlists_dir)
            env["RTL_FILELIST"] = os.path.abspath(rtl_filelist)
            env["RUN_DIR"] = os.path.abspath(run_dir)
            env["DESIGN_ROOT"] = os.path.abspath(design_path)

            run_dir = os.path.join("run", f"{design}_{tool_name}_{version_name}_{speed}")
            os.makedirs(run_dir, exist_ok=True)

            try:
                result = subprocess.run(
                    [tool_path, "-f", os.path.abspath(tcl_script)],
                    cwd=run_dir,
                    env=env,
                    check=True,
                    # stdout=subprocess.PIPE,
                    # stderr=subprocess.PIPE,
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
