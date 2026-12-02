---
name: dev-implementation
description: Dev-owned implementation skill. Use to implement an approved repo-local execution plan in the current isolated Git worktree, update tests, run local validation, and prepare a commit-ready summary. Do not use for PRD, ADR, or release ownership.
license: Apache-2.0
compatibility: opencode,copilot,codex
metadata:
  owner_role: dev
  allowed_roles: dev
  phase: build
---

# Dev implementation

## Purpose

Implement a small approved repository change, update tests, and record reproducible developer evidence.

## Ownership

`dev` owns implementation mechanics and developer test results in the current worktree.

## Invocation

Use for small mechanical changes or after domain behavior and tests are established. Prefer `dev-domain-tdd-cycle` for non-trivial behavior changes.

## Required inputs

- Approved plan or specification.
- Repository `AGENTS.md`.
- Current branch and worktree.
- Relevant tests and quality-gate commands.

## Preconditions

Confirm an approved worktree or sandbox, a non-protected branch, repository guidance, the approved contract, and `git status`. Stop before editing if any safety gate fails.

## Procedure

1. Implement the smallest coherent scoped change.
2. Add or update appropriate tests.
3. Run relevant tests and local quality gates.
4. Record changed files, commands, results, and residual risks.
5. Commit locally only with explicit approval.

## Outputs

- Scoped source, test, and documentation changes in the current worktree.
- `tasks/<task>/changes.md`
- `tasks/<task>/dev-test-results.md`

## Completion criteria

The approved change is implemented, relevant validation has run, and failures, risks, and remaining gaps are recorded.

## Boundaries

- Do not deploy, merge, read secrets, or edit outside the worktree.
- Do not create architecture decisions; propose an ADR need instead.

## Handoffs

Provide changes and developer evidence to `qa`; escalate architecture conflicts to `architect`.
