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

HEADER_EXTS = {".svh", ".vh"}

# def collect_rtl_files(design_path):
#     """Return all supported RTL files below design_path, sorted for repeatability."""
#     rtl_files = []
#     for root, _, files in os.walk(design_path):
#         for filename in files:
#             ext = Path(filename).suffix.lower()
#             if ext in RTL_EXTS:
#                 rtl_files.append(os.path.abspath(os.path.join(root, filename)))
#     return sorted(rtl_files)

def find_manifest(design_path, candidate_names):
    """
    Find a manifest file.

    Checks the design root first, then searches recursively. Root-level
    manifests take precedence because they are normally authoritative.
    """
    design_path = os.path.abspath(design_path)

    for name in candidate_names:
        candidate = os.path.join(design_path, name)
        if os.path.isfile(candidate):
            return candidate

    matches = []

    for root, _, files in os.walk(design_path):
        for name in candidate_names:
            if name in files:
                matches.append(os.path.join(root, name))

    if not matches:
        return None

    # Prefer the shallowest match, then sort for repeatability.
    matches.sort(
        key=lambda path: (
            len(Path(path).relative_to(design_path).parts),
            path,
        )
    )

    return os.path.abspath(matches[0])

def read_path_manifest(manifest_path, design_path):
    """
    Read paths from a one-entry-per-line manifest.

    Relative paths are resolved first relative to the manifest directory,
    then relative to the design root.
    """
    resolved_paths = []
    manifest_dir = os.path.dirname(os.path.abspath(manifest_path))
    design_root = os.path.abspath(design_path)

    with open(manifest_path, "r", encoding="utf-8") as fp:
        for raw_line in fp:
            line = raw_line.strip()

            if not line or line.startswith("#"):
                continue

            # Ignore common compiler/file-list switches.
            if line.startswith(("-D", "+define+")):
                continue

            # Support include-directory entries if this function is used
            # on a mixed .f file.
            if line.startswith("+incdir+"):
                line = line[len("+incdir+"):]

            elif line.startswith("-I"):
                line = line[2:].strip()

            if not line:
                continue

            if os.path.isabs(line):
                candidate = os.path.normpath(line)
            else:
                candidate = os.path.normpath(
                    os.path.join(manifest_dir, line)
                )

                if not os.path.exists(candidate):
                    candidate = os.path.normpath(
                        os.path.join(design_root, line)
                    )

            resolved_paths.append(os.path.abspath(candidate))

    return resolved_paths

def unique_existing_directories(paths):
    """Remove duplicates while preserving order."""
    result = []
    seen = set()

    for path in paths:
        path = os.path.abspath(path)

        if not os.path.isdir(path):
            continue

        key = os.path.normcase(path)

        if key in seen:
            continue

        seen.add(key)
        result.append(path)

    return result

def collect_include_dirs(design_path, rtl_files):
    """
    Collect include directories for any RTL design.

    Sources:
      1. Explicit include-directory manifest, when present.
      2. Directories containing compiled RTL files.
      3. Directories containing .svh or .vh headers.
      4. The design root itself.

    This is not OpenTitan-specific.
    """
    design_path = os.path.abspath(design_path)

    include_dirs = [design_path]

    include_manifest = find_manifest(
        design_path,
        [
            "include_dirs.f",
            "include_paths.f",
            "includes.f",
            "incdirs.f",
        ],
    )

    if include_manifest:
        print(f"  Using include manifest: {include_manifest}")

        for path in read_path_manifest(
            include_manifest,
            design_path,
        ):
            if os.path.isdir(path):
                include_dirs.append(path)
            else:
                print(
                    f"  WARNING: include directory does not exist: {path}"
                )

    # Every compiled source directory is a reasonable include location.
    for rtl_file in rtl_files:
        include_dirs.append(os.path.dirname(rtl_file))

    # Find header-only directories.
    for root, _, files in os.walk(design_path):
        if any(
            Path(filename).suffix.lower() in HEADER_EXTS
            for filename in files
        ):
            include_dirs.append(os.path.abspath(root))

    return unique_existing_directories(include_dirs)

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

def collect_rtl_files(design_path):
    """
    Return RTL files for any design.

    If an ordered file manifest exists, preserve its order.
    Otherwise recursively find RTL files and sort them.
    """
    manifest_path = find_manifest(
        design_path,
        [
            "rtl_files.f",
            "filelist.f",
            "files.f",
            "sources.f",
            "rtl.f",
        ],
    )

    if manifest_path:
        print(f"  Using ordered RTL manifest: {manifest_path}")

        rtl_files = []
        missing_files = []

        for path in read_path_manifest(manifest_path, design_path):
            ext = Path(path).suffix.lower()

            if ext not in RTL_EXTS:
                continue

            if os.path.isfile(path):
                rtl_files.append(path)
            else:
                missing_files.append(path)

        if missing_files:
            print("  WARNING: files missing from RTL manifest:")
            for path in missing_files:
                print(f"    {path}")

        if rtl_files:
            return rtl_files, manifest_path

        print(
            "  WARNING: manifest contained no usable RTL files; "
            "using recursive scan"
        )

    rtl_files = []

    for root, _, files in os.walk(design_path):
        for filename in files:
            ext = Path(filename).suffix.lower()

            if ext in RTL_EXTS:
                rtl_files.append(
                    os.path.abspath(os.path.join(root, filename))
                )

    return sorted(rtl_files), None

def write_include_filelist(design, include_dirs):
    filelist_dir = os.path.abspath("synthesis_filelists")
    os.makedirs(filelist_dir, exist_ok=True)

    include_file_path = os.path.join(
        filelist_dir,
        f"{design}.include_dirs.f",
    )

    with open(include_file_path, "w", encoding="utf-8") as fp:
        for directory in include_dirs:
            fp.write(directory + "\n")

    return include_file_path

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
        "basicrsa": "RSACypher", # rsa_top
        "opentitan": "top_earlgrey"
    }
    return top_overrides.get(design, design)

designs = [
    d for d in os.listdir(designs_dir)
    if os.path.isdir(os.path.join(designs_dir, d))
]

for design in designs:
    design_path = os.path.join(designs_dir, design)
    rtl_files, source_manifest = collect_rtl_files(design_path)
    # rtl_files = collect_rtl_files(design_path)

    include_dirs = collect_include_dirs(design_path, rtl_files)
    include_filelist = write_include_filelist(design, include_dirs)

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

            env["RTL_INCLUDE_FILELIST"] = os.path.abspath(include_filelist)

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
