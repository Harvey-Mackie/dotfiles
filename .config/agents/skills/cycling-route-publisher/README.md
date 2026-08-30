# Cycling Route Publisher

[![Codex skill](https://img.shields.io/badge/Codex-skill-0B5FFF)](./SKILL.md)
[![Python 3](https://img.shields.io/badge/Python-3-3776AB?logo=python&logoColor=white)](https://www.python.org/)
[![Live example](https://img.shields.io/badge/example-live-1F6B4F)](https://fitness.harveymackie.com/routes/edinburgh-carlisle/)

## Overview

Planning a good cycling route means reconciling roads, surfaces, distance, weather and worthwhile places to stop—not merely drawing the shortest line between two points. Cycling Route Publisher gives Codex a repeatable workflow for researching, validating and publishing single-day or multi-day rides with real GPX files and mobile-friendly maps. It is for cyclists, clubs and bikepackers who want a route they can inspect, navigate and confidently share.

## Working example

The [Edinburgh ↔ Carlisle Coffee Route](https://fitness.harveymackie.com/routes/edinburgh-carlisle/) is a live three-day example created from the workflow: 512 km, three GPX downloads, coffee-first stops, hazards, live weather and responsive maps.

[![Desktop view of the Edinburgh to Carlisle route page](assets/screenshots/edinburgh-carlisle-desktop.jpg)](https://fitness.harveymackie.com/routes/edinburgh-carlisle/)

<p align="center">
  <a href="https://fitness.harveymackie.com/routes/edinburgh-carlisle/#friday">
    <img src="assets/screenshots/edinburgh-carlisle-mobile.jpg" width="375" alt="Mobile view showing the Friday route map and GPX download">
  </a>
</p>

The example was tested at desktop and 390 px mobile widths. All three GPX files parsed successfully, each map rendered its track and tiles, the page exposed 60 linked places, and no horizontal overflow or browser warnings were found.

## Getting started

### Prerequisites

- [Codex](https://openai.com/codex/) with local skill support
- [Git](https://git-scm.com/downloads) to obtain the skill
- [Python 3](https://www.python.org/downloads/) to run the dependency-free GPX auditor

### Installation

```sh
$ git clone https://github.com/Harvey-Mackie/dotfiles.git ~/dotfiles
$ mkdir -p ~/.codex/skills
$ ln -s ~/dotfiles/.config/agents/skills/cycling-route-publisher ~/.codex/skills/cycling-route-publisher
$ test -f ~/.codex/skills/cycling-route-publisher/SKILL.md && echo "Cycling Route Publisher installed"
// Cycling Route Publisher installed
```

For Claude Code as well:

```sh
$ mkdir -p ~/.claude/skills
$ ln -s ~/dotfiles/.config/agents/skills/cycling-route-publisher ~/.claude/skills/cycling-route-publisher
$ test -f ~/.claude/skills/cycling-route-publisher/SKILL.md && echo "Cycling Route Publisher linked for Claude"
// Cycling Route Publisher linked for Claude
```

### Usage

Invoke the skill in Codex and describe the ride in ordinary language:

```text
$cycling-route-publisher Plan and publish a three-day road trip from Edinburgh to Carlisle and back. Create downloadable GPX files, choose one excellent long coffee stop and optional refuel stops each day, show weather and hazards, and make the page mobile friendly.
```

For a single-day ride:

```text
$cycling-route-publisher Create a 100 km road loop from Edinburgh with one excellent coffee stop, two optional refuel stops and a downloadable GPX file.
```

Audit generated GPX files independently:

```sh
$ python3 scripts/gpx_audit.py route.gpx
// route.gpx: named track
//   2500 points · 100.0 km from track geometry · 900 m raw ascent
```

## What it produces

- Deliberately shaped road, gravel, audax or bikepacking routes
- Downloadable GPX files checked for coordinates, distance, ascent and endpoints
- One strong main café stop, practical refuel options and a robust fallback
- Current opening-hour, closure, surface, weather and daylight notes
- Mobile-first share pages with GPX-derived maps and directly linked places
- Clear uncertainty where access, forecasts or exact endpoints still need checking

## Structure

```sh
cycling-route-publisher/
├── 📄 README.md                 # Installation, usage and live showcase
├── 📄 SKILL.md                  # Core workflow and completion standard
├── 🤖 agents/
│   └── openai.yaml              # Codex display metadata and starter prompt
├── 🖼️ assets/
│   └── screenshots/             # Verified desktop and mobile example views
├── 📚 references/
│   ├── route-design.md          # Routing, coffee, weather and safety gates
│   └── share-page.md            # Responsive maps, links and publishing checks
└── 🛠️ scripts/
    └── gpx_audit.py             # Dependency-free GPX validator
```

## How it works

```mermaid
flowchart LR
    A["Ride brief"] --> B["Research roads, surfaces and closures"]
    B --> C["Choose coffee and refuel stops"]
    C --> D["Generate route and GPX"]
    D --> E["Audit geometry, distance and ascent"]
    E --> F["Build responsive share page"]
    F --> G["Test maps, links, weather and downloads"]
    G --> H["Publish verified draft"]
```

The skill treats cafés and refuelling as route constraints, not decoration. It also distinguishes a router-approved line from a route that has been checked for realistic surfaces, current access, accumulated fatigue and useful stopping points.

## References

- [BRouter](https://brouter.de/) — open routing engine suitable for generating cycling tracks
- [Leaflet](https://leafletjs.com/) — interactive maps used by the working example
- [OpenStreetMap](https://www.openstreetmap.org/) — mapping data and place links
- [Open-Meteo](https://open-meteo.com/) — representative route forecasts in the working example
