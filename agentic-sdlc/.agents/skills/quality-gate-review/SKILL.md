---
name: quality-gate-review
description: Use after running local build, lint, test, security, or validation commands to interpret results and update task evidence.
---

# Quality gate review

## Goal

Turn raw command output into clear test evidence, failures, remediation actions, and residual risk.

## When to use

Use this skill after running local quality gates such as:

```bash
make format
make lint
make test
make contract-test
make security-check
```

or stack-specific equivalents for Python, Go, Flutter, Node, Helm, Docker, or Kubernetes manifests.

## Required inputs

- Command outputs or logs
- Current task folder
- Implementation plan
- Test strategy, if present
- Repository `AGENTS.md`

## Read first

- `tasks/<task>/outputs/test-strategy.md`, if present
- `tasks/<task>/plan.md`
- `tasks/<task>/test-results.md`, if present
- command output files under `tasks/<task>/logs/`

## Output

Write or update:

- `tasks/<task>/test-results.md`
- `tasks/<task>/review.md`
- `tasks/<task>/risk.md`, when failures or gaps change risk

## Procedure

1. List each command that was run, from which directory, and at what time if known.
2. Classify each command result as passed, failed, skipped, not available, or inconclusive.
3. For failures, identify likely cause and required next action.
4. For skipped commands, document why they were skipped.
5. Compare executed checks against the test strategy.
6. Identify evidence suitable for the MR.
7. Identify residual risk and required human review.

## Required output structure for `test-results.md`

```markdown
# Test results

## Summary

TBD

## Commands executed

| Repository | Command | Result | Evidence/log | Notes |
|---|---|---|---|---|
| TBD | TBD | passed/failed/skipped/inconclusive | TBD | TBD |

## Failures

TBD

## Skipped or unavailable checks

TBD

## Manual validation

TBD

## Residual risk

TBD
```

## Constraints

- Do not hide failing tests.
- Do not claim a check passed if it was not run.
- Do not delete logs to make the task look clean.
- Do not access production systems for validation.

## Completion criteria

The task has a reliable validation record that reviewers can use without reading raw logs first.
