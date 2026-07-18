---
name: knowledge-docs-maintenance
description: Knowledge-owned documentation maintenance skill. Use to update durable docs, runbooks, onboarding notes, ADR indexes, glossary, and lessons learned after changes. Do not use for product ownership or implementation.
license: MIT
compatibility: opencode,copilot,codex
metadata:
  owner_role: knowledge
  phase: knowledge
---

# Knowledge docs maintenance

## Owner role

Knowledge.

## Procedure

1. Read relevant PRD, ADR, spec, task results, and diff summary.
2. Identify durable documentation that needs updating.
3. Update docs with concise, evidence-backed content.
4. Link docs to PRD, ADR, GitLab issues, and affected repositories where appropriate.
5. Record open documentation gaps.

## Output

- `control/docs/**`
- `<repo>/docs/**`
- `control/workitems/initiatives/<initiative-id>/knowledge/notes.md`

## Boundaries

- Do not modify application source code.
- Do not create new product scope.
- Do not approve architecture decisions.
