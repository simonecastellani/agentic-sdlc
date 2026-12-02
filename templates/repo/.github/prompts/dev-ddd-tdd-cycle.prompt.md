---
description: Implement the smallest approved domain slice with red-green-refactor evidence.
agent: dev
skill: dev-domain-tdd-cycle
intent: build-domain-slice
write_mode: implementation
---

## Inputs

- Approved task or spec, domain model, QA acceptance tests, and current isolated worktree state.

## Requested outcome

- Implement one small coherent domain slice and produce reproducible red-green-refactor evidence.

## Constraints

- Act only as `dev` using `dev-domain-tdd-cycle` in an isolated worktree.
- Stay within approved scope; do not deploy, merge, read secrets, or self-certify readiness.

## Required output

- Scoped source and test changes, command results, refactor notes, and residual risks.

## Artifact destination

- `tasks/<task>/changes.md`
- `tasks/<task>/dev-test-results.md`

## Validation

- Demonstrate failing behavior before the fix when feasible, passing behavior after it, and relevant local quality gates.
