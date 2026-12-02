---
name: release-mr-preparation
description: Release-manager-owned MR packaging skill. Use before opening or updating a GitLab MR to prepare the description, reviewer checklist, rollout notes, rollback notes, test evidence, and residual risks. Do not use for implementation.
license: Apache-2.0
compatibility: opencode,copilot,codex
metadata:
  owner_role: release-manager
  allowed_roles: release-manager
  phase: deliver-learn
---

# Release MR preparation

## Purpose

Package a validated change for GitLab MR review with truthful evidence, rollout, rollback, risk, and approval context.

## Ownership

`release-manager` owns MR packaging; implementation and validation remain with their respective roles.

## Invocation

Use before opening or updating an MR. A draft MR may precede this artifact only with explicit human approval.

## Required inputs

- Current and target branches.
- Related GitLab issue.
- Diff summary.
- Developer and QA test evidence.
- Security, platform, and review artifacts when applicable.

## Preconditions

The task and diff are identifiable. Missing or failed validation must remain visible and cannot be treated as passed.

## Procedure

1. Inspect branch state and diff.
2. Read task and validation artifacts.
3. Prepare the MR description using the team template.
4. Include test evidence, rollout, rollback, and residual risks.
5. Identify missing approvals and evidence.

## Outputs

- `tasks/<task>/mr-description.md`

## Completion criteria

The MR package links scope and evidence, exposes failures and residual risk, and identifies every missing approval.

## Boundaries

- Do not implement, merge, deploy, or hide failed validation.

## Handoffs

Provide the package to human reviewers and GitLab MR creation/update with explicit authorization where required.
