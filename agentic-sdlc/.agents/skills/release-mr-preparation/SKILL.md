---
name: release-mr-preparation
description: Release-manager-owned MR packaging skill. Use before opening or updating a GitLab MR to prepare the description, reviewer checklist, rollout notes, rollback notes, test evidence, and residual risks. Do not use for implementation.
license: MIT
compatibility: opencode,copilot,codex
metadata:
  owner_role: release-manager
  phase: release
---

# Release MR preparation

## Owner role

Release-manager.

Dev may create a draft MR only after this artifact exists or with explicit human approval.

## Required inputs

- Current branch and target branch.
- Related GitLab issue.
- Diff summary.
- Test results.
- Risk/security/platform review notes, if available.

## Procedure

1. Inspect current branch and diff.
2. Read task artifacts.
3. Prepare MR description using team template.
4. Include test evidence, rollback notes, rollout notes, and residual risks.
5. Identify missing approvals or validation evidence.

## Output

Write or update:

- `tasks/<task>/outputs/merge-request-description.md`
- `tasks/<task>/review.md`

## Boundaries

- Do not merge.
- Do not deploy.
- Do not hide failed validation.
