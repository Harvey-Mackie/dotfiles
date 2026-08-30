# Share Page Specification

Read this reference only when creating or revising a shareable web page.

## Core experience

Build for a rider checking the page one-handed on a phone. The first screen should identify the trip, dates, overall distance, and route shape. Each day or route needs:

- date, direction, distance, ascent, and main stop;
- a real interactive map using the actual GPX geometry;
- highlighted main stop, optional refuels, hazards, and surface notes;
- a direct GPX download with a meaningful filename;
- compact route intelligence and a clear uncertainty note.

For a single-day ride, use the same structure without manufacturing multi-day navigation.

## Links

Every visible named place or venue must be useful as a link:

- café names → official site or current authoritative listing;
- towns, villages, passes, lakes, landmarks, and meeting points → map/location page;
- closure warnings → the responsible authority;
- map-marker popups → the corresponding venue or source.

Avoid making users hunt for a generic “Info” link after reading a name.

## Maps

- Parse local GPX files and draw their track points; do not substitute a decorative approximation.
- Use a tile provider permitted for the expected traffic and retain attribution.
- Pin map-library CSS/JS locally or verify external integrity digests against the bytes actually served.
- Leaflet tiles require absolute positioning. A missing stylesheet can leave apparently loaded images as a broken mosaic.
- After rendering, verify for every map:
  - tile images have no broken resources;
  - tiles cover the entire container horizontally and vertically;
  - the route overlay exists;
  - stop/hazard markers remain in bounds;
  - controls are usable with touch.
- Test at a representative phone width near 390 px and a normal desktop width.

## Weather

Use live date-specific data when available. A simple card should show:

- representative location and ride date;
- condition;
- minimum/maximum temperature;
- precipitation probability;
- sustained wind and gusts;
- source and forecast limitation.

If data is unavailable or outside the model window, render a deliberate pending state and retry on future page loads.
Treat missing or `null` values within an otherwise valid forecast response as unavailable data; never render raw `null`, `undefined`, or `NaN` values to riders.

## Resilience and sharing

- Keep GPX files local to the published page so downloads do not depend on a route engine being available later.
- Use a coherent social-preview title, description, and landscape image.
- Do not expose tokens, private accommodation details, or precise home addresses in a public route.
- A town-centre or public meeting-point anchor is preferable until participants explicitly approve a precise private endpoint.
- Use accessible labels, adequate touch targets, reduced-motion support, and no horizontal overflow.

## Final validation

After deployment, request the public page, each GPX, map assets, and social-preview image. Then verify the rendered public page—not only localhost—because CDN, integrity, CORS, MIME, and tunnel behaviour can differ.
