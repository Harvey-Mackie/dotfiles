---
name: cycling-route-publisher
description: Research, design, verify, and optionally publish shareable single-day or multi-day cycling routes with downloadable GPX files, real maps, worthwhile food and coffee stops, weather, hazards, and practical ride notes. Use for road, gravel, bikepacking, club, audax-style, or cafe-ride route requests; do not use for workout prescription or coaching-plan changes alone.
---

# Cycling Route Publisher

Create a route people can safely navigate and confidently share. Optimise for the requested riding experience, not merely the shortest path.

## Choose the deliverable

- **Route plan:** give the route, distances, stops, hazards, and GPX files.
- **Share page:** also create a mobile-first page with real map tiles, GPX-derived polylines, clickable places, and weather.
- **Revision:** preserve sound existing decisions, then change only what the new request affects.

Infer the mode from the request. Publishing or modifying a hosted page requires explicit user intent; a route-planning request alone does not authorise deployment.

## Establish the brief

Use supplied details and discoverable context before asking questions. Resolve or state reasonable assumptions for:

- exact or approximate start/end points and dates;
- single-day versus multi-day stages and target distance;
- bike, tyre width, permitted surfaces, and tolerance for major roads;
- group pace/experience, daylight, luggage, and accommodation;
- required stops, finish deadlines, and navigation platform.

Ask only when an unresolved choice would materially change the route or risk. A draft may use town-centre anchors, but label them as replaceable.

## Design and verify

Read [references/route-design.md](references/route-design.md) for routing, stop, safety, weather, and evidence quality gates. Apply every relevant gate before calling a route ready.

Generate actual GPX files rather than links that may reroute later. Audit every produced GPX with `scripts/gpx_audit.py`; reconcile displayed totals with the router metadata or explain the difference.

For multi-day routes, verify every day independently and also check the trip-level total, recovery logic, resupply gaps, accommodation endpoints, and next-morning access to supplies.

## Stops are part of the route

Prefer a small number of strong, verified venues over generic town names. A poor halfway café is not a reason to stop there: shift the main stop earlier or later when the distance remains practical.

For long days, normally identify:

- one proper food-and-coffee stop near the useful midpoint;
- optional refuel stops roughly every 30–60 km where geography allows;
- a fallback that is likely to remain open if the preferred venue is full or closed.

Verify opening on the actual weekday/date and distinguish official information from review evidence. Link the venue name itself, not only a separate “Info” button.

## Share pages

When a web page is requested, read [references/share-page.md](references/share-page.md). Use the available site-building and hosting workflows when applicable. If an existing hosting path was explicitly requested, preserve it.

Every visible named café, town, village, landmark, road, lake, or pass must be directly linked where it appears. Map popups count as visible content and must link too.

## Completion standard

Before handoff, confirm:

- GPX downloads resolve and contain the intended track;
- maps use the GPX geometry and render continuous tiles at phone and desktop widths;
- route totals, stops, hours, hazards, and forecasts are not stale or overstated;
- uncertain surfaces, closures, and forecast limits are explicit;
- the public URL and every download work after deployment, if publishing was requested.

Describe the route as a verified draft until exact accommodation anchors and near-date conditions have been checked.
