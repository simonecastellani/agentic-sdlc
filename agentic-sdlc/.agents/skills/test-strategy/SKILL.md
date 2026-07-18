---
name: test-strategy
description: Use when deciding the validation strategy for a change, including unit, contract, security, load, and manual E2E checks.
---

# Test strategy

## Goal

Define the minimum sufficient validation strategy for a task, mapped to repositories, commands, evidence, and residual risk.

## When to use

Use this skill during planning and validation, especially when the change affects contracts, integrations, mobile/backend behavior, Helm, pipelines, security, or performance.

## Required inputs

- Current task folder
- Implementation plan
- Cross-project impact analysis, if present
- Repository `AGENTS.md` files
- Available test commands and CI templates

## Read first

- `tasks/<task>/prompt.md`
- `tasks/<task>/plan.md`
- `tasks/<task>/outputs/cross-project-impact.md`, if present
- repository `AGENTS.md`
- test directories
- Makefile/Taskfile/package scripts/CI templates

## Output

Write or update:

- `tasks/<task>/outputs/test-strategy.md`
- `tasks/<task>/test-results.md`

## Procedure

1. Classify the change type: pure code, behavior, API contract, mobile UI, Helm/runtime, pipeline, performance, security, docs-only.
2. Identify required test levels: unit, integration, contract, security, load, manual E2E.
3. Map each test to repository and command.
4. Identify missing automated tests and decide whether manual validation is acceptable.
5. Define required evidence to attach to the task/MR.
6. Define residual risk if some tests cannot run locally.
7. Keep the strategy proportional: do not require expensive checks for low-risk changes unless policy requires them.

## Required output structure

```markdown
# Test strategy

## Change classification

TBD

## Required checks

| Repository | Check type | Command/manual step | Required | Evidence location |
|---|---|---|---|---|
| TBD | TBD | TBD | yes/no | TBD |

## Contract validation

TBD

## Security validation

TBD

## Load/performance validation

TBD

## Manual E2E checklist

- TBD

## Gaps and residual risk

- TBD
```

## Constraints

- Do not claim validation passed unless evidence exists.
- Do not silently downgrade required tests to optional.
- Do not access production systems for testing.
- Do not use real secrets or customer data.

## Completion criteria

The MR can include clear, reproducible test evidence and explicit residual risk.
