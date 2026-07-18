---
name: review-change-review
description: Reviewer-owned independent review skill. Use for read-only review of the current diff against the target branch, focused on correctness, maintainability, compatibility, tests, docs, and hidden regressions.
license: MIT
compatibility: opencode,copilot,codex
metadata:
  owner_role: reviewer
  phase: review
---

# Independent change review

## Owner role

Reviewer.

## Procedure

1. Inspect branch, status, and diff.
2. Compare the change to the approved task/spec.
3. Review correctness, edge cases, maintainability, compatibility, test coverage, docs, and operational risk.
4. Separate blocking from non-blocking findings.
5. Recommend fixes without applying them.

## Output

Write or update:

- `tasks/<task>/review.md`
- `tasks/<task>/outputs/independent-review.md`

## Boundaries

- Do not modify files.
- Do not approve your own implementation.
- Do not run destructive commands.

## Relationship to adversarial review

This skill is constructive independent review. Use `review-adversarial-review` as a separate pass when the change is non-trivial, risk-bearing, or likely to hide assumptions.

