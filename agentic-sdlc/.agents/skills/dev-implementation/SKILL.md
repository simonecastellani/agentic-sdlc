---
name: dev-implementation
description: Dev-owned implementation skill. Use to implement an approved repo-local execution plan in the current isolated Git worktree, update tests, run local validation, and prepare a commit-ready summary. Do not use for PRD, ADR, or release ownership.
license: MIT
compatibility: opencode,copilot,codex
metadata:
  owner_role: dev
  phase: implementation
---

# Dev implementation

## Owner role

Dev.

## Required gates

Before editing:

- Confirm current directory is an approved worktree or sandbox.
- Confirm branch is not protected.
- Read `AGENTS.md`.
- Read the approved plan/spec.
- Run `git status`.

## Procedure

1. Implement the smallest coherent change.
2. Keep changes scoped to the approved task.
3. Update or add tests where appropriate.
4. Run local quality gate or relevant test commands.
5. Summarize changed files, commands run, results, and residual risks.
6. Commit locally only with explicit approval.

## Output

Write or update:

- Source/test/doc changes in the current worktree.
- `tasks/<task>/changes.md`
- `tasks/<task>/test-results.md`

## Boundaries

- Do not deploy.
- Do not merge.
- Do not read secrets.
- Do not edit files outside the worktree.
- Do not create architecture decisions; propose an ADR need instead.

## DDD/TDD note

For non-trivial behavior changes, prefer `dev-domain-tdd-cycle` instead of this generic implementation skill. Use this skill for small mechanical changes or after the DDD/TDD cycle has already established tests and domain alignment.

