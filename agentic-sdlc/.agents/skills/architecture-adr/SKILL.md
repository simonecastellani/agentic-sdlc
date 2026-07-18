---
name: architecture-adr
description: Architect-owned ADR skill. Use to propose, write, update, supersede, or validate Architecture Decision Records. ADRs must include context, decision, alternatives, consequences, implementation notes, verification criteria, and links to affected repositories.
license: MIT
compatibility: opencode,copilot,codex
metadata:
  owner_role: architect
  phase: architecture
---

# Architecture ADR

## Owner role

Architect.

This skill creates decision records, not product requirements and not code changes. It is adapted for agentic SDLC by requiring implementation and verification details once the decision is approved.

## When to write an ADR

Write or update an ADR when a decision:

- Changes how the system is built, integrated, deployed, secured, or operated.
- Is hard to reverse.
- Affects multiple teams, repositories, or future agents.
- Has real alternatives that should be recorded.

Do not write an ADR for routine implementation inside an established pattern.

## Required inputs

- PRD or technical problem statement.
- Impact assessment.
- Existing ADR index.
- Affected repositories and contracts.

## Procedure

1. Scan existing ADRs and architecture docs.
2. Capture intent and decision drivers.
3. List options considered.
4. Draft the ADR using the selected template.
5. Add agent-ready implementation notes and verification criteria.
6. Validate with `references/adr-review-checklist.md`.
7. Mark status as proposed until human approval.

## Output

Write or update:

- `control/docs/adr/NNNN-title.md`, for product-level decisions.
- Or `<repo>/docs/adr/NNNN-title.md`, for repo-local decisions.
- Update ADR index if present.

## Template selection

- Use `assets/templates/simple-adr.md` for straightforward choices.
- Use `assets/templates/madr-style-adr.md` when options, drivers, or stakeholder roles matter.

## Boundaries

- Do not approve your own ADR.
- Do not implement before approval.
- Do not bury rejected options.
