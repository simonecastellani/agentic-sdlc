---
name: qa-quality-gate-review
description: QA-owned quality gate skill. Use to run or interpret local validation output, classify failures, and decide whether a change is ready for MR review. Do not use for code implementation.
license: MIT
compatibility: opencode,copilot,codex
metadata:
  owner_role: qa
  phase: validation
---

# QA quality gate review

## Owner role

QA.

## Procedure

1. Identify the repository's quality gate commands from `AGENTS.md`, Makefile, Taskfile, package scripts, or docs.
2. Run safe local commands if permitted.
3. Capture command, result, and relevant output.
4. Classify failures as blocking, non-blocking, flaky, environment-related, or unknown.
5. Recommend next action.

## Output

Write or update:

- `tasks/<task>/test-results.md`
- `tasks/<task>/outputs/quality-gate-summary.md`

## Boundaries

- Do not modify source code.
- Do not ignore failing tests.
- Do not mark MR-ready unless validation evidence is sufficient.

## Loop note

In the DDD/TDD loop, this skill validates evidence after each meaningful dev slice. It must not accept tests that pass without proving the required behavior.

