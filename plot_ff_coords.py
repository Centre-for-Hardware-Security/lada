import pandas as pd
import matplotlib.pyplot as plt
import matplotlib
import numpy as np
import random


def base_reg_name(name: str) -> str:
    return name.split("[", 1)[0]


df = pd.read_csv("dff_coords.csv")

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

    plt.scatter(
        group["x"],
        group["y"],
        color=group_colors[group_name],
        label=group_name,
        s=8
    )

plt.xlabel("X coordinate")
plt.ylabel("Y coordinate")
plt.title("DFF placement by register group")
plt.axis("equal")

if len(groups) <= 50:
    plt.legend(
        title="Register base name",
        bbox_to_anchor=(1.05, 1),
        loc="upper left",
        markerscale=2,
        fontsize="small"
    )

plt.tight_layout()
plt.savefig("dff_coords_by_reg_group.png", dpi=300)
# plt.show()