---
name: qa-acceptance-test-design
description: QA-owned acceptance test design skill. Use before or during implementation to turn PRD/spec/domain rules into executable or near-executable acceptance examples, test matrix, and manual E2E checklist. Do not use to implement production code.
license: Apache-2.0
compatibility: opencode,copilot,codex
metadata:
  owner_role: qa
  allowed_roles: qa
  phase: design-plan
---

# QA acceptance test design

## Purpose

Turn requirements and domain rules into acceptance examples, a test matrix, coverage gaps, and manual E2E checks.

## Ownership

`qa` owns validation intent and evidence; `dev` may implement tests but does not redefine expected behavior.

## Invocation

Use before or during implementation when acceptance behavior and required evidence need definition.

## Required inputs

- PRD or repo task.
- Domain model, glossary, or acceptance criteria.
- Architecture impact assessment.
- Existing test layout and quality-gate commands.

## Preconditions

Requirements are stable enough to express examples; ambiguities will be recorded as open questions.

## Procedure

1. Express requirements as behavior examples using domain language.
2. Separate happy, edge, negative, authorization/data, and integration cases.
3. Classify unit, contract, integration, load, security, and manual E2E coverage.
4. Identify existing and missing tests.
5. Decide which tests are required before implementation.
6. Define MR validation evidence.
7. Update iteration evidence when participating in a dev/QA loop.

## Outputs

- `tasks/<task>/acceptance-tests.md`
- `tasks/<task>/iterations/<iteration-id>/qa-evidence.md`, if an iteration folder exists.
- `control/initiatives/<initiative-id>/test-strategy.md`, for initiative-level design.

Include behavior examples, test matrix, existing and missing coverage, manual E2E checklist, required MR evidence, and open questions.

## Completion criteria

Expected behavior, negative cases, coverage ownership, missing tests, and required evidence are explicit.

## Boundaries

- Do not implement production code, approve your own implementation, or mark validation complete without evidence.

## Handoffs

Provide examples and gaps to `dev`; provide the evidence contract to `qa-quality-gate-review`.
