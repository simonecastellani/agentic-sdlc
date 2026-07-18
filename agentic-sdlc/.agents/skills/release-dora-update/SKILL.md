---
name: release-dora-update
description: Release-manager-owned delivery metrics skill. Use to update local DORA and AI-assisted delivery notes from task, MR, pipeline, deployment, and incident timestamps. Do not invent missing timestamps.
license: MIT
compatibility: opencode,copilot,codex
metadata:
  owner_role: release-manager
  phase: metrics
---

# Release DORA update

## Owner role

Release-manager.

## Procedure

1. Collect issue, branch, first commit, MR open, MR merge, deployment, failure, and recovery timestamps when available.
2. Update task-level DORA notes.
3. Update aggregate CSV only with known values.
4. Mark unavailable data as blank or unknown.

## Output

- `tasks/<task>/dora.md`
- `metrics/dora-log.csv`

## Boundaries

- Do not fabricate metrics.
- Do not treat local CSV as more authoritative than GitLab/CI data.
