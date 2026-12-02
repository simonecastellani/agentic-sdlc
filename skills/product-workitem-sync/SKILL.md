---
name: product-workitem-sync
description: TPM-owned synchronization skill. Use to map control-plane initiatives, PRDs, ADRs, specs, and local IDs to GitLab epics, issues, tasks, and MRs. It plans and reconciles links/status; it does not silently overwrite GitLab or control-plane content.
license: Apache-2.0
compatibility: opencode,copilot,codex
metadata:
  owner_role: tpm
  allowed_roles: tpm
  phase: cross-cutting
---

# Product work item sync

## Purpose

Keep versioned control-plane intent linked to GitLab operational state through explicit, auditable synchronization.

## Ownership

`tpm` owns synchronization decisions. `release-manager` may consume the map for MR packaging.

## Invocation

Use to plan or reconcile links and status between initiative artifacts and GitLab work items.

## Required inputs

- `control/initiatives/<initiative-id>/sync-map.yaml`
- `control/config/repositories.yaml`
- Linked PRD, ADR, and specification artifacts.
- Current GitLab operational state when available.

## Preconditions

Treat the control plane as source of truth for intent and design artifacts, and GitLab as source of truth for work item, discussion, CI, MR, and merge status.

## Procedure

1. Read the sync map and linked artifacts.
2. Find local items without GitLab links.
3. Find GitLab status changes.
4. Propose explicit commands or manual synchronization actions.
5. Stop before create/update actions unless a human explicitly approves.
6. After approved execution, record URLs, IDs, status, and last-synced time.

## Outputs

- `control/initiatives/<initiative-id>/sync-plan.md`
- `control/initiatives/<initiative-id>/sync-map.yaml`
- `control/initiatives/<initiative-id>/status.md`

## Completion criteria

Links and status snapshots are current, proposed or executed actions are auditable, and unapproved actions remain unexecuted.

## Boundaries

- Do not perform hidden bidirectional synchronization.
- Do not overwrite PRD or ADR content from GitLab comments.
- Do not close, move, or reprioritize items without explicit approval.
- Do not merge MRs.

## Handoffs

Provide the updated map to `release-manager` and unresolved intent mismatches to the owning product or architecture role.
