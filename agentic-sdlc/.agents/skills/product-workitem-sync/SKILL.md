---
name: product-workitem-sync
description: TPM-owned synchronization skill. Use to map control-plane initiatives, PRDs, ADRs, specs, and local IDs to GitLab epics, issues, tasks, and MRs. It plans and reconciles links/status; it does not silently overwrite GitLab or control-plane content.
license: MIT
compatibility: opencode,copilot,codex
metadata:
  owner_role: tpm
  phase: management
---

# Product work item sync

## Owner role

TPM.

Release-manager may consume the sync map for MR packaging. Other roles should not own synchronization decisions.

## Goal

Keep the versioned control plane aligned with GitLab work items using explicit links, status snapshots, and human-approved sync actions.

## Source of truth model

- Control plane is source of truth for high-level intent, PRD, architecture docs, ADRs, cross-project specs, and the link manifest.
- GitLab is source of truth for operational status of epics, issues, tasks, MRs, discussions, CI, and merge state.
- Synchronization is explicit and auditable; no hidden bidirectional sync.

## Required files

- `control/workitems/initiatives/<initiative-id>/sync-map.yaml`
- `control/config/repositories.yaml`
- PRD / ADR / spec artifacts linked by the initiative.

## Procedure

1. Read the sync map.
2. Check which local items have no GitLab link.
3. Check which GitLab items have changed status.
4. Produce a proposed sync plan with commands or manual actions.
5. Do not execute create/update commands unless the human explicitly approves.
6. After execution, update the sync map with URLs, IDs, status, and last synced timestamp.

## Output

Write or update:

- `control/workitems/initiatives/<initiative-id>/sync-plan.md`
- `control/workitems/initiatives/<initiative-id>/sync-map.yaml`
- `control/workitems/initiatives/<initiative-id>/status.md`

## Boundaries

- Do not overwrite PRD or ADR content from GitLab comments.
- Do not close, move, or reprioritize GitLab items without explicit approval.
- Do not merge MRs.
