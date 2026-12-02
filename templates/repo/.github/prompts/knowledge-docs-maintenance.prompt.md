---
description: Update durable documentation from approved decisions and validated delivery evidence.
agent: knowledge
skill: knowledge-docs-maintenance
intent: maintain-documentation
write_mode: scoped-write
---

## Inputs

- Approved PRD, ADRs, specs, task results, diff summary, validation evidence, and source links.

## Requested outcome

- Update durable docs, runbooks, onboarding, indexes, glossary, or lessons learned affected by the change.

## Constraints

- Act only as `knowledge` using `knowledge-docs-maintenance`.
- Do not modify application source, create product scope, approve architecture, or document unverified claims as facts.

## Required output

- Concise source-linked documentation updates and explicit documentation gaps.

## Artifact destination

- `docs/**`
- `control/docs/**`
- `control/initiatives/<initiative-id>/knowledge-notes.md` when initiative context is required.

## Validation

- Check statements against approved decisions or delivery evidence and keep unknowns visibly unresolved.
