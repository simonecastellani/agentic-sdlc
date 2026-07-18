---
name: risk-assessment
description: Use to evaluate technical, security, delivery, compliance, and operational risk for an AI-assisted task.
---

# Risk assessment

## Goal

Produce a practical risk assessment that helps the human owner decide whether to proceed, request changes, add tests, or escalate review.

## When to use

Use this skill for any non-trivial task and always for:

- security-sensitive changes
- auth/authz changes
- data model or migration changes
- Helm/Kubernetes changes
- API contract changes
- pipeline changes
- cross-repository changes
- changes touching secrets or configuration boundaries

## Required inputs

- Current task folder
- PRD, impact analysis, ADR, implementation plan, and test strategy when present
- Changed files or planned changed files
- Repository `AGENTS.md`

## Read first

- `tasks/<task>/prompt.md`
- `tasks/<task>/plan.md`
- `tasks/<task>/outputs/cross-project-impact.md`, if present
- `tasks/<task>/outputs/test-strategy.md`, if present
- `tasks/<task>/changes.md`, if present
- `tasks/<task>/test-results.md`, if present

## Output

Write or update:

- `tasks/<task>/risk.md`
- optionally `tasks/<task>/outputs/risk-assessment.md`

## Risk categories

Evaluate at least:

- functional correctness
- backward compatibility
- API/contract compatibility
- data integrity
- security and secrets handling
- privacy and sensitive data
- performance and load
- reliability and recovery
- deployment and Helm/Kubernetes impact
- observability and supportability
- test coverage
- delivery coordination across repositories

## Required output structure

```markdown
# Risk assessment

## Overall risk

Low | Medium | High | Blocked

## Summary

TBD

## Risk register

| Risk | Category | Likelihood | Impact | Mitigation | Owner |
|---|---|---:|---:|---|---|
| TBD | TBD | TBD | TBD | TBD | TBD |

## Required approvals

- TBD

## Required additional tests

- TBD

## Rollback considerations

TBD

## Residual risk

TBD

## Blockers

- TBD
```

## Constraints

- Do not downplay untested behavior.
- Do not mark high-risk changes as low-risk because the code diff is small.
- Do not treat missing information as safe.
- Do not access production systems.

## Completion criteria

The human owner can clearly see whether the task is safe to implement, needs more validation, or requires escalation.
