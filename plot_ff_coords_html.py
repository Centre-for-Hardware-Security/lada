#!/usr/bin/env python3

import argparse
import colorsys
import html
import json
import os
import random
import traceback
from pathlib import Path
from string import Template

import pandas as pd

try:
    from plotly.offline import get_plotlyjs
except ImportError:
    raise SystemExit(
        "Plotly is not installed.\n"
        "Install it with:\n"
        "    pip install plotly"
    )


IGNORED_CELL_PREFIXES = ("DHL", "DLL", "ICG")

def remove_ignored_latches(df: pd.DataFrame):
    """Remove rows whose cell_type begins with DHL, DLL, or ICG."""
    cell_types = (
        df["cell_type"]
        .fillna("")
        .astype(str)
        .str.strip()
        .str.upper()
    )

    ignored_mask = cell_types.str.startswith(
        IGNORED_CELL_PREFIXES
    )
    ignored_count = int(ignored_mask.sum())

    return df.loc[~ignored_mask].copy(), ignored_count


def base_reg_name(instance_name: str) -> str:
    """
    Convert a bit-level flip-flop name into its base register name.

    Examples:
        counter[0] -> counter
        counter[7] -> counter
        state_reg  -> state_reg
    """
    return str(instance_name).split("[", 1)[0]


def parse_args():
    parser = argparse.ArgumentParser(
        description=(
            "Generate interactive HTML plots for flip-flop coordinate CSV files."
        )
    )

    parser.add_argument(
        "--folder",
        default="ff_coords",
        help="Folder containing the FF coordinate CSV files.",
    )

    parser.add_argument(
        "--output-folder",
        default="ff_interactive",
        help="Folder in which interactive HTML files will be saved.",
    )

    parser.add_argument(
        "--overwrite",
        action="store_true",
        help="Overwrite interactive HTML files that already exist.",
    )

    parser.add_argument(
        "--seed",
        type=int,
        default=5,
        help="Seed used to assign consistent register colors.",
    )

    return parser.parse_args()


def generate_distinct_colors(num_colors: int, seed: int):
    """
    Generate visually distinct colors and shuffle them deterministically.
    """
    if num_colors == 0:
        return []

    colors = []

    for index in range(num_colors):
        hue = index / num_colors

        red, green, blue = colorsys.hsv_to_rgb(
            hue,
            0.75,
            0.85,
        )

        colors.append(
            "#{:02x}{:02x}{:02x}".format(
                int(red * 255),
                int(green * 255),
                int(blue * 255),
            )
        )

    rng = random.Random(seed)
    rng.shuffle(colors)

    return colors


def prepare_coordinate_data(csv_path: Path, seed: int):
    """
    Read and validate one coordinate CSV file.
    """
    df = pd.read_csv(csv_path)

    required_columns = {"instance_name", "x", "y"}
    missing_columns = required_columns - set(df.columns)

    if missing_columns:
        raise ValueError(
            f"{csv_path} is missing required column(s): "
            f"{', '.join(sorted(missing_columns))}"
        )

    # Remove rows that cannot be plotted.
    df = df.dropna(subset=["instance_name", "x", "y"]).copy()

    # Ignore latches and integrated clock-gating cells.
    df, ignored_count = remove_ignored_latches(df)

    print(f"Ignored {ignored_count} DHL/DLL/ICG row(s)")

    # Ensure coordinates are numeric.
    df["x"] = pd.to_numeric(df["x"], errors="coerce")
    df["y"] = pd.to_numeric(df["y"], errors="coerce")
    df = df.dropna(subset=["x", "y"]).copy()

    df["instance_name"] = df["instance_name"].astype(str)
    df["base_reg"] = df["instance_name"].apply(base_reg_name)

    registers = sorted(df["base_reg"].unique().tolist())

    colors = generate_distinct_colors(
        num_colors=len(registers),
        seed=seed,
    )

    register_colors = {
        register: colors[index]
        for index, register in enumerate(registers)
    }

    point_colors = [
        register_colors[register]
        for register in df["base_reg"]
    ]

    return {
        "x": df["x"].tolist(),
        "y": df["y"].tolist(),
        "registers_for_points": df["base_reg"].tolist(),
        "instance_names": df["instance_name"].tolist(),
        "all_registers": registers,
        "register_colors": register_colors,
        "point_colors": point_colors,
        "num_points": len(df),
    }


HTML_TEMPLATE = Template(
    r"""<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>$page_title</title>

<script>
$plotly_javascript
</script>

<style>
    body {
        margin: 0;
        font-family: Arial, sans-serif;
        background: #f4f4f4;
    }

    .page {
        display: flex;
        flex-direction: column;
        height: 100vh;
    }

    .toolbar {
        padding: 12px 16px;
        background: white;
        border-bottom: 1px solid #cccccc;
        display: flex;
        flex-wrap: wrap;
        align-items: center;
        gap: 10px;
    }

    .toolbar label {
        font-weight: bold;
    }

    .toolbar input,
    .toolbar select,
    .toolbar button {
        font-size: 14px;
        padding: 6px 9px;
    }

    .toolbar input {
        min-width: 260px;
    }

    .toolbar select {
        min-width: 260px;
        max-width: 400px;
    }

    .toolbar button {
        cursor: pointer;
    }

    .checkbox-container {
        display: flex;
        align-items: center;
        gap: 5px;
    }

    #status {
        padding: 8px 16px;
        background: white;
        border-bottom: 1px solid #dddddd;
        font-size: 14px;
    }

    #plot {
        flex: 1;
        min-height: 500px;
    }

    .keyboard-help {
        margin-left: auto;
        color: #555555;
        font-size: 13px;
    }
</style>
</head>

<body>
<div class="page">

    <div class="toolbar">
        <label for="registerInput">Register:</label>

        <input
            id="registerInput"
            list="registerSuggestions"
            placeholder="Type a register name"
            autocomplete="off"
        >

        <datalist id="registerSuggestions">
            $register_datalist_options
        </datalist>

        <select id="registerSelect">
            <option value="">Show all registers</option>
            $register_select_options
        </select>

        <button id="applyButton">Highlight</button>
        <button id="previousButton">Previous</button>
        <button id="nextButton">Next</button>
        <button id="showAllButton">Show all</button>

        <span class="checkbox-container">
            <input type="checkbox" id="onlySelected">
            <label for="onlySelected">Only selected register</label>
        </span>

        <span class="keyboard-help">
            Keyboard: ←/P previous, →/N next, Esc show all
        </span>
    </div>

    <div id="status"></div>
    <div id="plot"></div>

</div>

<script>
const allX = $x_values;
const allY = $y_values;
const pointRegisters = $point_registers;
const instanceNames = $instance_names;
const registers = $registers;
const registerColors = $register_colors;
const originalPointColors = $point_colors;

const designName = $design_name;
const totalPointCount = allX.length;

let selectedRegister = null;
let selectedIndex = -1;

const registerInput = document.getElementById("registerInput");
const registerSelect = document.getElementById("registerSelect");
const onlySelectedCheckbox = document.getElementById("onlySelected");
const statusElement = document.getElementById("status");


function makeHoverText(instanceName, registerName, x, y) {
    return (
        "<b>" + instanceName + "</b>" +
        "<br>Register: " + registerName +
        "<br>X: " + x +
        "<br>Y: " + y
    );
}


function createTrace(x, y, pointRegs, names, colors, sizes, opacities) {
    const hoverText = names.map(
        (name, index) => makeHoverText(
            name,
            pointRegs[index],
            x[index],
            y[index]
        )
    );

    return {
        type: "scattergl",
        mode: "markers",
        x: x,
        y: y,
        text: hoverText,
        hoverinfo: "text",

        marker: {
            color: colors,
            size: sizes,
            opacity: opacities,
            line: {
                width: 0
            }
        }
    };
}


function getLayout(titleText) {
    return {
        title: {
            text: titleText
        },

        xaxis: {
            title: "X coordinate",
            scaleanchor: "y",
            scaleratio: 1,
            zeroline: false
        },

        yaxis: {
            title: "Y coordinate",
            zeroline: false
        },

        margin: {
            l: 75,
            r: 30,
            t: 70,
            b: 70
        },

        hovermode: "closest",
        dragmode: "pan"
    };
}


function showAllRegisters() {
    selectedRegister = null;
    selectedIndex = -1;

    registerInput.value = "";
    registerSelect.value = "";

    const sizes = new Array(totalPointCount).fill(7);
    const opacities = new Array(totalPointCount).fill(0.85);

    const trace = createTrace(
        allX,
        allY,
        pointRegisters,
        instanceNames,
        originalPointColors,
        sizes,
        opacities
    );

    Plotly.react(
        "plot",
        [trace],
        getLayout("DFF Placement for Registers in " + designName),
        {
            responsive: true,
            scrollZoom: true
        }
    );

    statusElement.textContent =
        "Showing all " + totalPointCount +
        " flip-flops from " + registers.length + " registers.";
}


function selectRegister(registerName) {
    registerName = registerName.trim();

    const index = registers.indexOf(registerName);

    if (index === -1) {
        alert(
            'Register "' + registerName + '" was not found.'
        );
        return;
    }

    selectedRegister = registerName;
    selectedIndex = index;

    registerInput.value = registerName;
    registerSelect.value = registerName;

    const onlySelected = onlySelectedCheckbox.checked;

    if (onlySelected) {
        const selectedX = [];
        const selectedY = [];
        const selectedRegs = [];
        const selectedNames = [];
        const selectedColors = [];

        for (let pointIndex = 0; pointIndex < totalPointCount; pointIndex++) {
            if (pointRegisters[pointIndex] === registerName) {
                selectedX.push(allX[pointIndex]);
                selectedY.push(allY[pointIndex]);
                selectedRegs.push(pointRegisters[pointIndex]);
                selectedNames.push(instanceNames[pointIndex]);
                selectedColors.push(registerColors[registerName]);
            }
        }

        const sizes = new Array(selectedX.length).fill(11);
        const opacities = new Array(selectedX.length).fill(1.0);

        const trace = createTrace(
            selectedX,
            selectedY,
            selectedRegs,
            selectedNames,
            selectedColors,
            sizes,
            opacities
        );

        Plotly.react(
            "plot",
            [trace],
            getLayout(
                "Register " + registerName +
                " in " + designName
            ),
            {
                responsive: true,
                scrollZoom: true
            }
        );

        statusElement.textContent =
            "Register " + registerName +
            ": showing " + selectedX.length +
            " flip-flop(s). Register " +
            (selectedIndex + 1) + " of " + registers.length + ".";

        return;
    }

    const colors = [];
    const sizes = [];
    const opacities = [];

    let selectedCount = 0;

    for (let pointIndex = 0; pointIndex < totalPointCount; pointIndex++) {
        if (pointRegisters[pointIndex] === registerName) {
            colors.push(registerColors[registerName]);
            sizes.push(11);
            opacities.push(1.0);
            selectedCount++;
        } else {
            colors.push("#b8b8b8");
            sizes.push(5);
            opacities.push(0.15);
        }
    }

    const trace = createTrace(
        allX,
        allY,
        pointRegisters,
        instanceNames,
        colors,
        sizes,
        opacities
    );

    Plotly.react(
        "plot",
        [trace],
        getLayout(
            "Highlighted Register: " +
            registerName +
            " in " +
            designName
        ),
        {
            responsive: true,
            scrollZoom: true
        }
    );

    statusElement.textContent =
        "Register " + registerName +
        ": highlighted " + selectedCount +
        " flip-flop(s). Register " +
        (selectedIndex + 1) + " of " + registers.length + ".";
}


function applyTypedSelection() {
    const typedName = registerInput.value.trim();

    if (typedName === "") {
        showAllRegisters();
    } else {
        selectRegister(typedName);
    }
}


function nextRegister() {
    if (registers.length === 0) {
        return;
    }

    if (selectedIndex < 0) {
        selectedIndex = 0;
    } else {
        selectedIndex = (selectedIndex + 1) % registers.length;
    }

    selectRegister(registers[selectedIndex]);
}


function previousRegister() {
    if (registers.length === 0) {
        return;
    }

    if (selectedIndex < 0) {
        selectedIndex = registers.length - 1;
    } else {
        selectedIndex =
            (selectedIndex - 1 + registers.length) %
            registers.length;
    }

    selectRegister(registers[selectedIndex]);
}


document.getElementById("applyButton").addEventListener(
    "click",
    applyTypedSelection
);

document.getElementById("nextButton").addEventListener(
    "click",
    nextRegister
);

document.getElementById("previousButton").addEventListener(
    "click",
    previousRegister
);

document.getElementById("showAllButton").addEventListener(
    "click",
    showAllRegisters
);

registerInput.addEventListener("keydown", function(event) {
    if (event.key === "Enter") {
        applyTypedSelection();
    }
});

registerSelect.addEventListener("change", function() {
    const selectedValue = registerSelect.value;

    if (selectedValue === "") {
        showAllRegisters();
    } else {
        selectRegister(selectedValue);
    }
});

onlySelectedCheckbox.addEventListener("change", function() {
    if (selectedRegister !== null) {
        selectRegister(selectedRegister);
    }
});

document.addEventListener("keydown", function(event) {
    const activeElement = document.activeElement;
    const inputIsActive =
        activeElement === registerInput ||
        activeElement === registerSelect;

    if (inputIsActive) {
        return;
    }

    if (
        event.key === "ArrowRight" ||
        event.key.toLowerCase() === "n"
    ) {
        event.preventDefault();
        nextRegister();
    }

    if (
        event.key === "ArrowLeft" ||
        event.key.toLowerCase() === "p"
    ) {
        event.preventDefault();
        previousRegister();
    }

    if (event.key === "Escape") {
        event.preventDefault();
        showAllRegisters();
    }
});


showAllRegisters();
</script>

</body>
</html>
"""
)


def generate_html(csv_path: Path, output_path: Path, seed: int):
    plot_data = prepare_coordinate_data(csv_path, seed)

    filename = csv_path.name

    # Remove one or two filename suffixes, matching the behavior of the
    # original script.
    filename_without_suffix = os.path.splitext(
        os.path.splitext(filename)[0]
    )[0]

    register_datalist_options = "\n".join(
        f'<option value="{html.escape(register, quote=True)}"></option>'
        for register in plot_data["all_registers"]
    )

    register_select_options = "\n".join(
        (
            f'<option value="{html.escape(register, quote=True)}">'
            f"{html.escape(register)}"
            "</option>"
        )
        for register in plot_data["all_registers"]
    )

    document = HTML_TEMPLATE.substitute(
        page_title=html.escape(
            f"FF Register Viewer: {filename_without_suffix}"
        ),
        plotly_javascript=get_plotlyjs(),
        register_datalist_options=register_datalist_options,
        register_select_options=register_select_options,
        x_values=json.dumps(plot_data["x"]),
        y_values=json.dumps(plot_data["y"]),
        point_registers=json.dumps(
            plot_data["registers_for_points"]
        ),
        instance_names=json.dumps(
            plot_data["instance_names"]
        ),
        registers=json.dumps(
            plot_data["all_registers"]
        ),
        register_colors=json.dumps(
            plot_data["register_colors"]
        ),
        point_colors=json.dumps(
            plot_data["point_colors"]
        ),
        design_name=json.dumps(filename_without_suffix),
    )

    output_path.write_text(document, encoding="utf-8")


def main():
    args = parse_args()

    coords_folder = Path(args.folder)
    output_folder = Path(args.output_folder)

    if not coords_folder.is_dir():
        raise FileNotFoundError(
            f"Coordinate folder not found: {coords_folder}"
        )

    output_folder.mkdir(parents=True, exist_ok=True)

    coordinate_files = sorted(coords_folder.glob("*.csv"))

    if not coordinate_files:
        print(f"No CSV files found in {coords_folder}")
        return

    print(f"Found {len(coordinate_files)} coordinate CSV file(s).")

    generated_count = 0
    skipped_count = 0
    failed_count = 0

    for csv_path in coordinate_files:
        filename_without_suffix = os.path.splitext(
            os.path.splitext(csv_path.name)[0]
        )[0]

        output_path = output_folder / (
            f"{filename_without_suffix}.html"
        )

        if output_path.exists() and not args.overwrite:
            print(
                f"Skipping {csv_path.name}: "
                f"{output_path.name} already exists."
            )
            skipped_count += 1
            continue

        print(f"Processing {csv_path.name}...")

        try:
            generate_html(
                csv_path=csv_path,
                output_path=output_path,
                seed=args.seed,
            )

            print(f"Saved: {output_path}")
            generated_count += 1

        except Exception:
            print(f"ERROR processing {csv_path}:")
            traceback.print_exc()
            failed_count += 1

    print("\nFinished.")
    print(f"Generated: {generated_count}")
    print(f"Skipped:   {skipped_count}")
    print(f"Failed:    {failed_count}")


if __name__ == "__main__":
    main()