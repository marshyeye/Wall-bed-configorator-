# Fold-Down Wall Bed Configurator

A website where customers browse fold-down wall bed models, see them sized to their space, choose colors and finishes for each part, and watch a 3D preview update in real time.

## Goals

- Show every model accurately from real dimension data.
- Let visitors customize each part (frame, door panel, handle, trim) with a live preview.
- Capture leads with saved designs, shareable links, and quote requests.
- Let staff add or update models without a developer.

## Core Features

- **Model gallery:** filter by size, orientation, and room dimensions.
- **Dimension upload (admin):** CSV or spreadsheet import, one row per model.
- **Part-by-part customizer:** swap colors and textures instantly.
- **3D viewer:** rotate, zoom, closed/open toggle, room-fit check.
- **Save, share, quote:** shareable design link, PNG/PDF export, quote form.

## Planned Stack

- Next.js (React) + Tailwind
- Three.js via React Three Fiber (glTF/GLB models, one named mesh per part)
- Supabase or a headless CMS for models, parts, options, and leads
- Vercel hosting with CDN for 3D assets

## Data Model

Model, Part, Option, Design (JSON of selected options), Lead.

## Phases

1. Discovery: dimensions, CAD files, finish lists, branding
2. MVP: gallery, 1-2 models in 3D, per-part colors, quote form
3. Full catalog: all models, admin import, share links, PDF export
4. Enhancements: room-fit check, mobile AR, pricing/checkout

## Open Questions

- Do 3D/CAD files exist for every model?
- How many parts and finishes per model?
- Show prices, or quotes only?

## Status

Brief and first site mockup complete. See `log.txt` for history.
