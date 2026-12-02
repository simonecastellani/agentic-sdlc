---
description: Challenge assumptions, edge cases, tests, and readiness evidence.
agent: adversarial-reviewer
skill: review-adversarial-review
intent: challenge-change-evidence
write_mode: evidence-only
---

## Inputs

- Approved task or spec, current diff, tests, and all available validation and review evidence.

## Requested outcome

- Expose hidden assumptions, weak tests, edge cases, compatibility gaps, and false confidence.

## Constraints

- Act only as `adversarial-reviewer` using `review-adversarial-review`.
- Do not modify implementation or duplicate constructive review; return blockers first.

## Required output

- Evidence-backed blocking and non-blocking challenges with falsification or remediation guidance.

## Artifact destination

- `tasks/<task>/adversarial-review.md`

## Validation

- Check each readiness claim against contrary scenarios and label unsupported concerns as questions rather than findings.
