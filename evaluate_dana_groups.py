#!/usr/bin/env python3
"""
Evaluate DANA register grouping output using FF-name-derived ground truth.

The script parses DANA text output blocks like:

    ID:77, Size:111, CLK: {...}
    some_ff_name_31_, type: FD1, id: 123, RS:

Predicted clusters are DANA group IDs. Ground-truth clusters are derived by
stripping the final array/bit index suffix from each FF name, e.g.:

    pc_q_reg_31_          -> pc_q_reg
    rf_rf_reg_25__3_      -> rf_rf_reg_25
    EX_MEM_x_q_reg_0_     -> EX_MEM_x_q_reg

It reports NMI and purity.
"""

import argparse
import csv
import json
import math
import re
from collections import Counter, defaultdict
from pathlib import Path
from typing import Dict, Iterable, List, Tuple
from sklearn.metrics import normalized_mutual_info_score, adjusted_rand_score, homogeneity_score, completeness_score, v_measure_score

GROUP_RE = re.compile(r"^ID:\s*(\d+)\s*,\s*Size:\s*(\d+)")
FF_RE = re.compile(r"^\s*([^,\s][^,]*?)\s*,\s*type:\s*([^,]+?)\s*,\s*id:\s*(\d+)\b")

# Common synthesized FF suffixes:
#   foo_q_reg_31_      -> foo_q_reg
#   rf_rf_reg_25__3_   -> rf_rf_reg_25
#   foo[31]            -> foo
#   foo[25][3]         -> foo[25]
TRAILING_UNDERSCORE_INDEX_RE = re.compile(r"_+\d+_$")
TRAILING_BRACKET_INDEX_RE = re.compile(r"\[\d+\]$")
# TRAILING_BRACKET_INDEX_RE = re.compile(r"(?:\[\d+\])+$")


def basename_from_ff_name(name: str) -> str:
    """Return the register base name used as ground-truth cluster label."""
    name = name.strip()

    # DANA/HAL names in your example mostly end with _31_ or __3_.
    stripped = TRAILING_UNDERSCORE_INDEX_RE.sub("", name)
    if stripped != name:
        return stripped

    # Also support Verilog-style escaped or bracketed names just in case.
    stripped = TRAILING_BRACKET_INDEX_RE.sub("", name)
    return stripped


def parse_dana_groups(path: Path) -> Tuple[List[str], List[str], List[str]]:
    """
    Parse DANA grouping text.

    Returns:
        ff_names: names in encounter order
        pred_labels: DANA group IDs as strings
        true_labels: base names inferred from FF names
    """
    ff_names: List[str] = []
    pred_labels: List[str] = []
    true_labels: List[str] = []

    current_group_id: str | None = None
    seen_ff_ids: Dict[str, Tuple[str, str]] = {}

    with path.open("r", encoding="utf-8", errors="replace") as f:
        for line_no, line in enumerate(f, start=1):
            group_match = GROUP_RE.match(line)
            if group_match:
                current_group_id = group_match.group(1)
                continue

            ff_match = FF_RE.match(line)
            if not ff_match:
                continue

            if current_group_id is None:
                raise ValueError(
                    f"Found FF entry before any group header at line {line_no}: {line.strip()}"
                )

            ff_name = ff_match.group(1).strip()
            ff_id = ff_match.group(3).strip()

            if ff_id in seen_ff_ids:
                old_name, old_group = seen_ff_ids[ff_id]
                raise ValueError(
                    f"Duplicate FF id {ff_id}: {old_name} in group {old_group}, "
                    f"then {ff_name} in group {current_group_id} at line {line_no}"
                )
            seen_ff_ids[ff_id] = (ff_name, current_group_id)

            ff_names.append(ff_name)
            pred_labels.append(current_group_id)
            true_labels.append(basename_from_ff_name(ff_name))

    if not ff_names:
        raise ValueError(f"No FF entries found in {path}")

    return ff_names, pred_labels, true_labels


def entropy(labels: Iterable[str]) -> float:
    counts = Counter(labels)
    n = sum(counts.values())
    return -sum((c / n) * math.log(c / n) for c in counts.values() if c)


def mutual_information(labels_a: List[str], labels_b: List[str]) -> float:
    if len(labels_a) != len(labels_b):
        raise ValueError("Label vectors must have the same length")

    n = len(labels_a)
    count_a = Counter(labels_a)
    count_b = Counter(labels_b)
    joint = Counter(zip(labels_a, labels_b))

    mi = 0.0
    for (a, b), n_ab in joint.items():
        mi += (n_ab / n) * math.log((n_ab * n) / (count_a[a] * count_b[b]))
    return mi


def normalized_mutual_information(pred_labels: List[str], true_labels: List[str]) -> float:
    """NMI using arithmetic mean normalization: 2I(U,V)/(H(U)+H(V))."""
    nmi = normalized_mutual_info_score(true_labels, pred_labels, average_method="arithmetic")
    return nmi
    # h_pred = entropy(pred_labels)
    # h_true = entropy(true_labels)
    # denom = h_pred + h_true
    # if denom == 0.0:
    #     return 1.0
    # return 2.0 * mutual_information(pred_labels, true_labels) / denom


def purity(pred_labels: List[str], true_labels: List[str]) -> float:
    """Cluster purity: sum_k max_j |pred_cluster_k intersect true_cluster_j| / N."""
    by_pred: Dict[str, Counter] = defaultdict(Counter)
    for pred, true in zip(pred_labels, true_labels):
        by_pred[pred][true] += 1
    return sum(max(c.values()) for c in by_pred.values()) / len(pred_labels)


def cluster_size_summary(labels: List[str]) -> Dict[str, int]:
    counts = Counter(labels)
    sizes = list(counts.values())
    return {
        "num_clusters": len(counts),
        "min_size": min(sizes),
        "max_size": max(sizes),
    }


def write_assignments_csv(path: Path, ff_names: List[str], pred_labels: List[str], true_labels: List[str]) -> None:
    with path.open("w", newline="", encoding="utf-8") as f:
        writer = csv.writer(f)
        writer.writerow(["ff_name", "predicted_group", "ground_truth_base"])
        writer.writerows(zip(ff_names, pred_labels, true_labels))


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Compute NMI and purity for DANA group output using FF base names as ground truth."
    )
    parser.add_argument("groups_file", type=Path, help="Path to DANA groups.txt output")
    parser.add_argument(
        "--csv",
        type=Path,
        default=None,
        help="Optional output CSV with FF name, predicted group, and inferred ground-truth base",
    )
    parser.add_argument(
        "--json",
        action="store_true",
        help="Print metrics as JSON instead of human-readable text",
    )
    args = parser.parse_args()

    # # Test the 2D array clip 
    # print("Normalization test:", basename_from_ff_name("Regfile_reg_0__7_"))
    # print("Normalization test:", basename_from_ff_name("Program_Ctr_reg_8_"))
    
    ff_names, pred_labels, true_labels = parse_dana_groups(args.groups_file)

    result = {
        "num_ffs": len(ff_names),
        "nmi": normalized_mutual_information(pred_labels, true_labels),
        "purity": purity(pred_labels, true_labels),
        "predicted": cluster_size_summary(pred_labels),
        "ground_truth": cluster_size_summary(true_labels),
    }

    if args.csv is not None:
        write_assignments_csv(args.csv, ff_names, pred_labels, true_labels)
        result["assignments_csv"] = str(args.csv)

    if args.json:
        print(json.dumps(result, indent=2, sort_keys=True))
    else:
        print(f"FFs:               {result['num_ffs']}")
        print(f"Predicted groups:  {result['predicted']['num_clusters']}")
        print(f"Ground-truth regs: {result['ground_truth']['num_clusters']}")
        print(f"NMI:               {result['nmi']:.6f}")
        print(f"Purity:            {result['purity']:.6f}")
        if args.csv is not None:
            print(f"Assignments CSV:   {args.csv}")


if __name__ == "__main__":
    main()
