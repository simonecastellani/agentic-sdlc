---
description: Reconcile control-plane initiative links and status with GitLab work items.
agent: tpm
skill: product-workitem-sync
intent: synchronize-workitems
write_mode: scoped-write
---

## Inputs

- Initiative sync map, linked product and architecture artifacts, repository configuration, and current GitLab work-item state.

## Requested outcome

- Produce an explicit, auditable sync plan and reconcile approved IDs, URLs, status, and timestamps.

## Constraints

- Act only as `tpm` using `product-workitem-sync`.
- Do not create, close, move, reprioritize, or overwrite work items without explicit human approval; do not merge MRs.

## Required output

- Proposed sync actions, unresolved mapping gaps, and approved sync-map updates.

## Artifact destination

- `control/initiatives/<initiative-id>/sync-plan.md`
- `control/initiatives/<initiative-id>/sync-map.yaml`
- `control/initiatives/<initiative-id>/status.md`

## Validation

- Preserve control-plane intent and GitLab operational status as separate sources of truth, with every mapping explicit.
