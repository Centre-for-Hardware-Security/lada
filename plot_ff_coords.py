import pandas as pd
import matplotlib.pyplot as plt
import matplotlib
import numpy as np
import random
import os
import re

def base_reg_name(name: str) -> str:
    return name.split("[", 1)[0]

# Parse filename to extract design, tool, age, and speed
# Modified version of the resynth method
def parse_filename(fname):
    match = re.match(r"(.*)\.(tool\w+)\.(old|new)\.(fast|slow)\.obfuscated\.v\.gz", fname)
    if match:
        return {
            "design": match.group(1),
            "tool": match.group(2),
            "age": match.group(3),
            "speed": match.group(4)
        }
    # Handle alternative case for non-blinded netlists
    else:
        match = re.match(r"(.*)\.(tool\w+)\.(old|new)\.(fast|slow)\.v\.gz", fname)
        if (match):
            return {
            "design": match.group(1),
            "tool": match.group(2),
            "age": match.group(3),
            "speed": match.group(4)
        }
        else:
            return None

coords_folder = "ff_coords/"
output_folder = "ff_pictures"

coord_file_list = [
    os.path.abspath(os.path.join(coords_folder, d))
    for d in os.listdir(coords_folder)
    if d.endswith("csv")
]

for d in coord_file_list:
    filename = os.path.basename(d)
    filename = os.path.splitext(os.path.splitext(filename)[0])[0]

    output_path = os.path.join(output_folder, f"{filename}.png")

    # Skip if this picture already exists
    if os.path.exists(output_path):
        print(f"Skipping {filename} (picture already exists)")
        continue

    print(filename)

    df = pd.read_csv(d)
    df["base_reg"] = df["instance_name"].apply(base_reg_name)

    plt.figure(figsize=(10, 10))

    groups = sorted(df["base_reg"].unique())
    num_groups = len(groups)

    # Fixed seed so shuffled color order stays consistent across runs
    random.seed(5)

    cmap = plt.get_cmap("gist_ncar")

    # Select colors at equal intervals across the colormap
    color_positions = np.linspace(0, 1, num_groups, endpoint=False)
    colors = [cmap(pos) for pos in color_positions]

    # Randomize order so adjacent group names do not get adjacent colors
    random.shuffle(colors)

    group_colors = {
        group_name: colors[i]
        for i, group_name in enumerate(groups)
    }

    for group_name in groups:
        group = df[df["base_reg"] == group_name]

        plt.scatter(group["x"], group["y"], color=group_colors[group_name], label=group_name, s=8)

    plt.xlabel("X coordinate")
    plt.ylabel("Y coordinate")
    plt.title(f"DFF Placement for Registers in {filename}")
    plt.axis("equal")

    col_num = 1 if len(groups) <= 50 else 2
    plt.legend(
        title="Register base name",
        bbox_to_anchor=(1.02, 1),
        loc="upper left",
        ncol=col_num,
        fontsize="x-small",
        markerscale=2
    )
    # # if len(groups) <= 50:
    # plt.legend(
    #     title="Register base name",
    #     # bbox_to_anchor=(1.05, 1),
    #     loc="upper left",
    #     markerscale=2,
    #     fontsize="small"
    # )

    plt.tight_layout()
    # plt.savefig(f"ff_pictures/{filename}.png", dpi=300)
    plt.savefig(output_path, dpi=300)
    plt.close()
    # plt.show()