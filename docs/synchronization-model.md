# Control plane and GitLab synchronization model

## Goal

Keep high-level product artifacts versioned while GitLab remains the operational planning and delivery system.

## Ownership

| Area | Source of truth |
|---|---|
| Intent | Control plane |
| PRD | Control plane |
| ADR | Control plane or repo, depending on scope |
| Architecture docs | Control plane |
| Cross-project specs | Control plane |
| Epic/issue/MR status | GitLab |
| CI status | GitLab/CI |
| MR discussions | GitLab |
| Merge state | GitLab |
| Deployment status | Deployment platform / GitLab where integrated |

## Sync map

Each initiative has:

```text
control/workitems/initiatives/<initiative-id>/sync-map.yaml
```

The sync map stores stable local IDs and external GitLab links:

- GitLab epic URL/IID
- child issue URLs/IIDs
- child task links
- MR links
- artifact paths
- last synced timestamp

## Sync rules

1. No automatic hidden bidirectional sync.
2. Agents propose a sync plan before changing GitLab or control-plane files.
3. GitLab operational changes are summarized into control-plane `status.md`.
4. PRD/ADR/spec changes are made in control plane and linked from GitLab.
5. Conflicts are resolved manually.

## Suggested lifecycle

```text
1. Create initiative in control plane.
2. TPM creates intent, idea one-pager, PRD.
3. TPM creates workitem-breakdown and sync-map draft.
4. Human approves GitLab create/update actions.
5. Architect creates impact assessment, ADRs, technical specs.
6. Repo issues/MRs link back to control-plane artifacts.
7. Release-manager updates DORA and MR packaging.
8. Knowledge updates maps/docs after completion.
```
