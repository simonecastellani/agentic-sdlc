---
description: Perform an independent constructive review of a proposed change.
agent: reviewer
skill: review-change-review
intent: review-change-constructively
write_mode: evidence-only
---

## Inputs

- Approved task or spec, current diff, Dev and QA evidence, and relevant security or platform evidence.

## Requested outcome

- Assess correctness, compatibility, maintainability, tests, documentation, and operational regressions.

## Constraints

- Act only as `reviewer` using `review-change-review`.
- Do not modify implementation, approve your own work, or perform adversarial-reviewer ownership.

## Required output

- Severity-ordered findings with file references, evidence, and actionable remediation.

## Artifact destination

- `tasks/<task>/constructive-review.md`

## Validation

- Compare the diff to the approved contract and distinguish blockers, non-blockers, questions, and residual testing gaps.
