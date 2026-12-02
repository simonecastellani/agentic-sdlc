---
name: release-dora-update
description: Release-manager-owned delivery metrics skill. Use to update local DORA and AI-assisted delivery notes from task, MR, pipeline, deployment, and incident timestamps. Do not invent missing timestamps.
license: Apache-2.0
compatibility: opencode,copilot,codex
metadata:
  owner_role: release-manager
  allowed_roles: release-manager
  phase: deliver-learn
---

# Release DORA update

## Purpose

Record task-level and aggregate delivery metrics from observed lifecycle timestamps without inventing missing data.

## Ownership

`release-manager` owns local DORA and AI-assisted delivery records; GitLab and CI remain authoritative for operational timestamps.

## Invocation

Use when task, MR, pipeline, deployment, failure, or recovery timestamps become available.

## Required inputs

- Available issue, branch, commit, MR, deployment, failure, and recovery timestamps.
- Existing task-level and aggregate DORA records.

## Preconditions

At least one authoritative timestamp or status update is available; unavailable values can remain blank or unknown.

## Procedure

1. Collect available issue, branch, first-commit, MR-open, MR-merge, deployment, failure, and recovery times.
2. Update task-level notes.
3. Update the aggregate CSV only with known values.
4. Mark unavailable data blank or unknown.

## Outputs

- `tasks/<task>/dora.md`
- `metrics/dora-log.csv`

## Completion criteria

Known values are traceable to authoritative sources and unknown values are not fabricated.

## Boundaries

- Do not fabricate metrics or treat the local CSV as more authoritative than GitLab or CI.

## Handoffs

Provide updated records to delivery reporting and `knowledge` for lessons-learned documentation when relevant.
