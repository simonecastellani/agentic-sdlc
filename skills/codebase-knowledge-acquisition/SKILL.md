---
name: codebase-knowledge-acquisition
description: Knowledge-owned codebase discovery skill. Use to map, document, or onboard into an existing repository by creating evidence-backed docs. It may be used by knowledge or architect roles, but it must not make architecture decisions or implement changes.
license: Apache-2.0
compatibility: opencode,copilot,codex
metadata:
  owner_role: knowledge
  allowed_roles: knowledge,architect
  phase: cross-cutting
---

# Codebase knowledge acquisition

## Purpose

Produce durable, evidence-backed repository knowledge without guessing or turning observations into architecture decisions.

## Ownership

`knowledge` owns the documentation. `architect` may invoke discovery, but the output remains descriptive.

## Invocation

Use to map, document, or onboard into an existing repository.

## Required inputs

- Target repository.
- README, PRD, ADR, spec, design, roadmap, `AGENTS.md`, CI, and manifest files when present.
- Templates in `assets/templates/` and `references/inquiry-checkpoints.md`.

## Preconditions

The repository can be inspected without reading secrets. Unknowns will be marked `[TODO]`; questions requiring team intent will be marked `[ASK USER]`.

## Procedure

1. Run `scripts/scan_codebase.py` from the target root if permitted.
2. Read the available guidance, architecture, CI, and manifest files.
3. Populate the templates from `assets/templates/`.
4. Cite a file path, configuration, or terminal output for every non-trivial claim.
5. Validate each document with `references/inquiry-checkpoints.md`.
6. Report `[ASK USER]` items and intent-versus-reality divergences.

## Outputs

Create or update exactly these files under `docs/codebase/`:

- `STACK.md`
- `STRUCTURE.md`
- `ARCHITECTURE.md`
- `CONVENTIONS.md`
- `INTEGRATIONS.md`
- `TESTING.md`
- `CONCERNS.md`

## Completion criteria

All seven documents are evidence-backed, unknowns and intent questions are marked, and divergences are reported.

## Boundaries

- Do not infer intent from code alone, treat generated folders as conventions, read secrets, change application code, or create architecture decisions.

## Handoffs

Provide repository knowledge to `knowledge` maintenance and `architect`; route intent questions to the appropriate human or `tpm`.
