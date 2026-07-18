---
name: runbook-update
description: Use when a change affects operational behavior, local development, deployment, rollback, support, or troubleshooting.
---

# Runbook update

## Goal

Update operational documentation so that developers, reviewers, and support owners can run, validate, troubleshoot, and roll back the changed system.

## When to use

Use this skill when the task changes:

- configuration
- Helm values or Kubernetes manifests
- deployment behavior
- service startup or local development
- observability, logs, metrics, alerts
- rollback procedure
- operational failure modes
- support or troubleshooting procedure

## Required inputs

- Current task folder
- Implementation plan
- Changed files
- Existing runbooks
- Test results and risk assessment

## Read first

- `docs/runbooks/`
- `docs/architecture/`
- `AGENTS.md`
- `tasks/<task>/changes.md`
- `tasks/<task>/risk.md`
- `tasks/<task>/test-results.md`
- Helm/Kubernetes files if relevant

## Output

Update or create:

- `docs/runbooks/local-development.md`
- `docs/runbooks/deployment.md`
- `docs/runbooks/rollback.md`
- `docs/runbooks/troubleshooting.md`

Also write:

- `tasks/<task>/outputs/runbook-update-summary.md`

## Procedure

1. Identify operational behavior changed by the task.
2. Identify existing runbook sections that are now stale or incomplete.
3. Update commands, examples, expected outputs, and troubleshooting notes.
4. Add rollback steps when runtime behavior or deployment config changed.
5. Add validation steps that do not require production systems.
6. Link related ADR, issue, MR, and task artifacts.
7. Summarize what was updated and what remains undocumented.

## Required output structure for summary

```markdown
# Runbook update summary

## Updated documents

- TBD

## Operational behavior changed

TBD

## Validation steps added

TBD

## Rollback steps added

TBD

## Remaining gaps

TBD
```

## Constraints

- Do not document production credentials or secret values.
- Do not require production access for local validation.
- Do not invent operational guarantees.
- Do not remove warnings unless the underlying risk is actually gone.

## Completion criteria

The runbook reflects the changed behavior and gives a human enough information to validate, troubleshoot, and roll back safely.
