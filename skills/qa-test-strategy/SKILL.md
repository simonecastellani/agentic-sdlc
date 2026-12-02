---
name: qa-test-strategy
description: "QA-owned strategy skill. Use to define validation coverage for a PRD, technical spec, or MR: unit, contract, load, security, and manual E2E checks. Do not use for implementation."
license: Apache-2.0
compatibility: opencode,copilot,codex
metadata:
  owner_role: qa
  allowed_roles: qa
  phase: design-plan
---

# QA test strategy

## Purpose

Define broad validation coverage, pass/fail criteria, and required evidence for an initiative or repository task.

## Ownership

`qa` owns validation strategy; `qa-acceptance-test-design` owns detailed behavior examples.

## Invocation

Use for a PRD, technical spec, or MR requiring unit, contract, load, security, and manual E2E planning.

## Required inputs

- PRD or technical spec.
- Impact assessment.
- Repository guidance and existing test documentation.

## Preconditions

Requirements and affected boundaries are known. Use `qa-acceptance-test-design` before or during the first dev slice for detailed examples.

## Procedure

1. Map requirements to test types.
2. Identify existing coverage and gaps.
3. Define required unit, contract, integration, load, security, and manual E2E checks.
4. Define pass/fail criteria.
5. Define evidence required for MR review.

## Outputs

- `control/initiatives/<initiative-id>/test-strategy.md`
- `tasks/<task>/qa-validation.md`, when applying strategy to a repo task.

## Completion criteria

Every material requirement and risk has a test type, owner, pass/fail criterion, and evidence expectation.

## Boundaries

- Do not implement production code or approve release alone.

## Handoffs

Provide strategy to `dev` and use resulting evidence in `qa-quality-gate-review`.
