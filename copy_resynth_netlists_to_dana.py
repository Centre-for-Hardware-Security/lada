#!/usr/bin/env python3

import argparse
import gzip
import shutil
import subprocess
from pathlib import Path


DANA_DESIGNS = {
    "aes",
    "basicrsa",
    "des",
    "edge",
    "ibex",
    "open8",
    "opentitan",
    "present",
    "sha3",
}


def extract_design_name(def_path):
    """
    Extract the design name from a DEF filename such as:

        aes_cypher.toolB.new.fast_v21.def -> aes_cypher
    """
    filename = def_path.name

    if ".tool" not in filename:
        return None

    return filename.split(".tool", 1)[0]


def collect_layout_designs(layout_dir, dana_benchmarks):
    """Return a dictionary mapping design name to its DEF file."""
    designs = {}

    for def_path in layout_dir.glob("*.def"):
        design = extract_design_name(def_path)

        if design is None:
            print("Skipping unrecognized DEF filename: {}".format(def_path.name))
            continue

        if not dana_benchmarks and design in DANA_DESIGNS:
            print("Skipping existing DANA benchmark: {}".format(design))
            continue
        elif dana_benchmarks and design not in DANA_DESIGNS:
            print("Skipping resynth benchmark: {}".format(design))
            continue

        designs[design] = def_path.resolve()

    return designs


def decompress_netlist(source_path, destination_path):
    """Decompress a .v.gz netlist to a .v file."""
    with gzip.open(str(source_path), "rb") as compressed_file:
        with destination_path.open("wb") as output_file:
            shutil.copyfileobj(compressed_file, output_file)


def main():
    parser = argparse.ArgumentParser(
        description=(
            "Create HAL RESynth benchmark folders, extract DEF FF coordinates, "
            "and decompress toolB/new/fast netlists."
        )
    )

    parser.add_argument(
        "--layout-dir",
        type=Path,
        default=Path("layout_data"),
        help="Directory containing DEF files. Default: layout_data",
    )

    parser.add_argument(
        "--netlists-dir",
        type=Path,
        default=Path("synthesis/netlists"),
        help="Directory containing compressed netlists. Default: synthesis/netlists",
    )

    parser.add_argument(
        "--output-dir",
        type=Path,
        default=Path("hal/resynth-benchmarks"),
        help="Destination benchmark directory. Default: hal/resynth-benchmarks",
    )

    parser.add_argument(
        "--pre-exist-dir",
        type=Path,
        default=Path("hal/resynth-benchmarks"),
        help="Skip any file that's already in this directory. Default: hal/resynth-benchmarks",
    )

    parser.add_argument(
        "--dry-run",
        action="store_true",
        help="Print planned actions without running the executable or creating files.",
    )

    parser.add_argument(
        "--dana-benchmarks",
        default=False,
        help="Only do DANA benchmarks.",
    )

    parser.add_argument(
        "--ff-coord-path",
        type=Path,
        default=Path("ff_coords"),
        help="Path where extracted FF coords will be saved.",
    )

    args = parser.parse_args()

    layout_dir = args.layout_dir.resolve()
    netlists_dir = args.netlists_dir.resolve()
    output_dir = args.output_dir.resolve()
    pre_exist_dir = args.pre_exist_dir.resolve() 
    script_dir = Path(__file__).resolve().parent
    exe = script_dir / "find_def_ff_coords"
    ff_coord_path = args.ff_coord_path

    if not layout_dir.is_dir():
        raise SystemExit("Layout directory not found: {}".format(layout_dir))

    if not netlists_dir.is_dir():
        raise SystemExit("Netlists directory not found: {}".format(netlists_dir))

    if not exe.is_file():
        raise SystemExit("Executable not found: {}".format(exe))

    designs = collect_layout_designs(layout_dir, args.dana_benchmarks)

    print("\nUnique eligible designs found in layout_data: {}".format(len(designs)))

    copied = []
    already_exists = []
    missing = []
    coordinate_failures = []

    for design, def_path in sorted(designs.items()):
        compressed_netlist_name = "{}.toolB.new.fast.v.gz".format(design)
        decompressed_netlist_name = "{}.toolB.new.fast.v".format(design)

        source_netlist = netlists_dir / compressed_netlist_name
        design_dir = output_dir / design
        pre_existing_dir = pre_exist_dir / design
        destination_netlist = design_dir / decompressed_netlist_name

        # Skip the entire design if its benchmark directory already exists.
        if design_dir.exists() or pre_existing_dir.exists():
            print("Skipping {}: benchmark directory already exists.".format(design))
            already_exists.append(design)
            continue

        if not source_netlist.is_file():
            print("Missing netlist for {}: {}".format(design, source_netlist))
            missing.append(design)
            continue

        if args.dry_run:
            print("\nWould run:")
            print("{} {}".format(exe, def_path))
            print("Would create: {}".format(design_dir))
            print(
                "Would decompress: {} -> {}".format(
                    source_netlist,
                    destination_netlist,
                )
            )
            copied.append(design)
            continue

        # Extract FF coordinates from the corresponding DEF file.
        print("\nRunning find_def_ff_coords on {}".format(def_path.name))

        try:
            subprocess.run(
                [str(exe), str(def_path), str(ff_coord_path)],
                check=True,
            )
        except subprocess.CalledProcessError as exc:
            print(
                "ERROR: find_def_ff_coords failed for {} with return code {}".format(
                    def_path.name,
                    exc.returncode,
                )
            )
            coordinate_failures.append(design)
            continue

        # Create the benchmark folder only after coordinate extraction succeeds.
        design_dir.mkdir(parents=True)

        try:
            decompress_netlist(source_netlist, destination_netlist)
        except Exception:
            # Remove an incomplete destination directory if decompression fails.
            shutil.rmtree(str(design_dir))
            raise

        print(
            "Decompressed {} -> {}".format(
                source_netlist,
                destination_netlist,
            )
        )

        copied.append(design)

    print("\nSummary")
    print("-------")
    print("Eligible designs:       {}".format(len(designs)))
    print("Prepared:               {}".format(len(copied)))
    print("Already existed:        {}".format(len(already_exists)))
    print("Missing netlists:       {}".format(len(missing)))
    print("Coordinate failures:    {}".format(len(coordinate_failures)))

    if missing:
        print("\nDesigns without a toolB.new.fast.v.gz netlist:")
        for design in missing:
            print("  - {}".format(design))

    if coordinate_failures:
        print("\nDesigns for which find_def_ff_coords failed:")
        for design in coordinate_failures:
            print("  - {}".format(design))


if __name__ == "__main__":
    main()