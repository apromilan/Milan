"""Summarize Ansys Fluent aero report (.out) files.

Fluent writes a header like:
  ("Iteration" "drag(fw)" "downforce(fw)" "my(fw)" ...)
followed by one row per iteration. The last row is the converged result.

BOI zones (e.g. sb-boi1, sb-boi2) are summed onto the base name (sb).
"""

from __future__ import annotations

import argparse
import os
import sys
from collections import defaultdict
from pathlib import Path


METRICS = ("drag", "downforce", "my")
DISPLAY_NAMES = {
    "drag": "Drag",
    "downforce": "Downforce",
    "my": "Pitching moment",
}


def parse_header(line: str) -> list[str]:
    cleaned = line.strip().strip("()").replace('"', "")
    return cleaned.split()


def parse_out_file(path: Path) -> tuple[list[str], list[list[float]]]:
    headers: list[str] = []
    rows: list[list[float]] = []

    with path.open("r", encoding="utf-8", errors="replace") as handle:
        for raw in handle:
            line = raw.strip()
            if not line:
                continue
            if line.startswith('("Iteration"'):
                headers = parse_header(line)
                continue
            if line.startswith('"') or line.startswith("("):
                continue
            parts = line.split()
            try:
                rows.append([float(value) for value in parts])
            except ValueError:
                continue

    if not headers or not rows:
        raise ValueError(f"No aero data found in {path}")
    if any(len(row) != len(headers) for row in rows):
        raise ValueError(f"Column count mismatch in {path}")
    return headers, rows


def base_component(zone: str) -> str:
    return zone.split("-boi")[0]


def last_row_dict(headers: list[str], rows: list[list[float]]) -> dict[str, float]:
    return dict(zip(headers, rows[-1]))


def aggregate_components(data: dict[str, float]) -> dict[str, dict[str, float]]:
    aggregated: dict[str, dict[str, float]] = defaultdict(
        lambda: {metric: 0.0 for metric in METRICS}
    )

    for header, value in data.items():
        if "(" not in header or not header.endswith(")"):
            continue
        metric, rest = header.split("(", 1)
        if metric not in METRICS:
            continue
        zone = rest[:-1]
        aggregated[base_component(zone)][metric] += value

    return dict(aggregated)


def component_totals(aggregated: dict[str, dict[str, float]]) -> dict[str, float]:
    totals = {metric: 0.0 for metric in METRICS}
    for values in aggregated.values():
        for metric in METRICS:
            totals[metric] += values[metric]
    return totals


def lift_to_drag(downforce: float, drag: float) -> float | None:
    if abs(drag) < 1e-12:
        return None
    return downforce / drag


def format_table(aggregated: dict[str, dict[str, float]]) -> str:
    names = list(aggregated)
    col_w = max(12, *(len(name) for name in names), len("TOTAL"))
    metric_w = 16

    header = (
        f"{'Component':<{col_w}} |"
        + "".join(f" {DISPLAY_NAMES[m]:<{metric_w}}" for m in METRICS)
        + f" {'L/D':<10}"
    )
    rule = "-" * len(header)
    lines = [header, rule]

    for name in names:
        vals = aggregated[name]
        ld = lift_to_drag(vals["downforce"], vals["drag"])
        ld_txt = f"{ld:<10.3f}" if ld is not None else f"{'n/a':<10}"
        lines.append(
            f"{name:<{col_w}} |"
            + "".join(f" {vals[m]:<{metric_w}.4f}" for m in METRICS)
            + f" {ld_txt}"
        )

    totals = component_totals(aggregated)
    ld = lift_to_drag(totals["downforce"], totals["drag"])
    ld_txt = f"{ld:<10.3f}" if ld is not None else f"{'n/a':<10}"
    lines.append(rule)
    lines.append(
        f"{'TOTAL':<{col_w}} |"
        + "".join(f" {totals[m]:<{metric_w}.4f}" for m in METRICS)
        + f" {ld_txt}"
    )
    return "\n".join(lines)


def summarize(path: Path) -> str:
    headers, rows = parse_out_file(path)
    last = last_row_dict(headers, rows)
    iteration = int(last.get("Iteration", len(rows)))
    aggregated = aggregate_components(last)

    title = f"Fluent aero summary: {path.name}"
    meta = f"Last iteration: {iteration}  |  Rows: {len(rows)}"
    return f"{title}\n{meta}\n\n{format_table(aggregated)}\n"


def collect_out_files(target: Path) -> list[Path]:
    if target.is_file():
        return [target]
    if target.is_dir():
        files = sorted(target.glob("*.out"))
        if not files:
            raise FileNotFoundError(f"No .out files in {target}")
        return files
    raise FileNotFoundError(target)


def pick_file_dialog() -> Path | None:
    try:
        import tkinter as tk
        from tkinter import filedialog
    except ImportError:
        return None

    root = tk.Tk()
    root.withdraw()
    chosen = filedialog.askopenfilename(
        title="Select a Fluent .out report file",
        filetypes=[("Fluent report files", "*.out"), ("All files", "*.*")],
    )
    root.destroy()
    return Path(chosen) if chosen else None


def parse_args(argv: list[str]) -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description="Summarize Ansys Fluent .out aero reports (last iteration)."
    )
    parser.add_argument(
        "path",
        nargs="?",
        help="Path to a .out file or a folder of .out files. "
        "If omitted, a file dialog opens (or Results/ is used).",
    )
    parser.add_argument(
        "-w",
        "--write",
        action="store_true",
        help="Write <name>_summary.txt next to each .out file.",
    )
    parser.add_argument(
        "--pause",
        action="store_true",
        help="Wait for Enter before closing (default when no path is given).",
    )
    parser.add_argument(
        "--no-pause",
        action="store_true",
        help="Do not wait for Enter before closing.",
    )
    return parser.parse_args(argv)


def pause_before_exit() -> None:
    try:
        input("Press ENTER to exit...")
    except (EOFError, KeyboardInterrupt):
        pass


def default_results_dir() -> Path:
    script_dir = Path(__file__).resolve().parent
    return script_dir.parent / "Results"


def main(argv: list[str] | None = None) -> int:
    args = parse_args(argv if argv is not None else sys.argv[1:])
    should_pause = (not args.no_pause) and (args.pause or not args.path)

    if args.path:
        target = Path(args.path)
    else:
        picked = pick_file_dialog() if sys.stdin.isatty() else None
        target = picked if picked else default_results_dir()
        if picked is None and not sys.stdin.isatty():
            print(f"No path given; using {target}", file=sys.stderr)

    try:
        try:
            files = collect_out_files(target)
        except (FileNotFoundError, OSError) as exc:
            print(f"Error: {exc}", file=sys.stderr)
            return 1

        failed = 0
        for path in files:
            try:
                text = summarize(path)
            except ValueError as exc:
                print(f"Error: {exc}", file=sys.stderr)
                failed += 1
                continue

            print(text)
            if args.write:
                out_path = path.with_name(f"{path.stem}_summary.txt")
                out_path.write_text(text, encoding="utf-8")
                print(f"Wrote {out_path}\n")

        return 1 if failed else 0
    finally:
        if should_pause:
            pause_before_exit()


if __name__ == "__main__":
    raise SystemExit(main())
