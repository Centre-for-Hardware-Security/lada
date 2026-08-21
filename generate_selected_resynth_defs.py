#!/usr/bin/env python3
"""
Generate Innovus DEFs for exactly the same RESynth design set selected by the
resynthesis script.

Selection rules are intentionally identical:
  * ../../resynth/netlists/README.md
  * toolB / new / fast rows only
  * min_gates <= gate count <= max_gates
  * a matching RTL directory must exist under ../../resynth/designs

For every selected design, locate its toolB/new/fast netlist and run Innovus
using the same pin extraction, floorplan sizing, and Tcl environment variables
as the original generate-DEFs script.
"""

import argparse
import gzip
import math
import os
import re
import subprocess
import sys
from collections import deque
from pathlib import Path

MIN_GATES = 1000 # 10000
MAX_GATES = 200000 # 100000


def parse_arguments():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--min-gates", type=int, default=MIN_GATES)
    p.add_argument("--max-gates", type=int, default=MAX_GATES)
    p.add_argument(
        "--netlists-folder",
        default=None,
        help="Netlists to lay out; default is ../../resynth/netlists",
    )
    p.add_argument("--innovus-script", default="innovus/scripts/innovus.tcl")
    p.add_argument("--run-dir", default="innovus/run")
    p.add_argument("--layout-dir", default="layout_data_without_clock_gating")
    p.add_argument("--innovus-bin", default="innovus")
    p.add_argument("--list-only", action="store_true")
    p.add_argument("--force", action="store_true")
    return p.parse_args()


def parse_readme_gate_counts(readme_path):
    """Same toolB/new/fast gate-count parsing as the resynthesis script."""
    counts = {}
    with readme_path.open("r", encoding="utf-8", errors="replace") as fp:
        for line in fp:
            line = line.strip()
            if not line.startswith("|"):
                continue
            cols = [c.strip() for c in line.strip("|").split("|")]
            if len(cols) < 7 or cols[0] in {"Design Name", "-------------"}:
                continue
            design, tool, age, speed = cols[:4]
            if (tool, age, speed) != ("toolB", "new", "fast"):
                continue
            try:
                gate_count = int(cols[4].replace(",", ""))
            except ValueError:
                continue
            if design in counts:
                raise ValueError(
                    "Duplicate toolB/new/fast row for {}".format(design)
                )
            counts[design] = gate_count
    if not counts:
        raise ValueError("No toolB/new/fast rows found in {}".format(readme_path))
    return counts


def select_designs(counts, min_gates, max_gates):
    return {
        name: count
        for name, count in counts.items()
        if min_gates <= count <= max_gates
    }


def find_design_directories(designs_root):
    exact = {}
    lower = {}
    for path in designs_root.iterdir():
        if path.is_dir():
            exact[path.name] = path
            lower.setdefault(path.name.lower(), []).append(path)
    return exact, lower


def match_design_directory(name, exact, lower):
    if name in exact:
        return exact[name]
    matches = lower.get(name.lower(), [])
    if len(matches) == 1:
        print("Case-insensitive directory match: {} -> {}".format(name, matches[0].name))
        return matches[0]
    if len(matches) > 1:
        print("Ambiguous RTL directory match for {}: {}".format(
            name, ", ".join(p.name for p in matches)
        ))
    return None


def parse_filename(filename):
    patterns = [
        r"^(.*)\.(tool\w+)\.(old|new)\.(fast|slow)\.obfuscated\.v(?:\.gz)?$",
        r"^(.*)\.(tool\w+)\.(old|new)\.(fast|slow)\.v(?:\.gz)?$",
    ]
    for pattern in patterns:
        m = re.match(pattern, filename)
        if m:
            return {
                "design": m.group(1),
                "tool": m.group(2),
                "age": m.group(3),
                "speed": m.group(4),
            }
    return None


def index_netlists(folder):
    index = {}
    for path in folder.iterdir():
        if not path.is_file() or not (
            path.name.endswith(".v") or path.name.endswith(".v.gz")
        ):
            continue
        parsed = parse_filename(path.name)
        if parsed is None:
            continue
        key = (
            parsed["design"].lower(),
            parsed["tool"],
            parsed["age"],
            parsed["speed"],
        )
        index.setdefault(key, []).append(path.resolve())
    return index


def choose_netlist(index, design_name):
    candidates = index.get((design_name.lower(), "toolB", "new", "fast"), [])
    if not candidates:
        return None
    candidates.sort(
        key=lambda p: (
            1 if ".obfuscated." in p.name else 0,
            0 if p.name.endswith(".v.gz") else 1,
            p.name.lower(),
        )
    )
    if len(candidates) > 1:
        print("Multiple matching netlists for {}; using {}".format(
            design_name, candidates[0].name
        ))
    return candidates[0]


def extract_stats(readme_path):
    """Same README area lookup used by the original DEF-generation script."""
    stats = {}
    with readme_path.open("r", encoding="utf-8", errors="replace") as fp:
        for line in fp:
            if not line.startswith("|"):
                continue
            cols = [c.strip() for c in line.strip().strip("|").split("|")]
            if len(cols) != 7 or cols[0] in {"Design Name", "-------------"}:
                continue
            design, tool, age, speed, gates, flops, area = cols
            try:
                gates_i = int(gates.replace(",", ""))
                flops_i = int(flops.replace(",", ""))
                area_f = float(area.replace(",", ""))
            except ValueError:
                continue
            key = "{}.{}.{}.{}.v.gz".format(design, tool, age, speed)
            stats[key] = [gates_i + flops_i, area_f]
    return stats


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

            if name.startswith("\\"):
                item_names = [name]
            elif current_range:
                hi, lo = map(int, re.findall(r"\d+", current_range))
                step = 1 if lo <= hi else -1
                item_names = ["{}[{}]".format(name, i) for i in range(lo, hi + step, step)]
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


def format_pin_for_tcl(pin):
    return "{{{}}}".format(pin) if pin.endswith("]") else pin


def open_netlist(path):
    if path.name.endswith(".gz"):
        return gzip.open(str(path), "rt", encoding="utf-8", errors="replace")
    return path.open("r", encoding="utf-8", errors="replace")


def read_netlist_header(netlist_path):
    lines = []
    module_name = None
    skipping = False

    with open_netlist(netlist_path) as fp:
        for line in fp:
            if not line or line == "\n":
                continue

            if "module" in line and (
                "CLOCK_GATE" in line or "generic_ram" in line
            ):
                skipping = True
            if skipping:
                if "endmodule" in line:
                    skipping = False
                continue

            m = re.search(r"\bmodule\s+([A-Za-z_\\][^\s(#;]*)", line)
            if m:
                module_name = m.group(1)

            if re.match(r"^\s*wire\b", line):
                break
            lines.append(line)

    if module_name is None:
        raise ValueError("Could not find a module in {}".format(netlist_path))
    return module_name, lines


def calculate_floorplan(area, pi_count, po_count):
    # Constants and formulas copied from the original generate-DEFs script.
    cellhgrid = 0.216
    fp_multiply = 5.0
    in_spacing = 2.016

    density_dim = math.ceil(
        math.sqrt(area / 0.75 / (cellhgrid * fp_multiply))
    )
    pi_length = in_spacing * pi_count
    po_length = in_spacing * po_count
    dimension_scale = cellhgrid * fp_multiply
    density_side_length = density_dim * dimension_scale
    total_pin_length = pi_length + po_length

    pin_overflow = not (
        pi_length <= density_side_length and po_length <= density_side_length
    )

    if not pin_overflow:
        layout_dim = density_dim
        pin_distribution_sides = 2
    else:
        pin_distribution_sides = math.ceil(
            total_pin_length / density_side_length
        )
        pin_distribution_sides = max(2, min(4, pin_distribution_sides))
        four_side_pin_dim = math.ceil(
            total_pin_length / (dimension_scale * 4.0)
        )
        layout_dim = max(density_dim, four_side_pin_dim)

    return {
        "layout_dim": layout_dim,
        "pin_overflow": pin_overflow,
        "pin_distribution_sides": pin_distribution_sides,
        "pi_length": pi_length,
        "po_length": po_length,
        "total_pin_length": total_pin_length,
        "density_side_length": density_side_length,
        "density_dim": density_dim,
    }


def run_innovus(netlist, area, innovus_bin, innovus_script, run_dir, layout_dir, force):
    parsed = parse_filename(netlist.name)
    if parsed is None:
        raise ValueError("Unrecognized netlist name: {}".format(netlist.name))

    base = "{design}.{tool}.{age}.{speed}".format(**parsed)
    expected_def = layout_dir / "{}_v21.def".format(base)
    if expected_def.is_file() and not force:
        print("Skipping {}: {} already exists".format(base, expected_def))
        return "skipped"

    module_name, header_lines = read_netlist_header(netlist)
    pi_list, po_list, clk = getprimlist(header_lines)
    formatted_pis = [format_pin_for_tcl(pin) for pin in pi_list]
    formatted_pos = [format_pin_for_tcl(pin) for pin in po_list]
    floorplan = calculate_floorplan(area, len(pi_list), len(po_list))

    print("\n" + "=" * 72)
    print("Design/module: {}".format(module_name))
    print("Netlist: {}".format(netlist))
    print("PI count: {}".format(len(pi_list)))
    print("PO count: {}".format(len(po_list)))
    print("Total pin count: {}".format(len(pi_list) + len(po_list)))
    print("PI estimated length: {}".format(floorplan["pi_length"]))
    print("PO estimated length: {}".format(floorplan["po_length"]))
    print("Total estimated pin length: {}".format(floorplan["total_pin_length"]))
    print("Area-based side length: {}".format(floorplan["density_side_length"]))
    print("Density dimension: {}".format(floorplan["density_dim"]))
    print("Final layout dimension: {}".format(floorplan["layout_dim"]))
    print("Pin overflow: {}".format(floorplan["pin_overflow"]))
    print("Pin distribution sides: {}".format(floorplan["pin_distribution_sides"]))
    print("Clock: {}".format(clk or "<not found>"))

    env = os.environ.copy()
    env["LAYOUT_DIM"] = str(floorplan["layout_dim"])
    env["PIN_OVERFLOW"] = str(floorplan["pin_overflow"])
    env["ALL_PINS"] = " ".join(formatted_pis + formatted_pos)
    env["PIN_DISTRIBUTION_SIDES"] = str(floorplan["pin_distribution_sides"])
    env["IN_PINS"] = " ".join(formatted_pis)
    env["OUT_PINS"] = " ".join(formatted_pos)
    env["CLK_NAME"] = clk
    env["NETLIST_PATH"] = str(netlist.resolve())
    env["NETLIST_FILENAME"] = netlist.name
    env["NETLIST_FILE_WOEXT"] = base
    env["DESIGN_NAME"] = module_name
    env["CLK_PERIOD"] = "1000" if parsed["speed"] == "fast" else "1000000"
    env["NO_CLK_GATING"] = "1"
    env["OUTPUT_DIR"] = layout_dir

    subprocess.run(
        [innovus_bin, "-files", str(innovus_script)],
        cwd=str(run_dir),
        env=env,
        check=True,
        universal_newlines=True,
    )
    return "success"


def main():
    args = parse_arguments()
    if args.min_gates > args.max_gates:
        sys.exit("--min-gates cannot be greater than --max-gates")

    script_dir = Path(__file__).resolve().parent
    resynth_root = (script_dir / "../resynth").resolve()
    readme_path = resynth_root / "netlists" / "README.md"
    designs_root = resynth_root / "designs"
    netlists_folder = (
        Path(args.netlists_folder).expanduser().resolve()
        if args.netlists_folder
        else (resynth_root / "netlists").resolve()
    )
    innovus_script = (
        Path(args.innovus_script)
        if Path(args.innovus_script).is_absolute()
        else script_dir / args.innovus_script
    ).resolve()
    run_dir = (
        Path(args.run_dir)
        if Path(args.run_dir).is_absolute()
        else script_dir / args.run_dir
    ).resolve()
    layout_dir = (
        Path(args.layout_dir)
        if Path(args.layout_dir).is_absolute()
        else script_dir / args.layout_dir
    ).resolve()

    for required, description in [
        (readme_path, "README"),
        (designs_root, "RTL designs directory"),
        (netlists_folder, "netlists directory"),
    ]:
        if not required.exists():
            sys.exit("{} not found: {}".format(description, required))
    if not args.list_only and not innovus_script.is_file():
        sys.exit("Innovus Tcl script not found: {}".format(innovus_script))

    run_dir.mkdir(parents=True, exist_ok=True)
    layout_dir.mkdir(parents=True, exist_ok=True)

    gate_counts = parse_readme_gate_counts(readme_path)
    selected = select_designs(gate_counts, args.min_gates, args.max_gates)
    exact_dirs, lower_dirs = find_design_directories(designs_root)
    netlist_index = index_netlists(netlists_folder)
    stats = extract_stats(readme_path)

    matched = []
    missing_rtl = []
    missing_netlist = []

    print("README toolB/new/fast designs: {}".format(len(gate_counts)))
    print("Gate range: {} <= gates <= {}".format(args.min_gates, args.max_gates))
    print("Selected designs: {}\n".format(len(selected)))

    for design_name in sorted(selected, key=str.lower):
        rtl_dir = match_design_directory(design_name, exact_dirs, lower_dirs)
        if rtl_dir is None:
            missing_rtl.append(design_name)
            continue
        netlist = choose_netlist(netlist_index, design_name)
        if netlist is None:
            missing_netlist.append(design_name)
            print("{:<28} gates={:>7}  RTL={}  NETLIST MISSING".format(
                design_name, selected[design_name], rtl_dir.name
            ))
            continue
        matched.append((design_name, rtl_dir, netlist))
        print("{:<28} gates={:>7}  RTL={}  netlist={}".format(
            design_name, selected[design_name], rtl_dir.name, netlist.name
        ))

    if args.list_only:
        print("\nList-only mode; Innovus was not run.")
        return

    success = skipped = failed = 0
    for design_name, _, netlist in matched:
        parsed = parse_filename(netlist.name)
        key = "{design}.{tool}.{age}.{speed}.v.gz".format(**parsed)
        if key not in stats:
            print("No README area entry for {}; skipping {}".format(key, design_name))
            failed += 1
            continue
        try:
            status = run_innovus(
                netlist,
                stats[key][1],
                args.innovus_bin,
                innovus_script,
                run_dir,
                layout_dir,
                args.force,
            )
            if status == "success":
                success += 1
            else:
                skipped += 1
        except subprocess.CalledProcessError as exc:
            print("Innovus failed for {} with code {}".format(design_name, exc.returncode))
            failed += 1
        except (OSError, ValueError, KeyError) as exc:
            print("Could not process {}: {}".format(design_name, exc))
            failed += 1

    print("\nSummary")
    print("-------")
    print("Selected by gate count:    {}".format(len(selected)))
    print("Matched RTL and netlist:   {}".format(len(matched)))
    print("Missing RTL directories:   {}".format(len(missing_rtl)))
    print("Missing selected netlists: {}".format(len(missing_netlist)))
    print("Innovus runs completed:    {}".format(success))
    print("Skipped existing DEFs:     {}".format(skipped))
    print("Failures:                  {}".format(failed))

    if missing_rtl:
        print("\nMissing RTL directories:")
        for name in missing_rtl:
            print("  - {}".format(name))
    if missing_netlist:
        print("\nMissing netlists:")
        for name in missing_netlist:
            print("  - {}".format(name))


if __name__ == "__main__":
    main()
