---
name: dev-domain-tdd-cycle
description: Dev-owned DDD/TDD implementation skill. Use to implement an approved repo-local spec with a red-green-refactor loop, preserving domain language, domain boundaries, and test evidence. Do not use for PRD, ADR, or independent review.
license: Apache-2.0
compatibility: opencode,copilot,codex
metadata:
  owner_role: dev
  allowed_roles: dev
  phase: build
---

# Dev domain TDD cycle

## Purpose

Implement approved domain behavior through a red-green-refactor loop while preserving language, boundaries, invariants, and evidence.

## Ownership

`dev` owns implementation mechanics. `architect` owns domain boundaries, `qa` owns validation strategy, and review roles own independent critique.

## Invocation

Use for non-trivial domain behavior changes in one isolated worktree.

## Required inputs

- Approved technical spec or repo task.
- Domain model or glossary, when available.
- Acceptance criteria and examples.
- QA test strategy, when available.
- Repository `AGENTS.md` and current branch/worktree.

## Preconditions

Worktree and branch safety are confirmed. Stop and request `architect` input if implementation would change domain boundaries, invariants, or integration contracts.

## Procedure

1. Read the approved contract, domain model, acceptance criteria, and repository guidance.
2. Restate target behavior using domain language and select the smallest verifiable slice.
3. Write or update a failing test when feasible and record the expected red result.
4. Implement the smallest change and record the green result.
5. Refactor while preserving behavior and language.
6. Expand tests only after the slice is stable.
7. Check that invariants are explicit, integrations stay at boundaries, domain logic is not misplaced, and DTOs do not become the domain model accidentally.
8. Record commands, results, refactor notes, risks, and remaining gaps.

## Outputs

- Source and test changes in the current worktree.
- `tasks/<task>/iterations/<iteration-id>/dev-notes.md`, if an iteration folder exists.
- `tasks/<task>/changes.md`
- `tasks/<task>/dev-test-results.md`

## Completion criteria

The slice has recorded red and green evidence when feasible, tests prove the behavior, domain checks pass, and remaining gaps are explicit.

## Boundaries

- Do not change product scope, create or approve ADRs, weaken tests, bypass failing gates, deploy, merge, or read secrets.

## Handoffs

Provide implementation evidence to `qa`; escalate boundary changes to `architect` and completed evidence to independent review roles.
