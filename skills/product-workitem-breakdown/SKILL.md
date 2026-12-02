---
name: product-workitem-breakdown
description: TPM-owned planning skill. Use to turn an approved PRD into a high-level GitLab epic and issue breakdown across repositories, without creating implementation plans. It creates product work item structure and acceptance criteria.
license: Apache-2.0
compatibility: opencode,copilot,codex
metadata:
  owner_role: tpm
  allowed_roles: tpm
  phase: design-plan
---

# Product work item breakdown

## Purpose

Turn an approved PRD into product-level epic and issue candidates with acceptance criteria and dependencies.

## Ownership

`tpm` owns product work item structure. `architect` owns technical decomposition; `dev` owns repository execution.

## Invocation

Use after PRD approval and before creating or synchronizing GitLab work items.

## Required inputs

- Approved PRD.
- Product repository map.
- Cross-project map, if available.
- GitLab group and project conventions.

## Preconditions

Product scope is approved; human-supplied estimates remain distinguishable from assumptions.

## Procedure

1. Decide whether scope needs one initiative, multiple epics, or repo issues only.
2. Draft the high-level epic proposal.
3. Split product deliverables by repository when known.
4. Add acceptance criteria and dependencies.
5. Identify where an architect-owned technical spec is required.
6. Draft or update the sync map.

## Outputs

- `control/initiatives/<initiative-id>/workitem-breakdown.md`
- `control/initiatives/<initiative-id>/sync-map.yaml`

Epics track outcomes, issues track repo deliverables, optional tasks track issue implementation, and MRs link to repo issues.

## Completion criteria

Every proposed item has scope, acceptance criteria, dependencies, and a clear need for technical design where applicable.

## Boundaries

- Do not write implementation plans or present inferred estimates as facts.
- Do not create or modify GitLab items without explicit human approval.

## Handoffs

Hand technical decomposition needs to `architect` and the draft map to `product-workitem-sync`.
