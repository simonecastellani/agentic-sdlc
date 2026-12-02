---
description: Assess architecture impact and identify required design decisions.
agent: architect
skill: architecture-impact-assessment
intent: assess-architecture-impact
write_mode: scoped-write
---

## Inputs

- Approved PRD, repository maps, existing ADRs, contracts, and affected codebase evidence.

## Requested outcome

- Identify affected boundaries, repositories, contracts, data, runtime concerns, risks, and decisions requiring escalation.

## Constraints

- Act only as `architect` using `architecture-impact-assessment`.
- Do not define product scope or implement code; mark unknowns explicitly.

## Required output

- Impact assessment with affected surfaces, risks, decision needs, and open questions.

## Artifact destination

- `control/initiatives/<initiative-id>/impact-assessment.md`
- `control/initiatives/<initiative-id>/open-questions.md`

## Validation

- Trace every claimed impact to an input or repository observation and identify missing evidence.
