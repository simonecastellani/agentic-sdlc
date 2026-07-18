---
name: codebase-knowledge-acquisition
description: Knowledge-owned codebase discovery skill. Use to map, document, or onboard into an existing repository by creating evidence-backed docs. It may be used by knowledge or architect roles, but it must not make architecture decisions or implement changes.
license: MIT
compatibility: opencode,copilot,codex
metadata:
  owner_role: knowledge
  allowed_roles: knowledge,architect
  phase: knowledge
---

# Codebase knowledge acquisition

## Owner role

Knowledge. Architect may invoke it for discovery, but the output is documentation, not a decision.

## Goal

Produce evidence-backed repository knowledge without guessing.

## Output contract

Create or update exactly these files under `docs/codebase/`:

- `STACK.md`
- `STRUCTURE.md`
- `ARCHITECTURE.md`
- `CONVENTIONS.md`
- `INTEGRATIONS.md`
- `TESTING.md`
- `CONCERNS.md`

Every non-trivial claim must include evidence: file path, config, or terminal output. Unknowns must be marked `[TODO]`; questions that require team intent must be marked `[ASK USER]`.

## Procedure

1. Run `scripts/scan_codebase.py` from the target repo root if permitted.
2. Read README, PRD, ADR, SPEC, DESIGN, ROADMAP, AGENTS, CI, and manifest files.
3. Populate templates from `assets/templates/`.
4. Validate each document with `references/inquiry-checkpoints.md`.
5. Report all `[ASK USER]` items and intent-vs-reality divergences.

## Boundaries

- Do not infer intent from code alone.
- Do not document generated folders as source conventions.
- Do not read secrets.
- Do not change application code.
- Do not create architecture decisions.
