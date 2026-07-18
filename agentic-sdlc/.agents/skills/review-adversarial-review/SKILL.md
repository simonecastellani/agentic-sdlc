---
name: review-adversarial-review
description: Reviewer-owned adversarial review skill. Use after dev/qa/security evidence exists to challenge assumptions, break the solution mentally, find hidden coupling, edge cases, specification gaps, and false confidence. Read-only.
license: MIT
compatibility: opencode,copilot,codex
metadata:
  owner_role: reviewer
  phase: adversarial-review
---

# Adversarial review

## Owner role

Reviewer.

This is not a security-only review. It is a hostile quality review of the spec, diff, tests, assumptions, and evidence.

## Required inputs

- Approved PRD or technical spec.
- Current diff against target branch.
- Dev implementation notes.
- QA evidence and quality gate results.
- Security review, if available.
- Platform delivery impact, if relevant.
- Repository `AGENTS.md`.

## Procedure

1. Restate the claim the change is making.
2. Identify assumptions the implementation depends on.
3. Try to disprove each assumption using code, tests, docs, and contracts.
4. Look for edge cases, concurrency issues, old-client compatibility, data migration gaps, retry/idempotency risks, and hidden coupling.
5. Look for tests that pass without proving the required behavior.
6. Look for missing negative tests.
7. Look for ways the change can fail in staging or production even if unit tests pass.
8. Classify findings as blocking, should-fix, watch item, or accepted risk.
9. Recommend one of: iterate, escalate to architect, escalate to security, escalate to platform, ready for MR review.

## Output

Write or update:

- `tasks/<task>/adversarial-review.md`
- `tasks/<task>/iterations/<iteration-id>/adversarial-review.md`, if an iteration folder exists.
- `tasks/<task>/review.md`

## Adversarial prompts

- What would make this change silently wrong?
- What would pass tests but fail for real users?
- What dependency or integration assumption is unstated?
- Which old behavior might consumers rely on?
- What happens under retry, timeout, duplicate delivery, partial failure, or stale state?
- What did the tests not prove?
- Where is the domain language inconsistent?
- What would a future maintainer misunderstand?

## Boundaries

- Do not modify files.
- Do not approve your own implementation.
- Do not invent findings unsupported by evidence; label hypotheses clearly.
- Do not run destructive commands.
