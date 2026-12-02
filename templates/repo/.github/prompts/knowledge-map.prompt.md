---
description: Maintain evidence-backed repository relationships and cross-project maps.
agent: knowledge
skill: knowledge-cross-project-map
intent: map-cross-project-dependencies
write_mode: scoped-write
---

## Inputs

- Repository maps, codebase docs, APIs, events, configuration, delivery assets, and source references.

## Requested outcome

- Document producer/consumer relationships, integration contracts, runtime dependencies, and ownership.

## Constraints

- Act only as `knowledge` using `knowledge-cross-project-map`.
- Do not invent relationships, make architecture decisions, or modify source code.

## Required output

- Source-linked relationship updates with uncertainty marked `[ASK USER]`.

## Artifact destination

- `control/docs/cross-project-map.md`
- `control/docs/architecture/repository-landscape.md`

## Validation

- Require source evidence for each relationship and distinguish observed facts from unknowns.
