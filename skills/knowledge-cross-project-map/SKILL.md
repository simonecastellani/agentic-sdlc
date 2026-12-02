---
name: knowledge-cross-project-map
description: Knowledge-owned mapping skill. Use to create or update product-level repository relationships, integration contracts, ownership, runtime dependencies, and cross-project documentation. It is documentation, not architecture decision-making.
license: Apache-2.0
compatibility: opencode,copilot,codex
metadata:
  owner_role: knowledge
  allowed_roles: knowledge
  phase: cross-cutting
---

# Knowledge cross-project map

## Purpose

Maintain evidence-backed repository relationships, integrations, ownership, runtime dependencies, and landscape documentation.

## Ownership

`knowledge` owns the map. `architect` may request updates, but architecture decisions belong in ADRs.

## Invocation

Use when repository, API, event, configuration, chart, pipeline, or client relationships need documenting or updating.

## Required inputs

- Repository map and codebase documentation.
- Available API, event, configuration, chart, pipeline, and dependency evidence.

## Preconditions

Relationships can be linked to source evidence; uncertain team intent will be marked `[ASK USER]`.

## Procedure

1. Read repository maps and codebase docs.
2. Identify producer and consumer relationships.
3. Document APIs, events, configs, charts, pipelines, and client/backend dependencies.
4. Mark uncertain relationships `[ASK USER]`.
5. Link each non-trivial relationship to evidence.

## Outputs

- `control/docs/cross-project-map.md`
- `control/docs/architecture/repository-landscape.md`

## Completion criteria

Known relationships are evidence-backed, ownership is explicit, and uncertain relationships are visibly unresolved.

## Boundaries

- Do not invent relationships, make architecture decisions, or edit source code.

## Handoffs

Provide the map to `tpm`, `architect`, and specialist roles; route decision needs to `architecture-adr`.
