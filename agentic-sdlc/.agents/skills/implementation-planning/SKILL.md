---
name: implementation-planning
description: Use before modifying code to produce a safe, reviewable implementation plan for one or more repositories.
---

# Implementation planning

## Goal

Produce a focused implementation plan that maps requirements to files, commands, tests, risks, commits, and review steps before code changes begin.

## When to use

Use this skill before editing code, especially for multi-repo work, integration changes, Helm changes, schema changes, or any task with security or operational risk.

## Required inputs

- Current task folder
- Target repository worktree paths
- PRD, issue summary, impact analysis, and ADR when available
- Repository `AGENTS.md`

## Read first

- `tasks/<task>/prompt.md`
- `tasks/<task>/outputs/intake-summary.md`, if present
- `tasks/<task>/outputs/prd.md`, if present
- `tasks/<task>/outputs/cross-project-impact.md`, if present
- `tasks/<task>/risk.md`
- repository `AGENTS.md`
- relevant source files and tests

## Output

Write or update:

- `tasks/<task>/plan.md`
- `tasks/<task>/outputs/implementation-plan.md`

## Procedure

1. Restate objective and acceptance criteria.
2. Identify target repositories and worktrees.
3. Identify files likely to change.
4. Split work into small steps.
5. Mark any step that needs human approval.
6. Define tests and checks per step.
7. Define documentation updates.
8. Define commit strategy.
9. Define rollback approach.
10. List open questions and blockers.

## Required output structure

```markdown
# Implementation plan

## Objective

TBD

## Scope

### In scope

- TBD

### Out of scope

- TBD

## Target repositories

- TBD

## Proposed changes

| Step | Repository | Files/areas | Action | Validation |
|---:|---|---|---|---|
| 1 | TBD | TBD | TBD | TBD |

## Required human approvals

- TBD

## Test and quality plan

- TBD

## Documentation updates

- TBD

## Commit plan

- TBD

## Rollback plan

- TBD

## Open questions

- TBD
```

## Constraints

- Do not edit files before the plan is written unless the human explicitly skips planning.
- Do not propose direct changes to protected branches.
- Do not rely on production credentials or production Kubernetes contexts.
- Do not add dependencies without identifying approval need and risk.

## Completion criteria

A reviewer can understand what will change, why it will change, how it will be validated, and where the risk is before implementation starts.
