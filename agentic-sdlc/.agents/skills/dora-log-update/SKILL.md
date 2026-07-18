---
name: dora-log-update
description: Use when updating local DORA and AI-assisted delivery metrics for a task or merge request.
---

# DORA log update

## Goal

Update the local DORA metrics log with traceable task, repository, branch, MR, deployment, failure, and recovery information.

## When to use

Use this skill at task completion, MR creation, MR merge, deployment, failed deployment, or recovery event.

## Required inputs

- Task folder
- Repository name
- Branch name
- GitLab issue ID
- MR URL or ID, when available
- Timestamps known to the human or retrievable from Git/GitLab
- Deployment and recovery information, if available

## Read first

- `metrics/dora-log.csv`
- `metrics/README.md`
- `tasks/<task>/dora.md`
- `tasks/<task>/review.md`
- Git log and MR metadata if available

## Output

Update:

- `metrics/dora-log.csv`
- `tasks/<task>/dora.md`

## Procedure

1. Identify the task, issue, repository, and branch.
2. Extract or request missing timestamps: first commit, MR opened, MR merged, deployment, failure, recovery.
3. Update `tasks/<task>/dora.md` with known values and gaps.
4. Append or update the row in `metrics/dora-log.csv`.
5. Do not fabricate timestamps.
6. Add notes for AI-assisted work, quality gate failures, human rework, or validation gaps when relevant.

## Suggested additional fields

When the team is ready, extend the CSV with:

```csv
agent_tool,task_type,quality_gate_failures,human_rework_needed,review_defects,ai_assisted
```

## Constraints

- Do not guess timestamps.
- Do not treat local completion as deployment.
- Do not modify GitLab entities unless explicitly instructed.
- Do not use production access.

## Completion criteria

The task has a measurable delivery trail without overstating deployment or recovery data.
