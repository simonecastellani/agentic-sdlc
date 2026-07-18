---
name: product-workitem-breakdown
description: TPM-owned planning skill. Use to turn an approved PRD into a high-level GitLab epic and issue breakdown across repositories, without creating implementation plans. It creates product work item structure and acceptance criteria.
license: MIT
compatibility: opencode,copilot,codex
metadata:
  owner_role: tpm
  phase: planning
---

# Product work item breakdown

## Owner role

TPM.

This skill creates product-level epics and issue candidates. Architect owns technical decomposition; dev owns execution inside a repository.

## Required inputs

- Approved PRD.
- Product repository map.
- Cross-project map, if available.
- GitLab group/project conventions.

## Procedure

1. Identify whether the work is one initiative, multiple epics, or repo-specific issues only.
2. Create a high-level epic proposal.
3. Break scope into product issues by deliverable and repository when known.
4. Add acceptance criteria and dependencies for each issue.
5. Identify where architect must create a technical spec before dev work.
6. Create or update a sync map draft.

## Output

Write or update:

- `control/workitems/initiatives/<initiative-id>/workitem-breakdown.md`
- `control/workitems/initiatives/<initiative-id>/sync-map.yaml`

## Work item rules

- Epics track initiatives and cross-repo outcomes.
- Issues track repo-owned deliverables.
- Tasks track issue-level implementation steps when useful.
- Merge requests belong to repo issues, not to the high-level initiative directly.

## Boundaries

- Do not write implementation plans.
- Do not assign estimates as facts unless provided by humans.
- Do not create or modify GitLab items without explicit human approval.
