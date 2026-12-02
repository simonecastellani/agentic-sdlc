---
name: review-change-review
description: Reviewer-owned independent review skill. Use for constructive review of the current diff against the target branch, focused on correctness, maintainability, compatibility, tests, docs, and hidden regressions. Writes are limited to its dedicated evidence artifact.
license: Apache-2.0
compatibility: opencode,copilot,codex
metadata:
  owner_role: reviewer
  allowed_roles: reviewer
  phase: verify-decide
---

# Independent change review

## Purpose

Provide independent constructive review of correctness, maintainability, compatibility, tests, documentation, and operational risk.

## Ownership

`reviewer` owns constructive review; `adversarial-reviewer` owns the separate hostile challenge pass.

## Invocation

Use after implementation and validation evidence exist. Add `review-adversarial-review` separately for non-trivial or risk-bearing changes.

## Required inputs

- Approved task or specification.
- Current branch, status, and target-branch diff.
- Developer and QA evidence.
- Relevant security and platform reviews.

## Preconditions

The reviewer is independent of the implementation and can inspect evidence without modifying the change.

## Procedure

1. Inspect branch, status, and diff.
2. Compare the change with the approved contract.
3. Review correctness, edge cases, maintainability, compatibility, tests, docs, and operations.
4. Separate blocking and non-blocking findings.
5. Recommend fixes without applying them.

## Outputs

- `tasks/<task>/constructive-review.md`

## Completion criteria

Findings are evidence-backed, prioritized, located precisely, and distinguish blockers from recommendations.

## Boundaries

- Do not modify implementation or artifacts other than the dedicated review.
- Do not approve your own implementation or run destructive commands.

## Handoffs

Return findings to `dev`; provide the completed review to `adversarial-reviewer` and the human decision-maker.
