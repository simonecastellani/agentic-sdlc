---
name: qa-acceptance-test-design
description: QA-owned acceptance test design skill. Use before or during implementation to turn PRD/spec/domain rules into executable or near-executable acceptance examples, test matrix, and manual E2E checklist. Do not use to implement production code.
license: MIT
compatibility: opencode,copilot,codex
metadata:
  owner_role: qa
  phase: validation
---

# QA acceptance test design

## Owner role

QA.

QA owns validation intent and evidence. Dev may implement tests, but QA defines expected behavior and coverage gaps.

## Required inputs

- PRD or repo-local task.
- Domain model, glossary, or acceptance criteria.
- Architecture impact assessment.
- Existing test layout and quality gate commands.

## Procedure

1. Convert requirements into behavior examples using domain language.
2. Separate happy path, edge cases, negative cases, authorization/data cases, and integration cases.
3. Mark which examples should be unit, contract, integration, load, security, or manual E2E.
4. Identify existing tests that already cover the behavior.
5. Identify missing tests and whether they must be added before implementation.
6. Define validation evidence required before MR.
7. Update iteration notes if this is part of a dev/qa loop.

## Output

Write or update:

- `tasks/<task>/acceptance-tests.md`
- `tasks/<task>/iterations/<iteration-id>/qa-evidence.md`, if an iteration folder exists.
- `control/workitems/initiatives/<initiative-id>/qa/test-strategy.md`, for high-level initiatives.

## Required sections

- Behavior examples
- Test matrix
- Existing coverage
- Missing coverage
- Manual E2E checklist
- Validation evidence required for MR
- Open questions

## Boundaries

- Do not implement production code.
- Do not approve your own implementation.
- Do not mark validation complete without evidence.
