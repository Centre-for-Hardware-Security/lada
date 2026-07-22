#!/usr/bin/env python3
"""
Evaluate DANA register grouping and identify the most inaccurately grouped
ground-truth registers.

For each ground-truth register, the script finds the predicted DANA group
containing the largest number of its FFs and reports:

    recall    = matching FFs / total FFs in the true register
    precision = matching FFs / total FFs in the predicted group
    F1        = harmonic mean of precision and recall

Low recall usually means the register was split across multiple DANA groups.
Low precision usually means the register was merged with other registers.
"""

import argparse
import csv
import json
import re
from collections import Counter, defaultdict
from pathlib import Path
from typing import Dict, Iterable, List, Tuple

from sklearn.metrics import (
    adjusted_rand_score,
    completeness_score,
    homogeneity_score,
    normalized_mutual_info_score,
    v_measure_score,
)


GROUP_RE = re.compile(r"^ID:\s*(\d+)\s*,\s*Size:\s*(\d+)")
FF_RE = re.compile(r"^\s*([^,\s][^,]*?)\s*,\s*type:\s*([^,]+?)\s*,\s*id:\s*(\d+)\b")

TRAILING_UNDERSCORE_INDEX_RE = re.compile(r"_+\d+_$")
TRAILING_BRACKET_INDEX_RE = re.compile(r"\[\d+\]$")


def basename_from_ff_name(name: str) -> str:
    """Return the inferred ground-truth register base name."""
    name = name.strip()

    stripped = TRAILING_UNDERSCORE_INDEX_RE.sub("", name)
    if stripped != name:
        return stripped

    return TRAILING_BRACKET_INDEX_RE.sub("", name)


def parse_dana_groups(path: Path) -> Tuple[List[str], List[str], List[str]]:
    """
    Parse a DANA groups file.

    Returns:
        ff_names: FF names in encounter order
        pred_labels: DANA group IDs
        true_labels: Ground-truth register names inferred from FF names
    """
    ff_names: List[str] = []
    pred_labels: List[str] = []
    true_labels: List[str] = []

    current_group_id = None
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


def purity(pred_labels: List[str], true_labels: List[str]) -> float:
    """Compute global cluster purity."""
    by_pred: Dict[str, Counter] = defaultdict(Counter)

    for pred, true in zip(pred_labels, true_labels):
        by_pred[pred][true] += 1

    correct = sum(max(register_counts.values()) for register_counts in by_pred.values())
    return correct / len(pred_labels)


def cluster_size_summary(labels: Iterable[str]) -> Dict[str, int]:
    counts = Counter(labels)
    sizes = list(counts.values())

    return {
        "num_clusters": len(counts),
        "min_size": min(sizes),
        "max_size": max(sizes),
    }


def calculate_register_metrics(
    ff_names: List[str],
    pred_labels: List[str],
    true_labels: List[str],
) -> List[dict]:
    """
    Calculate grouping quality for every ground-truth register.

    The best predicted group for a register is the group containing the
    largest number of that register's FFs.
    """
    true_to_pred: Dict[str, Counter] = defaultdict(Counter)
    pred_to_true: Dict[str, Counter] = defaultdict(Counter)
    true_to_ffs: Dict[str, List[dict]] = defaultdict(list)

    for ff_name, pred, true in zip(ff_names, pred_labels, true_labels):
        true_to_pred[true][pred] += 1
        pred_to_true[pred][true] += 1
        true_to_ffs[true].append({"ff_name": ff_name, "predicted_group": pred})

    register_results = []

    for register_name, predicted_counts in true_to_pred.items():
        register_size = sum(predicted_counts.values())
        best_group, overlap = max(predicted_counts.items(), key=lambda item: item[1])
        predicted_group_size = sum(pred_to_true[best_group].values())

        recall = overlap / register_size
        precision = overlap / predicted_group_size
        f1 = 0.0 if precision + recall == 0.0 else 2.0 * precision * recall / (precision + recall)

        misplaced_ffs = register_size - overlap
        foreign_ffs = predicted_group_size - overlap
        predicted_groups = sorted(predicted_counts.items(), key=lambda item: (-item[1], item[0]))

        register_results.append({
            "register": register_name,
            "register_size": register_size,
            "best_predicted_group": best_group,
            "matching_ffs": overlap,
            "predicted_group_size": predicted_group_size,
            "num_predicted_groups": len(predicted_counts),
            "misplaced_ffs": misplaced_ffs,
            "foreign_ffs": foreign_ffs,
            "recall": recall,
            "precision": precision,
            "f1": f1,
            "group_distribution": [
                {"group": group_id, "count": count}
                for group_id, count in predicted_groups
            ],
            "ffs": true_to_ffs[register_name],
        })

    register_results.sort(
        key=lambda row: (
            row["f1"],
            -row["misplaced_ffs"],
            -row["foreign_ffs"],
            -row["register_size"],
            row["register"],
        )
    )

    return register_results


def write_register_metrics_csv(path: Path, register_results: List[dict]) -> None:
    fieldnames = [
        "rank",
        "register",
        "register_size",
        "best_predicted_group",
        "matching_ffs",
        "predicted_group_size",
        "num_predicted_groups",
        "misplaced_ffs",
        "foreign_ffs",
        "recall",
        "precision",
        "f1",
        "group_distribution",
    ]

    with path.open("w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames)
        writer.writeheader()

        for rank, result in enumerate(register_results, start=1):
            writer.writerow({
                "rank": rank,
                "register": result["register"],
                "register_size": result["register_size"],
                "best_predicted_group": result["best_predicted_group"],
                "matching_ffs": result["matching_ffs"],
                "predicted_group_size": result["predicted_group_size"],
                "num_predicted_groups": result["num_predicted_groups"],
                "misplaced_ffs": result["misplaced_ffs"],
                "foreign_ffs": result["foreign_ffs"],
                "recall": f"{result['recall']:.6f}",
                "precision": f"{result['precision']:.6f}",
                "f1": f"{result['f1']:.6f}",
                "group_distribution": "; ".join(
                    f"{entry['group']}:{entry['count']}"
                    for entry in result["group_distribution"]
                ),
            })


def print_register_result(rank: int, result: dict, show_ffs: bool = False) -> None:
    distribution = ", ".join(
        f"{entry['group']}:{entry['count']}"
        for entry in result["group_distribution"]
    )

    print(f"{rank:3d}. {result['register']}")
    print(
        f"     Size: {result['register_size']:4d} | "
        f"F1: {result['f1']:.4f} | "
        f"Precision: {result['precision']:.4f} | "
        f"Recall: {result['recall']:.4f}"
    )
    print(
        f"     Best group: {result['best_predicted_group']} | "
        f"Matching: {result['matching_ffs']} | "
        f"Misplaced: {result['misplaced_ffs']} | "
        f"Foreign: {result['foreign_ffs']}"
    )
    print(
        f"     Split across {result['num_predicted_groups']} group(s): "
        f"{distribution}"
    )

    if show_ffs:
        for ff in result["ffs"]:
            marker = "*" if ff["predicted_group"] != result["best_predicted_group"] else " "
            print(f"       {marker} {ff['ff_name']:40s} -> group {ff['predicted_group']}")

        print("       * indicates an FF outside the register's best predicted group")

    print()


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Evaluate DANA grouping and print the most inaccurately grouped registers."
    )
    parser.add_argument("groups_file", type=Path, help="Path to the DANA groups output file")
    parser.add_argument(
        "--top",
        type=int,
        default=20,
        help="Number of inaccurate registers to print. Default: 20",
    )
    parser.add_argument(
        "--min-size",
        type=int,
        default=1,
        help="Ignore registers smaller than this number of FFs. Default: 1",
    )
    parser.add_argument(
        "--only-errors",
        action="store_true",
        help="Print only registers with imperfect grouping.",
    )
    parser.add_argument(
        "--show-ffs",
        action="store_true",
        help="Print FF names and predicted groups for each displayed register.",
    )
    parser.add_argument(
        "--csv",
        type=Path,
        default=None,
        help="Optional CSV containing metrics for all ground-truth registers.",
    )
    parser.add_argument(
        "--json",
        action="store_true",
        help="Print results as JSON.",
    )
    args = parser.parse_args()

    ff_names, pred_labels, true_labels = parse_dana_groups(args.groups_file)
    register_results = calculate_register_metrics(ff_names, pred_labels, true_labels)

    register_results = [
        result
        for result in register_results
        if result["register_size"] >= args.min_size
    ]

    if args.only_errors:
        register_results = [result for result in register_results if result["f1"] < 1.0]

    if args.csv is not None:
        write_register_metrics_csv(args.csv, register_results)

    global_result = {
        "num_ffs": len(ff_names),
        "nmi": normalized_mutual_info_score(
            true_labels,
            pred_labels,
            average_method="arithmetic",
        ),
        "purity": purity(pred_labels, true_labels),
        "adjusted_rand_index": adjusted_rand_score(true_labels, pred_labels),
        "homogeneity": homogeneity_score(true_labels, pred_labels),
        "completeness": completeness_score(true_labels, pred_labels),
        "v_measure": v_measure_score(true_labels, pred_labels),
        "predicted": cluster_size_summary(pred_labels),
        "ground_truth": cluster_size_summary(true_labels),
    }

    displayed_results = register_results[:args.top]

    if args.json:
        output = {
            "global_metrics": global_result,
            "worst_registers": displayed_results,
        }

        if args.csv is not None:
            output["register_metrics_csv"] = str(args.csv)

        print(json.dumps(output, indent=2, sort_keys=True))
        return

    print("Global grouping metrics")
    print("-----------------------")
    print(f"FFs:               {global_result['num_ffs']}")
    print(f"Predicted groups:  {global_result['predicted']['num_clusters']}")
    print(f"Ground-truth regs: {global_result['ground_truth']['num_clusters']}")
    print(f"NMI:               {global_result['nmi']:.6f}")
    print(f"Purity:            {global_result['purity']:.6f}")
    print(f"ARI:               {global_result['adjusted_rand_index']:.6f}")
    print(f"Homogeneity:       {global_result['homogeneity']:.6f}")
    print(f"Completeness:      {global_result['completeness']:.6f}")
    print(f"V-measure:         {global_result['v_measure']:.6f}")

    print()
    print("Worst-grouped registers (lowest F1 first)")
    print("-----------------------------------------")

    if not displayed_results:
        print("No registers matched the selected filters.")
    else:
        for rank, result in enumerate(displayed_results, start=1):
            print_register_result(rank, result, show_ffs=args.show_ffs)

    if args.csv is not None:
        print(f"Register metrics CSV: {args.csv}")


if __name__ == "__main__":
    main()



# Example usage

# Print the 20 worst-grouped registers:

# python evaluate_dana_bad_registers.py groups.txt

# Print the 10 worst registers:

# python evaluate_dana_bad_registers.py groups.txt --top 10

# Ignore very small registers:

# python evaluate_dana_bad_registers.py groups.txt --top 10 --min-size 4

# Print only registers containing grouping errors:

# python evaluate_dana_bad_registers.py groups.txt --only-errors

# Also print the FF assignments for each problematic register:

# python evaluate_dana_bad_registers.py groups.txt \
#     --top 10 \
#     --show-ffs

# Save all per-register results to a CSV:

# python evaluate_dana_bad_registers.py groups.txt \
#     --top 20 \
#     --csv bad_registers.csv
# Example output
# Worst-grouped registers (lowest F1 first)
# -----------------------------------

#   1. EX_MEM_result_q_reg
#      Size:   32 | F1: 0.4000 | Precision: 0.5000 | Recall: 0.3333
#      Best group: 17 | Matching: 10 | Misplaced: 22 | Foreign: 10
#      Split across 3 group(s): 17:10, 22:9, 31:13

#   2. rf_rf_reg_25
#      Size:   16 | F1: 0.6154 | Precision: 0.5714 | Recall: 0.6667
#      Best group: 42 | Matching: 10 | Misplaced: 6 | Foreign: 8
#      Split across 2 group(s): 42:10, 49:6

# For interpreting the values:

# Many predicted groups and low recall: The register was split.
# Many foreign FFs and low precision: The register was merged with other registers.
# Both low: The register suffered both splitting and merging.
# F1 = 1.0: The register exactly matches one predicted group.

# One limitation is that this evaluates each true register against its single best predicted group. That is appropriate for finding problematic registers,
# but it does not replace global NMI because multiple true registers could independently choose the same predicted group as their best match.