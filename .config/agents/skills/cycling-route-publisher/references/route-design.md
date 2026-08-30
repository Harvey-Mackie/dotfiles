# Route Design and Research Gates

Use this reference whenever generating or materially changing a route.

## Routing

1. Select a routing profile that matches the bike and requested surface.
2. Use deliberate waypoints to shape the experience; do not accept a route solely because the router returns one.
3. Inspect every forced waypoint and suspicious shortcut. Reject motorways, prohibited roads, unsuitable paths, stairs, ferries outside operating hours, and surfaces outside the brief.
4. Check current road closures and construction through councils, road authorities, land managers, or event notices. A closure map point is not enough: understand which approach is blocked and whether the proposed line actually avoids it.
5. Note exposed, remote, unsealed, high-traffic, poor-signal, steep, or technically demanding sections.
6. For loops, check direction. Put the safer or more scenic side of exposed roads in the preferred direction when it matters.
7. Replace approximate anchors with accommodation or meeting points before the final navigation export when those are known.

Use current route engines and mapping data. BRouter with an appropriate profile is a useful open default, but another tool may be preferable when surface data, heatmaps, or local restrictions require it.

## GPX quality

- Download and preserve the generated GPX as a local artifact.
- Audit it with:

  ```bash
  python3 scripts/gpx_audit.py path/to/route.gpx
  ```

- Verify track name, point count, start/end, bounding box, distance, and ascent metadata.
- Render the GPX on a map. A successful XML parse does not prove the route is sensible.
- Do not let a navigation app silently recalculate a reviewed GPX onto a different road or track.

## Distance and stage design

- Treat router totals as estimates until exact endpoints are fixed.
- For multi-day trips, consider accumulated fatigue, luggage, gradients, road surface, prevailing exposure, and daylight—not just kilometres.
- A recovery-shaped middle day can be preferable to pass-bagging between two long stages.
- Provide cumulative distances to stops and key route points.

## Coffee and refuelling

Research venues as carefully as roads:

- Prefer official venue pages for location, opening hours, booking, and service times.
- Use recent reviews or reputable local cycling sources to judge coffee and food quality.
- Check that reviews refer to the current business, not a closed or relocated predecessor.
- Confirm the venue is realistically reachable from the GPX without a material detour.
- Consider group seating, bicycle visibility/locking, takeaway service, toilets, and kitchen closing before café closing.
- For remote sections, state the last dependable water/food point and the distance to the next one.
- If the preferred stop has limited hours, provide a robust fallback and advise carrying enough to miss both.

## Weather and daylight

- Use date-specific forecasts only within the provider's supported horizon.
- Outside that horizon, show “forecast not published yet” rather than climatology presented as a forecast.
- For a share page, dynamic forecast cards may fetch representative start/midpoint/end locations. Label them as representative, because conditions vary across a long route.
- Prioritise temperature range, precipitation probability, sustained wind, gusts, and daylight. Wind direction is especially important for exposed point-to-point routes.
- Recheck 48 hours before departure and again on the morning of each stage.

## Safety boundary

This workflow supports route planning; it cannot guarantee access, surface condition, traffic behaviour, business opening, or weather. Make evidence and uncertainty visible. Never describe a route as safe merely because a router accepted it.
