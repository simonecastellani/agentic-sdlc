---
name: dev-domain-tdd-cycle
description: Dev-owned DDD/TDD implementation skill. Use to implement an approved repo-local spec with a red-green-refactor loop, preserving domain language, domain boundaries, and test evidence. Do not use for PRD, ADR, or independent review.
license: MIT
compatibility: opencode,copilot,codex
metadata:
  owner_role: dev
  phase: implementation
---

# Dev domain TDD cycle

## Owner role

Dev.

Dev owns implementation mechanics inside one isolated worktree. Architect owns domain boundaries. QA owns validation strategy. Reviewer and adversarial reviewer own independent critique.

## Required inputs

- Approved technical spec or repo task.
- Domain model or glossary, when available.
- Acceptance criteria and examples.
- QA test strategy, when available.
- Current repository `AGENTS.md`.
- Current branch/worktree.

## Procedure

1. Confirm worktree and branch safety.
2. Read the approved spec, domain model, acceptance criteria, and repository guidance.
3. Restate the target behavior using domain language.
4. Identify the smallest vertical slice that can be verified.
5. Write or update the failing test first when feasible.
6. Run the targeted test and record the expected failure.
7. Implement the smallest code change to pass the test.
8. Run the targeted test again.
9. Refactor while preserving behavior and domain language.
10. Expand tests only when the current slice is stable.
11. Update task iteration notes with commands, results, and open risks.
12. Stop and request architect input if the implementation requires changing domain boundaries, invariants, or integration contracts.

## Output

Write or update:

- Source and test changes in the current worktree.
- `tasks/<task>/iterations/<iteration-id>/dev-notes.md`, if an iteration folder exists.
- `tasks/<task>/changes.md`
- `tasks/<task>/test-results.md`

## TDD evidence to capture

- Test name or command.
- Expected red result.
- Green result.
- Refactor notes.
- Remaining gaps.

## DDD checks

- Names reflect the ubiquitous language.
- Domain logic is not hidden in controllers, handlers, UI widgets, or infrastructure glue unless the repo architecture explicitly expects it.
- Invariants are explicit and tested.
- Cross-context integration is isolated at boundaries.
- Data transfer objects do not become the domain model unless that is an explicit architectural choice.

## Boundaries

- Do not change product scope.
- Do not create or approve ADRs.
- Do not weaken tests to make them pass.
- Do not bypass failing quality gates.
- Do not deploy.
- Do not merge.
- Do not read secrets.
