---
name: qa-test-strategy
description: QA-owned strategy skill. Use to define validation coverage for a PRD, technical spec, or MR: unit, contract, load, security, and manual E2E checks. Do not use for implementation.
license: MIT
compatibility: opencode,copilot,codex
metadata:
  owner_role: qa
  phase: validation
---

# QA test strategy

## Owner role

QA.

## Required inputs

- PRD or technical spec.
- Impact assessment.
- Repository guidance and existing test docs.

## Procedure

1. Map requirements to test types.
2. Identify existing test coverage and gaps.
3. Define required unit, contract, load, security, and manual E2E checks.
4. Define pass/fail criteria.
5. Identify validation evidence needed for MR.

## Output

Write or update:

- `control/workitems/initiatives/<initiative-id>/qa/test-strategy.md`
- `tasks/<task>/test-results.md`, if validating a repo task.

## Boundaries

- Do not implement production code.
- Do not approve release alone.

## Acceptance-first note

For implementation work, use `qa-acceptance-test-design` to create behavior examples before or during the first dev slice. This skill owns the broader validation strategy.

