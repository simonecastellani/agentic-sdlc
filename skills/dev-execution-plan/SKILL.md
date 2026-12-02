---
name: dev-execution-plan
description: Dev-owned planning skill. Use inside a single repository worktree to convert an approved technical spec or repo task into a local execution plan before editing code. Do not use for product PRD or architecture decisions.
license: Apache-2.0
compatibility: opencode,copilot,codex
metadata:
  owner_role: dev
  allowed_roles: dev
  phase: design-plan
---

# Dev execution plan

## Purpose

Convert an approved repository task or technical spec into a safe, local execution plan for one worktree.

## Ownership

`dev` owns repository execution planning; `architect` owns the governing technical spec.

## Invocation

Use before editing code for an approved repository task.

## Required inputs

- Approved repo task or technical spec.
- Repository `AGENTS.md`.
- Current branch and worktree state.
- Relevant ADRs and documentation.

## Preconditions

The current directory is an isolated worktree on a non-protected branch. Stop if worktree or branch safety cannot be confirmed.

## Procedure

1. Read the approved contract and repository guidance.
2. Identify likely file changes.
3. Identify tests and quality gates.
4. Identify repository-local risks and rollback considerations.
5. For domain behavior, identify the first red-green-refactor slice and needed QA acceptance examples.
6. Produce the local plan.

## Outputs

- `tasks/<task>/plan.md`

## Completion criteria

The plan is scoped, testable, risk-aware, and accepted, or the user explicitly authorizes proceeding without acceptance.

## Boundaries

- Do not change product scope or architecture decisions.
- Do not edit code until the plan is accepted or the user explicitly asks to proceed.

## Handoffs

Use the accepted plan with `dev-implementation` or `dev-domain-tdd-cycle`; request missing acceptance examples from `qa`.
