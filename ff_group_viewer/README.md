# FF Ground-Truth / DANA Group Viewer

A native Qt 5/C++ application for interactively viewing flip-flop coordinates and switching between:

- **Ground-truth register groups**, inferred from the CSV instance names.
- **DANA-predicted groups**, loaded from a DANA text output such as `groups.txt` or `*_layout.txt`.

The application does **not** generate one HTML file per design. It displays the CSV and DANA files from two folders inside the application and loads a file when you select it.

## Main features

- Two built-in file browsers: coordinate CSV files and DANA text outputs.
- Instant toggle between ground-truth and predicted grouping modes.
- Previous/next group cycling follows the active mode.
- Searchable group selector.
- Show all groups, highlight one group, or render only the selected group.
- GPU rendering through `QOpenGLWidget`.
- Pan, cursor-centered zoom, fit-to-design, adjustable point size, and hover details.
- Selecting another DANA file changes only predicted group IDs/colors. Coordinates and the current camera view remain unchanged.
- Exact instance-name matching first, followed by a conservative normalized-name fallback.
- Reports unmatched DANA members, unassigned CSV points, duplicate memberships, filtered cells, and malformed CSV rows.
- Remembers the last two folders.
- No Python, pandas, Plotly, browser, or web server is required.

## Expected coordinate CSV format

Required columns:

```text
instance_name,x,y
```

Optional column:

```text
cell_type
```

Additional columns are ignored. When `cell_type` exists, rows whose cell type begins with `DHL`, `DLL`, or `ICG` are filtered, matching the behavior of the earlier visualizer.

Ground-truth grouping follows the earlier rule:

```text
core/counter_reg[0] -> core/counter_reg
core/counter_reg[7] -> core/counter_reg
state_reg            -> state_reg
```

In other words, the first `[` and everything after it are removed.

## Expected DANA format

A group starts with a line such as:

```text
ID:335, Size:28, CLK: {5060}, EN: {}, R: {}, S: {}
```

Member lines are recognized in this form:

```text
modmultiply/modreg1_reg[440], type: DFFHQNx1_ASAP7_75t_L, id: 11138, RS:
```

`Successors`, `Predecessors`, and other non-member lines are ignored. DANA group IDs do not need to be consecutive or sorted.

## Build on Linux / RHEL 8

Requirements:

- CMake 3.16 or newer
- GCC with C++17 support
- Qt 5.12 or newer; Qt 5.15.3 is supported
- Qt development components for Widgets, Gui, and OpenGL

Build an optimized executable:

```bash
cd ff_group_viewer
./scripts/build_release.sh
```

The executable is produced at:

```text
build/ff_group_viewer
```

When Qt is installed in a nonstandard location:

```bash
./scripts/build_release.sh \
  -DCMAKE_PREFIX_PATH=/path/to/Qt/5.15.3/gcc_64
```

If your Qt installation is configured primarily through `qmake`, an alternate build script is included:

```bash
./scripts/build_qmake.sh
```

To select a specific qmake executable:

```bash
QMAKE=/path/to/Qt/5.15.3/gcc_64/bin/qmake \
  ./scripts/build_qmake.sh
```

The release build enables `-O3`, link-time optimization when supported, and `-march=native` by default. To build a portable executable without CPU-specific instructions:

```bash
./scripts/build_release.sh -DFF_VIEWER_NATIVE_OPTIMIZATION=OFF
```

## Run

Open using the last-used folders:

```bash
./scripts/run.sh
```

Specify initial folders:

```bash
./scripts/run.sh \
  --coords-folder /path/to/ff_coords \
  --groups-folder /path/to/dana_outputs
```

If hardware OpenGL is unavailable, especially over some remote-desktop setups:

```bash
./scripts/run.sh --software-gl
```

## Typical workflow

1. Choose the folder containing coordinate CSV files.
2. Select one CSV. Its FF coordinates and ground-truth groups are loaded.
3. Choose the folder containing DANA text outputs.
4. Select one DANA output. The viewer maps its members onto the already-loaded points and switches to **DANA predicted** mode.
5. Toggle between **Ground truth** and **DANA predicted** at any time.
6. Use **Previous/Next** or `P`/`N` to cycle through the groups in the active mode.

## Controls

- Left-drag: pan
- Mouse wheel: zoom at cursor
- `F`: fit design
- `N` or Right Arrow: next active-mode group
- `P` or Left Arrow: previous active-mode group
- `Esc`: show all groups
- `G`: ground-truth mode
- `D`: DANA-predicted mode

## Example data

The `examples` folder contains a tiny CSV and DANA output for a quick functional check:

```bash
./scripts/run.sh \
  --coords-folder ./examples \
  --groups-folder ./examples
```

## Performance design

Coordinates, ground-truth IDs, and predicted IDs reside in GPU vertex buffers. Color selection, active mode, highlighting, dimming, point size, and “only selected” behavior are handled by shader uniforms. Consequently, changing modes or cycling groups does not rebuild the plot and does not rewrite a color array for every point.

CSV and DANA parsing are native C++ and use streaming file reads. A spatial hash is built once per CSV solely for fast hover hit-testing; it is not used in the rendering path.
