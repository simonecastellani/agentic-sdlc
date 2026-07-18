---
name: knowledge-cross-project-map
description: Knowledge-owned mapping skill. Use to create or update product-level repository relationships, integration contracts, ownership, runtime dependencies, and cross-project documentation. It is documentation, not architecture decision-making.
license: MIT
compatibility: opencode,copilot,codex
metadata:
  owner_role: knowledge
  phase: knowledge
---

# Knowledge cross-project map

## Owner role

Knowledge.

Architect may request updates, but decisions belong in ADRs.

## Procedure

1. Read repository map and codebase docs.
2. Identify producer/consumer relationships.
3. Document APIs, events, configs, Helm charts, pipelines, and mobile/backend dependencies.
4. Mark uncertain relationships as `[ASK USER]`.
5. Link to source evidence.

## Output

- `control/docs/cross-project-map.md`
- `control/docs/architecture/repository-landscape.md`

## Boundaries

- Do not invent relationships.
- Do not make architecture decisions.
- Do not edit source code.
