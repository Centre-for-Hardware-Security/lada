#!/usr/bin/env python3
"""
Synthesize RESynth RTL designs whose gate counts satisfy a selected range.

The script reads:

    ../../resynth/netlists/README.md

and extracts the unique design names from the "Individual Netlist Metrics"
Markdown table. Gate counts from different synthesis configurations are grouped
by design, and the median gate count is used by default.

Selected RTL is read from:

    ../../resynth/designs/<design_name>/

The synthesis Tcl script is expected to be in the same directory as this
Python script.
"""

import argparse
import os
import re
import statistics
import subprocess
import sys
from collections import defaultdict
from pathlib import Path


MIN_GATES = 1000 # 10000
MAX_GATES = 200000 # 100000

VERILOG_EXTS = {".v"}
SYSTEMVERILOG_EXTS = {".sv"}
VHDL_EXTS = {".vhd", ".vhdl"}
RTL_EXTS = VERILOG_EXTS | SYSTEMVERILOG_EXTS | VHDL_EXTS

DC_NEW_PATH = "/afs/ece/support/synopsys/synopsys.release/Foundation-V/syn/V-2023.12-SP5-3/linux64/syn/bin/dc_shell-xg-t"

TOOLS = [
    (DC_NEW_PATH, "DC_new.tcl", "toolB", "new"),
]

SPEEDS = ["fast"]

TOP_OVERRIDES = {
    # Add entries here when automatic detection selects the wrong module.
    "aes": "aes_128",
    "des": "des",
    "edge": "Edge_Core",
    "ibex": "ibex_top",
    "open8": "Open8_CPU",
    "present": "PresentEnc",
    "sha3": "keccak",
    "basicrsa": "RSACypher",
}

MODULE_RE = re.compile(r"\bmodule\s+(?:automatic\s+)?([A-Za-z_][A-Za-z0-9_$]*)\b")
ENTITY_RE = re.compile(r"\bentity\s+([A-Za-z_][A-Za-z0-9_]*)\s+is\b", re.IGNORECASE)


def parse_arguments():
    parser = argparse.ArgumentParser(description="Synthesize selected RESynth RTL designs.")
    parser.add_argument("-report", "--report", action="store_true", help="Report missing netlists without running synthesis.")
    parser.add_argument("--min-gates", type=int, default=MIN_GATES, help="Exclusive lower gate-count limit. Default: 1000")
    parser.add_argument("--max-gates", type=int, default=MAX_GATES, help="Inclusive upper gate-count limit. Default: 100000")
    # parser.add_argument(
    #     "--gate-policy",
    #     choices=["median", "any", "all"],
    #     default="median",
    #     help="How repeated gate counts for one design are evaluated. Default: median",
    # )
    parser.add_argument("--list-only", action="store_true", help="Print selected designs without running synthesis.")
    return parser.parse_args()


def parse_readme_gate_counts(readme_path):
    """Read gate counts only from toolB/new/fast rows."""
    gate_counts = {}

    with readme_path.open("r", encoding="utf-8", errors="replace") as fp:
        for line in fp:
            line = line.strip()
            if not line.startswith("|"):
                continue

            columns = [column.strip() for column in line.strip("|").split("|")]
            if len(columns) < 7 or columns[0] in {"Design Name", "-------------"}:
                continue

            design_name = columns[0]
            tool = columns[1]
            age = columns[2]
            speed = columns[3]
            gate_text = columns[4].replace(",", "")

            if tool != "toolB" or age != "new" or speed != "fast":
                continue

            try:
                gate_count = int(gate_text)
            except ValueError:
                continue

            if design_name in gate_counts:
                raise ValueError(
                    "Duplicate toolB/new/fast entry for design '{}': {} and {}".format(
                        design_name, gate_counts[design_name], gate_count
                    )
                )

            gate_counts[design_name] = gate_count

    if not gate_counts:
        raise ValueError("No toolB/new/fast gate counts were found in {}".format(readme_path))

    return gate_counts


def design_passes_gate_filter(counts, min_gates, max_gates, policy):
    in_range = lambda count: min_gates <= count <= max_gates

    if policy == "median":
        return in_range(statistics.median(counts))
    if policy == "any":
        return any(in_range(count) for count in counts)
    if policy == "all":
        return all(in_range(count) for count in counts)

    raise ValueError("Unknown gate-selection policy: {}".format(policy))

def select_designs(gate_counts, min_gates, max_gates):
    selected = {}

    for design_name, gate_count in gate_counts.items():
        if min_gates <= gate_count <= max_gates:
            selected[design_name] = gate_count

    return selected

# def select_designs(gate_counts, min_gates, max_gates, policy):
#     selected = {}

#     for design_name, counts in gate_counts.items():
#         if design_passes_gate_filter(counts, min_gates, max_gates, policy):
#             selected[design_name] = {
#                 "median": statistics.median(counts),
#                 "minimum": min(counts),
#                 "maximum": max(counts),
#                 "samples": len(counts),
#             }

#     return selected


def find_design_directories(designs_root):
    """Return exact-name and lowercase-name indexes for design directories."""
    exact = {}
    lowercase = {}

    for path in designs_root.iterdir():
        if not path.is_dir():
            continue

        exact[path.name] = path
        lowercase.setdefault(path.name.lower(), []).append(path)

    return exact, lowercase


def match_design_directory(design_name, exact_dirs, lowercase_dirs):
    """Match a README design name to its RTL directory."""
    if design_name in exact_dirs:
        return exact_dirs[design_name]

    matches = lowercase_dirs.get(design_name.lower(), [])

    if len(matches) == 1:
        print("Case-insensitive directory match: {} -> {}".format(design_name, matches[0].name))
        return matches[0]

    if len(matches) > 1:
        print("Ambiguous case-insensitive directory matches for {}: {}".format(
            design_name, ", ".join(path.name for path in matches)
        ))

    return None


def collect_rtl_files(design_path):
    """Return all supported RTL files below design_path, sorted for repeatability."""
    rtl_files = []

    for root, _, files in os.walk(str(design_path)):
        for filename in files:
            path = Path(root) / filename
            if path.suffix.lower() in RTL_EXTS:
                rtl_files.append(path.resolve())

    return sorted(rtl_files, key=lambda path: str(path))


def classify_rtl_language(rtl_files):
    has_v = any(path.suffix.lower() in VERILOG_EXTS for path in rtl_files)
    has_sv = any(path.suffix.lower() in SYSTEMVERILOG_EXTS for path in rtl_files)
    has_vhdl = any(path.suffix.lower() in VHDL_EXTS for path in rtl_files)

    if has_vhdl and (has_v or has_sv):
        return "mixed"
    if has_vhdl:
        return "vhdl"
    if has_sv:
        return "sverilog"
    if has_v:
        return "verilog"
    return "unknown"


def remove_verilog_comments(text):
    text = re.sub(r"/\*.*?\*/", "", text, flags=re.DOTALL)
    return re.sub(r"//.*?$", "", text, flags=re.MULTILINE)


def find_declared_modules(rtl_files):
    """Return declared Verilog/SystemVerilog modules and VHDL entities."""
    declarations = []

    for rtl_file in rtl_files:
        try:
            text = rtl_file.read_text(encoding="utf-8", errors="replace")
        except OSError as exc:
            print("Warning: could not read {}: {}".format(rtl_file, exc))
            continue

        suffix = rtl_file.suffix.lower()

        if suffix in VERILOG_EXTS | SYSTEMVERILOG_EXTS:
            clean_text = remove_verilog_comments(text)
            names = MODULE_RE.findall(clean_text)
        elif suffix in VHDL_EXTS:
            names = ENTITY_RE.findall(text)
        else:
            names = []

        for name in names:
            declarations.append((name, rtl_file))

    return declarations


def choose_top_module(design_name, design_path, rtl_files):
    """
    Infer the top module using, in order:

      1. Explicit override
      2. Exact design-directory-name match
      3. Case-insensitive directory-name match
      4. Exact RTL filename-stem match
      5. Module name containing "top"
      6. Only declared module
      7. First declared module, with a warning
    """
    if design_name in TOP_OVERRIDES:
        return TOP_OVERRIDES[design_name], "override"

    if design_path.name in TOP_OVERRIDES:
        return TOP_OVERRIDES[design_path.name], "override"

    declarations = find_declared_modules(rtl_files)
    module_names = []
    module_to_files = defaultdict(list)

    for module_name, rtl_file in declarations:
        if module_name not in module_names:
            module_names.append(module_name)
        module_to_files[module_name].append(rtl_file)

    if not module_names:
        return design_path.name, "fallback to directory name; no module declaration found"

    preferred_names = [design_name, design_path.name]

    for preferred in preferred_names:
        if preferred in module_names:
            return preferred, "exact design-name match"

    for preferred in preferred_names:
        matches = [name for name in module_names if name.lower() == preferred.lower()]
        if len(matches) == 1:
            return matches[0], "case-insensitive design-name match"

    filename_stems = {path.stem for path in rtl_files}

    for module_name in module_names:
        if module_name in filename_stems:
            matching_files = module_to_files[module_name]
            if any(path.stem == design_name or path.stem == design_path.name for path in matching_files):
                return module_name, "matching RTL filename"

    top_candidates = [name for name in module_names if re.search(r"(^top$|_top$|^top_|top)", name, re.IGNORECASE)]

    if len(top_candidates) == 1:
        return top_candidates[0], "single module containing 'top'"

    if top_candidates:
        ranked = sorted(top_candidates, key=lambda name: (
            0 if name.lower() == design_name.lower() else 1,
            0 if name.lower().endswith("_top") else 1,
            len(name),
            name.lower(),
        ))
        return ranked[0], "ranked module containing 'top'"

    if len(module_names) == 1:
        return module_names[0], "only declared module"

    return module_names[0], "WARNING: first of {} declared modules".format(len(module_names))


def write_rtl_filelist(filelist_root, design_name, rtl_files):
    filelist_root.mkdir(parents=True, exist_ok=True)
    filelist_path = filelist_root / "{}.rtl_files.f".format(design_name)

    with filelist_path.open("w", encoding="utf-8") as fp:
        for rtl_file in rtl_files:
            fp.write(str(rtl_file) + "\n")

    return filelist_path.resolve()


def netlist_exists(netlist_path):
    return netlist_path.exists() or Path(str(netlist_path) + ".gz").exists()


def main():
    args = parse_arguments()

    script_dir = Path(__file__).resolve().parent
    resynth_root = (script_dir / "../../resynth").resolve()
    readme_path = resynth_root / "netlists" / "README.md"
    designs_root = resynth_root / "designs"

    output_netlists_root = script_dir / "netlists"
    runs_root = script_dir / "run"
    filelists_root = script_dir / "synthesis_filelists"

    if not readme_path.is_file():
        sys.exit("README not found: {}".format(readme_path))

    if not designs_root.is_dir():
        sys.exit("Designs directory not found: {}".format(designs_root))

    output_netlists_root.mkdir(parents=True, exist_ok=True)
    runs_root.mkdir(parents=True, exist_ok=True)

    gate_counts = parse_readme_gate_counts(readme_path)
    selected_designs = select_designs(gate_counts, args.min_gates, args.max_gates)
    # selected_designs = select_designs(gate_counts, args.min_gates, args.max_gates, args.gate_policy)
    exact_dirs, lowercase_dirs = find_design_directories(designs_root)

    print("README designs found: {}".format(len(gate_counts)))
    # print("Gate policy: {}".format(args.gate_policy))
    print("Gate range: {} < gates <= {}".format(args.min_gates, args.max_gates))
    print("Selected designs: {}".format(len(selected_designs)))
    print()

    matched_designs = []
    missing_design_dirs = []

    for design_name in sorted(selected_designs, key=str.lower):
        design_path = match_design_directory(design_name, exact_dirs, lowercase_dirs)

        if design_path is None:
            missing_design_dirs.append(design_name)
            continue

        matched_designs.append((design_name, design_path))

        gate_count = selected_designs[design_name]
        print("{:<28} gates={:>7}  directory={}".format(design_name, gate_count, design_path.name))
        # stats = selected_designs[design_name]
        # print("{:<28} median={:>9.1f}  range={:>7}-{:>7}  directory={}".format(
        #     design_name, stats["median"], stats["minimum"], stats["maximum"], design_path.name
        # ))

    if missing_design_dirs:
        print("\nSelected README designs without matching RTL directories:")
        for design_name in missing_design_dirs:
            print("  - {}".format(design_name))

    if args.list_only:
        print("\nList-only mode; synthesis was not run.")
        return

    expected_netlists = []
    synthesized_count = 0
    skipped_count = 0
    failed_count = 0

    for design_name, design_path in matched_designs:
        rtl_files = collect_rtl_files(design_path)

        if not rtl_files:
            print("\nSkipping {}: no supported RTL files found in {}".format(design_name, design_path))
            continue

        rtl_language = classify_rtl_language(rtl_files)
        top_module, top_reason = choose_top_module(design_name, design_path, rtl_files)
        rtl_filelist = write_rtl_filelist(filelists_root, design_name, rtl_files)

        for speed in SPEEDS:
            for tool_path, tcl_name, tool_name, version_name in TOOLS:
                tcl_script = (script_dir / tcl_name).resolve()
                netlist_name = "{}.{}.{}.{}.v".format(design_name, tool_name, version_name, speed)
                netlist_path = output_netlists_root / netlist_name
                expected_netlists.append((netlist_name, netlist_path))

                if netlist_exists(netlist_path):
                    print("\nSkipping {}: {} or its .gz version already exists.".format(design_name, netlist_name))
                    skipped_count += 1
                    continue

                if args.report:
                    print("\n{}: netlist not found".format(netlist_name))
                    continue

                if not tcl_script.is_file():
                    print("\nError: synthesis Tcl script not found: {}".format(tcl_script))
                    failed_count += 1
                    continue

                if not Path(tool_path).is_file():
                    print("\nError: synthesis tool not found: {}".format(tool_path))
                    failed_count += 1
                    continue

                design_run_dir = runs_root / "{}_{}_{}_{}".format(design_name, tool_name, version_name, speed)
                design_run_dir.mkdir(parents=True, exist_ok=True)

                env = os.environ.copy()
                env["DESIGN"] = design_name
                env["TOP_MODULE"] = top_module
                env["RTL_LANGUAGE"] = rtl_language
                env["SPEED"] = str(speed)
                env["NETLIST_DIR"] = str(output_netlists_root.resolve())
                env["RTL_FILELIST"] = str(rtl_filelist)
                env["RUN_DIR"] = str(design_run_dir.resolve())
                env["DESIGN_ROOT"] = str(design_path.resolve())

                print("\nSynthesizing '{}' at speed '{}'".format(design_name, speed))
                print("  RTL directory: {}".format(design_path))
                print("  RTL files: {}".format(len(rtl_files)))
                print("  RTL language: {}".format(rtl_language))
                print("  Top module: {} ({})".format(top_module, top_reason))
                print("  RTL filelist: {}".format(rtl_filelist))
                print("  Output: {}".format(netlist_path))

                try:
                    subprocess.run(
                        [tool_path, "-f", str(tcl_script)],
                        cwd=str(design_run_dir),
                        env=env,
                        check=True,
                        universal_newlines=True,
                    )
                    synthesized_count += 1
                except subprocess.CalledProcessError as exc:
                    print("Synthesis failed for {} at speed {} with return code {}.".format(
                        design_name, speed, exc.returncode
                    ))
                    failed_count += 1
                except OSError as exc:
                    print("Could not start synthesis for {}: {}".format(design_name, exc))
                    failed_count += 1

    missing_netlists = []

    for netlist_name, netlist_path in expected_netlists:
        if not netlist_exists(netlist_path):
            missing_netlists.append(netlist_name)

    print("\nSummary")
    print("-------")
    print("Unique README designs:       {}".format(len(gate_counts)))
    print("Selected by gate count:      {}".format(len(selected_designs)))
    print("Matched RTL directories:     {}".format(len(matched_designs)))
    print("Missing RTL directories:     {}".format(len(missing_design_dirs)))
    print("Successfully synthesized:    {}".format(synthesized_count))
    print("Skipped existing netlists:   {}".format(skipped_count))
    print("Synthesis failures:          {}".format(failed_count))
    print("Still-missing netlists:      {}".format(len(missing_netlists)))

    if missing_netlists:
        print("\nMissing netlists:")
        for netlist_name in missing_netlists:
            print("  - {}".format(netlist_name))


if __name__ == "__main__":
    main()