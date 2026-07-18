---
name: product-idea-refinement
description: TPM-owned ideation skill. Use after intent is partially understood but before PRD, to explore options, reduce scope, surface assumptions, and converge on an MVP candidate. Do not use for architecture design or technical implementation.
license: MIT
compatibility: opencode,copilot,codex
metadata:
  owner_role: tpm
  phase: discovery
---

# Product idea refinement

## Owner role

TPM.

This skill is inspired by structured divergent/convergent product thinking, adapted for enterprise SDLC work. It produces product direction, not technical design.

## Goal

Refine an initiative into a concrete product concept with assumptions, MVP scope, and explicit non-goals.

## Read first

- `control/workitems/initiatives/<initiative-id>/intent.md`, if present.
- `references/refinement-criteria.md`.
- Product-level context in `control/docs/`.

## Procedure

1. Restate the idea as a product problem.
2. Generate 3-5 materially different solution directions.
3. Evaluate each direction against user value, feasibility, risk, time-to-learn, and strategic fit.
4. Identify assumptions that must be validated before implementation.
5. Converge to one recommended direction or explicitly state why convergence is premature.
6. Define MVP scope and not-doing list.

## Output

Write or update:

- `control/workitems/initiatives/<initiative-id>/idea-one-pager.md`

Required sections:

- Problem statement
- Candidate directions
- Recommended direction
- Key assumptions to validate
- MVP scope
- Not doing
- Open questions
- Decision needed

## Boundaries

- Do not write implementation plans.
- Do not choose architecture.
- Do not create repo-level tasks until PRD scope is confirmed.
