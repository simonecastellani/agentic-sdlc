---
name: review-adversarial-review
description: Adversarial-reviewer-owned review skill. Use after dev/qa/security evidence exists to challenge assumptions, break the solution mentally, find hidden coupling, edge cases, specification gaps, and false confidence. Writes are limited to its dedicated evidence artifact.
license: Apache-2.0
compatibility: opencode,copilot,codex
metadata:
  owner_role: adversarial-reviewer
  allowed_roles: adversarial-reviewer
  phase: verify-decide
---

# Adversarial review

## Purpose

Challenge readiness claims by trying to disprove assumptions and expose hidden coupling, weak tests, edge cases, and realistic failure modes.

## Ownership

`adversarial-reviewer` distinctly owns this hostile quality review; it is broader than security review and separate from constructive review.

## Invocation

Use after developer, QA, and available specialist evidence exists for a non-trivial or risk-bearing change.

## Required inputs

- Approved PRD or technical spec.
- Target-branch diff and repository `AGENTS.md`.
- Developer implementation notes and test results.
- QA validation and constructive review.
- Security and platform reviews, when relevant.

## Preconditions

The review is independent and has enough evidence to test the claimed readiness. Missing evidence is itself a finding.

## Procedure

1. Restate the change's claim and dependent assumptions.
2. Try to disprove assumptions using code, tests, docs, and contracts.
3. Probe silent wrongness, real-user failures, unstated integrations, old-client behavior, migration, concurrency, retries, timeouts, duplicates, partial failure, stale state, and domain-language drift.
4. Identify tests that pass without proving behavior and missing negative tests.
5. Examine staging, production, delivery, and rollback failure modes.
6. Classify findings as blocking, should-fix, watch item, or accepted risk.
7. Recommend iterate, specialist escalation, or readiness for MR review.

## Outputs

- `tasks/<task>/adversarial-review.md`

## Completion criteria

Assumptions and evidence have been challenged, findings are supported or labeled as hypotheses, and a clear next decision is recommended.

## Boundaries

- Do not modify implementation or artifacts other than the dedicated review.
- Do not approve your own implementation, invent unsupported findings, or run destructive commands.

## Handoffs

Route findings to the owning role and provide the final challenge artifact to the human decision-maker.
