---
name: product-idea-refinement
description: TPM-owned ideation skill. Use after intent is partially understood but before PRD, to explore options, reduce scope, surface assumptions, and converge on an MVP candidate. Do not use for architecture design or technical implementation.
license: Apache-2.0
compatibility: opencode,copilot,codex
metadata:
  owner_role: tpm
  allowed_roles: tpm
  phase: frame
---

# Product idea refinement

## Purpose

Refine confirmed intent into a concrete product concept, MVP scope, assumptions, and explicit non-goals.

## Ownership

`tpm` owns product direction; this skill does not own technical design.

## Invocation

Use after intent is partly understood and before PRD authoring.

## Required inputs

- `control/initiatives/<initiative-id>/intent.md`, if present.
- `references/refinement-criteria.md`.
- Relevant product context in `control/docs/`.

## Preconditions

There is enough intent to compare product directions, but scope is not yet ready for a PRD.

## Procedure

1. Restate the idea as a product problem.
2. Generate three to five materially different directions.
3. Evaluate user value, feasibility, risk, time-to-learn, and strategic fit.
4. Identify assumptions requiring validation.
5. Recommend one direction or state why convergence is premature.
6. Define MVP scope and a not-doing list.

## Outputs

- `control/initiatives/<initiative-id>/idea-one-pager.md`

Include problem, candidate directions, recommendation, assumptions, MVP scope, non-goals, open questions, and decision needed.

## Completion criteria

A recommendation and bounded MVP are explicit, or the unresolved decision preventing convergence is documented.

## Boundaries

- Do not write implementation plans or choose architecture.
- Do not create repo tasks before PRD scope is confirmed.

## Handoffs

Provide the one-pager to `product-prd-authoring` and route technical unknowns to `architect` after scope confirmation.
