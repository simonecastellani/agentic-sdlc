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
control/initiatives/<initiative-id>/sync-map.yaml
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

Synchronization is cross-cutting across all five phases rather than a separate lifecycle. The canonical [workflow](workflow.md) defines when evidence and human decisions are required.
