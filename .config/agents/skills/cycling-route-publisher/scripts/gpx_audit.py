#!/usr/bin/env python3
"""Audit GPX route files using only the Python standard library."""

from __future__ import annotations

import argparse
import json
import math
import re
import sys
from pathlib import Path
from xml.etree import ElementTree


EARTH_RADIUS_M = 6_371_008.8


def haversine(a: tuple[float, float], b: tuple[float, float]) -> float:
    lat1, lon1 = map(math.radians, a)
    lat2, lon2 = map(math.radians, b)
    dlat = lat2 - lat1
    dlon = lon2 - lon1
    value = (
        math.sin(dlat / 2) ** 2
        + math.cos(lat1) * math.cos(lat2) * math.sin(dlon / 2) ** 2
    )
    return 2 * EARTH_RADIUS_M * math.asin(math.sqrt(value))


def local_name(tag: str) -> str:
    return tag.rsplit("}", 1)[-1]


def audit(path: Path) -> dict[str, object]:
    raw = path.read_text(encoding="utf-8")
    root = ElementTree.fromstring(raw)

    names = [
        element.text.strip()
        for element in root.iter()
        if local_name(element.tag) == "name" and element.text
    ]
    track_points: list[tuple[float, float, float | None]] = []
    for element in root.iter():
        if local_name(element.tag) != "trkpt":
            continue
        lat = float(element.attrib["lat"])
        lon = float(element.attrib["lon"])
        if not (-90 <= lat <= 90 and -180 <= lon <= 180):
            raise ValueError(f"invalid coordinate: {lat}, {lon}")
        elevation = next(
            (
                float(child.text)
                for child in element
                if local_name(child.tag) == "ele" and child.text
            ),
            None,
        )
        track_points.append((lat, lon, elevation))

    if len(track_points) < 2:
        raise ValueError("GPX must contain at least two track points")

    distance_m = sum(
        haversine(a[:2], b[:2]) for a, b in zip(track_points, track_points[1:])
    )
    elevation_pairs = [
        (a[2], b[2])
        for a, b in zip(track_points, track_points[1:])
        if a[2] is not None and b[2] is not None
    ]
    raw_ascent_m = sum(max(0.0, b - a) for a, b in elevation_pairs)
    lats = [point[0] for point in track_points]
    lons = [point[1] for point in track_points]

    brouter = re.search(
        r"track-length\s*=\s*(\d+).*?filtered ascend\s*=\s*(-?\d+)", raw
    )
    return {
        "file": str(path),
        "track_name": names[0] if names else None,
        "points": len(track_points),
        "start": {"lat": track_points[0][0], "lon": track_points[0][1]},
        "end": {"lat": track_points[-1][0], "lon": track_points[-1][1]},
        "bounds": {
            "south": min(lats),
            "west": min(lons),
            "north": max(lats),
            "east": max(lons),
        },
        "distance_km_haversine": round(distance_m / 1000, 2),
        "raw_ascent_m": round(raw_ascent_m),
        "brouter_distance_km": (
            round(int(brouter.group(1)) / 1000, 3) if brouter else None
        ),
        "brouter_filtered_ascent_m": int(brouter.group(2)) if brouter else None,
    }


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Validate and summarize GPX track files."
    )
    parser.add_argument("files", nargs="+", type=Path)
    parser.add_argument(
        "--json", action="store_true", help="emit JSON instead of readable text"
    )
    args = parser.parse_args()

    results: list[dict[str, object]] = []
    failed = False
    for path in args.files:
        try:
            results.append(audit(path))
        except (OSError, ElementTree.ParseError, KeyError, TypeError, ValueError) as error:
            failed = True
            print(f"{path}: ERROR: {error}", file=sys.stderr)

    if args.json:
        print(json.dumps(results, indent=2))
    else:
        for result in results:
            router_distance = result["brouter_distance_km"]
            router_ascent = result["brouter_filtered_ascent_m"]
            print(f"{result['file']}: {result['track_name'] or 'unnamed track'}")
            print(
                f"  {result['points']} points · "
                f"{result['distance_km_haversine']} km from track geometry · "
                f"{result['raw_ascent_m']} m raw ascent"
            )
            if router_distance is not None:
                print(
                    f"  BRouter metadata: {router_distance} km · "
                    f"{router_ascent} m filtered ascent"
                )
            print(f"  start {result['start']} · end {result['end']}")

    return 1 if failed else 0


if __name__ == "__main__":
    raise SystemExit(main())
