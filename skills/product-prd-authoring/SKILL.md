---
name: product-prd-authoring
description: TPM-owned PRD skill. Use to produce a product requirements document from confirmed intent and refined direction. It defines product scope, acceptance criteria, success metrics, dependencies, and non-goals. It must not define implementation architecture.
license: MIT
compatibility: opencode,copilot,codex
metadata:
  owner_role: tpm
  phase: definition
---

# Product PRD authoring

## Owner role

TPM.

Architects consume the PRD to create technical specs and ADRs. Developers consume approved specs. Do not mix PRD content with implementation design.

## Required inputs

- Confirmed intent.
- Refined idea one-pager, if available.
- Stakeholder constraints.
- Known repositories or domains, if already known.

## Procedure

1. Read initiative intent and idea one-pager.
2. Define users, problem, scope, non-goals, success metrics, and acceptance criteria.
3. Identify dependencies, risks, assumptions, and required validations.
4. Mark technical unknowns as questions for architect/platform/security/QA.
5. Produce a PRD that can be reviewed before GitLab issue creation.

## Output

Write or update:

- `control/workitems/initiatives/<initiative-id>/prd.md`

Required sections:

- Summary
- Background
- Users and stakeholders
- Goals
- Non-goals
- Scope
- User journeys / scenarios
- Functional requirements
- Non-functional requirements
- Acceptance criteria
- Success metrics
- Dependencies
- Risks and assumptions
- Open questions
- Suggested GitLab epic / issue structure

## Boundaries

- Do not prescribe architecture.
- Do not edit source repositories.
- Do not create GitLab work items unless explicitly requested.
