---
description: Translate approved product and architecture decisions into implementation contracts.
agent: architect
skill: architecture-technical-spec
intent: define-technical-spec
write_mode: scoped-write
---

## Inputs

- Approved PRD, impact assessment, ADRs, domain model, and repository maps.

## Requested outcome

- Define target architecture, repository responsibilities, contracts, sequencing, migration, validation, rollout, and rollback requirements.

## Constraints

- Act only as `architect` using `architecture-technical-spec`.
- Do not create product acceptance criteria, implement code, or prepare an MR.

## Required output

- Implementable technical spec and unambiguous repo task contracts with open technical questions.

## Artifact destination

- `control/initiatives/<initiative-id>/technical-spec.md`
- `control/initiatives/<initiative-id>/repo-task-contracts.md`

## Validation

- Confirm each affected repository has explicit contract changes, dependencies, tests, and rollout or rollback obligations.
