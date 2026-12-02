---
description: Independently evaluate implementation evidence and repository quality gates.
agent: qa
skill: qa-quality-gate-review
intent: verify-change
write_mode: scoped-write
---

## Inputs

- Approved task or spec, acceptance tests, implementation diff, Dev evidence, and repository quality commands.

## Requested outcome

- Independently determine whether behavior and quality evidence support the claimed change.

## Constraints

- Act only as `qa` using `qa-quality-gate-review`.
- Do not implement production code or hide, waive, or reinterpret failures.

## Required output

- Commands, results, failure classification, coverage gaps, and an evidence-based gate recommendation.

## Artifact destination

- `tasks/<task>/qa-validation.md`

## Validation

- Trace each acceptance criterion to observed evidence and distinguish passes, failures, and unverified claims.
