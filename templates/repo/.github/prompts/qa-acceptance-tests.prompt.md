---
description: Define acceptance examples and required evidence before implementation.
agent: qa
skill: qa-acceptance-test-design
intent: design-acceptance-tests
write_mode: scoped-write
---

## Inputs

- Approved task or spec, domain model, acceptance criteria, and known risks.

## Requested outcome

- Define behavior examples, edge cases, test coverage, and evidence needed to evaluate the change.

## Constraints

- Act only as `qa` using `qa-acceptance-test-design`.
- Run before Dev implementation and do not modify production code.

## Required output

- Acceptance examples, test matrix, pass/fail criteria, and manual checks where needed.

## Artifact destination

- `tasks/<task>/acceptance-tests.md`

## Validation

- Map every approved behavior and material risk to observable evidence or an explicit gap.
