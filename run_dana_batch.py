#!/usr/bin/env python3

import argparse
import re
import shutil
import subprocess
from pathlib import Path
import csv
import json
import os

DANA_RUNTIME_PATTERN = re.compile(
    r"dataflow processing finished in\s+([0-9]+(?:\.[0-9]+)?)s"
)

def get_next_available_csv_path(results_dir, base_filename):
    """
    Returns the first available numbered CSV path.

    Example:
        base_filename = "summary_asap7_layout.csv"

        Existing:
            summary_asap7_layout_0.csv
            summary_asap7_layout_1.csv

        Returns:
            summary_asap7_layout_2.csv
    """
    base_path = Path(base_filename)
    stem = base_path.stem
    suffix = base_path.suffix

    number = 0

    while True:
        candidate = results_dir / f"{stem}_{number}{suffix}"

        if not candidate.exists():
            return candidate

        number += 1

def evaluate_groups_file(results_file, netlist_path, design_name, result_number, args):
    evaluator = Path("../evaluate_dana_groups.py")

    if not evaluator.is_file():
        raise FileNotFoundError(f"Could not find evaluator script: {evaluator}")

    cmd = [
        "python3",
        str(evaluator),
        str(results_file),
        "--json",
    ]

    print("Running evaluator:")
    print(" ".join(cmd))

    completed = subprocess.run(
        cmd,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        universal_newlines=True,
    )

    if completed.returncode != 0:
        print(f"WARNING: Evaluation failed for {results_file}")
        print(completed.stderr)
        return None

    metrics = json.loads(completed.stdout)

    row = {
        "result_number": result_number,
        "design": design_name,
        "netlist": str(netlist_path),
        "results_file": str(results_file),
        "library": args.library,
        "layout": "layout" if args.layout_analysis else "nolayout",
        "num_ffs": metrics["num_ffs"],
        "nmi": metrics["nmi"],
        "purity": metrics["purity"],
        "predicted_groups": metrics["predicted"]["num_clusters"],
        "ground_truth_regs": metrics["ground_truth"]["num_clusters"],
        "predicted_min_size": metrics["predicted"]["min_size"],
        "predicted_max_size": metrics["predicted"]["max_size"],
        "ground_truth_min_size": metrics["ground_truth"]["min_size"],
        "ground_truth_max_size": metrics["ground_truth"]["max_size"],
    }

    return row

def parse_args():
    parser = argparse.ArgumentParser(
        description="Run HAL/DANA on all Verilog/VHDL netlists under a benchmark folder."
    )

    parser.add_argument(
        "folder",
        help="Benchmark folder under hal/, e.g., resynth-benchmarks or asap7-dana-benchmarks",
    )

    parser.add_argument(
        "--layout-analysis",
        "--layout",
        action="store_true",
        dest="layout_analysis",
        help="Enable layout-aware DANA analysis using --layout-dir ../ff_coords/",
    )

    parser.add_argument(
        "--layout-dir",
        default="ff_coords",
        help="Select the directory for the FF coords, defaults to ../ff_coords"
    )

    parser.add_argument(
        "--library",
        required=True,
        choices=["lsi", "asap7"],
        help="Gate library to use: lsi or asap7",
    )

    parser.add_argument(
        "--output-dir",
        default="dana_results",
        help=(
            "Directory under hal/ where DANA output files and the summary CSV "
            "will be written. Default: dana_results"
        ),
    )

    return parser.parse_args()


def get_gate_library_arg(library_name):
    if library_name == "lsi":
        return "lsi_10k.hgl"
    if library_name == "asap7":
        return "plugins/gate_libraries/definitions/asap7sc7p5t.hgl"

    raise ValueError(f"Unsupported library: {library_name}")


def discover_netlists(search_root):
    """
    Find .v/.vhd/.vhdl files under search_root while skipping certain
    subdirectories.

    Returns a sorted list of netlist paths relative to hal/.
    """

    # ignored_dirs = {"soc", "simple_circuits"}
    ignored_dirs = {"simple_circuits"}
    netlists = []

    for root, dirs, files in os.walk(search_root):
        # Prevent os.walk from descending into ignored directories.
        dirs[:] = [d for d in dirs if d not in ignored_dirs]

        root = Path(root)

        for filename in files:
            # Have to make a dumb edge case here for opentitan 
            if Path(filename).suffix.lower() == ".v" or (filename == "opentitan_lsi_10k_synopsys.vhd"): # in [".v", ".vhd", ".vhdl"]:
                netlists.append(root / filename)

    return sorted(netlists)

def has_hal_project_for_netlist(netlist_path):
    """
    Checks whether a HAL project folder exists next to the netlist.

    Example:
        ae18_core.toolB.new.fast.v

    Project folder:
        ae18_core.toolB.new.fast/
            ae18_core.toolB.new.fast.project.json
    """
    netlist_stem = netlist_path.stem
    project_dir = netlist_path.parent / netlist_stem
    project_json = project_dir / ".project.json"
    # project_json = project_dir / f"{netlist_stem}.project.json"

    return project_dir.is_dir() and project_json.is_file(), project_dir


def extract_design_name(netlist_path):
    """
    Examples:
        des.toolB.new.fast_v21.v      -> des
        edge_lsi_10k_synopsys.v       -> edge
        ae18_core.toolB.new.fast.v    -> ae18
    """
    stem = netlist_path.stem

    # First split at dot, then split at underscore.
    first_dot_part = stem.split(".")[0]
    # design_name = first_dot_part.split("_")[0]

    return first_dot_part # design_name

def get_initial_result_number(results_dir):
    """
    Finds the highest leading number among files like:
        5_des_asap7_layout.txt
    and returns highest + 1.
    """
    max_num = -1

    pattern = re.compile(r"^(\d+)_.*_(lsi|asap7)_(layout|nolayout)\.txt$")

    for path in results_dir.iterdir():
        if not path.is_file():
            continue

        match = pattern.match(path.name)
        if match:
            num = int(match.group(1))
            max_num = max(max_num, num)

    return max_num + 1


def run_dana(netlist_path, args, result_number):
    gate_library = get_gate_library_arg(args.library)

    has_project, project_dir = has_hal_project_for_netlist(netlist_path)

    cmd = ["./build/bin/hal"]

    if has_project:
        cmd.extend(["-p", str(netlist_path)])
    else:
        cmd.extend(["-i", str(netlist_path)])

    cmd.extend([
        "--dataflow",
        "--path",
        args.output_dir,
        "--gate-library",
        gate_library,
    ])

    if args.layout_analysis:
        cmd.extend(["--layout-dir", f"../{args.layout_dir}/"])

    print("\nRunning command:")
    print(" ".join(cmd))

    design_name = extract_design_name(netlist_path)

    # Run HAL/DANA while capturing its output.
    #
    # stderr is redirected to stdout so that we catch the runtime line
    # regardless of which stream HAL's logging system uses.
    #
    # Each line is immediately printed again so that the console behavior
    # remains essentially the same as before.
    process = subprocess.Popen(
        cmd,
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
        universal_newlines=True,
        bufsize=1,
    )

    dana_runtime = None

    for line in process.stdout:
        print(line, end="")

        runtime_match = DANA_RUNTIME_PATTERN.search(line)

        if runtime_match:
            dana_runtime = float(runtime_match.group(1))

    return_code = process.wait()

    # Record the runtime separately from evaluation results. This way,
    # we still retain the DANA runtime even if the evaluation script
    # subsequently fails.
    runtime_row = None

    if dana_runtime is not None:
        runtime_row = {
            "design": design_name,
            "netlist": str(netlist_path),
            "runtime_seconds": dana_runtime,
        }

        print(
            f"\nRecorded DANA runtime for {design_name}: "
            f"{dana_runtime:.2f} s"
        )
    else:
        print(
            f"\nWARNING: Could not find DANA runtime in the output "
            f"for {netlist_path}"
        )

    if return_code != 0:
        print(f"WARNING: DANA failed for {netlist_path}")
        return None, runtime_row

    results_dir = Path(args.output_dir)
    results_dir.mkdir(parents=True, exist_ok=True)
    groups_file = results_dir / "groups.txt"

    if not groups_file.is_file():
        print(
            f"WARNING: DANA finished but groups.txt was not found "
            f"for {netlist_path}"
        )
        return None, runtime_row

    layout_tag = "layout" if args.layout_analysis else "nolayout"

    new_name = (
        f"{result_number}_{design_name}_"
        f"{args.library}_{layout_tag}.txt"
    )
    new_path = results_dir / new_name

    shutil.move(str(groups_file), str(new_path))

    print(f"Saved result: {new_path}")

    eval_row = evaluate_groups_file(
        results_file=new_path,
        netlist_path=netlist_path,
        design_name=design_name,
        result_number=result_number,
        args=args,
    )

    # Also put the DANA runtime in the evaluation summary CSV.
    if eval_row is not None:
        eval_row["runtime_seconds"] = dana_runtime

    return eval_row, runtime_row


def main():
    args = parse_args()

    project_root = Path.cwd()
    hal_root = project_root / "hal"

    if not hal_root.is_dir():
        raise FileNotFoundError(f"Could not find hal directory at: {hal_root}")

    # Treat hal/ as the root from here on out.
    import os
    os.chdir(hal_root)

    search_root = Path(args.folder)

    if not search_root.is_dir():
        raise FileNotFoundError(f"Could not find benchmark folder under hal/: {search_root}")

    results_dir = Path(args.output_dir)
    results_dir.mkdir(exist_ok=True)

    netlists = discover_netlists(search_root)

    if not netlists:
        print(f"No .v/.vhd/.vhdl files found under {search_root}")
        return

    print(f"Found {len(netlists)} netlist(s).")

    next_result_number = get_initial_result_number(results_dir)

    all_eval_rows = []
    all_runtime_rows = []

    for netlist_path in netlists:
        eval_row, runtime_row = run_dana(
            netlist_path,
            args,
            next_result_number,
        )

        if runtime_row is not None:
            all_runtime_rows.append(runtime_row)

        if eval_row is not None:
            all_eval_rows.append(eval_row)
            next_result_number += 1

    if all_eval_rows:
        base_summary_filename = (
            f"summary_{args.library}_"
            f"{'layout' if args.layout_analysis else 'nolayout'}.csv"
        )

        summary_csv = get_next_available_csv_path(
            results_dir,
            base_summary_filename,
        )

        with summary_csv.open("w", newline="", encoding="utf-8") as f:
            writer = csv.DictWriter(
                f,
                fieldnames=list(all_eval_rows[0].keys()),
            )
            writer.writeheader()
            writer.writerows(all_eval_rows)

        print(f"\nSaved evaluation summary: {summary_csv}")

    # ------------------------------------------------------------
    # Print DANA runtime statistics
    # ------------------------------------------------------------

    if all_runtime_rows:
        print("\n" + "=" * 80)
        print("DANA RUNTIME SUMMARY")
        print("=" * 80)

        for row in all_runtime_rows:
            print(
                f"{row['design']:<30} "
                f"{row['runtime_seconds']:>10.2f} s"
            )

        average_runtime = (
            sum(row["runtime_seconds"] for row in all_runtime_rows)
            / len(all_runtime_rows)
        )

        longest = max(
            all_runtime_rows,
            key=lambda row: row["runtime_seconds"],
        )

        print("-" * 80)
        print(
            f"Average runtime:       {average_runtime:.2f} s"
        )
        print(
            f"Longest runtime:       {longest['runtime_seconds']:.2f} s"
        )
        print(
            f"Longest-running design: {longest['design']}"
        )
        print(
            f"Netlist:               {longest['netlist']}"
        )
        print("=" * 80)
    else:
        print("\nWARNING: No DANA runtimes were recorded.")


if __name__ == "__main__":
    main()