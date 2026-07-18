---
name: architecture-technical-spec
description: Architect-owned technical specification skill. Use to translate an approved PRD and ADRs into cross-repository technical specs and repo-level task contracts. Do not use for product discovery or code implementation.
license: MIT
compatibility: opencode,copilot,codex
metadata:
  owner_role: architect
  phase: architecture
---

# Architecture technical spec

## Owner role

Architect.

This creates the contract that dev agents implement. It must be concrete enough to reduce ambiguity, but it does not modify code.

## Required inputs

- Approved PRD.
- Impact assessment.
- Approved or proposed ADRs.
- Repository map and cross-project map.

## Procedure

1. Define target architecture and constraints.
2. Split the change by repository and integration boundary.
3. Define API/contract/data/config changes.
4. Define migration, rollout, and rollback requirements.
5. Define repo-level implementation tasks for dev.
6. Define validation responsibilities for QA, security, and platform.

## Output

Write or update:

- `control/workitems/initiatives/<initiative-id>/architecture/technical-spec.md`
- `control/workitems/initiatives/<initiative-id>/architecture/repo-task-contracts.md`

Required sections:

- Architecture summary
- Affected repositories
- Cross-project sequencing
- Contract changes
- Data/config/deployment changes
- Repo-level tasks
- Required tests
- Security and platform considerations
- Rollout and rollback notes
- Open technical questions

## Boundaries

- Do not edit source code.
- Do not create product acceptance criteria.
- Do not create MR descriptions.

## DDD note

When the specification changes domain behavior or cross-context boundaries, run `architecture-domain-modeling` before finalizing repo task contracts.

