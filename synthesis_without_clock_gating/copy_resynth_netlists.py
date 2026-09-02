#!/usr/bin/env python3
"""
Copy RESynth netlists whose gate counts fall within a selected range.

The script reads:

    ../../resynth/netlists/README.md

and uses the gate count from the toolB/new/fast row for each design.

For every selected design, it looks for the corresponding existing netlist in:

    ../../resynth/netlists/

using the name:

    <design_name>.toolB.new.fast.v

or, if the uncompressed file is not present:

    <design_name>.toolB.new.fast.v.gz

Selected netlists are copied into:

    ./netlists/

where "./" is the directory containing this Python script.

No synthesis is performed.
"""

import argparse
import shutil
import sys
from pathlib import Path


MIN_GATES = 1000
MAX_GATES = 200000

TOOL = "toolB"
AGE = "new"
SPEED = "fast"


def parse_arguments():
    parser = argparse.ArgumentParser(
        description="Copy selected RESynth netlists without running synthesis."
    )
    parser.add_argument(
        "--min-gates",
        type=int,
        default=MIN_GATES,
        help="Inclusive lower gate-count limit. Default: {}".format(MIN_GATES),
    )
    parser.add_argument(
        "--max-gates",
        type=int,
        default=MAX_GATES,
        help="Inclusive upper gate-count limit. Default: {}".format(MAX_GATES),
    )
    parser.add_argument(
        "--list-only",
        action="store_true",
        help="Print selected designs and source netlists without copying them.",
    )
    parser.add_argument(
        "--overwrite",
        action="store_true",
        help="Overwrite a netlist if it already exists in the destination folder.",
    )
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

            if tool != TOOL or age != AGE or speed != SPEED:
                continue

            try:
                gate_count = int(gate_text)
            except ValueError:
                continue

            if design_name in gate_counts:
                raise ValueError(
                    "Duplicate {}/{}/{} entry for design '{}': {} and {}".format(
                        TOOL,
                        AGE,
                        SPEED,
                        design_name,
                        gate_counts[design_name],
                        gate_count,
                    )
                )

            gate_counts[design_name] = gate_count

    if not gate_counts:
        raise ValueError(
            "No {}/{}/{} gate counts were found in {}".format(
                TOOL, AGE, SPEED, readme_path
            )
        )

    return gate_counts


def select_designs(gate_counts, min_gates, max_gates):
    """Return designs whose gate count is within the inclusive range."""
    return {
        design_name: gate_count
        for design_name, gate_count in gate_counts.items()
        if min_gates <= gate_count <= max_gates
    }


def find_source_netlist(source_root, design_name):
    """
    Find the existing toolB/new/fast netlist for a design.

    Prefer the uncompressed .v file, then try .v.gz.
    """
    base_name = "{}.{}.{}.{}.v".format(design_name, TOOL, AGE, SPEED)

    uncompressed = source_root / base_name
    compressed = source_root / (base_name + ".gz")

    if uncompressed.is_file():
        return uncompressed

    if compressed.is_file():
        return compressed

    return None


def main():
    args = parse_arguments()

    if args.min_gates > args.max_gates:
        sys.exit(
            "Error: --min-gates ({}) cannot be greater than --max-gates ({}).".format(
                args.min_gates, args.max_gates
            )
        )

    script_dir = Path(__file__).resolve().parent
    resynth_root = (script_dir / "../../resynth").resolve()

    source_netlists_root = resynth_root / "netlists"
    readme_path = source_netlists_root / "README.md"

    # Destination folder is at the same level as this Python script.
    output_netlists_root = script_dir / "netlists"

    if not readme_path.is_file():
        sys.exit("README not found: {}".format(readme_path))

    if not source_netlists_root.is_dir():
        sys.exit("RESynth netlists directory not found: {}".format(source_netlists_root))

    try:
        gate_counts = parse_readme_gate_counts(readme_path)
    except (OSError, ValueError) as exc:
        sys.exit("Error reading gate counts: {}".format(exc))

    selected_designs = select_designs(
        gate_counts,
        args.min_gates,
        args.max_gates,
    )

    print("README designs found: {}".format(len(gate_counts)))
    print(
        "Gate range: {} <= gates <= {}".format(
            args.min_gates,
            args.max_gates,
        )
    )
    print("Netlist configuration: {}/{}/{}".format(TOOL, AGE, SPEED))
    print("Selected designs: {}".format(len(selected_designs)))
    print()

    found_netlists = []
    missing_netlists = []

    for design_name in sorted(selected_designs, key=str.lower):
        gate_count = selected_designs[design_name]
        source_path = find_source_netlist(source_netlists_root, design_name)

        if source_path is None:
            missing_netlists.append(design_name)
            print(
                "{:<28} gates={:>7}  MISSING NETLIST".format(
                    design_name,
                    gate_count,
                )
            )
            continue

        found_netlists.append((design_name, gate_count, source_path))

        print(
            "{:<28} gates={:>7}  source={}".format(
                design_name,
                gate_count,
                source_path.name,
            )
        )

    if args.list_only:
        print("\nList-only mode; no files were copied.")
    else:
        output_netlists_root.mkdir(parents=True, exist_ok=True)

        copied_count = 0
        skipped_count = 0
        failed_count = 0

        print("\nCopying netlists to: {}".format(output_netlists_root.resolve()))

        for design_name, gate_count, source_path in found_netlists:
            destination_path = output_netlists_root / source_path.name

            if destination_path.exists() and not args.overwrite:
                print("Skipping existing: {}".format(destination_path.name))
                skipped_count += 1
                continue

            try:
                shutil.copy2(str(source_path), str(destination_path))
                print("Copied: {} -> {}".format(source_path.name, destination_path))
                copied_count += 1
            except OSError as exc:
                print("Failed to copy {}: {}".format(source_path, exc))
                failed_count += 1

        print("\nSummary")
        print("-------")
        print("Unique README designs:       {}".format(len(gate_counts)))
        print("Selected by gate count:      {}".format(len(selected_designs)))
        print("Source netlists found:       {}".format(len(found_netlists)))
        print("Source netlists missing:     {}".format(len(missing_netlists)))
        print("Successfully copied:         {}".format(copied_count))
        print("Skipped existing files:      {}".format(skipped_count))
        print("Copy failures:               {}".format(failed_count))

    if missing_netlists:
        print("\nSelected designs with no matching source netlist:")
        for design_name in missing_netlists:
            print("  - {}".format(design_name))


if __name__ == "__main__":
    main()
