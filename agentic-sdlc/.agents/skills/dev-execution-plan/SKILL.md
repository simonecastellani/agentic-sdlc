---
name: dev-execution-plan
description: Dev-owned planning skill. Use inside a single repository worktree to convert an approved technical spec or repo task into a local execution plan before editing code. Do not use for product PRD or architecture decisions.
license: MIT
compatibility: opencode,copilot,codex
metadata:
  owner_role: dev
  phase: implementation
---

# Dev execution plan

## Owner role

Dev.

Architect owns the technical spec. Dev owns the local execution plan for one repository/worktree.

## Required inputs

- Approved repo task or technical spec.
- Current repository `AGENTS.md`.
- Current branch/worktree.
- Relevant ADRs and docs.

## Procedure

1. Confirm you are in an isolated worktree and non-protected branch.
2. Read the approved spec/task and repository guidance.
3. Identify files likely to change.
4. Identify tests and quality gates.
5. Identify risks and rollback notes for this repository only.
6. Produce a local execution plan.

## Output

Write or update:

- `tasks/<task>/plan.md`, for local execution.
- Or `control/workitems/initiatives/<initiative-id>/execution/<repo-name>-plan.md`, if working from the control plane.

## Boundaries

- Do not change product scope.
- Do not change architecture decisions.
- Do not edit code until the plan is accepted or the user explicitly asks to proceed.

## DDD/TDD planning note

When the task changes domain behavior, the execution plan must identify the first red-green-refactor slice and the acceptance examples to request from QA.

